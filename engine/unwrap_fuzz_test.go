// SPDX-License-Identifier: GPL-3.0-or-later
package main

import (
	"strings"
	"testing"

	nostr2 "github.com/nbd-wtf/go-nostr"
	"github.com/nbd-wtf/go-nostr/nip44"
)

// a receive address is public on the relays, so anyone can wrap to it: the
// outer layer, the seal's json, its signature and the rumor inside are all
// a stranger's to choose. each layer is fuzzed with the ones around it made
// valid, so the bytes reach the parser they are meant for. the only answers
// are an error or the expected peer's words, never a panic
func FuzzUnwrap(f *testing.F) {
	me, err := xidFromPrivHex(strings.Repeat("11", 32))
	if err != nil {
		f.Fatal(err)
	}
	peer, err := xidFromPrivHex(strings.Repeat("22", 32))
	if err != nil {
		f.Fatal(err)
	}
	_, rcvPk, err := nip17RcvAddressAs(me, peer.pub)
	if err != nil {
		f.Fatal(err)
	}
	// a stranger's own keys, for the wrap and the seal
	strangerSk := strings.Repeat("33", 32)
	strangerPk, _ := nostr2.GetPublicKey(strangerSk)
	ck, err := nip44.GenerateConversationKey(rcvPk, strangerSk)
	if err != nil {
		f.Fatal(err)
	}
	enc := func(pt string) string {
		if pt == "" || len(pt) > nip44.MaxPlaintextSize {
			return pt
		}
		ct, err := nip44.Encrypt(pt, ck)
		if err != nil {
			return pt
		}
		return ct
	}

	honest, err := nip17WrapAs(peer, me.pub, "hello")
	if err != nil {
		f.Fatal(err)
	}
	f.Add(byte(0), []byte(honest.Content))
	f.Add(byte(1), []byte(`{"kind":13,"pubkey":"`+strangerPk+`","content":"x","tags":[],"sig":"00"}`))
	f.Add(byte(1), []byte(`{"tags":[[[[[[]]]]]],"created_at":1e999,"kind":-1}`))
	f.Add(byte(2), []byte(`{"kind":14,"content":"hi","tags":[["p"]],"created_at":-9}`))
	f.Add(byte(2), []byte(`{"content":"𐏿\u0000","tags":null}`))

	f.Fuzz(func(t *testing.T, layer byte, data []byte) {
		gw := nostr2.Event{Kind: 1059, PubKey: strangerPk, CreatedAt: honest.CreatedAt}
		switch layer % 3 {
		case 0:
			// the outer ciphertext itself
			gw.Content = string(data)
		case 1:
			// a well wrapped seal made of anything
			gw.Content = enc(string(data))
		case 2:
			// a well wrapped, well signed seal around anything
			seal := nostr2.Event{Kind: 13, CreatedAt: honest.CreatedAt, Content: enc(string(data)), Tags: nostr2.Tags{}}
			if err := seal.Sign(strangerSk); err != nil {
				t.Skip()
			}
			gw.Content = enc(seal.String())
		}
		got, err := nip17UnwrapAs(me, peer.pub, gw)
		if err == nil {
			// a stranger's seal never reads as the peer's words
			t.Fatalf("a stranger's wrap was taken: %q", got)
		}
	})
}

// the honest wrap the fuzz starts from reads, so the layers above are real
func TestUnwrapFuzzSeedReads(t *testing.T) {
	me, _ := xidFromPrivHex(strings.Repeat("11", 32))
	peer, _ := xidFromPrivHex(strings.Repeat("22", 32))
	gw, err := nip17WrapAs(peer, me.pub, "hello")
	if err != nil {
		t.Fatal(err)
	}
	got, err := nip17UnwrapAs(me, peer.pub, gw)
	if err != nil || got != "hello" {
		t.Fatalf("got %q, %v", got, err)
	}
}
