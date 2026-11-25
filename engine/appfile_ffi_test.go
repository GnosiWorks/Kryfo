// SPDX-License-Identifier: GPL-3.0-or-later
//go:build !play

package main

import (
	"bytes"
	"crypto/ed25519"
	"crypto/sha256"
	"encoding/base64"
	"encoding/hex"
	"encoding/json"
	"os"
	"path/filepath"
	"testing"

	"github.com/halo/engine/sumsig"
)

// apkcheck's fixtures: tiny.apk under a throwaway rsa key, tiny-ec-v2.apk
// the same file under another key
const (
	appTiny     = "apkcheck/testdata/tiny.apk"
	appTinyEC   = "apkcheck/testdata/tiny-ec-v2.apk"
	appTinyCert = "966218f23a451122112f1d1d8c4cc20bd778c0174483f03a4957535acb38575d"
	appRelease  = "10928a61642c5cc471a99869e2ea4e2d4d70026e797dfba48c0f306b5b3473db"
)

func appCheck(t *testing.T, path, pin string) map[string]any {
	t.Helper()
	req, _ := json.Marshal(map[string]string{"path": path, "pin": pin})
	var out map[string]any
	if err := json.Unmarshal([]byte(appFileCheck(string(req))), &out); err != nil {
		t.Fatal(err)
	}
	return out
}

func TestAppFileSignedPasses(t *testing.T) {
	out := appCheck(t, appTiny, appTinyCert)
	if out["ok"] != true || out["version"] != "0.6.4" || out["cert"] != appTinyCert {
		t.Fatalf("%v", out)
	}
	if _, ok := out["abis"].([]any); !ok {
		t.Fatalf("abis: %v", out["abis"])
	}
}

// the sender's claim counts for nothing: what decides is the key the file
// is signed with
func TestAppFileWronglySignedRefused(t *testing.T) {
	// signed, but by another key than the pinned one
	if out := appCheck(t, appTinyEC, appTinyCert); out["ok"] != false || out["why"] != "sig" {
		t.Fatalf("other key: %v", out)
	}
	// a genuine file checked against the release pin it does not carry
	if out := appCheck(t, appTiny, appRelease); out["ok"] != false || out["why"] != "sig" {
		t.Fatalf("release pin: %v", out)
	}
	// one byte changed after signing
	b, err := os.ReadFile(appTiny)
	if err != nil {
		t.Fatal(err)
	}
	b[100] ^= 0xff
	p := filepath.Join(t.TempDir(), "x.apk")
	os.WriteFile(p, b, 0o600)
	if out := appCheck(t, p, appTinyCert); out["ok"] != false || out["why"] != "sig" {
		t.Fatalf("changed byte: %v", out)
	}
	// no apk at all
	os.WriteFile(p, []byte("not a zip"), 0o600)
	if out := appCheck(t, p, appTinyCert); out["ok"] != false {
		t.Fatalf("not an apk: %v", out)
	}
	if out := appCheck(t, filepath.Join(t.TempDir(), "none"), appTinyCert); out["why"] != "gone" {
		t.Fatalf("missing: %v", out)
	}
	for _, req := range []string{"", "{}", `{"path":"x"}`, `{"path":"x","pin":"abc"}`} {
		var out map[string]any
		json.Unmarshal([]byte(appFileCheck(req)), &out)
		if out["ok"] != false || out["why"] != "request" {
			t.Fatalf("%q: %v", req, out)
		}
	}
}

func TestSumsCheckFfi(t *testing.T) {
	priv := ed25519.NewKeyFromSeed(bytes.Repeat([]byte{3}, 32))
	pub := priv.Public().(ed25519.PublicKey)
	dir := t.TempDir()
	file := filepath.Join(dir, "app-arm64-v8a-release.apk")
	os.WriteFile(file, []byte("kryfo"), 0o600)
	h := sha256.Sum256([]byte("kryfo"))
	sums := []byte(hex.EncodeToString(h[:]) + "  app-arm64-v8a-release.apk\n")
	sumsPath := filepath.Join(dir, "SHA256SUMS")
	sigPath := sumsPath + ".sig"
	os.WriteFile(sumsPath, sums, 0o600)
	sig := ed25519.Sign(priv, sumsig.Message("SHA256SUMS", "0.6.4", sums))
	os.WriteFile(sigPath, []byte(base64.StdEncoding.EncodeToString(sig)+"\n"), 0o600)
	req := func(version string) string {
		b, _ := json.Marshal(map[string]string{
			"name": "SHA256SUMS", "version": version, "sums": sumsPath, "sig": sigPath,
			"file": "app-arm64-v8a-release.apk", "path": file,
		})
		return string(b)
	}
	if r := sumsCheck(req("0.6.4"), pub); r != "ok" {
		t.Fatal(r)
	}
	if r := sumsCheck(req("0.6.3"), pub); r != "error: sig" {
		t.Fatalf("other version: %s", r)
	}
	// no key pinned: nothing passes
	if r := sumsCheck(req("0.6.4"), nil); r != "error: nokey" {
		t.Fatalf("no key: %s", r)
	}
	// the downloaded file changed
	os.WriteFile(file, []byte("kryfO"), 0o600)
	if r := sumsCheck(req("0.6.4"), pub); r != "error: hash" {
		t.Fatalf("changed file: %s", r)
	}
	os.WriteFile(file, []byte("kryfo"), 0o600)
	// the sums changed after signing
	os.WriteFile(sumsPath, append(bytes.Clone(sums), '\n'), 0o600)
	if r := sumsCheck(req("0.6.4"), pub); r != "error: sig" {
		t.Fatalf("changed sums: %s", r)
	}
	if r := sumsCheck("{}", pub); r != "error: request" {
		t.Fatalf("empty: %s", r)
	}
}
