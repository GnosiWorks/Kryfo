// SPDX-License-Identifier: GPL-3.0-or-later
//go:build !play

package main

import (
	"context"
	"crypto/sha256"
	"encoding/hex"
	"encoding/json"
	"fmt"
	"io"
	"net"
	"net/http"
	"net/http/httptest"
	"net/url"
	"os"
	"os/exec"
	"path/filepath"
	"strings"
	"sync/atomic"
	"testing"
	"time"
)

const tinyApkCert = "966218f23a451122112f1d1d8c4cc20bd778c0174483f03a4957535acb38575d"

// a release host that redirects every file to a second host, as github
// does, and that second host serving files with ranges
type relFixture struct {
	files map[string][]byte
	gh    *httptest.Server
	cdn   *httptest.Server
}

func newRel(t *testing.T, files map[string][]byte) *relFixture {
	t.Helper()
	f := &relFixture{files: files}
	f.cdn = httptest.NewTLSServer(http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
		b, ok := f.files[filepath.Base(r.URL.Path)]
		if !ok {
			http.NotFound(w, r)
			return
		}
		http.ServeContent(w, r, "", time.Time{}, bytesReader(b))
	}))
	f.gh = httptest.NewTLSServer(http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
		http.Redirect(w, r, f.cdn.URL+"/asset/"+filepath.Base(r.URL.Path), http.StatusFound)
	}))
	t.Cleanup(f.gh.Close)
	t.Cleanup(f.cdn.Close)
	oldBase, oldHosts, oldTLS, oldDial, oldReady, oldPin := shareRelBase, shareRelHosts, shareFetchTLS, shareFetchDial, shareFetchReady, sharePinned
	oldWait, oldFast, oldDirect := translateWait, shareFetchFast, shareDirectDial
	t.Cleanup(func() {
		shareRelBase, shareRelHosts, shareFetchTLS, shareFetchDial, shareFetchReady, sharePinned = oldBase, oldHosts, oldTLS, oldDial, oldReady, oldPin
		translateWait, shareFetchFast, shareDirectDial = oldWait, oldFast, oldDirect
	})
	shareFetchFast = func() bool { return false }
	shareRelBase = f.gh.URL + "/GnosiWorks/Kryfo/releases/download/"
	shareRelHosts = map[string]bool{"127.0.0.1": true}
	shareFetchTLS = f.gh.Client().Transport.(*http.Transport).TLSClientConfig
	shareFetchDial = func(string) (dialFn, error) {
		return (&net.Dialer{Timeout: 5 * time.Second}).DialContext, nil
	}
	shareFetchReady = func() bool { return true }
	sharePinned = mustHex(tinyApkCert)
	translateWait = func(int) time.Duration { return 10 * time.Millisecond }
	return f
}

func bytesReader(b []byte) *bytesSeeker { return &bytesSeeker{b: b} }

type bytesSeeker struct {
	b   []byte
	off int64
}

func (r *bytesSeeker) Read(p []byte) (int, error) {
	if r.off >= int64(len(r.b)) {
		return 0, io.EOF
	}
	n := copy(p, r.b[r.off:])
	r.off += int64(n)
	return n, nil
}

func (r *bytesSeeker) Seek(off int64, whence int) (int64, error) {
	switch whence {
	case 0:
		r.off = off
	case 1:
		r.off += off
	case 2:
		r.off = int64(len(r.b)) + off
	}
	return r.off, nil
}

func sumsOf(files map[string][]byte) []byte {
	var out []byte
	for n, b := range files {
		h := sha256.Sum256(b)
		out = append(out, []byte(fmt.Sprintf("%s  %s\n", hex.EncodeToString(h[:]), n))...)
	}
	return out
}

func waitFetch(t *testing.T) map[string]shareFetchState {
	t.Helper()
	deadline := time.Now().Add(30 * time.Second)
	for time.Now().Before(deadline) {
		shareFetchMu.Lock()
		on := shareFetchOn
		shareFetchMu.Unlock()
		if !on {
			break
		}
		time.Sleep(20 * time.Millisecond)
	}
	var st struct {
		Running bool                       `json:"running"`
		Files   map[string]shareFetchState `json:"files"`
	}
	if err := json.Unmarshal([]byte(cgoStatus()), &st); err != nil {
		t.Fatal(err)
	}
	if st.Running {
		t.Fatal("still running")
	}
	return st.Files
}

func cgoStatus() string {
	shareFetchMu.Lock()
	defer shareFetchMu.Unlock()
	files := map[string]shareFetchState{}
	for id, s := range shareFetchStates {
		files[id] = *s
	}
	return jsonStr(map[string]any{"running": shareFetchOn, "files": files})
}

func readTiny(t *testing.T, n string) []byte {
	b, err := os.ReadFile(filepath.Join("apkcheck", "testdata", n))
	if err != nil {
		t.Fatal(err)
	}
	return b
}

func startFetch(t *testing.T, dir string, ids ...string) {
	t.Helper()
	req, _ := json.Marshal(map[string]any{"version": "0.6.4", "ids": ids, "dir": dir})
	if r := shareFetchStart(string(req)); r != "ok" {
		t.Fatal(r)
	}
}

func TestFetchKeepsACheckedFile(t *testing.T) {
	files := map[string][]byte{"app-arm64-v8a-release.apk": readTiny(t, "tiny.apk")}
	files["SHA256SUMS"] = sumsOf(files)
	newRel(t, files)
	dir := t.TempDir()
	startFetch(t, dir, "arm64")
	st := waitFetch(t)
	a := st["arm64"]
	if a.State != "done" || a.Path != filepath.Join(dir, "Kryfo-0.6.4-arm64.apk") {
		t.Fatalf("state %+v", a)
	}
	var chk struct {
		OK   bool   `json:"ok"`
		Cert string `json:"cert"`
	}
	req, _ := json.Marshal(map[string]string{"path": a.Path, "version": "0.6.4"})
	json.Unmarshal([]byte(shareCheckApk(string(req))), &chk)
	if !chk.OK || chk.Cert != tinyApkCert {
		t.Fatalf("check %+v", chk)
	}
	// a second start finds it kept and fetches nothing
	files["app-arm64-v8a-release.apk"] = []byte("gone")
	startFetch(t, dir, "arm64")
	if st := waitFetch(t); st["arm64"].State != "done" {
		t.Fatalf("again: %+v", st["arm64"])
	}
}

// signed, and the sums match, but not by the pinned key: never kept
func TestFetchRefusesAnotherKey(t *testing.T) {
	files := map[string][]byte{"app-arm64-v8a-release.apk": readTiny(t, "tiny-ec-v2.apk")}
	files["SHA256SUMS"] = sumsOf(files)
	newRel(t, files)
	dir := t.TempDir()
	startFetch(t, dir, "arm64")
	st := waitFetch(t)
	if st["arm64"].State != "failed" || st["arm64"].Why != "sig" {
		t.Fatalf("state %+v", st["arm64"])
	}
	left, _ := os.ReadDir(dir)
	if len(left) != 0 {
		t.Fatalf("left behind: %v", left)
	}
}

func TestFetchRefusesAChangedFile(t *testing.T) {
	good := readTiny(t, "tiny.apk")
	files := map[string][]byte{"app-arm64-v8a-release.apk": good}
	files["SHA256SUMS"] = sumsOf(files)
	bad := append([]byte(nil), good...)
	bad[300] ^= 1
	files["app-arm64-v8a-release.apk"] = bad
	newRel(t, files)
	dir := t.TempDir()
	startFetch(t, dir, "arm64")
	st := waitFetch(t)
	if st["arm64"].State != "failed" || st["arm64"].Why != "hash" {
		t.Fatalf("state %+v", st["arm64"])
	}
	// the sums say the same changed bytes: then the signature refuses it
	files["SHA256SUMS"] = sumsOf(map[string][]byte{"app-arm64-v8a-release.apk": bad})
	startFetch(t, dir, "arm64")
	st = waitFetch(t)
	if st["arm64"].State != "failed" || st["arm64"].Why != "sig" {
		t.Fatalf("state %+v", st["arm64"])
	}
	if left, _ := os.ReadDir(dir); len(left) != 0 {
		t.Fatalf("left behind: %v", left)
	}
}

func TestFetchFollowsOnlyKnownHosts(t *testing.T) {
	files := map[string][]byte{"app-arm64-v8a-release.apk": readTiny(t, "tiny.apk")}
	files["SHA256SUMS"] = sumsOf(files)
	newRel(t, files)
	shareRelHosts = map[string]bool{"github.com": true}
	startFetch(t, t.TempDir(), "arm64")
	if st := waitFetch(t); st["arm64"].State != "failed" {
		t.Fatalf("state %+v", st["arm64"])
	}
	c, _ := shareFetchClient()
	for _, u := range []string{"http://release-assets.githubusercontent.com/x", "https://evil.example/x"} {
		req := &http.Request{URL: mustURL(u)}
		if err := c.CheckRedirect(req, nil); err == nil {
			t.Fatalf("%s followed", u)
		}
	}
}

func mustURL(s string) *url.URL {
	u, err := url.Parse(s)
	if err != nil {
		panic(err)
	}
	return u
}

func TestFetchBadRequests(t *testing.T) {
	for _, r := range []string{
		`{}`, `nope`,
		`{"version":"../../x","ids":["arm64"],"dir":"/tmp/x"}`,
		`{"version":"0.6.4","ids":["x86"],"dir":"/tmp/x"}`,
		`{"version":"0.6.4","ids":["arm64"],"dir":""}`,
	} {
		if got := shareFetchStart(r); got == "ok" {
			t.Fatalf("%s started", r)
		}
	}
}

func TestParseSums(t *testing.T) {
	if _, err := parseSums("zz  a\n"); err == nil {
		t.Fatal("bad hex taken")
	}
	h := "aea9bcfc4b085d1effb6d6c1b91a1a923621e82357da5185d95ccd6ca81902da"
	if _, err := parseSums(h + "  a\n" + h + "  a\n"); err == nil {
		t.Fatal("a name twice taken")
	}
	if _, err := parseSums(h + "  ../a\n"); err == nil {
		t.Fatal("a path taken")
	}
	m, err := parseSums(h + "  app-arm64-v8a-release.apk\r\n\n" + h + " *b\n")
	if err != nil || len(m) != 2 {
		t.Fatalf("%v %v", m, err)
	}
}

// the computer's own installer is checked against the release's own sums
// file, never against its own hash alone
func TestOwnSumFromRelease(t *testing.T) {
	win := sha256.Sum256([]byte("setup"))
	lin := sha256.Sum256([]byte("tarball"))
	newRel(t, map[string][]byte{
		"SHA256SUMS-windows": []byte(hex.EncodeToString(win[:]) + "  kryfo-0.6.4-windows-x64-setup.exe\n"),
		"SHA256SUMS-linux":   []byte(hex.EncodeToString(lin[:]) + "  kryfo-0.6.4-beta-linux-x64.tar.gz\n"),
	})
	ask := func(v, name string) map[string]any {
		var m map[string]any
		b, _ := json.Marshal(map[string]string{"version": v, "name": name})
		if err := json.Unmarshal([]byte(shareOwnSum(t.Context(), string(b))), &m); err != nil {
			t.Fatal(err)
		}
		return m
	}
	if m := ask("0.6.4", "kryfo-0.6.4-windows-x64-setup.exe"); m["ok"] != true || m["sum"] != hex.EncodeToString(win[:]) {
		t.Fatalf("windows: %v", m)
	}
	if m := ask("0.6.4", "kryfo-0.6.4-beta-linux-x64.tar.gz"); m["ok"] != true || m["sum"] != hex.EncodeToString(lin[:]) {
		t.Fatalf("linux: %v", m)
	}
	// a name the release does not list
	if m := ask("0.6.4", "kryfo-0.6.4-linux-x64.tar.gz"); m["ok"] != false || m["why"] != "hash" {
		t.Fatalf("unlisted: %v", m)
	}
	// another version's name, or something else entirely
	for _, n := range []string{"kryfo-0.6.3-windows-x64-setup.exe", "../SHA256SUMS", "kryfo-0.6.4-windows-x64.zip"} {
		if m := ask("0.6.4", n); m["ok"] != false || m["why"] != "request" {
			t.Fatalf("%s: %v", n, m)
		}
	}
	shareFetchReady = func() bool { return false }
	if m := ask("0.6.4", "kryfo-0.6.4-windows-x64-setup.exe"); m["why"] != "tor" {
		t.Fatalf("no tor: %v", m)
	}
}

// the play engine is built without the app-file server, the apk checker
// and the downloader: only the stubs answer there
func TestPlayEngineHasNoShareCode(t *testing.T) {
	gobin, err := exec.LookPath("go")
	if err != nil {
		t.Skip("no go tool")
	}
	out, err := exec.Command(gobin, "list", "-tags", "play", "-deps", "-f", "{{.ImportPath}}", ".").CombinedOutput()
	if err != nil {
		t.Fatalf("go list: %v\n%s", err, out)
	}
	for _, p := range []string{"github.com/halo/engine/apkcheck", "github.com/halo/engine/shareserve"} {
		if strings.Contains(string(out), p+"\n") {
			// shareserve stays for the 4 words only: its server must not
			files, err := exec.Command(gobin, "list", "-tags", "play", "-f", "{{.GoFiles}} {{.CgoFiles}}", p).CombinedOutput()
			if err != nil || p == "github.com/halo/engine/apkcheck" || strings.Contains(string(files), "serve.go") {
				t.Errorf("the play engine carries %s: %s", p, files)
			}
		}
	}
	files, err := exec.Command(gobin, "list", "-tags", "play", "-f", "{{.GoFiles}} {{.CgoFiles}}", ".").CombinedOutput()
	if err != nil {
		t.Fatal(err)
	}
	for _, f := range []string{"share_ffi.go", "share_fetch.go", "appfile_ffi.go", "pcupdate.go", "pcupdate_swap.go", "pcupdate_linux.go"} {
		if strings.Contains(string(files), f) {
			t.Errorf("the play engine builds %s", f)
		}
	}
	if !strings.Contains(string(files), "share_play.go") {
		t.Errorf("the play engine has no share stubs: %s", files)
	}
}

// a phone engine (f-droid, github) carries no self-update code: only the
// stubs. cgo on, or go list leaves every cgo file out and proves nothing
func TestAndroidEngineHasNoUpdater(t *testing.T) {
	gobin, err := exec.LookPath("go")
	if err != nil {
		t.Skip("no go tool")
	}
	for _, run := range []struct{ goos, tags string }{{"android", ""}, {"android", "play"}, {"ios", ""}} {
		tags := run.goos + " " + run.tags
		cmd := exec.Command(gobin, "list", "-tags", run.tags, "-f", "{{.GoFiles}} {{.CgoFiles}}", ".")
		cmd.Env = append(os.Environ(), "GOOS="+run.goos, "GOARCH=arm64", "CGO_ENABLED=1")
		out, err := cmd.CombinedOutput()
		if err != nil {
			t.Fatalf("go list %q: %v\n%s", tags, err, out)
		}
		files := " " + strings.Trim(strings.ReplaceAll(string(out), "]", " "), "[\n") + " "
		files = strings.ReplaceAll(files, "[", " ")
		for _, f := range []string{"pcupdate.go", "pcupdate_swap.go", "pcupdate_linux.go", "pcupdate_other.go"} {
			if strings.Contains(files, " "+f+" ") {
				t.Errorf("tags %q: the phone engine builds %s", tags, f)
			}
		}
		for _, f := range []string{"pcupdate_stub.go", "update.go", "auto.go"} {
			if !strings.Contains(files, " "+f+" ") {
				t.Errorf("tags %q: the phone engine lacks %s: %s", tags, f, out)
			}
		}
	}
}

// a computer hands out only android files of its own version: an older
// genuine kryfo, same key and same words, is refused before it is offered
func TestCheckApkPinsTheVersion(t *testing.T) {
	newRel(t, nil)
	ask := func(v string) map[string]any {
		var m map[string]any
		b, _ := json.Marshal(map[string]string{"path": "apkcheck/testdata/tiny.apk", "version": v})
		json.Unmarshal([]byte(shareCheckApk(string(b))), &m)
		return m
	}
	if m := ask("0.6.4"); m["ok"] != true || m["cert"] != tinyApkCert {
		t.Fatalf("own version: %v", m)
	}
	for _, v := range []string{"0.6.5", "0.6.3", "0.7.0"} {
		if m := ask(v); m["ok"] != false {
			t.Fatalf("passed as %s: %v", v, m)
		}
	}
}

// the older phones' file is the 32-bit one, as kryfo.app names it
func TestFetchTheOlderPhonesFile(t *testing.T) {
	files := map[string][]byte{"app-armeabi-v7a-release.apk": readTiny(t, "tiny.apk")}
	files["SHA256SUMS"] = sumsOf(files)
	newRel(t, files)
	dir := t.TempDir()
	startFetch(t, dir, "arm32")
	a := waitFetch(t)["arm32"]
	if a.State != "done" || a.Path != filepath.Join(dir, "Kryfo-0.6.4-arm32.apk") {
		t.Fatalf("state %+v", a)
	}
}

// fast: straight from the release, no tor asked for; private: tor only
func TestFetchFollowsTheMode(t *testing.T) {
	files := map[string][]byte{"app-armeabi-v7a-release.apk": readTiny(t, "tiny.apk")}
	files["SHA256SUMS"] = sumsOf(files)
	newRel(t, files)
	var direct, tor atomic.Int32
	plain := (&net.Dialer{Timeout: 5 * time.Second}).DialContext
	shareDirectDial = func(ctx context.Context, n, a string) (net.Conn, error) {
		direct.Add(1)
		return plain(ctx, n, a)
	}
	shareFetchDial = func(string) (dialFn, error) {
		tor.Add(1)
		return plain, nil
	}
	shareFetchFast = func() bool { return true }
	shareFetchReady = func() bool { return false }
	startFetch(t, t.TempDir(), "arm32")
	if a := waitFetch(t)["arm32"]; a.State != "done" || direct.Load() == 0 || tor.Load() != 0 {
		t.Fatalf("fast: %+v direct %d tor %d", a, direct.Load(), tor.Load())
	}
	direct.Store(0)
	shareFetchFast = func() bool { return false }
	shareFetchReady = func() bool { return true }
	startFetch(t, t.TempDir(), "arm32")
	if a := waitFetch(t)["arm32"]; a.State != "done" || direct.Load() != 0 || tor.Load() == 0 {
		t.Fatalf("private: %+v direct %d tor %d", a, direct.Load(), tor.Load())
	}
}
