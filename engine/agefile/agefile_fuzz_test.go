// SPDX-License-Identifier: GPL-3.0-or-later
package agefile

import (
	"bytes"
	"io"
	"testing"

	"filippo.io/age"
	"filippo.io/age/armor"
)

// a backup file opened from anywhere: someone else's, cut, or made to
// hurt. it opens, or it is refused with one of the known errors
func FuzzBegin(f *testing.F) {
	const pass = "fuzz pass"
	seal := func(plain []byte, armored bool) []byte {
		r, err := age.NewScryptRecipient(pass)
		if err != nil {
			f.Fatal(err)
		}
		r.SetWorkFactor(10)
		var out bytes.Buffer
		var dst io.Writer = &out
		var aw io.WriteCloser
		if armored {
			aw = armor.NewWriter(&out)
			dst = aw
		}
		w, err := age.Encrypt(dst, r)
		if err != nil {
			f.Fatal(err)
		}
		w.Write(plain)
		w.Close()
		if aw != nil {
			aw.Close()
		}
		return out.Bytes()
	}
	f.Add(seal([]byte("backup"), false))
	f.Add(seal(bytes.Repeat([]byte{7}, 70<<10), false))
	f.Add(seal([]byte("armored"), true))
	f.Add([]byte(intro + "-> scrypt AAAA 99\nAAAA\n--- AAAA\n"))
	f.Add([]byte(intro + "-> X25519 AAAA\nAAAA\n--- AAAA\n"))
	// enough room for a factor of 16, not more: the fuzz stays quick and
	// the memory check is reached
	mem := func() int64 { return scryptBytes(16) + memHeadroom + 1 }
	f.Fuzz(func(t *testing.T, data []byte) {
		s, err := Begin(bytes.NewReader(data), pass, mem)
		if err != nil {
			switch err {
			case ErrWrongPassword, ErrCorrupt, ErrLockedToKey, ErrNotAge, ErrNeedsMemory:
				return
			}
			t.Fatalf("an unknown refusal: %v", err)
		}
		var out bytes.Buffer
		var done int64
		var cancel int32
		if err := s.Finish(&out, &done, &cancel); err != nil && err != ErrCorrupt {
			t.Fatalf("an unknown failure: %v", err)
		}
		if out.Len() > len(data) {
			t.Fatalf("%d bytes opened out of %d", out.Len(), len(data))
		}
	})
}
