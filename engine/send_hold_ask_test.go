// SPDX-License-Identifier: GPL-3.0-or-later
package main

// a held linked computer whose start check cannot tell asks its own phone:
// a few sealed asks go past the hold, to its own phone alone, and nothing
// else does

import (
	"encoding/hex"
	"strconv"
	"strings"
	"testing"
)

func checkAsksReset() {
	checkAsks.Lock()
	checkAsks.sums = nil
	checkAsks.Unlock()
}

func TestACheckAskGoesPastTheHoldToMyPhoneAlone(t *testing.T) {
	r := newRelayStandIn(t, 0)
	r.mu.Lock()
	r.keep = true
	r.mu.Unlock()
	useStandIns(t, modeFast, nil, r)
	w := newDevWorld(t)
	checkAsksReset()
	sendHeld.Store(true)
	t.Cleanup(func() {
		sendHeld.Store(false)
		checkAsksReset()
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
	refused("a plain copy", nostrSend(dvA5, phone, "plain"))
	refused("a contact's phone", nostrSendAsk(dvA5, w.bHex+"/1/5."+seed, "ask", false))
	refused("a contact's device", nostrSendAsk(dvA5, w.bHex+"/9/5."+seed, "ask", false))
	refused("from a phone", nostrSendAsk(dvA1, w.aHex+"/5/1."+seed, "ask", false))
	refused("no seed", nostrSendAsk(dvA5, w.aHex+"/1/5", "ask", false))
	refused("too long", nostrSendAsk(dvA5, phone, strings.Repeat("x", lastWordMost+1), false))
	if n := took(); n != 0 {
		t.Fatalf("%d wraps went while held", n)
	}
	// asks to my own phone go, the same one again too
	for i := 0; i < checkAsksMost; i++ {
		if res := nostrSendAsk(dvA5, phone, "ask "+strconv.Itoa(i), false); res != "ok" {
			t.Fatalf("ask %d: %s", i, res)
		}
	}
	if res := nostrSendAsk(dvA5, phone, "ask 0", true); res != "ok" {
		t.Fatal(res)
	}
	refused("one past the most", nostrSendAsk(dvA5, phone, "ask more", false))
	refused("a plain copy after", nostrSend(dvA5, phone, "plain"))
	if n := took(); n != checkAsksMost+1 {
		t.Fatalf("%d wraps went, want %d", n, checkAsksMost+1)
	}
}
