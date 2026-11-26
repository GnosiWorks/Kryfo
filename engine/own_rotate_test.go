// SPDX-License-Identifier: GPL-3.0-or-later
package main

import (
	"context"
	"encoding/hex"
	"fmt"
	"math"
	"net"
	"os"
	"slices"
	"sort"
	"strconv"
	"testing"
	"time"

	"fiatjaf.com/nostr"
)

// the rotation's knobs for one test, and a clean slate
func setRotation(t *testing.T, cap, extra int, rate float64, roundMin time.Duration) {
	t.Helper()
	rot.Lock()
	oc, oe, orr, om, ost, osm, ob := ownLiveCap, ownLiveExtra, rotVisitRate, rotRoundMin, rotSettle, rotSettleMax, rotBurst
	ownLiveCap, ownLiveExtra, rotVisitRate, rotRoundMin = cap, extra, rate, roundMin
	rotSettle, rotSettleMax = 200*time.Millisecond, 3*time.Second
	rot.Unlock()
	rotReset()
	t.Cleanup(func() {
		rot.Lock()
		ownLiveCap, ownLiveExtra, rotVisitRate, rotRoundMin = oc, oe, orr, om
		rotSettle, rotSettleMax, rotBurst = ost, osm, ob
		rotNow = time.Now
		rotVisitHook = nil
		rot.Unlock()
		rotReset()
	})
}

// a fake clock for the schedule tests
type rotClock struct{ now time.Time }

func (c *rotClock) use(t *testing.T) {
	t.Helper()
	c.now = time.Unix(1_800_000_000, 0)
	rot.Lock()
	rotNow = func() time.Time { return c.now }
	rot.Unlock()
}

// n units joined at once, unit i heard at heard(i)
func joinUnits(n int, heard func(i int) int64) []*rotUnit {
	var us []*rotUnit
	for i := 0; i < n; i++ {
		lane := laneEveryday + ":0:" + strconv.Itoa(i)
		us = append(us, rotJoin(lane, "addr-"+strconv.Itoa(i), heard(i), false))
	}
	return us
}

// the run's count is in on the fake clock
func settleUnits(c *rotClock) {
	c.now = c.now.Add(rotSettleMax + time.Second)
	rotDecide()
}

// up to the cap nothing changes: every batch live, no visit ever
func TestEveryBatchStaysLiveUpToTheCap(t *testing.T) {
	setRotation(t, 100, 16, 0.75, 30*time.Second)
	c := &rotClock{}
	c.use(t)
	us := joinUnits(100, func(i int) int64 { return 0 })
	// before the count is in, every unit reads live
	for _, u := range us {
		if live, _, placed := rotPlace(u); !live || placed == nil {
			t.Fatal("a unit is not live while the run counts")
		}
	}
	settleUnits(c)
	for i, u := range us {
		if live, _, _ := rotPlace(u); !live {
			t.Fatalf("unit %d of 100 rotates with the cap at 100", i)
		}
	}
	rot.Lock()
	looping := rot.looping
	rot.Unlock()
	if live, rotated, _ := rotCounts(); live != 100 || rotated != 0 || looping {
		t.Fatalf("live %d rotated %d loop %v, want 100 live and no loop", live, rotated, looping)
	}
}

// past the cap the pinned chats and the latest heard keep their sockets
func TestPastTheCapTheLatestHeardStayLive(t *testing.T) {
	setRotation(t, 100, 16, 0.75, 30*time.Second)
	c := &rotClock{}
	c.use(t)
	// heard: unit i at second i, so the newest are the highest
	us := joinUnits(150, func(i int) int64 { return int64(1000 + i) })
	livePin([]string{"addr-3"})
	t.Cleanup(func() { livePin(nil) })
	settleUnits(c)
	var liveIdx []int
	for i, u := range us {
		if rotLive(u) {
			liveIdx = append(liveIdx, i)
		}
	}
	if len(liveIdx) != 100 {
		t.Fatalf("%d live, want 100", len(liveIdx))
	}
	if !slices.Contains(liveIdx, 3) {
		t.Fatal("the pinned chat's batch rotates")
	}
	// the pinned one took a place: the newest 99 have the rest
	for i := 51; i < 150; i++ {
		if !slices.Contains(liveIdx, i) {
			t.Fatalf("unit %d (heard among the newest) rotates", i)
		}
	}
	// a runner of a unit placed already gets the same answer
	for i, u := range us {
		live, _, _ := rotPlace(u)
		if live != slices.Contains(liveIdx, i) {
			t.Fatalf("unit %d reads %v on a second look", i, live)
		}
	}
}

// the schedule on a fake clock: visits keep to the budget, every rotated
// unit is visited each round, and the worst gap between two visits of one
// unit is what a quiet contact waits at most, before the visit's own cost
func rotSchedule(t *testing.T, units int, mode string) (worst, round time.Duration, perMin float64) {
	t.Helper()
	old := currentMode()
	transportMode.Store(mode)
	t.Cleanup(func() { transportMode.Store(old) })
	setRotation(t, 100, 16, 0.75, 30*time.Second)
	c := &rotClock{}
	c.use(t)
	us := joinUnits(units, func(i int) int64 { return int64(i) })
	settleUnits(c)
	rot.Lock()
	round = rotRoundLocked()
	rot.Unlock()
	visits := map[string][]time.Time{}
	var all []time.Time
	rot.Lock()
	rotVisitHook = func(lane string, at time.Time) {
		visits[lane] = append(visits[lane], at)
		all = append(all, at)
	}
	rot.Unlock()
	start := c.now
	end := start.Add(12 * round)
	for c.now.Before(end) {
		rot.Lock()
		u, wait, idle := rotStepLocked(c.now)
		// what a visit's runners do: done at once on the fake clock
		if u != nil {
			u.inVisit = 0
		}
		rot.Unlock()
		if idle {
			t.Fatal("the loop went idle with units rotating")
		}
		if u == nil {
			c.now = c.now.Add(max(wait, time.Millisecond))
		}
	}
	rotated := 0
	for _, u := range us {
		if rotLive(u) {
			continue
		}
		rotated++
		vs := visits[u.lane]
		if len(vs) < 8 {
			t.Fatalf("a rotated unit was visited %d times in 12 rounds", len(vs))
		}
		// from its first visit on: before that the start's own dial read it
		for i := 1; i < len(vs); i++ {
			worst = max(worst, vs[i].Sub(vs[i-1]))
		}
	}
	// the budget: no 60 s window with more than the rate's visits and the burst
	sort.Slice(all, func(i, j int) bool { return all[i].Before(all[j]) })
	most := 0
	for i := range all {
		j := sort.Search(len(all), func(k int) bool { return !all[k].Before(all[i].Add(time.Minute)) })
		most = max(most, j-i)
	}
	if lim := int(math.Ceil(rotRate()*60 + rotBurst)); most > lim {
		t.Fatalf("%d visits in one minute, the budget is %d", most, lim)
	}
	t.Logf("%d units, %d rotated: round %s, worst gap %s, at most %d visits in a minute (%.2f a second, %.1f onion sockets)",
		units, rotated, round.Round(time.Second), worst.Round(time.Second), most, float64(most)/60, 2*float64(most)/60)
	return worst, round, float64(most) / 60
}

// the visit itself on a real tor, measured (round 2b, TestRotationCosts): a
// new circuit to an onion, p90 10.6 s, and the catch-up's ask after it
const rotVisitP90 = 10600*time.Millisecond + time.Second

func TestAQuietContactsWorstDelayAt1000(t *testing.T) {
	// 1000 contacts: 125 batches, 25 past the cap
	worst, round, _ := rotSchedule(t, 125, modePrivate)
	total := worst + rotVisitP90
	t.Logf("1000 contacts: a quiet contact's message waits at most %s (schedule %s + a p90 visit %s), round %s",
		total.Round(time.Second), worst.Round(time.Second), rotVisitP90, round.Round(time.Second))
	if total > time.Minute {
		t.Fatalf("worst case %s at 1000 contacts, the target is under a minute", total)
	}
}

func TestAQuietContactsWorstDelayAt2000(t *testing.T) {
	// 2000 contacts: 250 batches, 150 past the cap
	worst, round, _ := rotSchedule(t, 250, modePrivate)
	total := worst + rotVisitP90
	t.Logf("2000 contacts: a quiet contact's message waits at most %s (schedule %s + a p90 visit %s), round %s",
		total.Round(time.Second), worst.Round(time.Second), rotVisitP90, round.Round(time.Second))
	// the round is the budget's: 150 / (0.75 x 0.9) = 222 s, 15 % either way
	if worst > round*125/100 {
		t.Fatalf("worst gap %s, round %s", worst, round)
	}
}

// fast: the same cap, visits over direct sockets at 1.5 a second (no
// circuit to build, a tls handshake each)
func TestAQuietContactsWorstDelayOnFast(t *testing.T) {
	for _, units := range []int{125, 250} {
		worst, round, _ := rotSchedule(t, units, modeBalanced)
		t.Logf("fast, %d contacts: a quiet contact's message waits at most %s (schedule %s + a direct visit ~1 s), round %s",
			units*8, (worst + time.Second).Round(time.Second), worst.Round(time.Second), round.Round(time.Second))
		if worst > round*125/100 {
			t.Fatalf("worst gap %s, round %s", worst, round)
		}
	}
}

// a chat opened in a rotated unit goes live, up to the extra places; past
// them it is read now and stays rotated
func TestAnOpenedChatInARotatedBatchGoesLive(t *testing.T) {
	setRotation(t, 2, 1, 0.75, 30*time.Second)
	c := &rotClock{}
	c.use(t)
	us := joinUnits(5, func(i int) int64 { return int64(10 - i) })
	settleUnits(c)
	if !rotLive(us[0]) || !rotLive(us[1]) || rotLive(us[2]) {
		t.Fatal("the newest two are not the live ones")
	}
	var began []string
	rot.Lock()
	rotVisitHook = func(lane string, at time.Time) { began = append(began, lane) }
	rot.Unlock()
	_, visit, _ := rotPlace(us[3])
	rotActive(us[3].lane)
	if !rotLive(us[3]) || !isClosed(visit) {
		t.Fatal("the opened chat's batch did not go live at once")
	}
	_, visit, _ = rotPlace(us[4])
	rotActive(us[4].lane)
	if rotLive(us[4]) {
		t.Fatal("a second opened chat went live past the one extra place")
	}
	if !isClosed(visit) {
		t.Fatal("the second opened chat was not read at once")
	}
	if live, _, _ := rotCounts(); live != 3 {
		t.Fatalf("%d live, want the cap and one extra", live)
	}
	if len(began) != 2 {
		t.Fatalf("visits begun %v", began)
	}
}

// someone just added is live whatever the count
func TestJustAddedIsLiveOnOurRelayPastTheCap(t *testing.T) {
	setRotation(t, 2, 0, 0.75, 30*time.Second)
	c := &rotClock{}
	c.use(t)
	joinUnits(4, func(i int) int64 { return 0 })
	settleUnits(c)
	u := rotJoin(laneEveryday+":0:99", "new", 0, true)
	if live, _, _ := rotPlace(u); !live {
		t.Fatal("a fresh contact's batch rotates")
	}
}

// a check-in reads every rotated unit at once, past the budget
func TestACheckInReadsEveryRotatedUnit(t *testing.T) {
	setRotation(t, 2, 0, 0.75, 30*time.Second)
	c := &rotClock{}
	c.use(t)
	us := joinUnits(12, func(i int) int64 { return int64(-i) })
	settleUnits(c)
	// the start's first visits spent, the budget empty
	rot.Lock()
	rot.tokens = 0
	for _, u := range us {
		u.due = c.now.Add(time.Hour)
	}
	rot.Unlock()
	rotCheckIn()
	n := 0
	for {
		rot.Lock()
		u, _, _ := rotStepLocked(c.now)
		rot.Unlock()
		if u == nil {
			break
		}
		n++
	}
	if n != 10 {
		t.Fatalf("%d rotated units read at the check-in's start, want all 10", n)
	}
}

// a visit takes a new socks name: tor keeps no idle onion circuit for it
func TestAVisitTakesANewSocksName(t *testing.T) {
	setRotation(t, 0, 0, 0.75, 30*time.Second)
	c := &rotClock{}
	c.use(t)
	u := rotJoin(laneEveryday+":0:1", "a", 0, false)
	settleUnits(c)
	before := laneName(u.lane)
	rot.Lock()
	rotBeginLocked(u, c.now)
	rot.Unlock()
	if after := laneName(u.lane); after == before {
		t.Fatal("the visit kept the lane's socks name")
	}
}

// the clearnet name of a rotated address: it stands by through the onion's
// visit and comes in only when the onion fails it
func TestAVisitsClearnetNameStandsBy(t *testing.T) {
	old := clearnetGrace
	clearnetGrace = 300 * time.Millisecond
	t.Cleanup(func() { clearnetGrace = old })
	w := &onionWay{since: time.Now().Add(-time.Hour), c: make(chan struct{})}
	at := time.Now()
	w.visitBegin(at)
	go func() {
		time.Sleep(50 * time.Millisecond)
		w.set(wayUp)
	}()
	if !w.standByVisit(context.Background(), nil) {
		t.Fatal("the clearnet name dialled while the onion's visit came up")
	}
	// the onion's next visit: trying again from its own start
	w.visitBegin(at.Add(time.Minute))
	// the same visit seen by the other entry changes nothing
	w.set(wayUp)
	w.visitBegin(at.Add(time.Minute))
	if st, _, _ := w.get(); st != wayUp {
		t.Fatal("a second look at the same visit set the onion trying again")
	}
	w.visitBegin(at.Add(2 * time.Minute))
	go func() {
		time.Sleep(50 * time.Millisecond)
		w.set(wayDown)
	}()
	if w.standByVisit(context.Background(), nil) {
		t.Fatal("the clearnet name stood by while the onion failed its visit")
	}
}

// through the socks stand-in, past the cap: the live batches hold their
// sockets, the rotated ones open, read and close, each visit under a new
// socks name, and a wrap to a quiet contact comes within the round.
// ROT_OFF=1: the cap out of the way, as dev-062 is
func TestRotatedBatchesVisitOurRelay(t *testing.T) {
	rotatedBatchesVisit(t, modePrivate)
}

// fast's direct sockets rotate the same way (the redmi on fast: 159 sockets)
func TestRotatedBatchesVisitOurRelayOnFast(t *testing.T) {
	rotatedBatchesVisit(t, modeFast)
}

func rotatedBatchesVisit(t *testing.T, mode string) {
	cap := 2
	if os.Getenv("ROT_OFF") == "1" {
		cap = 1 << 20
	}
	setRotation(t, cap, 0, 4, 2*time.Second)
	socks := newSocksStandIn(t)
	own := newRelayStandIn(t, 0)
	if mode == modePrivate {
		useStandIns(t, modePrivate, socks, own)
	} else {
		useStandIns(t, mode, nil, own)
	}
	shortTurns(t)
	freshInbox(t)
	ctx, cancel := context.WithCancel(context.Background())
	defer cancel()
	// 40 contacts: 5 batches of 8
	l := startLanes(t, ctx, 40, 0)
	byLane := map[string][]int{}
	for i, a := range l.contacts {
		lane := receiveLane(mainIdent, a)
		byLane[lane] = append(byLane[lane], i)
	}
	if len(byLane) != 5 {
		t.Fatalf("%d batches", len(byLane))
	}
	// every address read once at the start
	waitFor(t, "every address read at the start", 20*time.Second, func() bool {
		for _, a := range l.contacts {
			if everOn(own, a) < 1 {
				return false
			}
		}
		return true
	})
	// a few rounds: the sockets held at any look, by batch
	most, looks, allHeld := 0, 0, 0
	end := time.Now().Add(8 * time.Second)
	for time.Now().Before(end) {
		held := 0
		for _, idx := range byLane {
			for _, i := range idx {
				if openOn(own, l.contacts[i]) > 0 {
					held++
					break
				}
			}
		}
		most = max(most, held)
		looks++
		if held == len(byLane) {
			allHeld++
		}
		time.Sleep(100 * time.Millisecond)
	}
	live, rotated, begun := rotCounts()
	t.Logf("batches live %d rotated %d visits %d, at most %d batches on a socket at once, all of them in %d of %d looks", live, rotated, begun, most, allHeld, looks)
	if rotated != 3 || live != 2 {
		t.Fatalf("%d live and %d rotated, want 2 and 3", live, rotated)
	}
	// the two live hold theirs, the rotated ones mostly not: with a round
	// this short their visits may meet now and then
	if allHeld*2 > looks {
		t.Fatalf("every batch held a socket in %d of %d looks, the cap is 2 live", allHeld, looks)
	}
	// a quiet contact in a rotated batch
	quiet := -1
	for _, idx := range byLane {
		if openOn(own, l.contacts[idx[0]]) == 0 {
			quiet = idx[0]
		}
	}
	if quiet < 0 {
		t.Fatal("no rotated batch found closed")
	}
	reads := everOn(own, l.contacts[quiet])
	own.store(wrapTo(t, l.peers[quiet], myXPub, "to a quiet contact"))
	sent := time.Now()
	tag := hex.EncodeToString(l.peers[quiet].pub[:])
	waitFor(t, "the quiet contact's wrap", 15*time.Second, func() bool {
		return inboxHasAt(subKey(mainIdent, tag), "to a quiet contact") || inboxHas(tag+"|to a quiet contact")
	})
	t.Logf("a quiet contact's wrap in after %s (round %s)", time.Since(sent).Round(10*time.Millisecond), rotRoundNow())
	if n := everOn(own, l.contacts[quiet]); n <= reads {
		t.Fatal("the wrap came without a visit")
	}
	// every visit under a name of its own: more names than batches
	names := map[string]bool{}
	if mode != modePrivate {
		names = nil
	}
	for _, c := range own.snapshot() {
		if names == nil {
			break
		}
		if n, ok := socks.nameOf(c.remote); ok {
			names[n] = true
		}
	}
	if names != nil && len(names) <= len(byLane) {
		t.Fatalf("%d socks names over %d batches and %d visits", len(names), len(byLane), begun)
	}
	// nothing of a visit's close reads as a loss of our relay
	if relayFailingNow(own.url()) {
		t.Fatal("our relay reads failing after the visits")
	}
}

// the round now, for the logs
func rotRoundNow() time.Duration {
	rot.Lock()
	defer rot.Unlock()
	return rotRoundLocked()
}

// the stream budget: relays not ours wait in the tor line once it is near
// full, ours never do
func TestRelaysNotOursWaitWhenTheStreamBudgetIsFull(t *testing.T) {
	torLineReset()
	t.Cleanup(torLineReset)
	transportMode.Store(modePrivate)
	t.Cleanup(func() { transportMode.Store(modeFast) })
	old := torStreams.Load()
	torStreams.Store(torStreamCap - torStreamOwnShare)
	t.Cleanup(func() { torStreams.Store(old) })
	other := &paceTicket{rank: paceRest, url: "ws://pub.example", ok: make(chan struct{}), tor: true}
	ours := &paceTicket{rank: paceRest, url: "ws://own.example", ok: make(chan struct{}), tor: true, own: true}
	torLine.Lock()
	torLine.q = append(torLine.q, other, ours)
	torRunLocked()
	torLine.Unlock()
	if !isClosed(ours.ok) {
		t.Fatal("our relay's dial waited on the stream budget")
	}
	if isClosed(other.ok) {
		t.Fatal("a relay not ours got a place with the budget full")
	}
	// a stream closes and the count is back under the room: the other goes.
	// the count itself is the process's, other tests' streams move it
	streamFreed(torStreamCap - torStreamOwnShare - 1)
	torStreams.Store(0)
	waitFor(t, "the other relay's place once a stream closed", 2*time.Second, func() bool { return isClosed(other.ok) })
	ours.done()
	other.done()
}

func TestStreamsAreCountedUntilTheyClose(t *testing.T) {
	// the count is the process's: streams of tests before this one may still
	// be closing, so it is read where it holds still
	stable := func() int64 {
		for {
			a := torStreams.Load()
			time.Sleep(50 * time.Millisecond)
			if b := torStreams.Load(); a == b {
				return b
			}
		}
	}
	for try := 0; ; try++ {
		before := stable()
		c1, c2 := countStream(nopConn{}), countStream(nopConn{})
		up := torStreams.Load() - before
		c1.Close()
		c1.Close()
		c2.Close()
		down := torStreams.Load() - before
		if up == 2 && down == 0 {
			return
		}
		if try >= 20 {
			t.Fatalf("counted %d up and %d after closing (one closed twice)", up, down)
		}
	}
}

var _ = fmt.Sprintf

// a stream that is nothing, for the counter
type nopConn struct{ net.Conn }

func (nopConn) Close() error { return nil }

// pages asked for addr, every connection's
func pagesFor(r *relayStandIn, addr string) int {
	r.mu.Lock()
	defer r.mu.Unlock()
	n := 0
	for _, c := range r.conns {
		for _, q := range c.reqs {
			if q.filter.Until != 0 && slices.Contains(q.filter.Tags["p"], addr) {
				n++
			}
		}
	}
	return n
}

// a visit asks again for the last 12 hours, as every new connection does
// (wraps are stamped up to ~10 h back; the seen ids drop the refetch). on a
// rotated address that is each visit: bounded by the window, never more
func TestAVisitAsksNoMoreThanItsWindow(t *testing.T) {
	setRotation(t, 0, 0, 4, 1500*time.Millisecond)
	socks := newSocksStandIn(t)
	own := newRelayStandIn(t, 0)
	useStandIns(t, modePrivate, socks, own)
	shortTurns(t)
	freshInbox(t)
	p := newXid(t)
	rcv := mustRcv(t, p)
	const n = 260
	for i := 0; i < n; i++ {
		own.store(wrapToAt(t, p, myXPub, "old "+strconv.Itoa(i), time.Now().Add(-time.Duration(i+1)*time.Minute)))
	}
	ctx, cancel := context.WithCancel(context.Background())
	defer cancel()
	go nostrSubscribeRunner(ctx, hex.EncodeToString(p.pub[:]), mainPair(p.pub), rcv)
	waitFor(t, "the backlog walked and three more visits", 60*time.Second, func() bool {
		return everOn(own, rcv) >= 4
	})
	pages, reads := pagesFor(own, rcv), everOn(own, rcv)
	waitFor(t, "four more visits", 60*time.Second, func() bool { return everOn(own, rcv) >= reads+4 })
	more, visits := pagesFor(own, rcv)-pages, everOn(own, rcv)-reads
	t.Logf("%d wraps in the window: %d pages over %d visits after the first walk (%d in it)", n, more, visits, pages)
	if per := float64(more) / float64(visits); per > float64(n/catchupPage+4) {
		t.Fatalf("%.1f pages a visit for %d wraps", per, n)
	}
}

// a unit nobody listens on for a moment and back (a hidden chat's runner
// started again) takes no second place: a hundred comings and goings leave
// the count where it was, and nothing rotates below the cap
func TestAUnitThatComesBackKeepsItsPlace(t *testing.T) {
	setRotation(t, 100, 0, 0.75, 30*time.Second)
	c := &rotClock{}
	c.use(t)
	us := joinUnits(5, func(i int) int64 { return 0 })
	settleUnits(c)
	lane := us[0].lane
	for i := 0; i < 150; i++ {
		rotLeave(us[0], "addr-0")
		us[0] = rotJoin(lane, "addr-0", 0, false)
		if live, _, _ := rotPlace(us[0]); !live {
			t.Fatalf("after %d comings and goings a unit rotates with 5 of a cap of 100", i+1)
		}
	}
	rot.Lock()
	taken := rot.taken
	rot.Unlock()
	if taken != 5 {
		t.Fatalf("%d places taken for 5 units", taken)
	}
	// a unit new to the run still gets a place
	if live, _, _ := rotPlace(rotJoin(laneEveryday+":0:77", "new", 0, false)); !live {
		t.Fatal("a new unit rotates below the cap")
	}
}

// a visit after one that read to its end asks from 12 h before that visit,
// not from 12 h before the anchor: the anchor is a stamp, jittered up to
// 10 h back, so each visit asked up to 10 h more than it had to. ROTSINCE_OFF=1
// shows the old window
func TestAVisitAsksFromItsLastReadNotTheAnchor(t *testing.T) {
	setRotation(t, 0, 0, 4, 1500*time.Millisecond)
	if os.Getenv("ROTSINCE_OFF") == "1" {
		rotSinceOff = true
		t.Cleanup(func() { rotSinceOff = false })
	}
	socks := newSocksStandIn(t)
	own := newRelayStandIn(t, 0)
	useStandIns(t, modePrivate, socks, own)
	shortTurns(t)
	freshInbox(t)
	p := newXid(t)
	rcv := mustRcv(t, p)
	// what came lately, stamped 9 h back as the jitter may
	for i := 0; i < 5; i++ {
		own.store(wrapToAt(t, p, myXPub, "jittered "+strconv.Itoa(i), time.Now().Add(-9*time.Hour-time.Duration(i)*time.Minute)))
	}
	ctx, cancel := context.WithCancel(context.Background())
	defer cancel()
	go nostrSubscribeRunner(ctx, hex.EncodeToString(p.pub[:]), mainPair(p.pub), rcv)
	waitFor(t, "four visits", 60*time.Second, func() bool { return everOn(own, rcv) >= 4 })
	var sinces []nostr.Timestamp
	for _, c := range own.snapshot() {
		for _, q := range c.reqs {
			f := q.filter
			if f.LimitZero || len(f.IDs) > 0 || f.Until != 0 || !slices.Contains(f.Tags["p"], rcv) {
				continue
			}
			sinces = append(sinces, f.Since)
		}
	}
	slices.Sort(sinces)
	last := sinces[len(sinces)-1]
	floor := nostr.Timestamp(time.Now().Add(-12*time.Hour - time.Minute).Unix())
	t.Logf("windows asked from %v hours ago at the latest", time.Since(time.Unix(int64(last), 0)).Hours())
	if last < floor {
		t.Fatalf("the last visit asked from %s ago, more than 12 h before it", time.Since(time.Unix(int64(last), 0)).Round(time.Minute))
	}
}
