// SPDX-License-Identifier: GPL-3.0-or-later

package sumsig

import (
	"bytes"
	"crypto/ed25519"
	"crypto/sha256"
	"encoding/base64"
	"encoding/hex"
	"errors"
	"os"
	"os/exec"
	"path/filepath"
	"testing"
)

// a throwaway key for tests only, from a fixed seed
func testKey() (ed25519.PublicKey, ed25519.PrivateKey) {
	priv := ed25519.NewKeyFromSeed(bytes.Repeat([]byte{7}, 32))
	return priv.Public().(ed25519.PublicKey), priv
}

func sign(priv ed25519.PrivateKey, name, version string, sums []byte) []byte {
	return []byte(base64.StdEncoding.EncodeToString(ed25519.Sign(priv, Message(name, version, sums))) + "\n")
}

func sumLine(b []byte, name string) string {
	h := sha256.Sum256(b)
	return hex.EncodeToString(h[:]) + "  " + name + "\n"
}

func TestSignedSumsPass(t *testing.T) {
	pub, priv := testKey()
	sums := []byte(sumLine([]byte("a"), "app-arm64-v8a-release.apk") + sumLine([]byte("b"), "app-universal-release.apk"))
	sig := sign(priv, "SHA256SUMS", "0.6.4", sums)
	list, err := Open(pub, "SHA256SUMS", "0.6.4", sums, sig)
	if err != nil {
		t.Fatal(err)
	}
	if len(list) != 2 {
		t.Fatalf("lines: %d", len(list))
	}
	dir := t.TempDir()
	p := filepath.Join(dir, "f")
	os.WriteFile(p, []byte("a"), 0o600)
	if err := Match(list, "app-arm64-v8a-release.apk", p); err != nil {
		t.Fatal(err)
	}
}

func TestTamperedRefused(t *testing.T) {
	pub, priv := testKey()
	sums := []byte(sumLine([]byte("a"), "app-arm64-v8a-release.apk"))
	sig := sign(priv, "SHA256SUMS", "0.6.4", sums)

	// one byte of the sums changed
	bad := bytes.Clone(sums)
	bad[0] ^= 1
	if _, err := Open(pub, "SHA256SUMS", "0.6.4", bad, sig); !errors.Is(err, ErrBadSig) {
		t.Fatalf("changed sums: %v", err)
	}
	// one bit of the signature flipped
	raw, _ := base64.StdEncoding.DecodeString(string(bytes.TrimSpace(sig)))
	raw[10] ^= 1
	if _, err := Open(pub, "SHA256SUMS", "0.6.4", sums, []byte(base64.StdEncoding.EncodeToString(raw))); !errors.Is(err, ErrBadSig) {
		t.Fatalf("changed sig: %v", err)
	}
	// another release's sums, or another sums file of this one
	if _, err := Open(pub, "SHA256SUMS", "0.6.5", sums, sig); !errors.Is(err, ErrBadSig) {
		t.Fatalf("other version: %v", err)
	}
	if _, err := Open(pub, "SHA256SUMS-windows", "0.6.4", sums, sig); !errors.Is(err, ErrBadSig) {
		t.Fatalf("other name: %v", err)
	}
	// another key
	other := ed25519.NewKeyFromSeed(bytes.Repeat([]byte{8}, 32)).Public().(ed25519.PublicKey)
	if _, err := Open(other, "SHA256SUMS", "0.6.4", sums, sig); !errors.Is(err, ErrBadSig) {
		t.Fatalf("other key: %v", err)
	}
	// no signature, a short one, garbage
	for _, s := range []string{"", "AAAA", "not base64!", string(bytes.Repeat([]byte("A"), 400))} {
		if _, err := Open(pub, "SHA256SUMS", "0.6.4", sums, []byte(s)); err == nil {
			t.Fatalf("sig %q passed", s)
		}
	}
}

func TestTamperedFileRefused(t *testing.T) {
	pub, priv := testKey()
	sums := []byte(sumLine([]byte("the real file"), "app-universal-release.apk"))
	sig := sign(priv, "SHA256SUMS", "0.6.4", sums)
	list, err := Open(pub, "SHA256SUMS", "0.6.4", sums, sig)
	if err != nil {
		t.Fatal(err)
	}
	p := filepath.Join(t.TempDir(), "f")
	os.WriteFile(p, []byte("the real filf"), 0o600)
	if err := Match(list, "app-universal-release.apk", p); !errors.Is(err, ErrMismatch) {
		t.Fatalf("changed file: %v", err)
	}
	if err := Match(list, "app-arm64-v8a-release.apk", p); !errors.Is(err, ErrNotListed) {
		t.Fatalf("unlisted: %v", err)
	}
}

func TestNoKeyFailsClosed(t *testing.T) {
	_, priv := testKey()
	sums := []byte(sumLine([]byte("a"), "x.apk"))
	sig := sign(priv, "SHA256SUMS", "0.6.4", sums)
	if _, err := Open(nil, "SHA256SUMS", "0.6.4", sums, sig); !errors.Is(err, ErrNoKey) {
		t.Fatalf("nil key: %v", err)
	}
	if keyOf(base64.StdEncoding.EncodeToString(make([]byte, 32))) != nil {
		t.Fatal("zero key taken")
	}
	if keyOf("short") != nil || keyOf("") != nil {
		t.Fatal("bad key taken")
	}
	// the shipped pin: none yet, or a real one, never the test key
	pub, _ := testKey()
	if p := Pinned(); p != nil && bytes.Equal(p, pub) {
		t.Fatal("the test key is pinned")
	}
	if Pinned() == nil {
		p := filepath.Join(t.TempDir(), "f")
		os.WriteFile(p, []byte("a"), 0o600)
		if err := Check("SHA256SUMS", "0.6.4", sums, sig, "x.apk", p); !errors.Is(err, ErrNoKey) {
			t.Fatalf("check with no pin: %v", err)
		}
	}
}

func TestParseStrict(t *testing.T) {
	h := hex.EncodeToString(make([]byte, 32))
	good := []string{
		h + "  a.apk\n",
		h + " *a.apk\n",
		h + "  a.apk\n\n" + h + "  b.apk",
	}
	for _, s := range good {
		if _, err := Parse([]byte(s)); err != nil {
			t.Fatalf("%q: %v", s, err)
		}
	}
	bad := []string{
		"",
		"\n\n",
		h + "  a.apk\n" + h + "  a.apk\n",
		h + "  ../a.apk\n",
		h + "  dir/a.apk\n",
		h[:62] + "  a.apk\n",
		"zz" + h[2:] + "  a.apk\n",
		h + " a.apk\n",
		h + "  a.apk\r\n",
		"just words\n",
	}
	for _, s := range bad {
		if _, err := Parse([]byte(s)); err == nil {
			t.Fatalf("%q parsed", s)
		}
	}
	if _, err := Parse(bytes.Repeat([]byte("a"), MaxSums+1)); err == nil {
		t.Fatal("huge parsed")
	}
}

func TestNamesAndVersions(t *testing.T) {
	pub, priv := testKey()
	sums := []byte(sumLine([]byte("a"), "x.apk"))
	for _, n := range []string{"SHA256SUMS", "SHA256SUMS-windows", "SHA256SUMS-linux"} {
		if _, err := Open(pub, n, "1.2.3", sums, sign(priv, n, "1.2.3", sums)); err != nil {
			t.Fatalf("%s: %v", n, err)
		}
	}
	for _, n := range []string{"SHA256SUMS-mac", "sums", "SHA256SUMS\n"} {
		if err := Verify(pub, n, "1.2.3", sums, sign(priv, n, "1.2.3", sums)); !errors.Is(err, ErrName) {
			t.Fatalf("%q: %v", n, err)
		}
	}
	for _, v := range []string{"", "1.2", "1.2.3-rc1", "1.2.3\n"} {
		if err := Verify(pub, "SHA256SUMS", v, sums, sign(priv, "SHA256SUMS", v, sums)); !errors.Is(err, ErrVersion) {
			t.Fatalf("%q: %v", v, err)
		}
	}
}

// the release script signs with openssl: a signature it makes must verify
// here, byte for byte the same message
func TestOpensslSignatureVerifies(t *testing.T) {
	if _, err := exec.LookPath("openssl"); err != nil {
		t.Skip("no openssl")
	}
	dir := t.TempDir()
	key := filepath.Join(dir, "k.pem")
	if out, err := exec.Command("openssl", "genpkey", "-algorithm", "ed25519", "-out", key).CombinedOutput(); err != nil {
		t.Skipf("openssl has no ed25519: %s", out)
	}
	der, err := exec.Command("openssl", "pkey", "-in", key, "-pubout", "-outform", "DER").Output()
	if err != nil {
		t.Fatal(err)
	}
	pub := ed25519.PublicKey(der[len(der)-32:])
	sums := []byte(sumLine([]byte("a"), "app-arm64-v8a-release.apk"))
	msg := filepath.Join(dir, "msg")
	os.WriteFile(msg, Message("SHA256SUMS", "0.6.4", sums), 0o600)
	sig, err := exec.Command("openssl", "pkeyutl", "-sign", "-inkey", key, "-rawin", "-in", msg).Output()
	if err != nil {
		t.Fatal(err)
	}
	b64 := base64.StdEncoding.EncodeToString(sig) + "\n"
	if _, err := Open(pub, "SHA256SUMS", "0.6.4", sums, []byte(b64)); err != nil {
		t.Fatal(err)
	}
}

func FuzzParse(f *testing.F) {
	f.Add([]byte(hex.EncodeToString(make([]byte, 32)) + "  a.apk\n"))
	f.Fuzz(func(t *testing.T, b []byte) {
		list, err := Parse(b)
		if err == nil && len(list) == 0 {
			t.Fatal("empty list passed")
		}
	})
}
