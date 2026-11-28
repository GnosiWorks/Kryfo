// SPDX-License-Identifier: GPL-3.0-or-later
package main

import (
	"context"
	"encoding/hex"
	"testing"
	"time"
)

// tor's main loop goes over every circuit for every stream still waiting
// on one, each time a circuit opens or fails. a few hundred streams under
// their own socks names waiting together pin a core, circuits then time
// out, the sockets drop and redial, and it never settles (TORCPU-064: 0.6.3
// on windows, 300-400 streams, a core for good). so a cold start through a
// slow tor never has more than the tor line's cap waiting on it, however
// many sockets it opens, and neither does the wave of redials after a cut
func TestAColdStartKeepsTorsWaitingStreamsAtTheCap(t *testing.T) {
	// its hidden chats all hold their sockets, past the side's 16 places
	setSide(t, 1<<20, rotSideRound)
	socks := newSocksStandIn(t)
	relay := newRelayStandIn(t, 0)
	useStandIns(t, modePrivate, socks, relay)
	torCapOn(t, 6)
	socks.mu.Lock()
	socks.connectDelay = 400 * time.Millisecond
	socks.mu.Unlock()
	ctx, cancel := context.WithCancel(context.Background())
	defer cancel()
	const n = 30
	var rcvs []string
	for i := 0; i < n; i++ {
		peer := newXid(t)
		rcv := mustRcv(t, peer)
		rcvs = append(rcvs, rcv)
		go nostrSubscribeRunner(alone(ctx), hex.EncodeToString(peer.pub[:]), mainPair(peer.pub), rcv)
	}
	waitFor(t, "every socket up", 60*time.Second, func() bool {
		catchupMu.Lock()
		defer catchupMu.Unlock()
		for _, r := range rcvs {
			if _, done := catchupLast[catchupKey(relay.url(), r)]; !done {
				return false
			}
		}
		return true
	})
	if most := socks.waitingMost.Load(); most > 6 {
		t.Fatalf("%d streams waited on tor at once, the cap is 6", most)
	}
	// every stream cut, as a guard that went away does: the redials wait
	// their turn too
	socks.waitingMost.Store(0)
	cut := time.Now()
	socks.cut()
	waitFor(t, "every socket back", 60*time.Second, func() bool {
		back := 0
		for _, c := range relay.snapshot() {
			if c.opened.After(cut) && len(c.reqs) > 0 {
				back++
			}
		}
		return back >= n
	})
	if most := socks.waitingMost.Load(); most > 6 {
		t.Fatalf("%d redials waited on tor at once, the cap is 6", most)
	}
}
