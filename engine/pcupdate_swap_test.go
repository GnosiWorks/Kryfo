// SPDX-License-Identifier: GPL-3.0-or-later
//go:build !play

package main

import (
	"archive/tar"
	"bytes"
	"compress/gzip"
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
	// nothing left beside the folder
	left, _ := os.ReadDir(filepath.Dir(dest))
	if len(left) != 1 {
		t.Errorf("left beside it: %v", left)
	}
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
