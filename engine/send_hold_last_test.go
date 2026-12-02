// SPDX-License-Identifier: GPL-3.0-or-later
package main

// a held linked computer that ends still tells its phone: its one last
// word goes past the hold, to its own phone alone, and nothing else does

import (
	"encoding/hex"
	"strings"
	"testing"
)

func lastWordReset() {
	lastWord.Lock()
	lastWord.set, lastWord.wrap = false, nil
	lastWord.Unlock()
}

func TestALastWordGoesPastTheHoldAlone(t *testing.T) {
	r := newRelayStandIn(t, 0)
	r.mu.Lock()
	r.keep = true
	r.mu.Unlock()
	useStandIns(t, modeFast, nil, r)
	w := newDevWorld(t)
	lastWordReset()
	sendHeld.Store(true)
	t.Cleanup(func() {
		sendHeld.Store(false)
		lastWordReset()
	})
	seed := hex.EncodeToString(fixedSeed(3))
	phone := w.aHex + "/1/5." + seed
	took := func() int {
		r.mu.Lock()
		defer r.mu.Unlock()
		return len(r.events)
	}
	refused := func(what, res string) {
		t.Helper()
		if res == "ok" {
			t.Fatalf("%s went", what)
		}
	}

	// held: a plain copy to my phone goes nowhere
	refused("a plain copy", nostrSend(dvA5, phone, "plain"))
	// a contact's phone is device 1 too: never
	refused("a contact's phone", nostrSendLast(dvA5, w.bHex+"/1/5."+seed, "word", false))
	// a contact's device, and from a phone
	refused("a contact's device", nostrSendLast(dvA5, w.bHex+"/9/5."+seed, "word", false))
	refused("from a phone", nostrSendLast(dvA1, w.aHex+"/5/1."+seed, "word", false))
	// no seed: the opener address alone is named, nothing to send on
	refused("no seed", nostrSendLast(dvA5, w.aHex+"/1/5", "word", false))
	refused("too long", nostrSendLast(dvA5, phone, strings.Repeat("x", lastWordMost+1), false))
	if n := took(); n != 0 {
		t.Fatalf("%d wraps went while held", n)
	}

	// the word to my own phone goes, and the same bytes again
	if res := nostrSendLast(dvA5, phone, "word", false); res != "ok" {
		t.Fatal(res)
	}
	if res := nostrSendLast(dvA5, phone, "word", true); res != "ok" {
		t.Fatal(res)
	}
	if n := took(); n != 2 {
		t.Fatalf("%d wraps of the word, want 2", n)
	}
	// any other bytes are refused, and the hold stands for the rest
	refused("a second word", nostrSendLast(dvA5, phone, "other", false))
	refused("a plain copy after", nostrSend(dvA5, phone, "plain"))
	if n := took(); n != 2 {
		t.Fatalf("%d wraps went, want the word's 2", n)
	}

	// the wraps a hand may bring are counted
	for i := 2; i < lastWordWraps; i++ {
		if res := nostrSendLast(dvA5, phone, "word", false); res != "ok" {
			t.Fatalf("hand %d: %s", i, res)
		}
	}
	refused("past the most", nostrSendLast(dvA5, phone, "word", false))
}

// the app checks a word's size against its own copy, kLastWordMost
// (engine.dart): both say 8192
func TestLastWordMostIsTheAppsNumber(t *testing.T) {
	if lastWordMost != 8192 {
		t.Fatalf("lastWordMost %d: change kLastWordMost in engine.dart too", lastWordMost)
	}
}
