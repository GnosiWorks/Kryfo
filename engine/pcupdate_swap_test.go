// SPDX-License-Identifier: GPL-3.0-or-later
//go:build !play && !android

package main

import (
	"archive/tar"
	"bytes"
	"compress/gzip"
	"errors"
	"os"
	"path/filepath"
	"strings"
	"testing"
)

// a tarball as make-tarball.sh writes it: one folder with the bundle
func pcTarball(t *testing.T, top string, extra map[string]string) []byte {
	t.Helper()
	var buf bytes.Buffer
	gz := gzip.NewWriter(&buf)
	tw := tar.NewWriter(gz)
	dir := func(n string) {
		tw.WriteHeader(&tar.Header{Name: n + "/", Typeflag: tar.TypeDir, Mode: 0o755})
	}
	file := func(n, body string, mode int64) {
		tw.WriteHeader(&tar.Header{Name: n, Typeflag: tar.TypeReg, Mode: mode, Size: int64(len(body))})
		tw.Write([]byte(body))
	}
	dir(top)
	file(top+"/kryfo", "new kryfo", 0o755)
	dir(top + "/lib")
	file(top+"/lib/libapp.so", "new lib", 0o644)
	dir(top + "/data")
	file(top+"/data/icudtl.dat", "new data", 0o644)
	file(top+"/install.sh", "#!/bin/sh", 0o755)
	for n, b := range extra {
		file(n, b, 0o644)
	}
	tw.Close()
	gz.Close()
	return buf.Bytes()
}

func pcInstalled(t *testing.T) string {
	t.Helper()
	dest := filepath.Join(t.TempDir(), "kryfo")
	for n, b := range map[string]string{"kryfo": "old kryfo", "lib/libapp.so": "old lib", "data/icudtl.dat": "old data", "share/kryfo-0.6.4-linux-x64.tar.gz": "old tar"} {
		os.MkdirAll(filepath.Dir(filepath.Join(dest, n)), 0o755)
		os.WriteFile(filepath.Join(dest, n), []byte(b), 0o755)
	}
	return dest
}

func pcSwapReq(tarball, dest string) string {
	return jsonStr(map[string]string{"tarball": tarball, "dest": dest, "version": "0.6.5"})
}

func TestPcUpdateSwapsTheLinuxFolder(t *testing.T) {
	dest := pcInstalled(t)
	tb := filepath.Join(t.TempDir(), "kryfo-0.6.5-linux-x64.tar.gz")
	os.WriteFile(tb, pcTarball(t, "kryfo-0.6.5-linux-x64", nil), 0o600)
	if r := pcUpdateSwap(pcSwapReq(tb, dest)); r != "ok" {
		t.Fatal(r)
	}
	for n, want := range map[string]string{"kryfo": "new kryfo", "lib/libapp.so": "new lib", "data/icudtl.dat": "new data"} {
		if b, _ := os.ReadFile(filepath.Join(dest, n)); string(b) != want {
			t.Errorf("%s: %q", n, b)
		}
	}
	if st, err := os.Stat(filepath.Join(dest, "kryfo")); err != nil || st.Mode()&0o100 == 0 {
		t.Errorf("kryfo not runnable: %v", err)
	}
	// share offline hands on the new tarball, never the old one
	if _, err := os.Stat(filepath.Join(dest, "share", "kryfo-0.6.5-linux-x64.tar.gz")); err != nil {
		t.Errorf("tarball not kept: %v", err)
	}
	if _, err := os.Stat(filepath.Join(dest, "share", "kryfo-0.6.4-linux-x64.tar.gz")); err == nil {
		t.Error("old tarball kept")
	}
	// the old folder waits beside it until the new one has started
	pcOnlyPrevious(t, dest, "new 0.6.5")
}

// beside dest only the old folder, marked with [mark]
func pcOnlyPrevious(t *testing.T, dest, mark string) {
	t.Helper()
	left, _ := os.ReadDir(filepath.Dir(dest))
	if len(left) != 2 {
		t.Errorf("left beside it: %v", left)
	}
	prev := pcPrevious(dest)
	if b, _ := os.ReadFile(filepath.Join(prev, "kryfo")); string(b) != "old kryfo" {
		t.Errorf("old folder: %q", b)
	}
	if b, _ := os.ReadFile(filepath.Join(prev, pcMark)); strings.TrimSpace(string(b)) != mark {
		t.Errorf("mark: %q", b)
	}
}

// what an earlier update left is replaced, never added to
func TestPcUpdateSwapReplacesAnEarlierPrevious(t *testing.T) {
	dest := pcInstalled(t)
	os.MkdirAll(filepath.Join(pcPrevious(dest), "lib"), 0o755)
	os.WriteFile(filepath.Join(pcPrevious(dest), "kryfo"), []byte("older kryfo"), 0o755)
	tb := filepath.Join(t.TempDir(), "kryfo-0.6.5-linux-x64.tar.gz")
	os.WriteFile(tb, pcTarball(t, "kryfo-0.6.5-linux-x64", nil), 0o600)
	if r := pcUpdateSwap(pcSwapReq(tb, dest)); r != "ok" {
		t.Fatal(r)
	}
	pcOnlyPrevious(t, dest, "new 0.6.5")
}

// a new version that does not start: the old folder comes back whole and
// the new one goes
func TestPcUpdateBackRestoresTheOldFolder(t *testing.T) {
	for _, exchange := range []bool{true, false} {
		if !exchange {
			pcNoExchange(t)
		}
		dest := pcInstalled(t)
		tb := filepath.Join(t.TempDir(), "kryfo-0.6.5-linux-x64.tar.gz")
		os.WriteFile(tb, pcTarball(t, "kryfo-0.6.5-linux-x64", nil), 0o600)
		if r := pcUpdateSwap(pcSwapReq(tb, dest)); r != "ok" {
			t.Fatal(r)
		}
		pcOnlyPrevious(t, dest, "new 0.6.5")
		if r := pcUpdateBack(jsonStr(map[string]string{"dest": dest})); r != "ok" {
			t.Fatalf("exchange %v: %s", exchange, r)
		}
		for n, want := range map[string]string{"kryfo": "old kryfo", "lib/libapp.so": "old lib", "share/kryfo-0.6.4-linux-x64.tar.gz": "old tar"} {
			if b, _ := os.ReadFile(filepath.Join(dest, n)); string(b) != want {
				t.Errorf("exchange %v: %s: %q", exchange, n, b)
			}
		}
		if _, err := os.Stat(filepath.Join(dest, pcMark)); err == nil {
			t.Errorf("exchange %v: the mark came along", exchange)
		}
		left, _ := os.ReadDir(filepath.Dir(dest))
		if len(left) != 1 {
			t.Errorf("exchange %v: left beside it: %v", exchange, left)
		}
	}
}

func TestPcUpdateBackNeedsAPrevious(t *testing.T) {
	dest := pcInstalled(t)
	if r := pcUpdateBack(jsonStr(map[string]string{"dest": dest})); r != "error: noprevious" {
		t.Fatal(r)
	}
	if b, _ := os.ReadFile(filepath.Join(dest, "kryfo")); string(b) != "old kryfo" {
		t.Fatal("touched")
	}
	if r := pcUpdateBack(`{"dest":"relative"}`); r != "error: bad request" {
		t.Fatal(r)
	}
}

// no exchange on this filesystem: two renames, and the old folder kept
func TestPcUpdateSwapWithoutExchange(t *testing.T) {
	pcNoExchange(t)
	dest := pcInstalled(t)
	tb := filepath.Join(t.TempDir(), "kryfo-0.6.5-linux-x64.tar.gz")
	os.WriteFile(tb, pcTarball(t, "kryfo-0.6.5-linux-x64", nil), 0o600)
	if r := pcUpdateSwap(pcSwapReq(tb, dest)); r != "ok" {
		t.Fatal(r)
	}
	if b, _ := os.ReadFile(filepath.Join(dest, "kryfo")); string(b) != "new kryfo" {
		t.Fatalf("kryfo: %q", b)
	}
	pcOnlyPrevious(t, dest, "new 0.6.5")
}

// both renames failing never costs the only copy
func TestPcUpdateSwapKeepsTheOldWhenRenamesFail(t *testing.T) {
	pcNoExchange(t)
	old := pcRename
	t.Cleanup(func() { pcRename = old })
	n := 0
	pcRename = func(a, b string) error {
		n++
		if n == 1 {
			return os.Rename(a, b)
		}
		return errors.New("disk said no")
	}
	dest := pcInstalled(t)
	tb := filepath.Join(t.TempDir(), "kryfo-0.6.5-linux-x64.tar.gz")
	os.WriteFile(tb, pcTarball(t, "kryfo-0.6.5-linux-x64", nil), 0o600)
	if r := pcUpdateSwap(pcSwapReq(tb, dest)); r != "error: swap" {
		t.Fatal(r)
	}
	if b, _ := os.ReadFile(filepath.Join(pcPrevious(dest), "kryfo")); string(b) != "old kryfo" {
		t.Fatalf("the old copy is gone: %q", b)
	}
}

func pcNoExchange(t *testing.T) {
	old := pcExchange
	t.Cleanup(func() { pcExchange = old })
	pcExchange = func(a, b string) error { return errors.New("no exchange") }
}

func TestPcUpdateSwapRefusesABadTarball(t *testing.T) {
	cases := map[string][]byte{
		"escape":   pcTarball(t, "kryfo-0.6.5-linux-x64", map[string]string{"kryfo-0.6.5-linux-x64/../../evil": "x"}),
		"absolute": pcTarball(t, "kryfo-0.6.5-linux-x64", map[string]string{"/tmp/evil": "x"}),
		"two tops": pcTarball(t, "kryfo-0.6.5-linux-x64", map[string]string{"other/x": "x"}),
		"version":  pcTarball(t, "kryfo-0.6.3-linux-x64", nil),
		"garbage":  []byte("not a tarball"),
	}
	for name, b := range cases {
		dest := pcInstalled(t)
		tb := filepath.Join(t.TempDir(), "kryfo-0.6.5-linux-x64.tar.gz")
		os.WriteFile(tb, b, 0o600)
		if r := pcUpdateSwap(pcSwapReq(tb, dest)); r == "ok" {
			t.Errorf("%s: swapped", name)
		}
		if b, _ := os.ReadFile(filepath.Join(dest, "kryfo")); string(b) != "old kryfo" {
			t.Errorf("%s: the old app changed", name)
		}
		left, _ := os.ReadDir(filepath.Dir(dest))
		if len(left) != 1 {
			t.Errorf("%s: left beside it: %v", name, left)
		}
	}
}

func TestPcUpdateSwapSaysNotWritable(t *testing.T) {
	if os.Geteuid() == 0 {
		t.Skip("root writes anywhere")
	}
	dest := pcInstalled(t)
	tb := filepath.Join(t.TempDir(), "kryfo-0.6.5-linux-x64.tar.gz")
	os.WriteFile(tb, pcTarball(t, "kryfo-0.6.5-linux-x64", nil), 0o600)
	parent := filepath.Dir(dest)
	os.Chmod(parent, 0o555)
	t.Cleanup(func() { os.Chmod(parent, 0o755) })
	if r := pcUpdateSwap(pcSwapReq(tb, dest)); r != "error: notwritable" {
		t.Fatal(r)
	}
	// a folder that is not a kryfo is never touched
	if r := pcUpdateSwap(pcSwapReq(tb, t.TempDir())); r != "error: notkryfo" {
		t.Fatal(r)
	}
}

// never on a phone or windows, whatever it is asked
func TestPcUpdateSwapOnlyOnLinux(t *testing.T) {
	old := pcUpdateOS
	t.Cleanup(func() { pcUpdateOS = old })
	dest := pcInstalled(t)
	tb := filepath.Join(t.TempDir(), "kryfo-0.6.5-linux-x64.tar.gz")
	os.WriteFile(tb, pcTarball(t, "kryfo-0.6.5-linux-x64", nil), 0o600)
	for _, sys := range []string{"android", "windows"} {
		pcUpdateOS = sys
		if r := pcUpdateSwap(pcSwapReq(tb, dest)); r != "error: here" {
			t.Fatalf("%s: %s", sys, r)
		}
	}
}

// a real release tarball, when one is named: KRYFO_LINUX_TARBALL
func TestPcUpdateSwapsARealTarball(t *testing.T) {
	tb := os.Getenv("KRYFO_LINUX_TARBALL")
	if tb == "" {
		t.Skip("no KRYFO_LINUX_TARBALL")
	}
	name := filepath.Base(tb)
	v := strings.TrimSuffix(strings.TrimSuffix(strings.TrimPrefix(name, "kryfo-"), "-linux-x64.tar.gz"), "-beta")
	dest := pcInstalled(t)
	if r := pcUpdateSwap(jsonStr(map[string]string{"tarball": tb, "dest": dest, "version": v})); r != "ok" {
		t.Fatal(r)
	}
	if st, err := os.Stat(filepath.Join(dest, "kryfo")); err != nil || st.Mode()&0o100 == 0 || st.Size() < 1000 {
		t.Fatalf("kryfo: %v", err)
	}
	if _, err := os.Stat(filepath.Join(dest, "share", name)); err != nil {
		t.Fatal(err)
	}
	if _, err := os.Stat(filepath.Join(dest, "install.sh")); err == nil {
		t.Error("install.sh in the app folder")
	}
}
