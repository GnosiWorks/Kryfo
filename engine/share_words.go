// SPDX-License-Identifier: GPL-3.0-or-later
package main

// the 4-word check is in every build: play's about page shows its own words

import "C"

import (
	"strings"

	"github.com/halo/engine/shareserve"
)

// the 4 words of a sha-256 digest in hex, space separated, or "" for
// anything that is not one
//
//export HaloShareWords
func HaloShareWords(cHex *C.char) *C.char {
	w, err := shareserve.Words4Hex(strings.ToLower(strings.TrimSpace(goStr(cHex))))
	if err != nil {
		return C.CString("")
	}
	return C.CString(strings.Join(w[:], " "))
}
