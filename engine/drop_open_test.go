// SPDX-License-Identifier: GPL-3.0-or-later
package main

// a sealed chunk the sender made opens under its key at its own place
// only, and nothing opens under a key let go

import (
	"bytes"
	"encoding/hex"
	"testing"
)

func TestADropChunkOpensOneAtATime(t *testing.T) {
	key := bytes.Repeat([]byte{3}, 32)
	a, _ := dropAEAD(key)
	file := bytes.Repeat([]byte("kryfo"), 20000) // two chunks
	chunks := 2
	h := dropKeyOpen(hex.EncodeToString(key))
	if h == 0 || dropKeyOpen("abcd") != 0 {
		t.Fatal("key handles")
	}
	buf := make([]byte, dropChunk)
	var got []byte
	for i := 0; i < chunks; i++ {
		sealed, err := sealChunk(a, bytes.NewReader(file), int64(len(file)), i, chunks, buf)
		if err != nil {
			t.Fatal(err)
		}
		dst := make([]byte, dropSealed)
		n := dropOpenChunkAt(h, chunks, i, sealed, dst)
		if n != dropChunk {
			t.Fatalf("chunk %d: %d", i, n)
		}
		got = append(got, dst[:n]...)
		// moved to another place, or a file of another length: no
		if dropOpenChunkAt(h, chunks, 1-i, sealed, dst) != -1 || dropOpenChunkAt(h, chunks+1, i, sealed, dst) != -1 {
			t.Fatal("a chunk opened out of place")
		}
	}
	if !bytes.Equal(got[:len(file)], file) || !allZero(got[len(file):]) {
		t.Fatal("not the file")
	}
	chunkKeyDrop(h)
	sealed, _ := sealChunk(a, bytes.NewReader(file), int64(len(file)), 0, chunks, buf)
	if dropOpenChunkAt(h, chunks, 0, sealed, make([]byte, dropSealed)) != -1 {
		t.Fatal("opened under a key let go")
	}
}
