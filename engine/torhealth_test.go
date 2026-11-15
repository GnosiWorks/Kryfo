// SPDX-License-Identifier: GPL-3.0-or-later
package main

import (
	"context"
	"errors"
	"strings"
	"testing"
	"time"

	"github.com/cretz/bine/tor"
)

func TestSocksCodeReadsTorsExtendedErrors(t *testing.T) {
	for _, c := range []struct {
		err  error
		want int
	}{
		{nil, 0},
		{errors.New("socks connect tcp 127.0.0.1:9050->x.onion:80: unknown error unknown code: 240"), 0xF0},
		{errors.New("socks connect tcp a->b: unknown error unknown code: 247"), 0xF7},
		{errors.New("socks connect tcp a->b: unknown error host unreachable"), 0},
		{context.DeadlineExceeded, 0},
	} {
		if got := socksCode(c.err); got != c.want {
			t.Errorf("%v: %d, want %d", c.err, got, c.want)
		}
	}
}

func TestTorStallNeedsFailuresAndTime(t *testing.T) {
	torHealthClear()
	defer torHealthClear()
	t0 := time.Now()
	fail := errors.New("i/o timeout")
	for i := 0; i < torStallFails-1; i++ {
		torDialNoteAt("a.onion:80", fail, t0)
	}
	if d := torStalledAt(t0.Add(time.Hour)); d != 0 {
		t.Fatalf("stalled on %d failures", torStallFails-1)
	}
	torDialNoteAt("relay.example:443", fail, t0)
	if d := torStalledAt(t0.Add(torStallFor - time.Second)); d != 0 {
		t.Fatalf("stalled before torStallFor")
	}
	if d := torStalledAt(t0.Add(torStallFor)); d == 0 {
		t.Fatalf("not stalled after %s and %d failures", torStallFor, torStallFails)
	}
	// one stream opened ends it
	torDialNoteAt("relay.example:443", nil, t0.Add(time.Minute))
	if d := torStalledAt(t0.Add(time.Hour)); d != 0 {
		t.Fatalf("still stalled after a stream opened")
	}
}

func TestCalledOffDialSaysNothing(t *testing.T) {
	torHealthClear()
	defer torHealthClear()
	ctx, cancel := context.WithCancel(context.Background())
	cancel()
	for i := 0; i < 10; i++ {
		torDialNote("a.onion:80", context.Canceled, ctx)
	}
	torHealth.Lock()
	n := torHealth.fails
	torHealth.Unlock()
	if n != 0 {
		t.Fatalf("%d failures counted from dials the caller called off", n)
	}
}

func TestOnionLookupStuckOnlyWhileOtherStreamsOpen(t *testing.T) {
	torHealthClear()
	defer torHealthClear()
	t0 := time.Now()
	notFound := errors.New("socks connect tcp a->b: unknown error unknown code: 240")
	torDialNoteAt("a.onion:80", notFound, t0)
	torDialNoteAt("b.onion:80", notFound, t0.Add(time.Second))
	// nothing else opens either: that is the path, not the bookkeeping
	if d := onionLookupStuckAt(t0.Add(time.Hour)); d != 0 {
		t.Fatalf("onion stuck with no other stream through")
	}
	torDialNoteAt("public.example:443", nil, t0.Add(2*time.Second))
	if d := onionLookupStuckAt(t0.Add(onionStuckFor - time.Second)); d != 0 {
		t.Fatalf("stuck before onionStuckFor")
	}
	if d := onionLookupStuckAt(t0.Add(onionStuckFor)); d == 0 {
		t.Fatalf("not stuck: descriptors refused for %s while other streams open", onionStuckFor)
	}
	torDialNoteAt("a.onion:80", nil, t0.Add(2*time.Minute))
	if d := onionLookupStuckAt(t0.Add(time.Hour)); d != 0 {
		t.Fatalf("still stuck after an onion stream opened")
	}
}

// a tor that opens no stream is bounced from the route watch at once, not
// after the relays' spell and its new-circuits step, and only under the
// rescue gaps: a second stall in the same gap waits
func TestRouteWatchBouncesAStalledTor(t *testing.T) {
	useStandIns(t, modePrivate, nil)
	setRelays([]string{ownOnion, "wss://pub1.example"})
	resetRoute(t, "reachable", 100)
	routeBump()
	defer torHealthReset()
	t0 := time.Now()
	fail := errors.New("i/o timeout")
	for i := 0; i < torStallFails; i++ {
		torDialNoteAt("ours.onion:80", fail, t0)
	}
	if why := routeNeedsRescue(t0.Add(torStallFor - time.Second)); why != "" {
		t.Fatalf("acted before torStallFor: %s", why)
	}
	why := routeNeedsRescue(t0.Add(torStallFor))
	if !strings.HasPrefix(why, "tor opened no stream") {
		t.Fatalf("a stalled tor got %q", why)
	}
	if k := rescueKind(why); k != whyRelays {
		t.Fatalf("kind %q", k)
	}
	// the bounce bumps the route, and a new stall right after waits its gap
	routeBump()
	for i := 0; i < torStallFails; i++ {
		torDialNoteAt("ours.onion:80", fail, t0.Add(torStallFor))
	}
	if why := routeNeedsRescue(t0.Add(2*torStallFor + time.Second)); why != "" {
		t.Fatalf("bounced again inside the gap: %s", why)
	}
}

// tor.exe gone: what pointed at it goes and a new one is asked for; the end
// of an older one changes nothing
func TestTorProcessGoneStartsAnother(t *testing.T) {
	mu.Lock()
	oldNode, oldAddr := torNode, myAddr
	torNode, myAddr = &tor.Tor{}, "abc.onion"
	mu.Unlock()
	restarts := 0
	oldRestart := torGoneRestart
	done := make(chan struct{}, 4)
	torGoneRestart = func() { restarts++; done <- struct{}{} }
	t.Cleanup(func() {
		torGoneRestart = oldRestart
		mu.Lock()
		torNode, myAddr = oldNode, oldAddr
		mu.Unlock()
	})
	gen := torProcGen.Add(1)
	torProcessGone(gen - 1)
	mu.Lock()
	still := torNode != nil
	mu.Unlock()
	if !still {
		t.Fatal("an older tor's end took the running one")
	}
	torProcessGone(gen)
	<-done
	mu.Lock()
	gone, addr := torNode == nil, myAddr
	mu.Unlock()
	if !gone || addr != "" || torStatusNow() != "off" {
		t.Fatalf("after the end: node gone %t addr %q status %s", gone, addr, torStatusNow())
	}
	if restarts != 1 {
		t.Fatalf("%d restarts", restarts)
	}
}

// dials hung past torHungFor with nothing opened say so before their own
// timeouts; one stream opened meanwhile, or a dial from before the route's
// start, does not
func TestHungDialsSayStalledEarly(t *testing.T) {
	torHealthClear()
	defer torHealthClear()
	t0 := time.Now().Add(time.Second)
	var ids []int64
	for i := 0; i < torHungDials; i++ {
		ids = append(ids, torDialBegin(t0))
	}
	defer func() {
		for _, id := range ids {
			torDialEnd(id)
		}
	}()
	if d := torStalledAt(t0.Add(torHungFor - time.Second)); d != 0 {
		t.Fatalf("stalled before torHungFor")
	}
	if d := torStalledAt(t0.Add(torHungFor)); d == 0 {
		t.Fatalf("%d dials hung %s and no stall", torHungDials, torHungFor)
	}
	torDialNoteAt("x.onion:80", nil, t0.Add(time.Second))
	if d := torStalledAt(t0.Add(torHungFor)); d != 0 {
		t.Fatalf("stalled while a stream opened after the dials began")
	}
	torHealthReset()
	torHealth.Lock()
	torHealth.lastOK = time.Time{}
	torHealth.since = t0.Add(time.Second)
	torHealth.Unlock()
	if d := torStalledAt(t0.Add(time.Hour)); d != 0 {
		t.Fatalf("dials from before the route's start counted")
	}
}

// everything torhealth holds, gone, for a test that reads it from scratch
func torHealthClear() {
	torHealth.Lock()
	torHealth.lastOK, torHealth.lastOnionOK = time.Time{}, time.Time{}
	torHealth.inFlight = nil
	torHealth.Unlock()
	torHealthReset()
}
