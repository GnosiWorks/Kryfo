// SPDX-License-Identifier: GPL-3.0-or-later
package shareserve

import (
	"encoding/hex"
	"errors"

	"github.com/tyler-smith/go-bip39"
)

// Words4 is the 4-word check of a sha-256 digest: its first 44 bits, 11
// bits a word, big-endian, from the english bip39 list. an apk's digest
// is its signing cert's, a desktop file's the file's own. never translated:
// two people with different app languages must read the same words
func Words4(digest []byte) ([4]string, error) {
	var out [4]string
	if len(digest) < 6 {
		return out, errors.New("digest too short")
	}
	list := bip39.GetWordList()
	var bits uint64
	for _, b := range digest[:6] {
		bits = bits<<8 | uint64(b)
	}
	// 48 bits read, the top 44 used
	bits >>= 4
	for i := 0; i < 4; i++ {
		out[i] = list[(bits>>(33-11*uint(i)))&0x7FF]
	}
	return out, nil
}

// Words4Hex is Words4 of a hex digest
func Words4Hex(h string) ([4]string, error) {
	d, err := hex.DecodeString(h)
	if err != nil {
		return [4]string{}, err
	}
	if len(d) != 32 {
		return [4]string{}, errors.New("not a sha-256 digest")
	}
	return Words4(d)
}
