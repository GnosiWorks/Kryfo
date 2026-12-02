// SPDX-License-Identifier: GPL-3.0-or-later
package main

// a phone's onion key: the app keeps it sealed under the keystore and
// hands it in before every start; a key the engine makes is read back out
// to be sealed. it never lies in the engine's folder as a file. every
// other file stays on the disk

/*
#include <stdlib.h>
*/
import "C"

import (
	"crypto/ed25519"
	"encoding/hex"
)

// the key in memory from now on: [h] in hex, or "" while there is none
// yet, so the one the next start makes stays here too. false for a key
// that is not one, and then nothing changes
func onionKeyIn(h string) bool {
	var b []byte
	if h != "" {
		var err error
		if b, err = hex.DecodeString(h); err != nil || len(b) != ed25519.PrivateKeySize {
			clear(b)
			return false
		}
	}
	memFolderMu.Lock()
	memOnionOn = true
	memFolderMu.Unlock()
	if b != nil {
		memPut("onion.key", b)
		clear(b)
	}
	return true
}

// the key held now, in hex, or ""
func onionKeyOut() string {
	b, ok := memGet("onion.key")
	if !ok {
		return ""
	}
	defer clear(b)
	return hex.EncodeToString(b)
}

// HaloOnionKeyIn keeps the onion key in memory alone, with [cHex] in it
// unless empty. 1 when taken
//
//export HaloOnionKeyIn
func HaloOnionKeyIn(cHex *C.char) C.int {
	if onionKeyIn(goStr(cHex)) {
		return 1
	}
	return 0
}

// HaloOnionKeyOut is the key held now in hex, "" with none
//
//export HaloOnionKeyOut
func HaloOnionKeyOut() *C.char { return C.CString(onionKeyOut()) }
