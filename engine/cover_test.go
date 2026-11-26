// SPDX-License-Identifier: GPL-3.0-or-later
package main

// light cover traffic (cover.go). red
// first: COVERLEN_OFF=1 makes the smallest dummy one character past its
// size, COVERSEE_OFF=1 leaves dummies unrecognised, COVERGAP_FIXED=1 draws
// the gaps as "every 0.8 to 1.2 means", COVERLATE_OFF=1 lets a draw that
// came due across a sleep go out on the wake

import (
	"context"
	"encoding/hex"
	"io"
	"log"
	"math"
	"os"
	"slices"
	"sort"
	"strconv"
	"strings"
	"testing"
	"time"

	"fiatjaf.com/nostr"
	nostr2 "github.com/nbd-wtf/go-nostr"
)

// the tests' switches, put back after
func coverSwitches(t *testing.T) {
	t.Helper()
	oldLens, oldSee, oldMean, oldLate, oldMost := coverLens, coverSeeOff, coverMean, coverLate, coverDayMost
	oldWarm, oldRoom, oldNow := coverWarmOnly, coverPubRoom, coverNow
	if os.Getenv("COVERLEN_OFF") == "1" {
		coverLens[0] = 1331
	}
	coverSeeOff = os.Getenv("COVERSEE_OFF") == "1"
	if os.Getenv("COVERLATE_OFF") == "1" {
		coverLate = 1000 * time.Hour
	}
	coverReset()
	cover.Lock()
	cover.contentLen = [3]int{}
	cover.Unlock()
	t.Cleanup(func() {
		coverReset()
		coverLens, coverSeeOff, coverMean, coverLate, coverDayMost = oldLens, oldSee, oldMean, oldLate, oldMost
		coverWarmOnly, coverPubRoom, coverNow = oldWarm, oldRoom, oldNow
		cover.Lock()
		cover.contentLen = [3]int{}
		coverDropHook = nil
		cover.Unlock()
	})
}

// a dummy is the size of a real message of the same size, field by field:
// from a v3 pair and a v4 pair alike, every time
func TestCoverWrapIsTheSizeOfARealOne(t *testing.T) {
	coverSwitches(t)
	me, peer := newXid(t), newXid(t)
	var seed [32]byte
	copy(seed[:], strings.Repeat("s", 32))
	v3 := convPair{ident: mainIdent, me: peer, peer: me.pub}
	v4 := convPair{ident: mainIdent, me: peer, peer: me.pub, seed: &seed}
	// the address the dummy goes to: mine for that pair
	_, rcv3, err := nip17RcvAddressAs(me, peer.pub)
	if err != nil {
		t.Fatal(err)
	}
	_, rcv4, err := v4RcvAddress(phonePair(me, peer.pub, seed[:]))
	if err != nil {
		t.Fatal(err)
	}
	// a real plain message's wire per size (wire_pad_test.go padSizes)
	real := []int{1200, 3760, 14000}
	for i := range coverLens {
		for _, p := range []struct {
			name string
			c    convPair
			rcv  string
		}{{"v3", v3, rcv3}, {"v4", v4, rcv4}} {
			for try := 0; try < 8; try++ {
				want, err := p.c.wrap(strings.Repeat("A", real[i]))
				if err != nil {
					t.Fatal(err)
				}
				got, err := coverWrap(me, p.rcv, i)
				if err != nil {
					t.Fatal(err)
				}
				if len(got.String()) != len(want.String()) || len(got.Content) != len(want.Content) {
					t.Fatalf("size %d %s: dummy %d bytes (content %d), real %d (content %d)",
						i, p.name, len(got.String()), len(got.Content), len(want.String()), len(want.Content))
				}
				if got.Kind != want.Kind || len(got.PubKey) != 64 || len(got.Sig) != len(want.Sig) {
					t.Fatalf("size %d %s: kind %d key %d", i, p.name, got.Kind, len(got.PubKey))
				}
				if keys(got.Tags) != keys(want.Tags) {
					t.Fatalf("size %d %s: tags %s, real %s", i, p.name, keys(got.Tags), keys(want.Tags))
				}
				if got.Tags.GetFirst([]string{"p"}).Value() != p.rcv {
					t.Fatalf("size %d %s: not to my own address", i, p.name)
				}
				coverStampsLikeReal(t, got)
				// never a slice's size: the relay keeps those a week
				if len(got.Content) > 40000 {
					t.Fatalf("size %d: content %d is a slice's", i, len(got.Content))
				}
			}
		}
	}
}

func keys(tags nostr2.Tags) string {
	var k []string
	for _, tg := range tags {
		k = append(k, tg[0]+":"+strconv.Itoa(len(tg[1])))
	}
	return strings.Join(k, ",")
}

// the wrap's stamp up to ten hours back, the expiration two weeks and up to
// a day on, as wrapExpiry and wrapSeal give a real one
func coverStampsLikeReal(t *testing.T, gw nostr2.Event) {
	t.Helper()
	now := time.Now().Unix()
	if at := int64(gw.CreatedAt); at > now+1 || at < now-600*60-1 {
		t.Fatalf("stamp %d s off now", now-at)
	}
	exp, err := strconv.ParseInt(gw.Tags.GetFirst([]string{"expiration"}).Value(), 10, 64)
	if err != nil {
		t.Fatal(err)
	}
	if d := exp - now; d < int64(wrapKeep/time.Second)-1 || d > int64((wrapKeep+wrapKeepSpread)/time.Second)+1 {
		t.Fatalf("expiration %d s on", d)
	}
}

// two stores, a few contacts listened on, the route up, cover on, the live
// set placed. what the test reads: the stand-ins and the contacts' addresses
type coverRig struct {
	a, b   *relayStandIn
	socks  *socksStandIn
	l      lanesUp
	cancel context.CancelFunc
}

func newCoverRig(t *testing.T, contacts int) *coverRig {
	t.Helper()
	coverSwitches(t)
	log.SetOutput(io.Discard)
	t.Cleanup(func() { log.SetOutput(os.Stderr) })
	setRotation(t, 100, 0, 4, 2*time.Second)
	r := &coverRig{socks: newSocksStandIn(t), a: newRelayStandIn(t, 0), b: newRelayStandIn(t, 0)}
	for _, s := range []*relayStandIn{r.a, r.b} {
		s.keep, s.relayOut = true, true
	}
	useStandIns(t, modePrivate, r.socks, r.a, r.b)
	old := secondRelayHost.get()
	secondRelayHost.put(strings.TrimPrefix(r.b.url(), "ws://"))
	t.Cleanup(func() { secondRelayHost.put(old) })
	statusForTest(t, "reachable")
	routeNoteOK()
	shortTurns(t)
	freshInbox(t)
	ctx, cancel := context.WithCancel(context.Background())
	r.cancel = cancel
	t.Cleanup(cancel)
	r.l = startLanes(t, ctx, contacts, 0)
	waitFor(t, "every contact live on our first store", 20*time.Second, func() bool {
		for _, a := range r.l.contacts {
			if openOn(r.a, a) < 1 || !rotAddrLive(a) {
				return false
			}
		}
		return true
	})
	routeNoteOK()
	cover.Lock()
	cover.on = true
	cover.Unlock()
	return r
}

// one dummy, its publish done
func coverOne(t *testing.T) {
	t.Helper()
	coverFire()
	waitFor(t, "the dummy's publish over", 20*time.Second, func() bool { return !coverBusyNow() })
}

// the wraps a store took, by address
func takenBy(s *relayStandIn) []nostr.Event {
	s.mu.Lock()
	defer s.mu.Unlock()
	return slices.Clone(s.events)
}

// a dummy goes to one of my own addresses on both stores, comes back on its
// runner, is kept as seen like a message, and never reaches the app: not on
// the poll, not after a restart, not on a phone with no seen list
func TestCoverIsFetchedKeptAndNeverPolled(t *testing.T) {
	r := newCoverRig(t, 3)
	coverOne(t)
	sent, dropped, _, drops := coverCounts()
	if sent != 1 {
		t.Fatalf("sent %d, dropped %d %v", sent, dropped, drops)
	}
	evs := takenBy(r.a)
	if len(evs) != 1 || len(takenBy(r.b)) != 1 {
		t.Fatalf("stores took %d and %d", len(evs), len(takenBy(r.b)))
	}
	ev := evs[0]
	to := wrapAddr(ev)
	if !slices.Contains(r.l.contacts, to) {
		t.Fatal("the dummy went to an address not mine")
	}
	waitFor(t, "the dummy fetched back", 10*time.Second, func() bool {
		_, _, f, _ := coverCounts()
		return f >= 1
	})
	time.Sleep(500 * time.Millisecond)
	if p := nostrPoll(); p != "" {
		t.Fatalf("the app was handed %q", p)
	}
	_, _, fetched, _ := coverCounts()
	if fetched != 1 {
		t.Fatalf("kept %d times (the second store's copy is a repeat)", fetched)
	}
	seenPath, _ := addressFiles(to)
	if !loadSeen(seenPath).handed(ev.ID) {
		t.Fatal("not kept as seen")
	}
	// a restart: the stored copy comes in the catch-up and is a repeat
	r.cancel()
	runnersGone(t)
	ctx, cancel := context.WithCancel(context.Background())
	defer cancel()
	go nostrSubscribeRunner(ctx, hex.EncodeToString(r.l.peers[0].pub[:]), mainPair(r.l.peers[0].pub), r.l.contacts[0])
	i := slices.Index(r.l.contacts, to)
	go nostrSubscribeRunner(ctx, hex.EncodeToString(r.l.peers[i].pub[:]), mainPair(r.l.peers[i].pub), to)
	waitFor(t, "read again", 10*time.Second, func() bool { return everOn(r.a, to) >= 2 })
	time.Sleep(500 * time.Millisecond)
	if p := nostrPoll(); p != "" {
		t.Fatalf("after a restart the app was handed %q", p)
	}
	cancel()
	runnersGone(t)
	// a phone with no seen list (a restore): opened, seen as a dummy, kept
	setSavedDataDir(t.TempDir())
	ctx2, cancel2 := context.WithCancel(context.Background())
	defer cancel2()
	go nostrSubscribeRunner(ctx2, hex.EncodeToString(r.l.peers[i].pub[:]), mainPair(r.l.peers[i].pub), to)
	waitFor(t, "kept again on a fresh list", 10*time.Second, func() bool {
		_, _, f, _ := coverCounts()
		return f >= 2
	})
	if p := nostrPoll(); p != "" {
		t.Fatalf("a fresh list handed the app %q", p)
	}
}

// an engine that does not know the cover key (0.6.3) refuses the seal as
// not the peer's: dropped, never handed on
func TestCoverIsRefusedByAnEngineWithoutIt(t *testing.T) {
	coverSwitches(t)
	me, peer := newXid(t), newXid(t)
	_, rcv, err := nip17RcvAddressAs(me, peer.pub)
	if err != nil {
		t.Fatal(err)
	}
	gw, err := coverWrap(me, rcv, 0)
	if err != nil {
		t.Fatal(err)
	}
	if _, _, err := nip17UnwrapAsStamped(me, peer.pub, gw); err != errCoverWrap && !coverSeeOff {
		t.Fatalf("mine: %v", err)
	}
	coverSeeOff = true
	_, _, err = nip17UnwrapAsStamped(me, peer.pub, gw)
	if err == nil || err == errCoverWrap {
		t.Fatalf("without the cover key: %v", err)
	}
	coverSeeOff = false
	// the peer, who can read my address, opens nothing of it either
	if _, _, err := nip17UnwrapAsStamped(peer, me.pub, gw); err == nil || err == errCoverWrap {
		t.Fatalf("the peer: %v", err)
	}
}

// what a dummy opens is what one real send to one more chat opens: one
// socket per store entry, under the everyday name, publishing to one
// address, no subscription on it. never two dummies at once
func TestCoverOpensWhatARealSendOpens(t *testing.T) {
	r := newCoverRig(t, 2)
	// the publish sockets to addr on both stores
	pubConns := func(addr string) []siConn {
		var out []siConn
		for _, s := range []*relayStandIn{r.a, r.b} {
			for _, c := range s.snapshot() {
				if c.published[addr] {
					out = append(out, c)
				}
			}
		}
		return out
	}
	coverOne(t)
	evs := takenBy(r.a)
	if len(evs) != 1 {
		t.Fatalf("%d wraps", len(evs))
	}
	dummy := pubConns(wrapAddr(evs[0]))
	// a real send to someone new, as the app makes it
	stranger := newXid(t)
	if res := nostrSend(mainIdent, hex.EncodeToString(stranger.pub[:]), strings.Repeat("A", 1200)); res != "ok" {
		t.Fatal(res)
	}
	theirs, err := mainPair(stranger.pub).theirAddress()
	if err != nil {
		t.Fatal(err)
	}
	waitAccepted(t, 2, r.a, r.b)
	real := pubConns(theirs)
	if len(dummy) != len(real) || len(dummy) != 2 {
		t.Fatalf("a dummy opened %d publish sockets, a real send %d (want one per store entry, 2)", len(dummy), len(real))
	}
	for i, c := range append(slices.Clone(dummy), real...) {
		n, _ := r.socks.nameOf(c.remote)
		if n != laneName(laneEveryday) {
			t.Fatalf("socket %d not under the everyday name", i)
		}
		if len(c.subIDs) > 0 || len(c.published) != 1 {
			t.Fatalf("socket %d: %d subscriptions, %d addresses", i, len(c.subIDs), len(c.published))
		}
	}
	// one on its way: the next is dropped
	cover.Lock()
	cover.busy = true
	cover.Unlock()
	coverFire()
	cover.Lock()
	cover.busy = false
	cover.Unlock()
	if _, _, _, d := coverCounts(); d["busy"] != 1 {
		t.Fatalf("drops %v", d)
	}
}

// every gate drops the dummy and sends nothing
func TestCoverGatesDropIt(t *testing.T) {
	r := newCoverRig(t, 2)
	for _, g := range []struct {
		why string
		set func() func()
	}{
		{"off", func() func() {
			cover.Lock()
			cover.on = false
			cover.Unlock()
			return func() { cover.Lock(); cover.on = true; cover.Unlock() }
		}},
		{"route", func() func() {
			transportMode.Store(modeBalanced)
			return func() { transportMode.Store(modePrivate) }
		}},
		{"public", func() func() {
			setRelays([]string{r.a.url(), r.b.url(), "wss://nos.lol"})
			return func() { setRelays([]string{r.a.url(), r.b.url()}) }
		}},
		{"offline", func() func() {
			statusMu.Lock()
			torStatus = "starting"
			statusMu.Unlock()
			return func() { statusMu.Lock(); torStatus = "reachable"; statusMu.Unlock() }
		}},
		{"held", func() func() {
			sendHeld.Store(true)
			return func() { sendHeld.Store(false) }
		}},
		{"streams", func() func() {
			n := torStreamCap - torStreamOwnShare
			torStreams.Add(n)
			return func() { torStreams.Add(-n) }
		}},
		{"line", func() func() {
			old := pubCap
			pubCap = coverPubRoom - 1
			return func() { pubCap = old }
		}},
		{"line", func() func() {
			pubMu.Lock()
			w := &pubWaiter{ch: make(chan struct{})}
			pubWaiters = append(pubWaiters, w)
			pubMu.Unlock()
			return func() {
				pubMu.Lock()
				pubWaiters = slices.DeleteFunc(pubWaiters, func(x *pubWaiter) bool { return x == w })
				pubMu.Unlock()
			}
		}},
	} {
		undo := g.set()
		_, before, _, _ := coverCounts()
		coverFire()
		undo()
		_, after, _, d := coverCounts()
		if after != before+1 || d[g.why] == 0 {
			t.Fatalf("%s: drops %v", g.why, d)
		}
	}
	if sent, _, _, _ := coverCounts(); sent != 0 || len(takenBy(r.a)) != 0 {
		t.Fatalf("a closed gate sent %d", sent)
	}
	// the strict variant: no everyday socket open, no dummy
	coverWarmOnly = true
	coverFire()
	coverWarmOnly = false
	if sent, _, _, _ := coverCounts(); sent != 0 {
		t.Fatal("the strict variant sent with no everyday socket open")
	}
	// and every gate open again: it goes
	coverOne(t)
	if sent, _, _, d := coverCounts(); sent != 1 {
		t.Fatalf("sent %d, drops %v", sent, d)
	}
}

// in any 24 hours no more than the budget; a day on, room again
func TestCoverStaysInsideTheBudget(t *testing.T) {
	r := newCoverRig(t, 2)
	now := time.Now()
	coverNow = func() time.Time { return now }
	nostrMu.Lock()
	urls := nostrRelays
	nostrMu.Unlock()
	probe, err := coverWrap(testMain(), r.l.contacts[0], 0)
	if err != nil {
		t.Fatal(err)
	}
	cost := coverCost(len(probe.String()), len(ownRelays(urls)), len(storesIn(urls)))
	coverDayMost = 2*cost + cost/2
	for i := 0; i < 5; i++ {
		coverOne(t)
	}
	sent, _, _, d := coverCounts()
	if sent != 2 || d["budget"] != 3 {
		t.Fatalf("sent %d, drops %v (budget %d, a dummy %d)", sent, d, coverDayMost, cost)
	}
	if n := len(takenBy(r.a)); n != 2 {
		t.Fatalf("the store took %d", n)
	}
	now = now.Add(coverDay)
	coverOne(t)
	if sent, _, _, _ := coverCounts(); sent != 3 {
		t.Fatal("no room a day later")
	}
	// the budget the app ships with: 2 MB a day holds the mean's draws
	perDay := float64(24*time.Hour) / float64(30*time.Minute)
	if perDay*float64(cost) > float64(2<<20) {
		t.Fatalf("%.0f dummies a day at %d bytes is past 2 MB", perDay, cost)
	}
	t.Logf("a smallest dummy costs %d bytes on the wire: %.2f MB a day at the 30 min mean", cost, perDay*float64(cost)/1e6)
}

// the gaps are memoryless (exponential), and the dummies' moments sit
// anywhere against the 90 s ping and the quiet timers' 56-94 s draws: no
// pattern a relay could pair a send stream with a batch socket by
func TestCoverTimingIsMemorylessAndApartFromThePings(t *testing.T) {
	coverSwitches(t)
	coverMean = time.Second
	const n = 20000
	gaps := make([]float64, n)
	cover.Lock()
	for i := range gaps {
		if os.Getenv("COVERGAP_FIXED") == "1" {
			gaps[i] = 0.8 + 0.4*cover.rnd.Float64()
		} else {
			gaps[i] = coverGapLocked().Seconds()
		}
	}
	cover.Unlock()
	// ks against exp(1)
	if d := ksStat(gaps, func(x float64) float64 { return 1 - math.Exp(-x) }); d > 1.63/math.Sqrt(n) {
		t.Fatalf("gaps are not exponential: ks %.4f", d)
	}
	// the moments at a 30 min mean, against a 90 s ping and a quiet timer
	// drawn 56-94 s at each probe, as on a socket
	at := 0.0
	var ping, quiet []float64
	nextQuiet, lastQuiet := 0.0, 0.0
	for _, g := range gaps {
		at += g * 1800
		ping = append(ping, math.Mod(at, 90)/90)
		for nextQuiet < at {
			lastQuiet = nextQuiet
			nextQuiet += 56 + 38*float64(len(quiet)%7)/6
		}
		quiet = append(quiet, (at-lastQuiet)/(nextQuiet-lastQuiet))
	}
	for name, xs := range map[string][]float64{"ping": ping, "quiet timer": quiet} {
		if d := ksStat(xs, func(x float64) float64 { return x }); d > 1.63/math.Sqrt(n) {
			t.Fatalf("dummies line up with the %s: ks %.4f", name, d)
		}
	}
}

// the kolmogorov-smirnov distance of xs from cdf
func ksStat(xs []float64, cdf func(float64) float64) float64 {
	s := slices.Clone(xs)
	sort.Float64s(s)
	d := 0.0
	for i, x := range s {
		f := cdf(x)
		d = max(d, math.Abs(f-float64(i)/float64(len(s))), math.Abs(float64(i+1)/float64(len(s))-f))
	}
	return d
}

// a draw that comes due across a sleep is dropped, never sent on the wake
// with the pings; one on time goes
func TestCoverDropsADrawThatCameAcrossASleep(t *testing.T) {
	coverSwitches(t)
	coverMean = 300 * time.Millisecond
	var slept time.Duration
	var mu = make(chan struct{}, 1)
	mu <- struct{}{}
	coverNow = func() time.Time {
		<-mu
		defer func() { mu <- struct{}{} }()
		return time.Now().Add(slept)
	}
	whys := make(chan string, 64)
	coverDropHook = func(why string) { whys <- why }
	coverSet(true)
	// a draw on time: through the late check to the gates (cover is on, the
	// route is not: "route" or "offline", never "late")
	first := <-whys
	if first == "late" {
		t.Fatal("a draw on time was taken for one after a sleep")
	}
	// the phone sleeps: the wall clock jumps past the draw due now. a draw
	// made before a jump is late when it fires; one made just after the
	// jump is not, so the clock jumps again until a late one comes
	late := false
	for i := 0; i < 6 && !late; i++ {
		<-mu
		slept += time.Hour
		mu <- struct{}{}
		select {
		case got := <-whys:
			late = got == "late"
		case <-time.After(10 * time.Second):
			t.Fatal("no draw after the sleep")
		}
	}
	coverSet(false)
	if !late {
		t.Fatal("every draw across a sleep went to the gates")
	}
}

// only live units are targets; a rotated unit, a hidden chat and an
// address nobody listens on never are
func TestCoverTargetsOnlyLiveUnits(t *testing.T) {
	coverSwitches(t)
	log.SetOutput(io.Discard)
	t.Cleanup(func() { log.SetOutput(os.Stderr) })
	setRotation(t, 1, 0, 4, 2*time.Second)
	socks := newSocksStandIn(t)
	own := newRelayStandIn(t, 0)
	useStandIns(t, modePrivate, socks, own)
	shortTurns(t)
	freshInbox(t)
	ctx, cancel := context.WithCancel(context.Background())
	defer cancel()
	// 16 contacts: 2 batches of 8, one live and one rotated, and the hidden
	// chat's unit rotated too
	l := startLanes(t, ctx, 16, 0)
	hiddenPeer := newXid(t)
	_, hiddenRcv, err := nip17RcvAddressAs(testMain(), hiddenPeer.pub)
	if err != nil {
		t.Fatal(err)
	}
	go nostrSubscribeRunner(asHidden(ctx), hex.EncodeToString(hiddenPeer.pub[:]), mainPair(hiddenPeer.pub), hiddenRcv)
	waitFor(t, "units placed", 20*time.Second, func() bool {
		live, rotated, _ := rotCounts()
		return live == 1 && rotated == 2
	})
	cover.Lock()
	if cover.addrs[hiddenRcv] != 0 {
		cover.Unlock()
		t.Fatal("a hidden chat's address is a target")
	}
	picked := map[string]int{}
	for i := 0; i < 400; i++ {
		if a := coverTargetLocked(); a != "" {
			picked[a]++
		}
	}
	cover.Unlock()
	if len(picked) == 0 {
		t.Fatal("no target")
	}
	for a := range picked {
		if !rotAddrLive(a) {
			t.Fatal("a rotated unit's address was picked")
		}
	}
	if len(picked) != 8 {
		t.Fatalf("%d of the live unit's 8 addresses picked in 400 draws", len(picked))
	}
	cancel()
	runnersGone(t)
	cover.Lock()
	left := len(cover.addrs)
	cover.Unlock()
	if left != 0 {
		t.Fatalf("%d addresses still targets after their runners ended", left)
	}
	_ = l
}

// the sizes follow what this phone's mailboxes got, the text sizes only;
// with nothing heard, the smallest
func TestCoverSizesFollowWhatArrived(t *testing.T) {
	coverSwitches(t)
	coverJoin("aa")
	cover.Lock()
	for i := 0; i < 100; i++ {
		if s := coverSizeLocked(); s != 0 {
			cover.Unlock()
			t.Fatalf("size %d with nothing heard", s)
		}
	}
	lens := coverContentLensLocked()
	cover.Unlock()
	for i := 0; i < 70; i++ {
		coverHeard("aa", lens[0])
	}
	for i := 0; i < 30; i++ {
		coverHeard("aa", lens[1])
	}
	// a slice and an address not mine count for nothing
	coverHeard("aa", 70000)
	coverHeard("bb", lens[2])
	cover.Lock()
	var got [3]int
	for i := 0; i < 10000; i++ {
		got[coverSizeLocked()]++
	}
	cover.Unlock()
	if got[2] != 0 || math.Abs(float64(got[1])/10000-0.3) > 0.03 {
		t.Fatalf("sizes drawn %v, want about 70/30/0", got)
	}
}

// each of my mailboxes has a cover key of its own: a contact reading ours
// cannot tie its dummies to another mailbox's
func TestCoverKeyIsPerMailbox(t *testing.T) {
	coverSwitches(t)
	me := newXid(t)
	_, a, err := coverKeyOf(me, strings.Repeat("a", 64))
	if err != nil {
		t.Fatal(err)
	}
	_, b, _ := coverKeyOf(me, strings.Repeat("b", 64))
	_, a2, _ := coverKeyOf(me, strings.Repeat("a", 64))
	_, other, _ := coverKeyOf(newXid(t), strings.Repeat("a", 64))
	if a == b || a != a2 || a == other {
		t.Fatal("cover keys not one per identity and mailbox")
	}
}
