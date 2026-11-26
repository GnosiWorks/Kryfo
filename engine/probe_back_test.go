// SPDX-License-Identifier: GPL-3.0-or-later
package main

// hunt d1: out of sight our relays' sockets wait longer before they ask,
// what comes on them is pushed at once either way. in front, and before
// the app said anything (a computer, the tests), the 75 s stays

import (
	"testing"
	"time"
)

func TestOurRelaysAskLessOutOfSight(t *testing.T) {
	t.Cleanup(func() { appAway.Store(false) })
	appAway.Store(false)
	if d := deafNow(75*time.Second, true); d != 75*time.Second {
		t.Fatalf("in front: %s", d)
	}
	noteAppFront(false)
	if d := deafNow(75*time.Second, true); d != ownDeafBack {
		t.Fatalf("out of sight, our relay: %s", d)
	}
	if d := deafNow(4*time.Minute, false); d != 4*time.Minute {
		t.Fatalf("out of sight, a public relay: %s", d)
	}
	noteAppFront(true)
	if d := deafNow(75*time.Second, true); d != 75*time.Second {
		t.Fatalf("back in front: %s", d)
	}
}

// review f3: back in front after an away spell, our relays' runners hear it
// at once, so a timer armed with the 3 min span is drawn again with 75 s
func TestBackInFrontWakesTheQuietTimers(t *testing.T) {
	t.Cleanup(func() { appAway.Store(false) })
	noteAppFront(false)
	c := frontChan()
	select {
	case <-c:
		t.Fatal("woken while still away")
	default:
	}
	noteAppFront(true)
	select {
	case <-c:
	case <-time.After(time.Second):
		t.Fatal("back in front and the runners were not woken")
	}
	// in front again without an away spell: nothing new
	c = frontChan()
	noteAppFront(true)
	select {
	case <-c:
		t.Fatal("woken by a front that never left")
	default:
	}
}
