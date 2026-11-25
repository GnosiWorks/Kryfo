// SPDX-License-Identifier: GPL-3.0-or-later

// Package sumsig checks a release's sum files: SHA256SUMS, -windows and
// -linux, each signed by the release's sums key (ed25519, kept offline).
// a signature covers the file's name and the release's version as well as
// its lines, so an old release's sums never pass for a newer one, and one
// sum file never passes for another. the app pins the public half (pin.go)
package sumsig

import (
	"bytes"
	"crypto/ed25519"
	"crypto/sha256"
	"crypto/subtle"
	"encoding/base64"
	"encoding/hex"
	"errors"
	"io"
	"os"
	"regexp"
	"strings"
)

var (
	ErrNoKey     = errors.New("no sums key pinned")
	ErrBadSig    = errors.New("signature does not verify")
	ErrBadSums   = errors.New("sums file unreadable")
	ErrName      = errors.New("not a sums file name")
	ErrVersion   = errors.New("not a version")
	ErrNotListed = errors.New("file not in the sums")
	ErrMismatch  = errors.New("file does not match its sum")
)

const (
	// the three files hold a handful of lines
	MaxSums = 64 << 10
	// a signature file: base64 of 64 bytes and a newline
	MaxSig = 256
	// what the signed bytes start with, so the key signs nothing else
	// that could be read as a sums file
	domain = "kryfo-sums-v1\n"
)

var (
	nameRe    = regexp.MustCompile(`^SHA256SUMS(-windows|-linux)?$`)
	versionRe = regexp.MustCompile(`^[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}$`)
	fileRe    = regexp.MustCompile(`^[A-Za-z0-9][A-Za-z0-9._-]{0,127}$`)
)

// Message is what the key signs for the sums file name of version.
// release.sh writes the same bytes before it signs
func Message(name, version string, sums []byte) []byte {
	var b bytes.Buffer
	b.WriteString(domain)
	b.WriteString(name)
	b.WriteByte('\n')
	b.WriteString(version)
	b.WriteByte('\n')
	b.Write(sums)
	return b.Bytes()
}

// Pinned is the release's sums key, or nil while none is pinned
func Pinned() ed25519.PublicKey {
	return keyOf(PinnedB64)
}

func keyOf(b64 string) ed25519.PublicKey {
	k, err := base64.StdEncoding.DecodeString(strings.TrimSpace(b64))
	if err != nil || len(k) != ed25519.PublicKeySize {
		return nil
	}
	// all zeros is a placeholder, never a key
	if subtle.ConstantTimeCompare(k, make([]byte, len(k))) == 1 {
		return nil
	}
	return ed25519.PublicKey(k)
}

// Verify checks sig (base64 of a raw ed25519 signature, as the .sig file
// holds it) over the sums file name of version. a missing key fails
func Verify(pub ed25519.PublicKey, name, version string, sums, sig []byte) error {
	if len(pub) != ed25519.PublicKeySize {
		return ErrNoKey
	}
	if !nameRe.MatchString(name) {
		return ErrName
	}
	if !versionRe.MatchString(version) {
		return ErrVersion
	}
	if len(sums) == 0 || len(sums) > MaxSums || len(sig) > MaxSig {
		return ErrBadSums
	}
	raw, err := base64.StdEncoding.DecodeString(strings.TrimSpace(string(sig)))
	if err != nil || len(raw) != ed25519.SignatureSize {
		return ErrBadSig
	}
	if !ed25519.Verify(pub, Message(name, version, sums), raw) {
		return ErrBadSig
	}
	return nil
}

// Parse reads "<64 hex>  <name>" lines as sha256sum writes them. a line
// that is neither, a name twice or a name with a path refuses the file
func Parse(sums []byte) (map[string][32]byte, error) {
	if len(sums) == 0 || len(sums) > MaxSums {
		return nil, ErrBadSums
	}
	out := map[string][32]byte{}
	for _, l := range bytes.Split(sums, []byte("\n")) {
		line := string(l)
		if line == "" {
			continue
		}
		h, name, ok := strings.Cut(line, "  ")
		if !ok {
			// sha256sum's binary mark
			h, name, ok = strings.Cut(line, " *")
		}
		if !ok || len(h) != 64 || !fileRe.MatchString(name) {
			return nil, ErrBadSums
		}
		d, err := hex.DecodeString(h)
		if err != nil {
			return nil, ErrBadSums
		}
		if _, dup := out[name]; dup {
			return nil, ErrBadSums
		}
		var s [32]byte
		copy(s[:], d)
		out[name] = s
	}
	if len(out) == 0 {
		return nil, ErrBadSums
	}
	return out, nil
}

// Open verifies the signature, then parses: nothing of an unsigned file
// is read as a sum
func Open(pub ed25519.PublicKey, name, version string, sums, sig []byte) (map[string][32]byte, error) {
	if err := Verify(pub, name, version, sums, sig); err != nil {
		return nil, err
	}
	return Parse(sums)
}

// Match checks that the file at path is the one listed as file
func Match(list map[string][32]byte, file, path string) error {
	want, ok := list[file]
	if !ok {
		return ErrNotListed
	}
	f, err := os.Open(path)
	if err != nil {
		return err
	}
	defer f.Close()
	h := sha256.New()
	if _, err := io.Copy(h, f); err != nil {
		return err
	}
	if subtle.ConstantTimeCompare(h.Sum(nil), want[:]) != 1 {
		return ErrMismatch
	}
	return nil
}

// Check is the whole check of one downloaded file: the sums file and its
// signature as fetched, then the file against its line, under the pinned
// key
func Check(name, version string, sums, sig []byte, file, path string) error {
	list, err := Open(Pinned(), name, version, sums, sig)
	if err != nil {
		return err
	}
	return Match(list, file, path)
}
