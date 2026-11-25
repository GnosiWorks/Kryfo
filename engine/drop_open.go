// SPDX-License-Identifier: GPL-3.0-or-later
package main

// a blind fetch's sealed chunks opened one at a time for the app, which
// writes each straight through its own seal: a hidden chat's file is never
// plain on the disk. the file's key crosses once, in hex, and is held by a
// handle (chunk_keys.go) the app lets go with HaloChunkKeyDrop

/*
#include <stdlib.h>
*/
import "C"

import (
	"encoding/hex"
	"unsafe"
)

// a handle for the file key [h], or 0 when it is no key
func dropKeyOpen(h string) int64 {
	key, err := hex.DecodeString(h)
	defer clear(key)
	if err != nil || len(key) != 32 {
		return 0
	}
	a, err := dropAEAD(key)
	if err != nil {
		return 0
	}
	chunkKeys.Lock()
	defer chunkKeys.Unlock()
	chunkKeys.next++
	chunkKeys.m[chunkKeys.next] = a
	return chunkKeys.next
}

// chunk [i] of [chunks], [sealed] as the service holds it, opened into
// [dst]: the plain length, or -1
func dropOpenChunkAt(h int64, chunks, i int, sealed, dst []byte) int {
	a := chunkKeyOf(h)
	if a == nil || chunks <= 0 || i < 0 || i >= chunks || len(sealed) != dropSealed || cap(dst) < dropChunk {
		return -1
	}
	plain, err := a.Open(dst[:0], dropNonce(i), sealed, dropAAD(chunks))
	if err != nil {
		return -1
	}
	return len(plain)
}

// HaloDropKeyOpen is a handle for a fetched file's key, in hex: above 0,
// or 0 for no key
//
//export HaloDropKeyOpen
func HaloDropKeyOpen(cKey *C.char) C.longlong { return C.longlong(dropKeyOpen(goStr(cKey))) }

// HaloDropOpenChunk opens chunk i of a file of chunks, inLen sealed bytes
// at in, into out, which has room for inLen. the plain length, or -1
//
//export HaloDropOpenChunk
func HaloDropOpenChunk(h C.longlong, chunks, i C.int, in *C.uchar, inLen C.int, out *C.uchar) C.int {
	if in == nil || out == nil || inLen != dropSealed {
		return -1
	}
	n := int(inLen)
	sealed := unsafe.Slice((*byte)(unsafe.Pointer(in)), n)
	dst := unsafe.Slice((*byte)(unsafe.Pointer(out)), n)
	return C.int(dropOpenChunkAt(int64(h), int(chunks), int(i), sealed, dst))
}
