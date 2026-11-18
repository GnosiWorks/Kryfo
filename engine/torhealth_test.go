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
		{errors.New("socks connect tcp a->b: unknown error host unreachable"), 4},
		{errors.New("socks connect tcp a->b: unknown error TTL expired"), 6},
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

func TestOnionSpellKinds(t *testing.T) {
	torHealthClear()
	defer torHealthClear()
	t0 := time.Now()
	introFailed := errors.New("socks connect tcp a->b: unknown error unknown code: 242")
	timeout := errors.New("read tcp a->b: i/o timeout")
	for i := 0; i < onionStuckFails; i++ {
		torDialNoteAt("a.onion:80", introFailed, t0)
	}
	// nothing else opens either: that is a stalled tor, not an onion spell
	if s := onionSpellAt(t0.Add(time.Hour)); s != "" {
		t.Fatalf("onion spell %q with no other stream through", s)
	}
	torDialNoteAt("public.example:443", nil, t0.Add(time.Second))
	if s := onionSpellAt(t0.Add(onionStuckFor - time.Second)); s != "" {
		t.Fatalf("spell before onionStuckFor")
	}
	if s := onionSpellAt(t0.Add(onionStuckFor)); s != "onion" {
		t.Fatalf("intro failures while others open read %q", s)
	}
	torDialNoteAt("a.onion:80", nil, t0.Add(2*time.Minute))
	if s := onionSpellAt(t0.Add(time.Hour)); s != "" {
		t.Fatalf("still a spell after an onion stream opened")
	}
	t1 := t0.Add(3 * time.Minute)
	for i := 0; i < onionStuckFails; i++ {
		torDialNoteAt("b.onion:80", timeout, t1)
	}
	torDialNoteAt("public.example:443", nil, t1.Add(time.Second))
	if s := onionSpellAt(t1.Add(onionStuckFor)); s != "guard" {
		t.Fatalf("onion timeouts while others open read %q", s)
	}
}

func TestRouteWatchBouncesAStalledTor(t *testing.T) {
	useStandIns(t, modePrivate, nil)
	setRelays([]string{ownOnion, "wss://pub1.example"})
	resetRoute(t, "reachable", 100)
	validWifi(t)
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
	torHealth.lastBackKick = time.Time{}
	torHealth.Unlock()
	torHealthReset()
}

func TestFastBouncesAStalledTor(t *testing.T) {
	useStandIns(t, modeBalanced, nil)
	resetRoute(t, "reachable", 100)
	validWifi(t)
	mu.Lock()
	oldNode, oldAddr := torNode, myAddr
	torNode, myAddr = &tor.Tor{}, "abc.onion"
	mu.Unlock()
	t.Cleanup(func() {
		mu.Lock()
		torNode, myAddr = oldNode, oldAddr
		mu.Unlock()
	})
	torHealthClear()
	defer torHealthClear()
	fastStall.Lock()
	fastStall.at, fastStall.n = time.Time{}, 0
	fastStall.Unlock()
	t0 := time.Now()
	fail := errors.New("i/o timeout")
	for i := 0; i < torStallFails; i++ {
		torDialNoteAt("ours.onion:80", fail, t0)
	}
	if why := routeNeedsRescue(t0.Add(torStallFor)); !strings.HasPrefix(why, "tor opened no stream") {
		t.Fatalf("fast, stalled tor: %q", why)
	}
	if why := routeNeedsRescue(t0.Add(torStallFor + 30*time.Second)); why != "" {
		t.Fatalf("again inside the gap: %q", why)
	}
	if why := routeNeedsRescue(t0.Add(torStallFor + rescueGap(1))); why == "" {
		t.Fatalf("not again after the gap")
	}
}

// only our relays speak for tor: a peer's door, a public relay or a far end
// that answered (refused, no descriptor) say nothing; a new stream says tor
// carries
func TestOnlyOurRelaysSpeakForTor(t *testing.T) {
	useStandIns(t, modePrivate, nil)
	setRelays([]string{"ws://ours.onion", "wss://pub1.example"})
	torHealthClear()
	defer torHealthClear()
	if !ownRelayAddr("ours.onion:80") || ownRelayAddr("peerdoor.onion:80") {
		t.Fatalf("own relay hosts misread")
	}
	t0 := time.Now()
	refused := errors.New("socks connect tcp a->b: unknown error connection refused")
	noDesc := errors.New("socks connect tcp a->b: unknown error unknown code: 240")
	for i := 0; i < 10; i++ {
		torDialNoteAt("ours.onion:80", refused, t0)
		torDialNoteAt("ours.onion:80", noDesc, t0)
	}
	if d := torStalledAt(t0.Add(time.Hour)); d != 0 {
		t.Fatalf("far-end answers read as a stalled tor")
	}
	ttl := errors.New("socks connect tcp a->b: unknown error TTL expired")
	for i := 0; i < torStallFails; i++ {
		torDialNoteAt("ours.onion:80", ttl, t0)
	}
	if d := torStalledAt(t0.Add(torStallFor)); d == 0 {
		t.Fatalf("tor's own timeouts not read as a stall")
	}
	torDialNoteAt("ours.onion:80", nil, t0.Add(time.Second))
	if d := torStalledAt(t0.Add(time.Hour)); d != 0 {
		t.Fatalf("a new stream did not end it")
	}
}

// a wifi android validated, put back after the test
func validWifi(t *testing.T) {
	t.Helper()
	netInfoMu.Lock()
	old := netInfoNow
	netInfoMu.Unlock()
	setNetDetailForTest(netInfo{On: true, Validated: true, Kind: "wifi", Net: 7, known: true})
	t.Cleanup(func() { setNetDetailForTest(old) })
}

// a network android has not validated (a cold start somewhere censored, a
// sign-in page) keeps the slower rules: no fast stall bounce
func TestNoStallBounceOffAValidatedNetwork(t *testing.T) {
	useStandIns(t, modePrivate, nil)
	setRelays([]string{ownOnion})
	resetRoute(t, "reachable", 100)
	netInfoMu.Lock()
	old := netInfoNow
	netInfoMu.Unlock()
	setNetDetailForTest(netInfo{On: true, Validated: false, Kind: "wifi", Net: 7, known: true})
	t.Cleanup(func() { setNetDetailForTest(old) })
	routeBump()
	t0 := time.Now()
	for i := 0; i < torStallFails; i++ {
		torDialNoteAt("ours.onion:80", errors.New("i/o timeout"), t0)
	}
	if why := routeNeedsRescue(t0.Add(torStallFor)); strings.HasPrefix(why, "tor opened no stream") {
		t.Fatalf("stall bounce on a network nobody validated: %s", why)
	}
}

// tor carrying again after a stall kicks the waiting runners, once a minute
func TestTorBackKicksTheRunners(t *testing.T) {
	torHealthClear()
	defer torHealthClear()
	kicks := make(chan struct{}, 4)
	old := torCarriesAgain
	torCarriesAgain = func() { kicks <- struct{}{} }
	t.Cleanup(func() { torCarriesAgain = old })
	torHealth.Lock()
	torHealth.lastBackKick = time.Time{}
	torHealth.Unlock()
	t0 := time.Now()
	for i := 0; i < torStallFails; i++ {
		torDialNoteAt("ours.onion:80", errors.New("i/o timeout"), t0)
	}
	torDialNoteAt("ours.onion:80", nil, t0.Add(time.Second))
	select {
	case <-kicks:
	case <-time.After(5 * time.Second):
		t.Fatal("no kick when tor carried again")
	}
	for i := 0; i < torStallFails; i++ {
		torDialNoteAt("ours.onion:80", errors.New("i/o timeout"), t0.Add(2*time.Second))
	}
	torDialNoteAt("ours.onion:80", nil, t0.Add(3*time.Second))
	select {
	case <-kicks:
		t.Fatal("kicked twice in a minute")
	case <-time.After(200 * time.Millisecond):
	}
}

// live sockets answering hold off the stall rule: redials that hang while
// old circuits carry are a slow or half-working tor, not a dead one
func TestLiveAnswersHoldOffTheStall(t *testing.T) {
	torHealthClear()
	defer torHealthClear()
	t0 := time.Now()
	var ids []int64
	for i := 0; i < torHungDials; i++ {
		ids = append(ids, torDialBegin(t0))
	}
	defer func() {
		for _, id := range ids {
			torDialEnd(id)
		}
	}()
	time.Sleep(time.Millisecond)
	torHealthAlive("ws://ours.onion")
	if d := torStalledAt(t0.Add(torHungFor + time.Minute)); d != 0 {
		t.Fatalf("stalled while a live socket answered")
	}
}

// one of our relays timing out while the other answers on a live socket:
// no stall
func TestOneRelayDownIsNoStall(t *testing.T) {
	torHealthClear()
	defer torHealthClear()
	t0 := time.Now()
	for i := 0; i < 3*torStallFails; i++ {
		torDialNoteAt("ours.onion:80", errors.New("i/o timeout"), t0.Add(time.Duration(i)*10*time.Second))
		if i%3 == 2 {
			torHealthAlive("ws://second.onion")
		}
	}
	if d := torStalledAt(time.Now().Add(torStallFor / 2)); d != 0 {
		t.Fatalf("one relay down read as a stalled tor")
	}
}

// tor back after a stall drains the redials through the line a gap apart,
// also when they join an empty line one by one
func TestTorBackDrainsTheLine(t *testing.T) {
	torLine.Lock()
	torLine.drainTill = time.Time{}
	torLine.Unlock()
	t.Cleanup(func() {
		torLine.Lock()
		torLine.drainTill = time.Time{}
		torLine.Unlock()
	})
	torLineDrain()
	torLine.Lock()
	till := torLine.drainTill
	torLine.Unlock()
	if left := time.Until(till); left < torDrainFor-time.Second {
		t.Fatalf("drain for %s", left)
	}
}
