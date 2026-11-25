// SPDX-License-Identifier: GPL-3.0-or-later
//go:build !play && !android && !ios

package main

import (
	"bytes"
	"context"
	"crypto/ed25519"
	"crypto/rand"
	"encoding/base64"
	"encoding/json"
	"errors"
	"net"
	"net/http"
	"net/http/httptest"
	"os"
	"path/filepath"
	"strconv"
	"strings"
	"testing"
	"time"

	"github.com/halo/engine/sumsig"
)

const pcExe = "kryfo-0.6.5-windows-x64-setup.exe"

// a release of 0.6.5 with its windows sums signed by a key of the test's
// own, pinned for the test
func pcRelease(t *testing.T, signVersion string, mutate func(files map[string][]byte)) (map[string][]byte, ed25519.PrivateKey) {
	t.Helper()
	pub, priv, _ := ed25519.GenerateKey(rand.Reader)
	exe := bytes.Repeat([]byte("kryfo setup "), 9000)
	files := map[string][]byte{pcExe: exe}
	sums := sumsOf(files)
	files["SHA256SUMS-windows"] = sums
	files["SHA256SUMS-windows.sig"] = []byte(base64.StdEncoding.EncodeToString(
		ed25519.Sign(priv, sumsig.Message("SHA256SUMS-windows", signVersion, sums))) + "\n")
	if mutate != nil {
		mutate(files)
	}
	newRel(t, files)
	oldPub, oldOS, oldDirect := pcUpdatePub, pcUpdateOS, pcUpdateDirectDial
	t.Cleanup(func() {
		pcUpdatePub, pcUpdateOS, pcUpdateDirectDial = oldPub, oldOS, oldDirect
		transportMode.Store(modePrivate)
	})
	pcUpdatePub = func() ed25519.PublicKey { return pub }
	pcUpdateOS = "windows"
	transportMode.Store(modePrivate)
	return files, priv
}

func pcStart(t *testing.T, dir, version, running, osName string) string {
	t.Helper()
	req, _ := json.Marshal(map[string]any{"version": version, "running": running, "os": osName, "dir": dir})
	return pcUpdateStart(string(req))
}

func pcWait(t *testing.T) pcUpdateState {
	t.Helper()
	deadline := time.Now().Add(30 * time.Second)
	for time.Now().Before(deadline) {
		st := pcUpdateNow()
		if st.State != "running" {
			return st
		}
		time.Sleep(20 * time.Millisecond)
	}
	t.Fatal("still running")
	return pcUpdateState{}
}

// nothing of a refused download stays behind: no installer, no part file
func pcNothingKept(t *testing.T, dir string) {
	t.Helper()
	filepath.Walk(dir, func(p string, info os.FileInfo, err error) error {
		if err == nil && !info.IsDir() && strings.Contains(filepath.Base(p), "kryfo-") {
			t.Errorf("kept %s", p)
		}
		return nil
	})
}

func TestPcUpdateKeepsACheckedInstaller(t *testing.T) {
	files, _ := pcRelease(t, "0.6.5", nil)
	dir := t.TempDir()
	if r := pcStart(t, dir, "0.6.5", "0.6.4", "windows"); r != "ok" {
		t.Fatal(r)
	}
	st := pcWait(t)
	if st.State != "done" || st.Asset != pcExe {
		t.Fatalf("state %+v", st)
	}
	got, err := os.ReadFile(st.Path)
	if err != nil || !bytes.Equal(got, files[pcExe]) {
		t.Fatalf("installer not kept whole: %v", err)
	}
	// the signed sums stay beside it, for the check right before it runs
	r := sumsCheck(jsonStr(map[string]string{
		"name": "SHA256SUMS-windows", "version": "0.6.5",
		"sums": st.Sums, "sig": st.Sig, "file": st.Asset, "path": st.Path,
	}), pcUpdatePub())
	if r != "ok" {
		t.Fatalf("check before running: %s", r)
	}
}

func TestPcUpdateRefusesABadSignature(t *testing.T) {
	other, _, _ := ed25519.GenerateKey(rand.Reader)
	_, _ = pcRelease(t, "0.6.5", nil)
	pcUpdatePub = func() ed25519.PublicKey { return other }
	dir := t.TempDir()
	if r := pcStart(t, dir, "0.6.5", "0.6.4", "windows"); r != "ok" {
		t.Fatal(r)
	}
	st := pcWait(t)
	if st.State != "failed" || st.Why != "sig" {
		t.Fatalf("state %+v", st)
	}
	pcNothingKept(t, dir)
}

func TestPcUpdateRefusesAWrongSum(t *testing.T) {
	_, _ = pcRelease(t, "0.6.5", func(f map[string][]byte) {
		// the installer swapped after the sums were signed
		f[pcExe] = append([]byte("evil"), f[pcExe][4:]...)
	})
	dir := t.TempDir()
	if r := pcStart(t, dir, "0.6.5", "0.6.4", "windows"); r != "ok" {
		t.Fatal(r)
	}
	st := pcWait(t)
	if st.State != "failed" || st.Why != "hash" {
		t.Fatalf("state %+v", st)
	}
	pcNothingKept(t, dir)
}

// an older version is never offered, and an older release's signed sums
// served under a newer tag do not pass for it
func TestPcUpdateRefusesADowngrade(t *testing.T) {
	_, _ = pcRelease(t, "0.6.3", nil)
	dir := t.TempDir()
	for _, run := range []string{"0.6.5", "0.6.6", "1.0.0"} {
		if r := pcStart(t, dir, "0.6.5", run, "windows"); r != "error: old" {
			t.Fatalf("running %s: %s", run, r)
		}
	}
	if r := pcStart(t, dir, "0.6.5", "0.6.4", "windows"); r != "ok" {
		t.Fatal(r)
	}
	st := pcWait(t)
	if st.State != "failed" || st.Why != "sig" {
		t.Fatalf("old sums passed for a new version: %+v", st)
	}
	pcNothingKept(t, dir)
}

func TestPcUpdateRefusesATruncatedDownload(t *testing.T) {
	_, _ = pcRelease(t, "0.6.5", func(f map[string][]byte) {
		f[pcExe] = f[pcExe][:len(f[pcExe])/2]
	})
	dir := t.TempDir()
	if r := pcStart(t, dir, "0.6.5", "0.6.4", "windows"); r != "ok" {
		t.Fatal(r)
	}
	st := pcWait(t)
	if st.State != "failed" || st.Why != "hash" {
		t.Fatalf("state %+v", st)
	}
	pcNothingKept(t, dir)
}

func TestPcUpdateOfflineFailsClean(t *testing.T) {
	_, _ = pcRelease(t, "0.6.5", nil)
	shareFetchDial = func(string) (dialFn, error) {
		return func(context.Context, string, string) (net.Conn, error) {
			return nil, errors.New("offline")
		}, nil
	}
	dir := t.TempDir()
	if r := pcStart(t, dir, "0.6.5", "0.6.4", "windows"); r != "ok" {
		t.Fatal(r)
	}
	st := pcWait(t)
	if st.State != "failed" || st.Why == "hash" || st.Why == "sig" || st.Why == "" {
		t.Fatalf("state %+v", st)
	}
	pcNothingKept(t, dir)
}

// no key pinned yet: no download starts, the app keeps the download page
func TestPcUpdateNeedsAPinnedKey(t *testing.T) {
	_, _ = pcRelease(t, "0.6.5", nil)
	pcUpdatePub = func() ed25519.PublicKey { return nil }
	if r := pcStart(t, t.TempDir(), "0.6.5", "0.6.4", "windows"); r != "error: nokey" {
		t.Fatal(r)
	}
	if sumsig.Pinned() == nil && sumsig.PinnedB64 != "" {
		t.Fatal("a pinned key that does not read")
	}
}

// a computer fetches only its own system's file, never on a phone
func TestPcUpdateOnlyForThisComputer(t *testing.T) {
	_, _ = pcRelease(t, "0.6.5", nil)
	dir := t.TempDir()
	if r := pcStart(t, dir, "0.6.5", "0.6.4", "linux"); r != "error: here" {
		t.Fatalf("windows fetched linux: %s", r)
	}
	pcUpdateOS = "android"
	if r := pcStart(t, dir, "0.6.5", "0.6.4", "linux"); r != "error: here" {
		t.Fatalf("android: %s", r)
	}
	for _, bad := range []string{"0.6", "x.y.z", "0.6.5-rc"} {
		pcUpdateOS = "windows"
		if r := pcStart(t, dir, bad, "0.6.4", "windows"); r != "error: bad request" {
			t.Fatalf("%s: %s", bad, r)
		}
	}
}

// balanced goes straight to github, never over tor
func TestPcUpdateBalancedGoesDirect(t *testing.T) {
	_, _ = pcRelease(t, "0.6.5", nil)
	shareFetchDial = func(string) (dialFn, error) {
		t.Error("tor asked for in balanced")
		return nil, errors.New("no tor")
	}
	pcUpdateDirectDial = (&net.Dialer{Timeout: 5 * time.Second}).DialContext
	transportMode.Store(modeBalanced)
	dir := t.TempDir()
	if r := pcStart(t, dir, "0.6.5", "0.6.4", "windows"); r != "ok" {
		t.Fatal(r)
	}
	if st := pcWait(t); st.State != "done" || st.Route != "direct" {
		t.Fatalf("state %+v", st)
	}
}

// the version file: tor in private, direct in balanced, kryfo.app only
func TestPcUpdateGetRoutes(t *testing.T) {
	srv := newVersionSite(t)
	oldBase, oldDirect, oldTLS := updateBase, pcUpdateDirectDial, shareFetchTLS
	t.Cleanup(func() {
		updateBase, pcUpdateDirectDial, shareFetchTLS = oldBase, oldDirect, oldTLS
		transportMode.Store(modePrivate)
		updateResetClient()
	})
	updateBase = srv.URL + "/"
	shareFetchTLS = srv.Client().Transport.(*http.Transport).TLSClientConfig
	pcUpdateDirectDial = (&net.Dialer{Timeout: 5 * time.Second}).DialContext
	transportMode.Store(modeBalanced)
	if got := pcUpdateGet(srv.URL + "/version.json"); got != `{"app":"kryfo","version":"0.6.5"}` {
		t.Fatalf("direct: %q", got)
	}
	if got := pcUpdateGet("https://example.com/version.json"); !strings.HasPrefix(got, "error: req") {
		t.Fatalf("another host: %q", got)
	}
}

func newVersionSite(t *testing.T) *httptest.Server {
	t.Helper()
	srv := httptest.NewTLSServer(http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
		if r.Header.Get("User-Agent") != "" {
			t.Errorf("user agent %q", r.Header.Get("User-Agent"))
		}
		w.Write([]byte(`{"app":"kryfo","version":"0.6.5"}`))
	}))
	t.Cleanup(srv.Close)
	return srv
}

// a part file that went bad on the disk is fetched again from zero once,
// not refused for good
func TestPcUpdateRefetchesABadPartOnce(t *testing.T) {
	files, _ := pcRelease(t, "0.6.5", nil)
	dir := t.TempDir()
	size := len(files[pcExe])
	os.WriteFile(filepath.Join(dir, pcExe+".part"), bytes.Repeat([]byte{'x'}, size), 0o600)
	os.WriteFile(filepath.Join(dir, pcExe+".got"), []byte(strconv.Itoa(size)+"\n"), 0o600)
	if r := pcStart(t, dir, "0.6.5", "0.6.4", "windows"); r != "ok" {
		t.Fatal(r)
	}
	st := pcWait(t)
	if st.State != "done" {
		t.Fatalf("state %+v", st)
	}
	if got, _ := os.ReadFile(st.Path); !bytes.Equal(got, files[pcExe]) {
		t.Fatal("not the release's installer")
	}
}

// signed sums with no file for this system: nothing to fetch, not a refusal
func TestPcUpdateNothingListedIsNoRefusal(t *testing.T) {
	files, priv := pcRelease(t, "0.6.5", nil)
	sums := sumsOf(map[string][]byte{"kryfo-0.6.5-windows-arm64-setup.exe": []byte("other")})
	files["SHA256SUMS-windows"] = sums
	files["SHA256SUMS-windows.sig"] = []byte(base64.StdEncoding.EncodeToString(
		ed25519.Sign(priv, sumsig.Message("SHA256SUMS-windows", "0.6.5", sums))) + "\n")
	dir := t.TempDir()
	if r := pcStart(t, dir, "0.6.5", "0.6.4", "windows"); r != "ok" {
		t.Fatal(r)
	}
	st := pcWait(t)
	if st.State != "failed" || st.Why != "none" {
		t.Fatalf("state %+v", st)
	}
	pcNothingKept(t, dir)
}

// the version file goes straight only from a computer
func TestPcUpdateGetOnlyDirectOnAComputer(t *testing.T) {
	srv := newVersionSite(t)
	oldBase, oldDirect, oldTLS, oldOS := updateBase, pcUpdateDirectDial, shareFetchTLS, pcUpdateOS
	t.Cleanup(func() {
		updateBase, pcUpdateDirectDial, shareFetchTLS, pcUpdateOS = oldBase, oldDirect, oldTLS, oldOS
		transportMode.Store(modePrivate)
		updateResetClient()
	})
	updateBase = srv.URL + "/"
	shareFetchTLS = srv.Client().Transport.(*http.Transport).TLSClientConfig
	pcUpdateDirectDial = func(context.Context, string, string) (net.Conn, error) {
		t.Error("went straight")
		return nil, errors.New("no")
	}
	transportMode.Store(modeBalanced)
	for _, sys := range []string{"android", "darwin"} {
		pcUpdateOS = sys
		if got := pcUpdateGet(srv.URL + "/version.json"); !strings.HasPrefix(got, "error") {
			t.Fatalf("%s: %q", sys, got)
		}
	}
}
