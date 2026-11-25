// SPDX-License-Identifier: GPL-3.0-or-later
package main

// a phone's onion key is held in memory alone: a key handed in is the one
// read, a key made is read back out, and the marks stay on the disk

import (
	"bytes"
	"crypto/ed25519"
	"crypto/rand"
	"encoding/hex"
	"os"
	"path/filepath"
	"testing"
)

func TestAPhonesOnionKeyStaysInMemory(t *testing.T) {
	t.Cleanup(func() {
		memFolderMu.Lock()
		memOnionOn = false
		memFolderMu.Unlock()
		memDrop("")
	})
	dir := t.TempDir()
	key := filepath.Join(dir, "onion.key")
	if onionKeyIn("abcd") || onionKeyIn("zz") {
		t.Fatal("a key that is not one was taken")
	}
	// none yet: the one a start makes stays in memory
	if !onionKeyIn("") {
		t.Fatal("no key refused")
	}
	if _, err := vRead(key); err == nil {
		t.Fatal("a key read with none handed in")
	}
	_, made, _ := ed25519.GenerateKey(rand.Reader)
	if err := vWrite(key, made); err != nil {
		t.Fatal(err)
	}
	if _, err := os.Stat(key); err == nil {
		t.Fatal("the key reached the disk")
	}
	if onionKeyOut() != hex.EncodeToString(made) {
		t.Fatal("the key made is not read back out")
	}
	// a sealed one handed in is the one a start reads
	_, sealed, _ := ed25519.GenerateKey(rand.Reader)
	if !onionKeyIn(hex.EncodeToString(sealed)) {
		t.Fatal("a real key refused")
	}
	got, err := vRead(key)
	if err != nil || !bytes.Equal(got, sealed) {
		t.Fatal("the key handed in is not the one read")
	}
	// every other file is the disk's
	marks := filepath.Join(dir, "nostr_seen_x")
	if err := vWrite(marks, []byte("1")); err != nil {
		t.Fatal(err)
	}
	if _, err := os.Stat(marks); err != nil {
		t.Fatal("the marks left the disk")
	}
}
