// SPDX-License-Identifier: GPL-3.0-or-later
package main

// a relay that is slow (its dials take their whole timeout) or dead holds
// its places in the tor line for as long: with every place its, our stores'
// dials would wait behind it. a relay not ours gets a share of the cap at
// most, so our stores always find a place

import (
	"context"
	"testing"
	"time"
)

func TestASlowRelayGetsOnlyAShareOfTheLine(t *testing.T) {
	useStandIns(t, modePrivate, nil)
	torCapOn(t, 12)
	own := "wss://relay.kryfo.app"
	slow := "wss://slow.example"
	setRelays([]string{own, slow})
	clearTestHosts.Clear()
	var r lineRun
	ctx := context.Background()
	// the slow relay's redials first, none of them ending
	for i := 0; i < 20; i++ {
		r.join(t, ctx, batchLaneForTest(i), slow, paceRest, true)
	}
	time.Sleep(100 * time.Millisecond)
	// then our store's
	for i := 0; i < 6; i++ {
		r.join(t, ctx, batchLaneForTest(100+i), own, paceRest, true)
	}
	waitFor(t, "our store's placed", 2*time.Second, func() bool { return r.placedFor(own) == 6 })
	if n := r.placedFor(slow); n > torDialShare(12) {
		t.Fatalf("the slow relay holds %d places of 12", n)
	}
	// what ends lets the slow relay's next go, a share at a time, till
	// every one was placed
	waitFor(t, "the rest placed", 5*time.Second, func() bool {
		r.mu.Lock()
		for _, tk := range r.tk {
			tk.done()
		}
		r.mu.Unlock()
		return r.placed() == 26
	})
	r.mu.Lock()
	for _, tk := range r.tk {
		tk.done()
	}
	r.mu.Unlock()
	r.wg.Wait()
}

func (r *lineRun) placedFor(u string) int {
	r.mu.Lock()
	defer r.mu.Unlock()
	n := 0
	for _, tk := range r.tk {
		if tk.url == u {
			n++
		}
	}
	return n
}

// review f2: three slow relays at their share each would hold all 12
// places. the relays not ours hold cap minus a share at most, together
func TestThreeSlowRelaysLeaveRoomForOurs(t *testing.T) {
	useStandIns(t, modePrivate, nil)
	torCapOn(t, 12)
	own := "wss://relay.kryfo.app"
	slow := []string{"wss://slow1.example", "wss://slow2.example", "wss://slow3.example"}
	setRelays(append([]string{own}, slow...))
	clearTestHosts.Clear()
	var r lineRun
	ctx := context.Background()
	for i := 0; i < 30; i++ {
		r.join(t, ctx, batchLaneForTest(i), slow[i%3], paceRest, true)
	}
	time.Sleep(100 * time.Millisecond)
	others := func() int { return r.placedFor(slow[0]) + r.placedFor(slow[1]) + r.placedFor(slow[2]) }
	if n := others(); n > 12-torDialShare(12) {
		t.Fatalf("relays not ours hold %d places of 12", n)
	}
	for i := 0; i < 4; i++ {
		r.join(t, ctx, batchLaneForTest(100+i), own, paceRest, true)
	}
	waitFor(t, "our store's placed", 2*time.Second, func() bool { return r.placedFor(own) == 4 })
	waitFor(t, "the rest placed", 5*time.Second, func() bool {
		r.mu.Lock()
		for _, tk := range r.tk {
			tk.done()
		}
		r.mu.Unlock()
		return r.placed() == 34
	})
	r.mu.Lock()
	for _, tk := range r.tk {
		tk.done()
	}
	r.mu.Unlock()
	r.wg.Wait()
}
