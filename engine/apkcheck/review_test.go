// SPDX-License-Identifier: GPL-3.0-or-later
//go:build !play

package apkcheck

import (
	"bytes"
	"encoding/binary"
	"testing"
)

// adds one id-value pair to the signing block. the block is not covered by
// the v2/v3 digests, and the end record's directory offset is replaced by
// the block's start before hashing, so the old signatures still verify
func withPair(t *testing.T, b []byte, id uint32, val []byte) []byte {
	t.Helper()
	le := binary.LittleEndian
	eocd := bytes.LastIndex(b, []byte{0x50, 0x4b, 0x05, 0x06})
	cd := int(le.Uint32(b[eocd+16:]))
	bsize := int(le.Uint64(b[cd-24:]))
	start := cd - bsize - 8
	pair := make([]byte, 12+len(val))
	le.PutUint64(pair, uint64(4+len(val)))
	le.PutUint32(pair[8:], id)
	copy(pair[12:], val)
	nsize := bsize + len(pair)
	out := append([]byte(nil), b[:start]...)
	head := make([]byte, 8)
	le.PutUint64(head, uint64(nsize))
	out = append(out, head...)
	// the old pairs, then the new one, then size and magic again
	out = append(out, b[start+8:cd-24]...)
	out = append(out, pair...)
	out = append(out, head...)
	out = append(out, b[cd-16:]...)
	ne := bytes.LastIndex(out, []byte{0x50, 0x4b, 0x05, 0x06})
	le.PutUint32(out[ne+16:], uint32(cd+len(pair)))
	return out
}

// a v3.1 block (0x1b93ad61) names the signer android 13 and later install
// with. the checker reads only v2 and v3, so a file whose v3.1 block names
// another key passes as kryfo's. fail closed on a block it can't check
func TestV31BlockNotIgnored(t *testing.T) {
	// sanity: an unknown padding-like pair alone keeps the file valid
	p := changed(t, "testdata/tiny.apk", func(b []byte) []byte {
		return withPair(t, b, 0x42726577, make([]byte, 16))
	})
	if _, err := Check(p, pin(t, tinyCert), "app.kryfo", "0.6.4"); err != nil {
		t.Fatalf("an extra pair broke the old signatures: %v", err)
	}
	p = changed(t, "testdata/tiny.apk", func(b []byte) []byte {
		return withPair(t, b, 0x1b93ad61, make([]byte, 64))
	})
	if _, err := Check(p, pin(t, tinyCert), "app.kryfo", "0.6.4"); err == nil {
		t.Fatal("a file with an unchecked v3.1 signer block passed")
	}
}
