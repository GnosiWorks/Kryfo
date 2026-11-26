// SPDX-License-Identifier: GPL-3.0-or-later
//go:build !play

package main

// "get the other versions": a computer or a phone fetches kryfo's android
// files once, the way the person chose (direct in fast, tor in private),
// from the release of its own version, so it can hand them on.
// a file is kept only once its sha-256 matches the release's SHA256SUMS
// and its apk signature checks out against the pinned release key, with
// package app.kryfo and this exact version. anything else is deleted and
// never offered. one file at a time; what came stays for the next start

import "C"

import (
	"bufio"
	"context"
	"crypto/rand"
	"crypto/subtle"
	"crypto/tls"
	"encoding/hex"
	"encoding/json"
	"errors"
	"fmt"
	"io"
	"net"
	"net/http"
	"os"
	"path/filepath"
	"regexp"
	"strconv"
	"strings"
	"sync"
	"time"

	"github.com/halo/engine/apkcheck"
	"github.com/halo/engine/shareserve"
	"github.com/halo/engine/translate"
)

// the release key's cert digest: f-droid, github and kryfo.app copies are
// all signed with it. tests pin their own
var sharePinned = mustHex("10928a61642c5cc471a99869e2ea4e2d4d70026e797dfba48c0f306b5b3473db")

// where releases are; github answers with a redirect to its file host,
// and only these hosts are followed, https only
var (
	shareRelBase  = "https://github.com/GnosiWorks/Kryfo/releases/download/"
	shareRelHosts = map[string]bool{
		"github.com":                           true,
		"release-assets.githubusercontent.com": true,
		"objects.githubusercontent.com":        true,
	}
	shareFetchTLS *tls.Config
	// how a fetch dials: tor under a socks name of its own. tests stand
	// their own in
	shareFetchDial = func(name string) (dialFn, error) { return updateDial(name) }
	// whether tor can carry the fetch now; tests say yes
	shareFetchReady = func() bool { return translateNetReady() }
	// fast: the person chose direct, so the release comes straight from
	// github; private: over tor. tests pick
	shareFetchFast         = func() bool { return currentMode() != modePrivate }
	shareDirectDial dialFn = (&net.Dialer{Timeout: 15 * time.Second, KeepAlive: 30 * time.Second}).DialContext
	shareRouteIP           = shareserve.RouteIP
)

// the android files a computer can fetch, by the id the app uses
var shareAssets = map[string]string{
	"arm64":     "app-arm64-v8a-release.apk",
	"arm32":     "app-armeabi-v7a-release.apk",
	"universal": "app-universal-release.apk",
}

const (
	shareSumsMax = 64 << 10
	shareFileMax = 400 << 20
)

var shareVersionRe = regexp.MustCompile(`^[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}$`)

func mustHex(s string) []byte {
	b, err := hex.DecodeString(s)
	if err != nil {
		panic(err)
	}
	return b
}

// one file's state: waiting, running, done, failed, cancelled
type shareFetchState struct {
	State string `json:"state"`
	Done  int64  `json:"done"`
	Total int64  `json:"total"`
	// why it failed: "tor", "net", "hash" (no match with the sums), "sig"
	// (not signed by kryfo, or another package or version), "space"
	Why  string `json:"why,omitempty"`
	Path string `json:"path,omitempty"`
}

var (
	shareFetchMu     sync.Mutex
	shareFetchStates = map[string]*shareFetchState{}
	shareFetchStop   context.CancelFunc
	shareFetchOn     bool
)

// a direct fetch needs no tor; a private one waits for it
func shareCanFetch() bool { return shareFetchFast() || shareFetchReady() }

func shareFetchClient() (*http.Client, error) {
	var dial dialFn
	if shareFetchFast() {
		dial = shareDirectDial
	} else {
		b := make([]byte, 16)
		rand.Read(b)
		d, err := shareFetchDial("share:" + hex.EncodeToString(b))
		if err != nil {
			return nil, err
		}
		dial = d
	}
	return &http.Client{
		Transport: &http.Transport{
			DialContext:           dial,
			TLSClientConfig:       shareFetchTLS,
			TLSHandshakeTimeout:   20 * time.Second,
			ResponseHeaderTimeout: 30 * time.Second,
		},
		CheckRedirect: func(req *http.Request, via []*http.Request) error {
			if len(via) > 3 || req.URL.Scheme != "https" || !shareRelHosts[req.URL.Hostname()] {
				return errors.New("redirect refused")
			}
			return nil
		},
	}, nil
}

// the final name a checked file is kept under
func shareKeptName(version, id string) string {
	return "Kryfo-" + version + "-" + id + ".apk"
}

// starts fetching {"version","ids":["arm64","universal"],"dir"} in the
// background. "ok", or "error: ..." for a bad request or one running
//
//export HaloShareFetch
func HaloShareFetch(cReq *C.char) *C.char {
	return C.CString(shareFetchStart(goStr(cReq)))
}

func shareFetchStart(req string) string {
	var r struct {
		Version string   `json:"version"`
		IDs     []string `json:"ids"`
		Dir     string   `json:"dir"`
	}
	if err := json.Unmarshal([]byte(req), &r); err != nil {
		return "error: bad request"
	}
	if !shareVersionRe.MatchString(r.Version) || r.Dir == "" || len(r.IDs) == 0 {
		return "error: bad request"
	}
	for _, id := range r.IDs {
		if _, ok := shareAssets[id]; !ok {
			return "error: bad request"
		}
	}
	if err := os.MkdirAll(r.Dir, 0o700); err != nil {
		return "error: dir"
	}
	shareFetchMu.Lock()
	defer shareFetchMu.Unlock()
	if shareFetchOn {
		return "error: running"
	}
	shareFetchStates = map[string]*shareFetchState{}
	for _, id := range r.IDs {
		shareFetchStates[id] = &shareFetchState{State: "waiting"}
	}
	ctx, cancel := context.WithCancel(context.Background())
	shareFetchStop = cancel
	shareFetchOn = true
	go func() {
		defer cancel()
		shareFetchRun(ctx, r.Version, r.IDs, r.Dir)
		shareFetchMu.Lock()
		shareFetchOn = false
		shareFetchMu.Unlock()
	}()
	return "ok"
}

func shareSet(id string, f func(s *shareFetchState)) {
	shareFetchMu.Lock()
	defer shareFetchMu.Unlock()
	if s := shareFetchStates[id]; s != nil {
		f(s)
	}
}

func shareFetchRun(ctx context.Context, version string, ids []string, dir string) {
	fail := func(from int, why string) {
		for _, id := range ids[from:] {
			shareSet(id, func(s *shareFetchState) {
				if s.State == "waiting" || s.State == "running" {
					s.State, s.Why = "failed", why
					if ctx.Err() != nil {
						s.State, s.Why = "cancelled", ""
					}
				}
			})
		}
	}
	// a file kept earlier and still good needs nothing
	todo := ids[:0:0]
	for _, id := range ids {
		p := filepath.Join(dir, shareKeptName(version, id))
		if _, err := apkcheck.Check(p, sharePinned, "app.kryfo", version); err == nil {
			st, _ := os.Stat(p)
			shareSet(id, func(s *shareFetchState) {
				s.State, s.Path, s.Done, s.Total = "done", p, st.Size(), st.Size()
			})
			continue
		}
		todo = append(todo, id)
	}
	if len(todo) == 0 {
		return
	}
	c, err := shareFetchClient()
	if err != nil {
		fail(0, "tor")
		return
	}
	sums, err := shareSums(ctx, c, version)
	if err != nil {
		fail(0, shareWhy(err))
		return
	}
	for i, id := range ids {
		if !containsStr(todo, id) {
			continue
		}
		if ctx.Err() != nil {
			fail(i, "")
			return
		}
		shareSet(id, func(s *shareFetchState) { s.State = "running" })
		p, err := shareFetchOne(ctx, c, version, id, dir, sums)
		if err != nil {
			why := shareWhy(err)
			shareSet(id, func(s *shareFetchState) {
				s.State, s.Why = "failed", why
				if ctx.Err() != nil {
					s.State, s.Why = "cancelled", ""
				}
			})
			continue
		}
		shareSet(id, func(s *shareFetchState) {
			s.State, s.Path = "done", p
			s.Done = s.Total
		})
	}
}

var (
	errShareHash = errors.New("hash")
	errShareSig  = errors.New("sig")
)

func shareWhy(err error) string {
	switch {
	case errors.Is(err, errShareHash), errors.Is(err, translate.ErrHash):
		return "hash"
	case errors.Is(err, errShareSig):
		return "sig"
	case errors.Is(err, translate.ErrNoTor):
		return "tor"
	case isNoSpace(err):
		return "space"
	}
	return "net"
}

func isNoSpace(err error) bool {
	return err != nil && strings.Contains(strings.ToLower(err.Error()), "no space")
}

func shareGet(ctx context.Context, c *http.Client, url string, hdr map[string]string) (*http.Response, error) {
	req, err := http.NewRequestWithContext(ctx, http.MethodGet, url, nil)
	if err != nil {
		return nil, err
	}
	req.Header.Set("User-Agent", "")
	req.Header.Set("Accept-Encoding", "identity")
	for k, v := range hdr {
		req.Header.Set(k, v)
	}
	return c.Do(req)
}

// the release's SHA256SUMS: file name to digest
func shareSums(ctx context.Context, c *http.Client, version string) (map[string][]byte, error) {
	return shareSumsOf(ctx, c, version, "SHA256SUMS")
}

// one of the release's sums files: SHA256SUMS, SHA256SUMS-windows or
// SHA256SUMS-linux
func shareSumsOf(ctx context.Context, c *http.Client, version, file string) (map[string][]byte, error) {
	ctx, cancel := context.WithTimeout(ctx, 2*time.Minute)
	defer cancel()
	resp, err := shareGet(ctx, c, shareRelBase+"v"+version+"/"+file, nil)
	if err != nil {
		return nil, err
	}
	defer resp.Body.Close()
	if resp.StatusCode != http.StatusOK {
		return nil, fmt.Errorf("status %d", resp.StatusCode)
	}
	b, err := io.ReadAll(io.LimitReader(resp.Body, shareSumsMax+1))
	if err != nil {
		return nil, err
	}
	if len(b) > shareSumsMax {
		return nil, errShareHash
	}
	return parseSums(string(b))
}

// "<64 hex>  <name>" lines, as sha256sum writes them. a name twice, or a
// line that is neither, makes the whole file refused
func parseSums(s string) (map[string][]byte, error) {
	out := map[string][]byte{}
	sc := bufio.NewScanner(strings.NewReader(s))
	for sc.Scan() {
		line := strings.TrimRight(sc.Text(), "\r")
		if strings.TrimSpace(line) == "" {
			continue
		}
		h, name, ok := strings.Cut(line, " ")
		name = strings.TrimPrefix(strings.TrimPrefix(name, " "), "*")
		d, err := hex.DecodeString(h)
		if !ok || err != nil || len(d) != 32 || name == "" || strings.ContainsAny(name, "/\\") {
			return nil, errShareHash
		}
		if _, dup := out[name]; dup {
			return nil, errShareHash
		}
		out[name] = d
	}
	if len(out) == 0 {
		return nil, errShareHash
	}
	return out, nil
}

// the file's size, from a one-byte range answer
func shareSize(ctx context.Context, c *http.Client, url string) (int64, error) {
	ctx, cancel := context.WithTimeout(ctx, 2*time.Minute)
	defer cancel()
	resp, err := shareGet(ctx, c, url, map[string]string{"Range": "bytes=0-0"})
	if err != nil {
		return 0, err
	}
	resp.Body.Close()
	if resp.StatusCode != http.StatusPartialContent {
		return 0, fmt.Errorf("status %d", resp.StatusCode)
	}
	cr := resp.Header.Get("Content-Range")
	_, total, ok := strings.Cut(cr, "/")
	n, err := strconv.ParseInt(total, 10, 64)
	if !ok || err != nil || n <= 0 || n > shareFileMax {
		return 0, fmt.Errorf("content-range %q", cr)
	}
	return n, nil
}

func shareFetchOne(ctx context.Context, c *http.Client, version, id, dir string, sums map[string][]byte) (string, error) {
	asset := shareAssets[id]
	want, ok := sums[asset]
	if !ok {
		return "", errShareHash
	}
	url := shareRelBase + "v" + version + "/" + asset
	size, err := shareSize(ctx, c, url)
	if err != nil {
		return "", err
	}
	shareSet(id, func(s *shareFetchState) { s.Total = size })
	final := filepath.Join(dir, shareKeptName(version, id))
	part := final + ".part"
	got := final + ".got"
	f := translateFetcher(nil, nil)
	f.Lanes = 2
	f.Lane = func() (translate.Getter, func()) {
		cl, err := shareFetchClient()
		if err != nil {
			return func(context.Context, string, int64, int64) (io.ReadCloser, int64, error) {
				return nil, 0, fmt.Errorf("%w: %v", translate.ErrNoTor, err)
			}, nil
		}
		return translate.HTTPGetter(cl), cl.CloseIdleConnections
	}
	f.Log = nil
	f.Ready = shareCanFetch
	err = f.FetchPlain(ctx, url, size, part, got, func(done, total int64) {
		shareSet(id, func(s *shareFetchState) { s.Done, s.Total = done, total })
	})
	if err != nil {
		return "", err
	}
	drop := func() {
		os.Remove(part)
		os.Remove(got)
	}
	sum, _, err := fileSum(part)
	if err != nil {
		drop()
		return "", err
	}
	if subtle.ConstantTimeCompare(sum, want) != 1 {
		drop()
		return "", errShareHash
	}
	if _, err := apkcheck.Check(part, sharePinned, "app.kryfo", version); err != nil {
		drop()
		return "", fmt.Errorf("%w: %v", errShareSig, err)
	}
	os.Remove(got)
	if err := os.Rename(part, final); err != nil {
		drop()
		return "", err
	}
	return final, nil
}

// every file's state as json, by id
//
//export HaloShareFetchStatus
func HaloShareFetchStatus() *C.char {
	shareFetchMu.Lock()
	out := map[string]any{"running": shareFetchOn}
	files := map[string]shareFetchState{}
	for id, s := range shareFetchStates {
		files[id] = *s
	}
	out["files"] = files
	shareFetchMu.Unlock()
	return C.CString(jsonStr(out))
}

// stops the fetch; the part files stay for the next start
//
//export HaloShareFetchCancel
func HaloShareFetchCancel() {
	shareFetchMu.Lock()
	defer shareFetchMu.Unlock()
	if shareFetchStop != nil {
		shareFetchStop()
	}
}

// checks a kept android file again before it is offered:
// {"path","version"} -> {"ok":true,"cert":...} or {"ok":false,"why":...}
//
//export HaloShareCheckApk
func HaloShareCheckApk(cReq *C.char) *C.char {
	return C.CString(shareCheckApk(goStr(cReq)))
}

func shareCheckApk(req string) string {
	var r struct {
		Path    string `json:"path"`
		Version string `json:"version"`
	}
	if err := json.Unmarshal([]byte(req), &r); err != nil || r.Path == "" || !shareVersionRe.MatchString(r.Version) {
		return jsonStr(map[string]any{"ok": false, "why": "request"})
	}
	info, err := apkcheck.Check(r.Path, sharePinned, "app.kryfo", r.Version)
	if err != nil {
		why := "sig"
		if errors.Is(err, os.ErrNotExist) {
			why = "gone"
		}
		return jsonStr(map[string]any{"ok": false, "why": why})
	}
	return jsonStr(map[string]any{"ok": true, "cert": info.Cert})
}

// the sha-256 of a file in hex, read in full, or "" when it can't be read.
// the computer's own installer gets its 4 words from this
//
//export HaloShareFileSum
func HaloShareFileSum(cPath *C.char) *C.char {
	s, _, err := fileSum(goStr(cPath))
	if err != nil {
		return C.CString("")
	}
	return C.CString(hex.EncodeToString(s))
}

// the address a share on "this wi-fi or network" opens on:
// {"ip","public"}, or {} when this computer has no route out
//
//export HaloShareRoute
func HaloShareRoute() *C.char {
	ip, public, err := shareRouteIP()
	if err != nil {
		return C.CString("{}")
	}
	return C.CString(jsonStr(map[string]any{"ip": ip.String(), "public": public}))
}

// the computer installer names a release has, with the version inside
var shareOwnRe = regexp.MustCompile(`^kryfo-([0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3})(-beta)?-(windows-x64-setup\.exe|linux-x64\.tar\.gz)$`)

// the release's digest of this computer's own installer, over tor:
// {"version","name"} -> {"ok":true,"sum":hex} or {"ok":false,"why":...}
// ("tor", "net", "hash" when the release lists no such file, "request").
// the app compares it with the copy it would hand out
//
//export HaloShareOwnSum
func HaloShareOwnSum(cReq *C.char) *C.char {
	return C.CString(shareOwnSum(context.Background(), goStr(cReq)))
}

func shareOwnSum(ctx context.Context, req string) string {
	var r struct {
		Version string `json:"version"`
		Name    string `json:"name"`
	}
	fail := func(why string) string { return jsonStr(map[string]any{"ok": false, "why": why}) }
	if err := json.Unmarshal([]byte(req), &r); err != nil || !shareVersionRe.MatchString(r.Version) {
		return fail("request")
	}
	m := shareOwnRe.FindStringSubmatch(r.Name)
	if m == nil || m[1] != r.Version {
		return fail("request")
	}
	file := "SHA256SUMS-linux"
	if strings.HasPrefix(m[3], "windows") {
		file = "SHA256SUMS-windows"
	}
	if !shareCanFetch() {
		return fail("tor")
	}
	c, err := shareFetchClient()
	if err != nil {
		return fail("tor")
	}
	ctx, cancel := context.WithTimeout(ctx, 90*time.Second)
	defer cancel()
	sums, err := shareSumsOf(ctx, c, r.Version, file)
	if err != nil {
		return fail(shareWhy(err))
	}
	d, ok := sums[r.Name]
	if !ok {
		return fail("hash")
	}
	return jsonStr(map[string]any{"ok": true, "sum": hex.EncodeToString(d)})
}
