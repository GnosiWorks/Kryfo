// SPDX-License-Identifier: GPL-3.0-or-later
//go:build !play

package apkcheck

import (
	"bytes"
	"encoding/binary"
	"encoding/hex"
	"errors"
	"os"
	"path/filepath"
	"testing"
)

// the release key's cert, as the app pins it
const releaseCert = "10928a61642c5cc471a99869e2ea4e2d4d70026e797dfba48c0f306b5b3473db"

// testdata/tiny.apk: aapt2 + apksigner v2+v3 with a throwaway rsa key;
// tiny-ec-v2.apk: the same file, v2 only, an ec p-256 key
const (
	tinyCert = "966218f23a451122112f1d1d8c4cc20bd778c0174483f03a4957535acb38575d"
	ecCert   = "b9c118c1b82e4829b25fe1bfa1055c0e61f11f2a827a9700e8f2466f8bbb206e"
)

func pin(t *testing.T, h string) []byte {
	b, err := hex.DecodeString(h)
	if err != nil {
		t.Fatal(err)
	}
	return b
}

func TestTinyVerifies(t *testing.T) {
	info, err := Check("testdata/tiny.apk", pin(t, tinyCert), "app.kryfo", "0.6.4")
	if err != nil {
		t.Fatal(err)
	}
	if info.Cert != tinyCert || info.VersionCode != 64 || len(info.Schemes) != 2 {
		t.Fatalf("info %+v", info)
	}
	info, err = Check("testdata/tiny-ec-v2.apk", pin(t, ecCert), "app.kryfo", "0.6.4")
	if err != nil {
		t.Fatal(err)
	}
	if len(info.Schemes) != 1 || info.Schemes[0] != "v2" {
		t.Fatalf("schemes %v", info.Schemes)
	}
}

func TestOtherKeyRefused(t *testing.T) {
	_, err := Check("testdata/tiny.apk", pin(t, releaseCert), "", "")
	if !errors.Is(err, ErrOtherKey) {
		t.Fatalf("got %v", err)
	}
	_, err = Check("testdata/tiny.apk", nil, "", "")
	if !errors.Is(err, ErrOtherKey) {
		t.Fatalf("no pin: %v", err)
	}
}

func TestPackageAndVersion(t *testing.T) {
	if _, err := Check("testdata/tiny.apk", pin(t, tinyCert), "app.other", ""); !errors.Is(err, ErrPackage) {
		t.Fatalf("package: %v", err)
	}
	if _, err := Check("testdata/tiny.apk", pin(t, tinyCert), "app.kryfo", "0.6.3"); !errors.Is(err, ErrVersion) {
		t.Fatalf("version: %v", err)
	}
}

func changed(t *testing.T, src string, fn func(b []byte) []byte) string {
	b, err := os.ReadFile(src)
	if err != nil {
		t.Fatal(err)
	}
	p := filepath.Join(t.TempDir(), "x.apk")
	if err := os.WriteFile(p, fn(append([]byte(nil), b...)), 0o600); err != nil {
		t.Fatal(err)
	}
	return p
}

// a byte of the contents changed, the signing block left as it was
func TestFlippedContentRefused(t *testing.T) {
	p := changed(t, "testdata/tiny.apk", func(b []byte) []byte {
		i := bytes.Index(b, []byte("kryfo test filler"))
		if i < 0 {
			i = 200
		}
		b[i] ^= 1
		return b
	})
	if _, err := Check(p, pin(t, tinyCert), "", ""); !errors.Is(err, ErrDigest) {
		t.Fatalf("got %v", err)
	}
}

// every single byte of the v2 and v3 blocks matters: each flip is refused
func TestEveryBlockByteCounts(t *testing.T) {
	b, err := os.ReadFile("testdata/tiny.apk")
	if err != nil {
		t.Fatal(err)
	}
	r := bytes.NewReader(b)
	z, err := findZip(r, int64(len(b)))
	if err != nil {
		t.Fatal(err)
	}
	blocks, _, err := sigBlocks(r, z)
	if err != nil {
		t.Fatal(err)
	}
	p := pin(t, tinyCert)
	for _, id := range []uint32{idV2, idV3} {
		v := blocks[id]
		at := bytes.Index(b, v)
		if at < 0 || len(v) == 0 {
			t.Fatalf("block %x not found", id)
		}
		for i := at; i < at+len(v); i++ {
			c := append([]byte(nil), b...)
			c[i] ^= 0x01
			if _, err := Verify(bytes.NewReader(c), int64(len(c)), p); err == nil {
				t.Fatalf("block %x: a flip at %d passed", id, i-at)
			}
		}
	}
}

func TestCommentAndTruncation(t *testing.T) {
	// cut short
	p := changed(t, "testdata/tiny.apk", func(b []byte) []byte { return b[:len(b)-30] })
	if _, err := Check(p, pin(t, tinyCert), "", ""); err == nil {
		t.Fatal("a truncated file passed")
	}
	// bytes appended after the end record
	p = changed(t, "testdata/tiny.apk", func(b []byte) []byte { return append(b, 0, 0, 0, 0) })
	if _, err := Check(p, pin(t, tinyCert), "", ""); err == nil {
		t.Fatal("trailing bytes passed")
	}
	// no signing block at all
	if _, err := Check("testdata/missing.apk", pin(t, tinyCert), "", ""); err == nil {
		t.Fatal("a missing file passed")
	}
	p = changed(t, "testdata/tiny.apk", func(b []byte) []byte {
		i := bytes.Index(b, []byte("APK Sig Block 42"))
		b[i] = 'X'
		return b
	})
	if _, err := Check(p, pin(t, tinyCert), "", ""); !errors.Is(err, ErrNoSig) {
		t.Fatalf("no block: %v", err)
	}
}

// the end record's directory offset moved: the digest covers it as the
// signing block's start, so any other value is refused
func TestDirectoryOffsetMoved(t *testing.T) {
	p := changed(t, "testdata/tiny.apk", func(b []byte) []byte {
		i := bytes.LastIndex(b, []byte{0x50, 0x4b, 0x05, 0x06})
		off := binary.LittleEndian.Uint32(b[i+16:])
		binary.LittleEndian.PutUint32(b[i+16:], off+1)
		return b
	})
	if _, err := Check(p, pin(t, tinyCert), "", ""); err == nil {
		t.Fatal("a moved directory passed")
	}
}

// our real release files, from the corpus folder (skipped without it)
func corpusApk(t *testing.T, name string) string {
	dir := os.Getenv("KRYFO_CORPUS")
	if dir == "" {
		t.Skip("KRYFO_CORPUS not set")
	}
	p := filepath.Join(dir, "verified-061-cd82a7e9", name)
	if _, err := os.Stat(p); err != nil {
		t.Skip("no release apk in the corpus")
	}
	return p
}

func TestReleaseApk(t *testing.T) {
	p := corpusApk(t, "app-arm64-v8a-release.apk")
	info, err := Check(p, pin(t, releaseCert), "app.kryfo", "0.6.1")
	if err != nil {
		t.Fatal(err)
	}
	if info.Cert != releaseCert || len(info.Schemes) != 2 {
		t.Fatalf("info %+v", info)
	}
	if _, err := Check(p, pin(t, releaseCert), "app.kryfo", "0.6.4"); !errors.Is(err, ErrVersion) {
		t.Fatalf("an older release passed as 0.6.4: %v", err)
	}
	if _, err := Check(p, pin(t, tinyCert), "", ""); !errors.Is(err, ErrOtherKey) {
		t.Fatalf("other pin: %v", err)
	}
}

func TestReleaseApkOneByteOff(t *testing.T) {
	p := corpusApk(t, "app-arm64-v8a-release.apk")
	q := changed(t, p, func(b []byte) []byte {
		b[len(b)/3] ^= 0x01
		return b
	})
	if _, err := Check(q, pin(t, releaseCert), "app.kryfo", "0.6.1"); !errors.Is(err, ErrDigest) {
		t.Fatalf("got %v", err)
	}
}

func FuzzVerify(f *testing.F) {
	for _, n := range []string{"testdata/tiny.apk", "testdata/tiny-ec-v2.apk"} {
		b, err := os.ReadFile(n)
		if err != nil {
			f.Fatal(err)
		}
		f.Add(b)
	}
	tp, _ := hex.DecodeString(tinyCert)
	f.Fuzz(func(t *testing.T, b []byte) {
		Verify(bytes.NewReader(b), int64(len(b)), tp)
		readManifest(bytes.NewReader(b), int64(len(b)))
		parseManifest(b)
	})
}
