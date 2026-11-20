// SPDX-License-Identifier: GPL-3.0-or-later
package main

import (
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
	"path/filepath"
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
	oldWait := translateWait
	t.Cleanup(func() {
		shareRelBase, shareRelHosts, shareFetchTLS, shareFetchDial, shareFetchReady, sharePinned = oldBase, oldHosts, oldTLS, oldDial, oldReady, oldPin
		translateWait = oldWait
	})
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
