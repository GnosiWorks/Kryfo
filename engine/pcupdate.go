// SPDX-License-Identifier: GPL-3.0-or-later
//go:build !play && !android && !ios

package main

// the computer's update: once the signed version file names a newer
// kryfo, the installer (windows) or the tarball (linux) of that release is
// fetched in the background, over tor in private and straight in balanced,
// with no user agent and on a circuit of its own. it is kept only once its
// sha-256 matches the release's SHA256SUMS-windows or -linux and that file's
// signature checks out under the pinned sums key for exactly this version.
// nothing runs from here: the app asks first

import "C"

import (
	"context"
	"crypto/ed25519"
	"crypto/rand"
	"encoding/hex"
	"encoding/json"
	"errors"
	"fmt"
	"io"
	"net"
	"net/http"
	"os"
	"path/filepath"
	"runtime"
	"strings"
	"sync"
	"time"

	"github.com/halo/engine/sumsig"
	"github.com/halo/engine/translate"
)

// tests stand their own in
var (
	pcUpdatePub               = sumsig.Pinned
	pcUpdateOS                = runtime.GOOS
	pcUpdateDirectDial dialFn = (&net.Dialer{Timeout: 15 * time.Second, KeepAlive: 30 * time.Second}).DialContext
)

type pcUpdateState struct {
	// idle, running, done, failed, cancelled
	State   string `json:"state"`
	Version string `json:"version,omitempty"`
	Asset   string `json:"asset,omitempty"`
	Done    int64  `json:"done"`
	Total   int64  `json:"total"`
	// tor, net, space, hash (no match with the signed sums), sig (sums not
	// signed by the pinned key for this version), none (the signed sums list
	// no file for this system: nothing to fetch, no refusal)
	Why   string `json:"why,omitempty"`
	Path  string `json:"path,omitempty"`
	Sums  string `json:"sums,omitempty"`
	Sig   string `json:"sig,omitempty"`
	Route string `json:"route,omitempty"`
}

var (
	pcUpdateMu   sync.Mutex
	pcUpdateSt   = pcUpdateState{State: "idle"}
	pcUpdateStop context.CancelFunc
)

func pcUpdateNow() pcUpdateState {
	pcUpdateMu.Lock()
	defer pcUpdateMu.Unlock()
	return pcUpdateSt
}

func pcUpdateSet(f func(s *pcUpdateState)) {
	pcUpdateMu.Lock()
	defer pcUpdateMu.Unlock()
	f(&pcUpdateSt)
}

// the sums file a system's release files are listed in
func pcSumsName(osName string) string { return "SHA256SUMS-" + osName }

// the release file a system takes, as its sums file lists it. linux's
// tarball may carry -beta
func pcAssetIn(list map[string][32]byte, osName, version string) (string, bool) {
	var names []string
	switch osName {
	case "windows":
		names = []string{"kryfo-" + version + "-windows-x64-setup.exe"}
	case "linux":
		names = []string{"kryfo-" + version + "-linux-x64.tar.gz", "kryfo-" + version + "-beta-linux-x64.tar.gz"}
	}
	for _, n := range names {
		if _, ok := list[n]; ok {
			return n, true
		}
	}
	return "", false
}

// starts fetching {"version","running","os","dir"} in the background:
// "ok", or "error: " with bad request, here (another system, or a phone),
// old (not newer than the running one), nokey (no sums key pinned yet),
// dir or running
//
//export HaloPcUpdateFetch
func HaloPcUpdateFetch(cReq *C.char) *C.char {
	return C.CString(pcUpdateStart(goStr(cReq)))
}

func pcUpdateStart(req string) string {
	var r struct {
		Version string `json:"version"`
		Running string `json:"running"`
		OS      string `json:"os"`
		Dir     string `json:"dir"`
	}
	if err := json.Unmarshal([]byte(req), &r); err != nil {
		return "error: bad request"
	}
	if !shareVersionRe.MatchString(r.Version) || !shareVersionRe.MatchString(r.Running) || r.Dir == "" {
		return "error: bad request"
	}
	if (r.OS != "windows" && r.OS != "linux") || r.OS != pcUpdateOS {
		return "error: here"
	}
	if !versionAfter(r.Version, r.Running) {
		return "error: old"
	}
	pub := pcUpdatePub()
	if len(pub) != ed25519.PublicKeySize {
		return "error: nokey"
	}
	dir := filepath.Join(r.Dir, r.Version)
	if err := os.MkdirAll(dir, 0o700); err != nil {
		return "error: dir"
	}
	pcUpdateMu.Lock()
	defer pcUpdateMu.Unlock()
	if pcUpdateSt.State == "running" {
		return "error: running"
	}
	// an earlier version's files have nothing left to do
	if old, err := os.ReadDir(r.Dir); err == nil {
		for _, e := range old {
			if e.Name() != r.Version && shareVersionRe.MatchString(e.Name()) {
				os.RemoveAll(filepath.Join(r.Dir, e.Name()))
			}
		}
	}
	pcUpdateSt = pcUpdateState{State: "running", Version: r.Version}
	ctx, cancel := context.WithCancel(context.Background())
	pcUpdateStop = cancel
	go func() {
		defer cancel()
		p, err := pcUpdateRun(ctx, pub, r.Version, r.OS, dir)
		pcUpdateSet(func(s *pcUpdateState) {
			switch {
			case ctx.Err() != nil:
				s.State, s.Why = "cancelled", ""
			case err != nil:
				s.State, s.Why = "failed", pcUpdateWhy(err)
			default:
				s.State, s.Path, s.Done = "done", p, s.Total
			}
		})
	}()
	return "ok"
}

// x.y.z after x.y.z, both already checked for shape
func versionAfter(a, b string) bool {
	pa, pb := strings.Split(a, "."), strings.Split(b, ".")
	for i := 0; i < 3; i++ {
		var x, y int
		fmt.Sscan(pa[i], &x)
		fmt.Sscan(pb[i], &y)
		if x != y {
			return x > y
		}
	}
	return false
}

var (
	errPcSig  = errors.New("sig")
	errPcNone = errors.New("none")
)

func pcUpdateWhy(err error) string {
	if errors.Is(err, errPcSig) {
		return "sig"
	}
	if errors.Is(err, errPcNone) {
		return "none"
	}
	return shareWhy(err)
}

// the route a fetch takes: tor in private, straight on the live route
// otherwise, bound to it so a switch to private cuts it at once
type pcRoute struct {
	direct bool
	routeC <-chan struct{}
}

func pcRouteNow() pcRoute {
	routeC := routeEnded()
	if currentMode() == modePrivate {
		return pcRoute{}
	}
	return pcRoute{direct: true, routeC: routeC}
}

func (r pcRoute) name() string {
	if r.direct {
		return "direct"
	}
	return "tor"
}

func (r pcRoute) client() (*http.Client, error) {
	if !r.direct {
		b := make([]byte, 16)
		rand.Read(b)
		dial, err := shareFetchDial("update:" + hex.EncodeToString(b))
		if err != nil {
			return nil, err
		}
		return pcClient(dial), nil
	}
	return pcClient(func(ctx context.Context, network, addr string) (net.Conn, error) {
		return routeDial(ctx, network, addr, pcUpdateDirectDial)
	}), nil
}

// github answers with a redirect to its file host: only those hosts are
// followed, https only
func pcClient(dial dialFn) *http.Client {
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
	}
}

func pcUpdateRun(ctx context.Context, pub ed25519.PublicKey, version, osName, dir string) (string, error) {
	route := pcRouteNow()
	if route.direct {
		var stop context.CancelFunc
		ctx, stop = onRoute(ctx, route.routeC)
		defer stop()
	}
	pcUpdateSet(func(s *pcUpdateState) { s.Route = route.name() })
	c, err := route.client()
	if err != nil {
		return "", fmt.Errorf("%w: %v", translate.ErrNoTor, err)
	}
	defer c.CloseIdleConnections()
	name := pcSumsName(osName)
	sums, err := pcGetSmall(ctx, c, version, name, sumsig.MaxSums)
	if err != nil {
		return "", err
	}
	sig, err := pcGetSmall(ctx, c, version, name+".sig", sumsig.MaxSig)
	if err != nil {
		return "", err
	}
	list, err := sumsig.Open(pub, name, version, sums, sig)
	if err != nil {
		return "", fmt.Errorf("%w: %v", errPcSig, err)
	}
	asset, ok := pcAssetIn(list, osName, version)
	if !ok {
		return "", errPcNone
	}
	pcUpdateSet(func(s *pcUpdateState) { s.Asset = asset })
	sumsPath := filepath.Join(dir, name)
	if err := os.WriteFile(sumsPath, sums, 0o600); err != nil {
		return "", err
	}
	if err := os.WriteFile(sumsPath+".sig", sig, 0o600); err != nil {
		return "", err
	}
	pcUpdateSet(func(s *pcUpdateState) { s.Sums, s.Sig = sumsPath, sumsPath+".sig" })
	final := filepath.Join(dir, asset)
	// one fetched and checked before needs nothing
	if sumsig.Match(list, asset, final) == nil {
		if st, err := os.Stat(final); err == nil {
			pcUpdateSet(func(s *pcUpdateState) { s.Total = st.Size() })
		}
		return final, nil
	}
	os.Remove(final)
	url := shareRelBase + "v" + version + "/" + asset
	size, err := shareSize(ctx, c, url)
	if err != nil {
		return "", err
	}
	pcUpdateSet(func(s *pcUpdateState) { s.Total = size })
	part, got := final+".part", final+".got"
	drop := func() {
		os.Remove(part)
		os.Remove(got)
	}
	f := translateFetcher(nil, nil)
	f.Lanes = 2
	f.Log = nil
	f.Lane = func() (translate.Getter, func()) {
		cl, err := route.client()
		if err != nil {
			return func(context.Context, string, int64, int64) (io.ReadCloser, int64, error) {
				return nil, 0, fmt.Errorf("%w: %v", translate.ErrNoTor, err)
			}, nil
		}
		return translate.HTTPGetter(cl), cl.CloseIdleConnections
	}
	if route.direct {
		f.Ready = func() bool { return !routeGone(route.routeC) }
	} else {
		f.Ready = shareFetchReady
	}
	// a part that went bad (the disk, a cut mid-chunk) is fetched once
	// more from zero; only a second mismatch is a refusal
	for try := 0; ; try++ {
		err = f.FetchPlain(ctx, url, size, part, got, func(done, total int64) {
			pcUpdateSet(func(s *pcUpdateState) { s.Done, s.Total = done, total })
		})
		if err != nil {
			// a cut download keeps its part for the next try
			return "", err
		}
		err = sumsig.Match(list, asset, part)
		if err == nil {
			break
		}
		drop()
		if !errors.Is(err, sumsig.ErrMismatch) {
			return "", err
		}
		if try > 0 {
			return "", errShareHash
		}
	}
	os.Remove(got)
	if err := os.Rename(part, final); err != nil {
		drop()
		return "", err
	}
	return final, nil
}

// a small file of the release: its sums or their signature
func pcGetSmall(ctx context.Context, c *http.Client, version, file string, most int) ([]byte, error) {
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
	b, err := io.ReadAll(io.LimitReader(resp.Body, int64(most)+1))
	if err != nil {
		return nil, err
	}
	if len(b) > most {
		return nil, errPcSig
	}
	return b, nil
}

// the fetch's state as json
//
//export HaloPcUpdateStatus
func HaloPcUpdateStatus() *C.char {
	return C.CString(jsonStr(pcUpdateNow()))
}

// stops the fetch; its part file stays for the next start
//
//export HaloPcUpdateCancel
func HaloPcUpdateCancel() {
	pcUpdateMu.Lock()
	defer pcUpdateMu.Unlock()
	if pcUpdateStop != nil {
		pcUpdateStop()
	}
}

// GET the version file on a computer: over tor in private, as the phone
// does, and straight to kryfo.app in balanced, where tor may not run. the
// same answers as HaloUpdateGet
//
//export HaloPcUpdateGet
func HaloPcUpdateGet(cUrl *C.char) *C.char {
	return C.CString(pcUpdateGet(goStr(cUrl)))
}

func pcUpdateGet(url string) string {
	// only a computer goes straight; anything else the phone's way
	if pcUpdateOS != "windows" && pcUpdateOS != "linux" {
		return updateGet(url)
	}
	route := pcRouteNow()
	if !route.direct {
		return updateGet(url)
	}
	if !strings.HasPrefix(url, updateBase) {
		return "error: req: not " + updateBase
	}
	ctx, cancel := onRoute(context.Background(), route.routeC)
	defer cancel()
	ctx, stop := context.WithTimeout(ctx, 30*time.Second)
	defer stop()
	c, _ := route.client()
	c.CheckRedirect = noRedirect
	defer c.CloseIdleConnections()
	req, err := http.NewRequestWithContext(ctx, http.MethodGet, url, nil)
	if err != nil {
		return fmt.Sprintf("error: req: %v", err)
	}
	req.Header.Set("User-Agent", "")
	resp, err := c.Do(req)
	if err != nil {
		return fmt.Sprintf("error: get: %v", err)
	}
	defer resp.Body.Close()
	if resp.StatusCode != http.StatusOK {
		return fmt.Sprintf("error: status %d", resp.StatusCode)
	}
	body, err := io.ReadAll(io.LimitReader(resp.Body, updateGetMax+1))
	if err != nil {
		return fmt.Sprintf("error: read: %v", err)
	}
	if len(body) > updateGetMax {
		return "error: read: too big"
	}
	return string(body)
}
