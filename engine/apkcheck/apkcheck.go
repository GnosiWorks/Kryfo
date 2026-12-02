// SPDX-License-Identifier: GPL-3.0-or-later
//go:build !play

// Package apkcheck checks an android app file before Kryfo hands it on: its
// apk signature scheme v2 and v3 blocks, every byte they cover, and the
// signer's cert against the one the app pins. only then is the manifest
// read, for the package and the version. the file comes from the network,
// so every length is checked against the file and a cap.
package apkcheck

import (
	"bytes"
	"crypto"
	"crypto/ecdsa"
	"crypto/rsa"
	"crypto/sha256"
	"crypto/sha512"
	"crypto/subtle"
	"crypto/x509"
	"encoding/binary"
	"errors"
	"hash"
	"io"
	"os"
)

var (
	ErrNotApk    = errors.New("not an apk")
	ErrNoSig     = errors.New("no v2 or v3 signature")
	ErrUnchecked = errors.New("a signature block this check can't read")
	ErrBadSig    = errors.New("signature does not verify")
	ErrDigest    = errors.New("contents do not match the signature")
	ErrOtherKey  = errors.New("signed with another key")
	ErrManifest  = errors.New("manifest unreadable")
	ErrPackage   = errors.New("another package")
	ErrVersion   = errors.New("another version")
	errTooBig    = errors.New("too big")
	errTruncated = errors.New("truncated")
)

const (
	// no kryfo apk comes near this; anything bigger is refused unread
	maxFile = 600 << 20
	// the signing block holds a few certs and signatures
	maxBlock = 8 << 20
	maxItems = 16

	idV2 = 0x7109871a
	idV3 = 0xf05368c0
	// v3.1: the signer android 13 and later install with. not checked here,
	// so a file that carries one is refused
	idV31 = 0x1b93ad61

	chunk = 1 << 20
)

// Info is what a checked file says about itself
type Info struct {
	Package     string
	VersionName string
	VersionCode int64
	// sha-256 of the signer's cert, hex
	Cert string
	// which blocks verified: "v2", "v3"
	Schemes []string
}

// Check verifies path against the pinned cert digest and returns what its
// manifest says. pkg and version are what it must be; empty skips that
func Check(path string, pinned []byte, pkg, version string) (Info, error) {
	f, err := os.Open(path)
	if err != nil {
		return Info{}, err
	}
	defer f.Close()
	st, err := f.Stat()
	if err != nil {
		return Info{}, err
	}
	if !st.Mode().IsRegular() {
		return Info{}, ErrNotApk
	}
	info, err := Verify(f, st.Size(), pinned)
	if err != nil {
		return info, err
	}
	m, err := readManifest(f, st.Size())
	if err != nil {
		return info, err
	}
	info.Package, info.VersionName, info.VersionCode = m.pkg, m.versionName, m.versionCode
	if pkg != "" && info.Package != pkg {
		return info, ErrPackage
	}
	if version != "" && info.VersionName != version {
		return info, ErrVersion
	}
	return info, nil
}

// Verify checks the v2 and v3 blocks of the apk in r. every block present
// must verify, at least one must be there, and each signer's cert must be
// the pinned one
func Verify(r io.ReaderAt, size int64, pinned []byte) (Info, error) {
	var info Info
	if size <= 0 || size > maxFile {
		return info, errTooBig
	}
	z, err := findZip(r, size)
	if err != nil {
		return info, err
	}
	blocks, start, err := sigBlocks(r, z)
	if err != nil {
		return info, err
	}
	if _, ok := blocks[idV31]; ok {
		return info, ErrUnchecked
	}
	found := false
	for _, b := range []struct {
		id   uint32
		name string
	}{{idV2, "v2"}, {idV3, "v3"}} {
		v, ok := blocks[b.id]
		if !ok {
			continue
		}
		cert, err := verifyScheme(r, z, start, v, b.id == idV3)
		if err != nil {
			return info, err
		}
		sum := sha256.Sum256(cert)
		if len(pinned) != 32 || subtle.ConstantTimeCompare(sum[:], pinned) != 1 {
			return info, ErrOtherKey
		}
		info.Cert = hexOf(sum[:])
		info.Schemes = append(info.Schemes, b.name)
		found = true
	}
	if !found {
		return info, ErrNoSig
	}
	return info, nil
}

// where the zip's parts are: the signing block ends where the central
// directory starts, and the end record follows it
type zipParts struct {
	size     int64
	cdStart  int64
	cdSize   int64
	eocd     int64
	eocdData []byte
}

func readAt(r io.ReaderAt, off, n int64) ([]byte, error) {
	if n < 0 || n > maxBlock+64 {
		return nil, errTooBig
	}
	b := make([]byte, n)
	if _, err := r.ReadAt(b, off); err != nil {
		return nil, errTruncated
	}
	return b, nil
}

func findZip(r io.ReaderAt, size int64) (zipParts, error) {
	var z zipParts
	z.size = size
	if size < 22 {
		return z, ErrNotApk
	}
	// the end record sits in the last 64 kB + 22, its comment after it
	tail := int64(65535 + 22)
	if tail > size {
		tail = size
	}
	buf, err := readAt(r, size-tail, tail)
	if err != nil {
		return z, err
	}
	at := -1
	for i := len(buf) - 22; i >= 0; i-- {
		if binary.LittleEndian.Uint32(buf[i:]) == 0x06054b50 {
			// its comment must run exactly to the end of the file
			if int(binary.LittleEndian.Uint16(buf[i+20:]))+i+22 == len(buf) {
				at = i
				break
			}
		}
	}
	if at < 0 {
		return z, ErrNotApk
	}
	z.eocd = size - tail + int64(at)
	z.eocdData = append([]byte(nil), buf[at:]...)
	z.cdSize = int64(binary.LittleEndian.Uint32(z.eocdData[12:]))
	z.cdStart = int64(binary.LittleEndian.Uint32(z.eocdData[16:]))
	if z.cdStart+z.cdSize != z.eocd {
		return z, ErrNotApk
	}
	return z, nil
}

// the id-value pairs of the apk signing block before the central directory
func sigBlocks(r io.ReaderAt, z zipParts) (map[uint32][]byte, int64, error) {
	if z.cdStart < 32 {
		return nil, 0, ErrNoSig
	}
	foot, err := readAt(r, z.cdStart-24, 24)
	if err != nil {
		return nil, 0, err
	}
	if string(foot[8:]) != "APK Sig Block 42" {
		return nil, 0, ErrNoSig
	}
	bsize := binary.LittleEndian.Uint64(foot)
	if bsize < 24 || bsize > maxBlock || int64(bsize)+8 > z.cdStart {
		return nil, 0, ErrNoSig
	}
	start := z.cdStart - int64(bsize) - 8
	blk, err := readAt(r, start, int64(bsize)+8)
	if err != nil {
		return nil, 0, err
	}
	if binary.LittleEndian.Uint64(blk) != bsize {
		return nil, 0, ErrNoSig
	}
	pairs := blk[8 : len(blk)-24]
	out := map[uint32][]byte{}
	for len(pairs) > 0 {
		if len(pairs) < 12 {
			return nil, 0, ErrNoSig
		}
		n := binary.LittleEndian.Uint64(pairs)
		if n < 4 || n > uint64(len(pairs)-8) {
			return nil, 0, ErrNoSig
		}
		id := binary.LittleEndian.Uint32(pairs[8:])
		if id == idV2 || id == idV3 || id == idV31 {
			if _, dup := out[id]; dup {
				return nil, 0, ErrNoSig
			}
			out[id] = pairs[12 : 8+n]
		}
		pairs = pairs[8+n:]
	}
	return out, start, nil
}

// one length-prefixed piece (uint32 little-endian) off the front of b
func lp(b []byte) ([]byte, []byte, error) {
	if len(b) < 4 {
		return nil, nil, ErrNoSig
	}
	n := binary.LittleEndian.Uint32(b)
	if uint64(n) > uint64(len(b)-4) {
		return nil, nil, ErrNoSig
	}
	return b[4 : 4+n], b[4+n:], nil
}

func u32(b []byte) (uint32, []byte, error) {
	if len(b) < 4 {
		return 0, nil, ErrNoSig
	}
	return binary.LittleEndian.Uint32(b), b[4:], nil
}

type algo struct {
	sha512 bool
	verify func(pub any, h crypto.Hash, digest, sig []byte) error
	rank   int
}

var algos = map[uint32]algo{
	0x0101: {false, verifyPSS, 2},
	0x0102: {true, verifyPSS, 4},
	0x0103: {false, verifyPKCS1, 1},
	0x0104: {true, verifyPKCS1, 3},
	0x0201: {false, verifyECDSA, 1},
	0x0202: {true, verifyECDSA, 3},
}

func verifyPSS(pub any, h crypto.Hash, d, sig []byte) error {
	k, ok := pub.(*rsa.PublicKey)
	if !ok {
		return ErrBadSig
	}
	return rsa.VerifyPSS(k, h, d, sig, &rsa.PSSOptions{SaltLength: h.Size()})
}

func verifyPKCS1(pub any, h crypto.Hash, d, sig []byte) error {
	k, ok := pub.(*rsa.PublicKey)
	if !ok {
		return ErrBadSig
	}
	return rsa.VerifyPKCS1v15(k, h, d, sig)
}

func verifyECDSA(pub any, h crypto.Hash, d, sig []byte) error {
	k, ok := pub.(*ecdsa.PublicKey)
	if !ok || !ecdsa.VerifyASN1(k, d, sig) {
		return ErrBadSig
	}
	return nil
}

// verifies one scheme block and returns its signer's cert. kryfo signs with
// one key, so exactly one signer is taken
func verifyScheme(r io.ReaderAt, z zipParts, start int64, block []byte, v3 bool) ([]byte, error) {
	signers, rest, err := lp(block)
	if err != nil || len(rest) != 0 {
		return nil, ErrNoSig
	}
	signer, more, err := lp(signers)
	if err != nil {
		return nil, err
	}
	if len(more) != 0 {
		return nil, ErrNoSig
	}
	signed, rest, err := lp(signer)
	if err != nil {
		return nil, err
	}
	// v3: the signer's min and max sdk, which must equal the signed ones
	var sdks []byte
	if v3 {
		if len(rest) < 8 {
			return nil, ErrNoSig
		}
		sdks, rest = rest[:8], rest[8:]
	}
	sigs, rest, err := lp(rest)
	if err != nil {
		return nil, err
	}
	pubDER, rest, err := lp(rest)
	if err != nil || len(rest) != 0 {
		return nil, ErrNoSig
	}
	pub, err := x509.ParsePKIXPublicKey(pubDER)
	if err != nil {
		return nil, ErrBadSig
	}
	// the strongest signature this file carries
	var bestID uint32
	var bestSig []byte
	best := -1
	for n := 0; len(sigs) > 0; n++ {
		if n >= maxItems {
			return nil, ErrNoSig
		}
		var one []byte
		if one, sigs, err = lp(sigs); err != nil {
			return nil, err
		}
		id, body, err := u32(one)
		if err != nil {
			return nil, err
		}
		s, tail, err := lp(body)
		if err != nil || len(tail) != 0 {
			return nil, ErrNoSig
		}
		if a, ok := algos[id]; ok && a.rank > best {
			best, bestID, bestSig = a.rank, id, s
		}
	}
	if best < 0 {
		return nil, ErrNoSig
	}
	a := algos[bestID]
	h := crypto.SHA256
	if a.sha512 {
		h = crypto.SHA512
	}
	hh := h.New()
	hh.Write(signed)
	if err := a.verify(pub, h, hh.Sum(nil), bestSig); err != nil {
		return nil, ErrBadSig
	}
	// only now is the signed data trusted enough to read
	digests, rest, err := lp(signed)
	if err != nil {
		return nil, err
	}
	certs, rest, err := lp(rest)
	if err != nil {
		return nil, err
	}
	if v3 && (len(rest) < 8 || !bytes.Equal(rest[:8], sdks)) {
		return nil, ErrNoSig
	}
	var want []byte
	for n := 0; len(digests) > 0; n++ {
		if n >= maxItems {
			return nil, ErrNoSig
		}
		var one []byte
		if one, digests, err = lp(digests); err != nil {
			return nil, err
		}
		id, body, err := u32(one)
		if err != nil {
			return nil, err
		}
		d, tail, err := lp(body)
		if err != nil || len(tail) != 0 {
			return nil, ErrNoSig
		}
		if id == bestID {
			want = d
		}
	}
	if want == nil {
		return nil, ErrNoSig
	}
	cert, _, err := lp(certs)
	if err != nil || len(cert) == 0 {
		return nil, ErrNoSig
	}
	c, err := x509.ParseCertificate(cert)
	if err != nil {
		return nil, ErrBadSig
	}
	// the cert must carry the key that signed
	cpub, err := x509.MarshalPKIXPublicKey(c.PublicKey)
	if err != nil || !bytes.Equal(cpub, pubDER) {
		return nil, ErrBadSig
	}
	got, err := contentDigest(r, z, start, a.sha512)
	if err != nil {
		return nil, err
	}
	if subtle.ConstantTimeCompare(got, want) != 1 {
		return nil, ErrDigest
	}
	return cert, nil
}

// the chunked digest over the entries, the central directory and the end
// record, with the end record's directory offset set to the signing
// block's start, as the signer saw it
func contentDigest(r io.ReaderAt, z zipParts, sigStart int64, big bool) ([]byte, error) {
	newH := func() hash.Hash {
		if big {
			return sha512.New()
		}
		return sha256.New()
	}
	eocd := append([]byte(nil), z.eocdData...)
	binary.LittleEndian.PutUint32(eocd[16:], uint32(sigStart))
	type part struct {
		r    io.ReaderAt
		off  int64
		size int64
	}
	parts := []part{
		{r, 0, sigStart},
		{r, z.cdStart, z.cdSize},
		{bytes.NewReader(eocd), 0, int64(len(eocd))},
	}
	var count int64
	for _, p := range parts {
		count += (p.size + chunk - 1) / chunk
	}
	if count > (maxFile/chunk)+8 {
		return nil, errTooBig
	}
	top := newH()
	head := make([]byte, 5)
	head[0] = 0x5a
	binary.LittleEndian.PutUint32(head[1:], uint32(count))
	top.Write(head)
	buf := make([]byte, chunk)
	h := newH()
	for _, p := range parts {
		for off := int64(0); off < p.size; off += chunk {
			n := min(int64(chunk), p.size-off)
			b := buf[:n]
			if _, err := p.r.ReadAt(b, p.off+off); err != nil {
				return nil, errTruncated
			}
			h.Reset()
			head[0] = 0xa5
			binary.LittleEndian.PutUint32(head[1:], uint32(n))
			h.Write(head)
			h.Write(b)
			top.Write(h.Sum(nil))
		}
	}
	return top.Sum(nil), nil
}

func hexOf(b []byte) string {
	const digits = "0123456789abcdef"
	out := make([]byte, len(b)*2)
	for i, c := range b {
		out[i*2], out[i*2+1] = digits[c>>4], digits[c&15]
	}
	return string(out)
}
