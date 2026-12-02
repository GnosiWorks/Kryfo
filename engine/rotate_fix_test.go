// SPDX-License-Identifier: GPL-3.0-or-later
package main

import (
	"context"
	"encoding/hex"
	"encoding/json"
	mrand "math/rand/v2"
	"net"
	"path/filepath"
	"slices"
	"strconv"
	"sync/atomic"
	"testing"
	"time"

	"fiatjaf.com/nostr"
)

// the main identity's batches rotate on the everyday schedule; a hidden
// chat's unit and a decoy's are on the side: a reserve and a schedule of
// their own
func TestOnlyTheMainIdentitysBatchesRotate(t *testing.T) {
	if !rotatedLane(batchLane(contactSet(mainIdent), 3)) || rotSideLane(batchLane(contactSet(mainIdent), 3)) {
		t.Fatal("a main contact batch is not on the everyday schedule")
	}
	for _, lane := range []string{hiddenLane("rotfix-hidden"), batchLane(contactSet(1), 0), batchLane(contactSet(2), 7)} {
		if rotatedLane(lane) || !rotSideLane(lane) {
			t.Fatalf("%s is not on the side", lane)
		}
	}
	for _, lane := range []string{batchLane(openerSet(0), 0), laneFirstContact} {
		if rotatedLane(lane) || rotSideLane(lane) {
			t.Fatalf("%s rotates", lane)
		}
	}
}

// the side's knobs for one test
func setSide(t *testing.T, cap int, round time.Duration) {
	t.Helper()
	rot.Lock()
	oc, or := ownSideCap, rotSideRound
	ownSideCap, rotSideRound = cap, round
	rot.Unlock()
	t.Cleanup(func() {
		rot.Lock()
		ownSideCap, rotSideRound = oc, or
		rot.Unlock()
	})
}

// the side's units: a reserve of their own, past it a fixed round and a
// budget of their own. the main round is the main units' alone, and
// neither budget pays for the other's visits
func TestTheSideHasAReserveAndASchedule(t *testing.T) {
	oldMode := currentMode()
	transportMode.Store(modePrivate)
	t.Cleanup(func() { transportMode.Store(oldMode) })
	setRotation(t, 2, 0, 0.75, 30*time.Second)
	setSide(t, 2, 16*time.Minute)
	c := &rotClock{}
	c.use(t)
	// 60 main units: 58 rotate, 86 s, the 2 min step (with the side's
	// 40 counted in it would be 145 s, the 3 min one)
	main := joinUnits(60, func(i int) int64 { return int64(i) })
	var side []*rotUnit
	for i := 0; i < 42; i++ {
		lane := laneHidden + ":rf" + strconv.Itoa(i)
		if i == 41 {
			lane = batchLane(contactSet(1), 0)
		}
		side = append(side, rotJoin(lane, "side-"+strconv.Itoa(i), int64(i), false))
	}
	settleUnits(c)
	count := func(us []*rotUnit) (live, rotated int) {
		for _, u := range us {
			if rotLive(u) {
				live++
			} else {
				rotated++
			}
		}
		return
	}
	if l, r := count(main); l != 2 || r != 58 {
		t.Fatalf("main: %d live %d rotated, want 2 and 58", l, r)
	}
	if l, r := count(side); l != 2 || r != 40 {
		t.Fatalf("side: %d live %d rotated, want its reserve of 2 and 40", l, r)
	}
	// the side's live are its latest heard
	if !rotLive(side[41]) || !rotLive(side[40]) {
		t.Fatal("the side's reserve went to others than its latest heard")
	}
	if r := rotRoundNow(); r != 2*time.Minute {
		t.Fatalf("main round %s, want the main units' 2 min step", r)
	}
	// each budget alone: the main one empty, the side's still visits
	rot.Lock()
	for _, u := range rot.units {
		u.due = c.now.Add(time.Hour)
	}
	side[0].due = c.now
	rot.tokens = 0
	u, _, _ := rotStepLocked(c.now)
	mainLeft := rot.tokens
	rot.Unlock()
	if u != side[0] || mainLeft != 0 {
		t.Fatalf("with the main budget empty the side's due unit did not visit (%v), or paid from it (%.2f)", u != nil, mainLeft)
	}
	rot.Lock()
	rot.sideTokens = 0
	main[0].due = c.now
	side[1].due = c.now
	rot.tokens = 2
	u, _, _ = rotStepLocked(c.now)
	sideLeft := rot.sideTokens
	rot.Unlock()
	if u != main[0] || sideLeft != 0 {
		t.Fatalf("with the side's budget empty the main due unit did not visit, or paid from it (%.2f)", sideLeft)
	}
	// the side's gaps keep to its fixed round, whatever its count
	visits := map[string][]time.Time{}
	rot.Lock()
	rot.tokens, rot.sideTokens = rotBurst, rotSideBurst
	for _, u := range rot.units {
		u.due = c.now.Add(time.Duration(mrand.Int64N(int64(rotRoundOfLocked(u)) + 1)))
	}
	rotVisitHook = func(lane string, at time.Time) { visits[lane] = append(visits[lane], at) }
	rot.Unlock()
	end := c.now.Add(4 * 16 * time.Minute)
	for c.now.Before(end) {
		rot.Lock()
		u, wait, _ := rotStepLocked(c.now)
		if u != nil {
			u.inVisit = 0
		}
		rot.Unlock()
		if u == nil {
			c.now = c.now.Add(max(wait, time.Millisecond))
		}
	}
	for _, u := range side {
		if rotLive(u) {
			continue
		}
		vs := visits[u.lane]
		if len(vs) < 3 {
			t.Fatalf("a side unit visited %d times in four rounds", len(vs))
		}
		for i := 1; i < len(vs); i++ {
			if g := vs[i].Sub(vs[i-1]); g < 16*time.Minute*85/100 || g > 16*time.Minute*125/100 {
				t.Fatalf("a side unit's gap %s, its round 16 min", g)
			}
		}
	}
}

// a hidden chat in the reserve, on fast: its socket stays and goes through
// tor, no visit
func TestAHiddenChatInTheReserveStaysLiveOverTorOnFast(t *testing.T) {
	setRotation(t, 0, 0, 4, 1500*time.Millisecond)
	setSide(t, 16, 3*time.Second)
	socks := newSocksStandIn(t)
	own := newRelayStandIn(t, 0)
	useStandIns(t, modeBalanced, socks, own)
	shortTurns(t)
	freshInbox(t)
	p := newXid(t)
	rcv := mustRcv(t, p)
	ctx, cancel := context.WithCancel(context.Background())
	defer cancel()
	go nostrSubscribeRunner(alone(ctx), hex.EncodeToString(p.pub[:]), mainPair(p.pub), rcv)
	waitFor(t, "the hidden chat's socket", 20*time.Second, func() bool { return openOn(own, rcv) > 0 })
	time.Sleep(6 * time.Second)
	if openOn(own, rcv) == 0 || everOn(own, rcv) != 1 {
		t.Fatalf("open %d, read %d times: a hidden chat in the reserve rotated", openOn(own, rcv), everOn(own, rcv))
	}
	for _, c := range own.snapshot() {
		if !c.addrs[rcv] {
			continue
		}
		if _, ok := socks.nameOf(c.remote); !ok {
			t.Fatal("the hidden chat's socket came from this phone's ip on fast")
		}
	}
}

// past the reserve a hidden chat visits on the side's round, on fast too
// through tor, each visit under a socks name of its own
func TestAHiddenChatPastTheReserveVisitsOverTorOnFast(t *testing.T) {
	setRotation(t, 0, 0, 4, 1500*time.Millisecond)
	setSide(t, 0, 2*time.Second)
	socks := newSocksStandIn(t)
	own := newRelayStandIn(t, 0)
	useStandIns(t, modeBalanced, socks, own)
	shortTurns(t)
	freshInbox(t)
	p := newXid(t)
	rcv := mustRcv(t, p)
	ctx, cancel := context.WithCancel(context.Background())
	defer cancel()
	go nostrSubscribeRunner(alone(ctx), hex.EncodeToString(p.pub[:]), mainPair(p.pub), rcv)
	waitFor(t, "three reads of the hidden chat", 40*time.Second, func() bool { return everOn(own, rcv) >= 3 })
	names := map[string]bool{}
	for _, c := range own.snapshot() {
		if !c.addrs[rcv] {
			continue
		}
		n, ok := socks.nameOf(c.remote)
		if !ok {
			t.Fatal("a hidden chat's visit came from this phone's ip on fast")
		}
		names[n] = true
	}
	if len(names) < 2 {
		t.Fatalf("%d socks names over %d reads", len(names), everOn(own, rcv))
	}
	rot.Lock()
	tokens := rot.tokens
	rot.Unlock()
	if tokens != rotBurst {
		t.Fatalf("the hidden chat's visits paid from the main budget (%.2f of %.0f)", tokens, rotBurst)
	}
}

// the round is a step of one ladder for every phone, fixed for the run at
// its count: a unit placed after it moves nothing
func TestTheRoundIsALadderStepFixedForTheRun(t *testing.T) {
	// private's rate, 0.75 a second
	oldMode := currentMode()
	transportMode.Store(modePrivate)
	t.Cleanup(func() { transportMode.Store(oldMode) })
	setRotation(t, 100, 16, 0.75, 30*time.Second)
	c := &rotClock{}
	c.use(t)
	for _, tc := range []struct{ in, want time.Duration }{
		{10 * time.Second, time.Minute},
		{37 * time.Second, time.Minute},
		{61 * time.Second, 2 * time.Minute},
		{4*time.Minute + time.Second, 6 * time.Minute},
		{13 * time.Minute, 16 * time.Minute},
		{24 * time.Minute, 24 * time.Minute},
		{25 * time.Minute, 32 * time.Minute},
	} {
		if got := rotStep(tc.in); got != tc.want {
			t.Fatalf("%s snaps to %s, want %s", tc.in, got, tc.want)
		}
	}
	// 1000 contacts: 25 rotated, 37 s at 0.675 a second: the 1 min step
	joinUnits(125, func(i int) int64 { return int64(i) })
	settleUnits(c)
	first := rotRoundNow()
	if first != time.Minute {
		t.Fatalf("round %s for 25 rotated, want the 1 min step", first)
	}
	// thirty more join late and rotate (25 + 30 = 55: 81 s, the 2 min step
	// were it counted again)
	for i := 0; i < 30; i++ {
		u := rotJoin(laneEveryday+":0:"+strconv.Itoa(500+i), "late-"+strconv.Itoa(i), -1, false)
		if live, _, _ := rotPlace(u); live {
			t.Fatal("a late unit past the cap went live")
		}
	}
	if r := rotRoundNow(); r != first {
		t.Fatalf("the round moved from %s to %s after the count", first, r)
	}
	// the gaps keep the 15 % spread around the step
	for i := 0; i < 2000; i++ {
		if d := rotDraw(first); d < first*85/100 || d > first*115/100 {
			t.Fatalf("a gap of %s for a %s round", d, first)
		}
	}
	// a mode switch counts again
	rotNewRun()
	rot.Lock()
	r := rot.round
	rot.Unlock()
	if r != 0 {
		t.Fatalf("the new run kept the old round %s", r)
	}
}

// a unit placed without the count's own look (rotPlace after the settle)
// fixes the step from all the units past the cap, not the few placed so far
func TestARoundFixedOnAPlaceCountsAllPastTheCap(t *testing.T) {
	// private's rate, 0.75 a second
	oldMode := currentMode()
	transportMode.Store(modePrivate)
	t.Cleanup(func() { transportMode.Store(oldMode) })
	setRotation(t, 2, 0, 0.75, 30*time.Second)
	c := &rotClock{}
	c.use(t)
	us := joinUnits(200, func(i int) int64 { return int64(i) })
	c.now = c.now.Add(rotSettleMax + time.Second)
	// the first runner to look places its unit before rotDecide runs
	rotPlace(us[0])
	// 198 past the cap: 293 s, the 6 min step
	if r := rotRoundNow(); r != 6*time.Minute {
		t.Fatalf("round %s, want the 6 min step for 198 past the cap", r)
	}
	rotDecide()
	if r := rotRoundNow(); r != 6*time.Minute {
		t.Fatalf("round %s after the count, want it kept", r)
	}
}

// an opened chat in a rotated batch is read after a drawn 5-30 s, never at
// once: the relay must not see the open. drawn anew each open
func TestAnOpenedRotatedChatWaitsADrawnDelay(t *testing.T) {
	setRotation(t, 2, 1, 0.75, 30*time.Second)
	c := &rotClock{}
	c.use(t)
	type later struct {
		d time.Duration
		f func()
	}
	var pend []later
	rot.Lock()
	old := rotAfter
	rotAfter = func(d time.Duration, f func()) { pend = append(pend, later{d, f}) }
	rot.Unlock()
	t.Cleanup(func() { rot.Lock(); rotAfter = old; rot.Unlock() })
	us := joinUnits(30, func(i int) int64 { return int64(100 - i) })
	settleUnits(c)
	// no visit of the schedule's own in the test's way
	var began []string
	rot.Lock()
	for _, u := range rot.units {
		u.due = c.now.Add(time.Hour)
	}
	rotVisitHook = func(lane string, at time.Time) {
		if lane == us[3].lane {
			began = append(began, lane)
		}
	}
	rotWakeLocked()
	rot.Unlock()
	_, visit, _ := rotPlace(us[3])
	rotActive(us[3].lane)
	// opened twice before the delay is out: one read
	rotActive(us[3].lane)
	if len(began) != 0 || isClosed(visit) || rotLive(us[3]) {
		t.Fatal("the opened chat's batch was read at once")
	}
	if len(pend) != 1 {
		t.Fatalf("%d delays drawn for one open", len(pend))
	}
	if d := pend[0].d; d < 5*time.Second || d > 30*time.Second {
		t.Fatalf("a delay of %s, want 5-30 s", d)
	}
	pend[0].f()
	if !rotLive(us[3]) || !isClosed(visit) || len(began) != 1 {
		t.Fatal("after its delay the opened chat's batch is not live and read")
	}
	// past the one extra place: read once its delay is out, not live
	_, visit, _ = rotPlace(us[4])
	rotActive(us[4].lane)
	if isClosed(visit) {
		t.Fatal("the second opened chat was read at once")
	}
	pend[1].f()
	rot.Lock()
	rotStepLocked(c.now)
	rot.Unlock()
	if rotLive(us[4]) || !isClosed(visit) {
		t.Fatal("the second opened chat was not read after its delay")
	}
	// drawn each open
	seen := map[time.Duration]bool{}
	for i := 5; i < 25; i++ {
		rotActive(us[i].lane)
	}
	for _, p := range pend[2:] {
		seen[p.d] = true
	}
	if len(seen) < 10 {
		t.Fatalf("%d different delays over 20 opens", len(seen))
	}
}

// a send from the open chat in a rotated batch begins no visit: the relay
// would see the batch read in the second the send lands at the peer's
func TestASendFromARotatedChatBeginsNoVisit(t *testing.T) {
	setRotation(t, 0, 0, 0.5, 10*time.Second)
	socks := newSocksStandIn(t)
	own := newRelayStandIn(t, 0)
	useStandIns(t, modePrivate, socks, own)
	shortTurns(t)
	freshInbox(t)
	p := newXid(t)
	rcv := mustRcv(t, p)
	peerHex := hex.EncodeToString(p.pub[:])
	ctx, cancel := context.WithCancel(context.Background())
	defer cancel()
	go nostrSubscribeRunner(ctx, peerHex, mainPair(p.pub), rcv)
	lane := receiveLane(mainIdent, rcv)
	waitFor(t, "the batch placed rotated", 20*time.Second, func() bool {
		rot.Lock()
		defer rot.Unlock()
		u := rot.units[lane]
		return u != nil && u.run == rot.run && u.placed < 0
	})
	// its next visit far off
	var began atomic.Int64
	rot.Lock()
	rot.units[lane].due = time.Now().Add(time.Hour)
	rotVisitHook = func(string, time.Time) { began.Add(1) }
	rotWakeLocked()
	rot.Unlock()
	key := mainPair(p.pub).subKey(peerHex)
	noteKnockTarget(key, knockTarget{pk: rcv, lane: lane, group: lane})
	firstTag.Store(key)
	t.Cleanup(func() { firstTag.Store("") })
	t.Logf("send: %s", nostrSend(mainIdent, peerHex, "from the open chat"))
	time.Sleep(500 * time.Millisecond)
	if n := began.Load(); n != 0 {
		t.Fatalf("%d visits begun by a send", n)
	}
	// nor one drawn for later
	rot.Lock()
	opening := rot.units[lane].opening
	rot.Unlock()
	if opening {
		t.Fatal("a send drew an open's wait for the batch")
	}
}

// a visit's since: to the quarter hour, so no req carries this phone's
// clock to the second, and 14 h back from the last read, so a sender whose
// clock runs slow still lands
func TestAVisitsSinceIsAQuarterHourAndReachesASlowClock(t *testing.T) {
	setRotation(t, 0, 0, 4, 1500*time.Millisecond)
	socks := newSocksStandIn(t)
	own := newRelayStandIn(t, 0)
	useStandIns(t, modePrivate, socks, own)
	shortTurns(t)
	freshInbox(t)
	p := newXid(t)
	rcv := mustRcv(t, p)
	for i := 0; i < 3; i++ {
		own.store(wrapToAt(t, p, myXPub, "jittered "+strconv.Itoa(i), time.Now().Add(-9*time.Hour-time.Duration(i)*time.Minute)))
	}
	ctx, cancel := context.WithCancel(context.Background())
	defer cancel()
	go nostrSubscribeRunner(ctx, hex.EncodeToString(p.pub[:]), mainPair(p.pub), rcv)
	waitFor(t, "three visits", 60*time.Second, func() bool { return everOn(own, rcv) >= 3 })
	// after the visits began: one stamped 10 h back, one from a sender
	// whose clock is 3 h 50 min slow (jitter and all, 13 h 50 min back)
	reads := everOn(own, rcv)
	own.store(wrapToAt(t, p, myXPub, "ten hours back", time.Now().Add(-10*time.Hour)))
	own.store(wrapToAt(t, p, myXPub, "slow clock", time.Now().Add(-13*time.Hour-50*time.Minute)))
	tag := hex.EncodeToString(p.pub[:])
	for _, body := range []string{"ten hours back", "slow clock"} {
		waitFor(t, body, 30*time.Second, func() bool {
			return inboxHasAt(subKey(mainIdent, tag), body) || inboxHas(tag+"|"+body)
		})
	}
	waitFor(t, "two more visits", 30*time.Second, func() bool { return everOn(own, rcv) >= reads+2 })
	var sinces []nostr.Timestamp
	for _, c := range own.snapshot() {
		for _, q := range c.reqs {
			f := q.filter
			if f.LimitZero || len(f.IDs) > 0 || f.Until != 0 || !slices.Contains(f.Tags["p"], rcv) || f.Since == 0 {
				continue
			}
			sinces = append(sinces, f.Since)
		}
	}
	slices.Sort(sinces)
	last := sinces[len(sinces)-1]
	if last%900 != 0 {
		t.Fatalf("the last visit's since %d is not on the quarter hour", last)
	}
	back := time.Since(time.Unix(int64(last), 0))
	t.Logf("the last visit asked from %s back", back.Round(time.Minute))
	if back < 14*time.Hour || back > 14*time.Hour+16*time.Minute {
		t.Fatalf("the last visit asked from %s back, want 14 h to the quarter hour", back.Round(time.Minute))
	}
}

// a renew during a client's build: the client built under the old socks
// name is not kept, or the next visit rides the old circuit
func TestAClientBuiltDuringARenewIsNotKept(t *testing.T) {
	socks := newSocksStandIn(t)
	useStandIns(t, modePrivate, socks)
	lane := laneEveryday + ":0:41"
	c, err := cachedTorClient(lane, "", func() string {
		n := laneName(lane)
		renewLaneName(lane)
		return n
	})
	if err != nil || c == nil {
		t.Fatalf("no client: %v", err)
	}
	cachedNostrClientMu.Lock()
	kept := cachedNostrClients[lane]
	cachedNostrClientMu.Unlock()
	if kept != nil {
		t.Fatal("the client of the old socks name was kept")
	}
	// with no renew it is kept
	c, _ = cachedTorClient(lane, "", func() string { return laneName(lane) })
	cachedNostrClientMu.Lock()
	kept = cachedNostrClients[lane]
	cachedNostrClientMu.Unlock()
	if kept != c {
		t.Fatal("a client built with no renew was not kept")
	}
}

// relays not ours always have their floor, whatever ours hold: a big
// book's live sockets must not keep the public live set out. past the
// floor they take what the total leaves
func TestRelaysNotOursGoByTheirOwnCount(t *testing.T) {
	ot, oo := torStreams.Load(), torStreamsOthers.Load()
	t.Cleanup(func() { torStreams.Store(ot); torStreamsOthers.Store(oo) })
	torStreams.Store(torStreamCap)
	torStreamsOthers.Store(torStreamOthersFloor - 1)
	if !streamRoomForOthers() {
		t.Fatal("ours at the cap keep relays not ours under their floor out")
	}
	torStreamsOthers.Store(torStreamOthersFloor)
	if streamRoomForOthers() {
		t.Fatal("relays not ours past their floor dial at the full budget")
	}
	torStreams.Store(200)
	if !streamRoomForOthers() {
		t.Fatal("relays not ours past their floor may not take what the total leaves")
	}
}

// bytes moving mean the route works only on streams to our relays and the
// files host: a public relay or a stranger writing fast says nothing of ours
func TestOnlyOurStreamsKeepBytesMoving(t *testing.T) {
	useStandIns(t, modePrivate, nil)
	setRelays([]string{"wss://relay.kryfo.app", "wss://relay2.kryfo.app", "wss://public.example"})
	oldHosts := dropHosts
	dropHosts = map[string]string{"f1": "https://files.kryfo.app"}
	t.Cleanup(func() { dropHosts = oldHosts })
	for addr, want := range map[string]bool{
		"relay.kryfo.app:443":  true,
		"relay2.kryfo.app:443": true,
		"files.kryfo.app:443":  true,
		"public.example:443":   false,
		"stranger.onion:80":    false,
	} {
		if got := ourStreamAddr(addr); got != want {
			t.Fatalf("%s ours %v, want %v", addr, got, want)
		}
	}
	now := time.Unix(1_800_000_000, 0)
	flowNow = func() time.Time { return now }
	t.Cleanup(func() { torFlowAt.Store(0); flowNow = time.Now })
	ot, oo := torStreams.Load(), torStreamsOthers.Load()
	t.Cleanup(func() { torStreams.Store(ot); torStreamsOthers.Store(oo) })
	for _, ours := range []bool{false, true} {
		torFlowAt.Store(0)
		addr := "public.example:443"
		if ours {
			addr = "relay.kryfo.app:443"
		}
		c := countStream(fakeIO{}, addr, false).(*countedConn)
		buf := make([]byte, 4096)
		for i := 0; i < 20; i++ {
			now = now.Add(time.Second)
			for j := 0; j < 10; j++ {
				c.Read(buf)
			}
		}
		if moving := torFlowAt.Load() != 0; moving != ours {
			t.Fatalf("a download from %s: bytes moving %v, want %v", addr, moving, ours)
		}
		c.Close()
	}
}

// fast to private in the middle of a download: nothing direct after the
// switch, and the app's next try goes over tor from what is on disk
func TestASwitchToPrivateMidDownloadDialsNothingDirect(t *testing.T) {
	_, lanes := dropRig(t)
	var direct, after atomic.Int64
	var switched atomic.Bool
	old := dropDirectDial
	dropDirectDial = func(ctx context.Context, network, addr string) (net.Conn, error) {
		direct.Add(1)
		if switched.Load() {
			after.Add(1)
		}
		c, err := (&net.Dialer{}).DialContext(ctx, network, addr)
		if err != nil {
			return nil, err
		}
		return &slowConn{Conn: c}, nil
	}
	oldMode := currentMode()
	transportMode.Store(modeBalanced)
	t.Cleanup(func() { dropDirectDial = old; transportMode.Store(oldMode) })
	path, _ := writeRandom(t, 6*dropChunk)
	s := mustSend(t, sendJob(path, "uid1", "alice"))
	*lanes = nil
	to := filepath.Join(t.TempDir(), "got.bin")
	var job dropFetchJob
	json.Unmarshal([]byte(fetchJob(s, to)), &job)
	b, _ := json.Marshal(job)
	res := make(chan string, 1)
	go func() { res <- dropFetch(string(b)) }()
	waitFor(t, "the direct download under way", 10*time.Second, func() bool { return direct.Load() > 0 })
	time.Sleep(100 * time.Millisecond)
	switched.Store(true)
	switchMode(modePrivate)
	var r string
	select {
	case r = <-res:
	case <-time.After(20 * time.Second):
		t.Fatal("the direct download went on after the switch")
	}
	if r == "ok" {
		t.Skip("the download ended before the switch")
	}
	if r != "error: net" {
		t.Fatalf("the cut download said %q, want net for the app's retry", r)
	}
	// the app's retry
	if r := dropFetch(string(b)); r != "ok" {
		t.Fatalf("the retry: %s", r)
	}
	if n := after.Load(); n != 0 {
		t.Fatalf("%d direct dials after the switch to private", n)
	}
	if len(*lanes) == 0 {
		t.Fatal("the retry did not go over tor")
	}
}

// a download that trickles, so a switch lands in its middle
type slowConn struct{ net.Conn }

func (c *slowConn) Read(b []byte) (int, error) {
	time.Sleep(5 * time.Millisecond)
	if len(b) > 2048 {
		b = b[:2048]
	}
	return c.Conn.Read(b)
}

// every visit under a socks name of its own, and no name over two batches
func checkOneNamePerBatch(t *testing.T, own *relayStandIn, socks *socksStandIn, byLane map[string][]int, contacts []string) {
	t.Helper()
	laneOf := map[string]string{}
	for lane, idx := range byLane {
		for _, i := range idx {
			laneOf[contacts[i]] = lane
		}
	}
	nameLane := map[string]string{}
	names := map[string]map[string]bool{}
	for _, c := range own.snapshot() {
		n, ok := socks.nameOf(c.remote)
		if !ok {
			continue
		}
		for a := range c.addrs {
			lane, ok := laneOf[a]
			if !ok {
				continue
			}
			if was, ok := nameLane[n]; ok && was != lane {
				t.Fatalf("one socks name over two batches (%s, %s)", was, lane)
			}
			nameLane[n] = lane
			if names[lane] == nil {
				names[lane] = map[string]bool{}
			}
			names[lane][n] = true
		}
	}
	rot.Lock()
	defer rot.Unlock()
	for lane := range byLane {
		u := rot.units[lane]
		if u == nil || u.placed >= 0 {
			continue
		}
		// the start's dial, then one name a visit
		if got := len(names[lane]); got < 2 || got < u.visits {
			t.Fatalf("a rotated batch: %d socks names over %d visits", got, u.visits)
		}
	}
}

// held streams past the visits' room do not stop the rotation for good:
// one visit at a time still goes while the total is under the cap
func TestVisitsGoOnOneAtATimePastTheRoom(t *testing.T) {
	setRotation(t, 0, 0, 0.75, 30*time.Second)
	c := &rotClock{}
	c.use(t)
	us := joinUnits(4, func(i int) int64 { return 0 })
	settleUnits(c)
	holdStreams(t)
	torStreams.Store(torStreamCap - torStreamVisitRoom)
	rot.Lock()
	for _, u := range us {
		u.due = c.now
	}
	u, _, _ := rotStepLocked(c.now)
	if u == nil {
		rot.Unlock()
		t.Fatal("no visit with the held streams past the room")
	}
	u.inVisit = 1
	v, _, _ := rotStepLocked(c.now)
	rot.Unlock()
	if v != nil {
		t.Fatal("a second visit at once past the room")
	}
	torStreams.Store(torStreamCap)
	rot.Lock()
	u.inVisit = 0
	w, _, _ := rotStepLocked(c.now)
	rot.Unlock()
	if w != nil {
		t.Fatal("a visit at the full cap")
	}
}

// when the room comes back after a stall, an overdue side unit's visit is
// drawn over the next part of its round, never in the instant the main
// ones go
func TestAStallsEndDoesNotBeginSideAndMainTogether(t *testing.T) {
	oldMode := currentMode()
	transportMode.Store(modePrivate)
	t.Cleanup(func() { transportMode.Store(oldMode) })
	setRotation(t, 0, 0, 0.75, 30*time.Second)
	setSide(t, 0, 16*time.Minute)
	c := &rotClock{}
	c.use(t)
	main := joinUnits(3, func(i int) int64 { return 0 })
	side := rotJoin(laneHidden+":stall", "stall-side", 0, false)
	settleUnits(c)
	holdStreams(t)
	// stalled: nothing goes
	torStreams.Store(torStreamCap)
	rot.Lock()
	for _, u := range main {
		u.due = c.now
	}
	side.due = c.now
	u, _, _ := rotStepLocked(c.now)
	rot.Unlock()
	if u != nil {
		t.Fatal("a visit during the stall")
	}
	// the room is back a minute on
	c.now = c.now.Add(time.Minute)
	torStreams.Store(0)
	var first []*rotUnit
	rot.Lock()
	for {
		u, _, _ := rotStepLocked(c.now)
		if u == nil {
			break
		}
		u.inVisit = 0
		first = append(first, u)
	}
	due := side.due
	rot.Unlock()
	if len(first) == 0 {
		t.Fatal("no visit once the room was back")
	}
	if slices.Contains(first, side) {
		t.Fatal("the side's overdue visit began in the instant the main ones did")
	}
	if !due.After(c.now) || due.Sub(c.now) > 16*time.Minute*15/100 {
		t.Fatalf("the side's visit drawn %s on, want within 15 %% of its round", due.Sub(c.now))
	}
}

// an opened side unit past the reserve takes no main extra place: one
// visit after its wait, then its own round
func TestAnOpenedSideUnitTakesNoMainExtra(t *testing.T) {
	setRotation(t, 0, 4, 0.75, 30*time.Second)
	setSide(t, 0, 16*time.Minute)
	c := &rotClock{}
	c.use(t)
	var pend []func()
	rot.Lock()
	old := rotAfter
	rotAfter = func(d time.Duration, f func()) { pend = append(pend, f) }
	rot.Unlock()
	t.Cleanup(func() { rot.Lock(); rotAfter = old; rot.Unlock() })
	u := rotJoin(laneHidden+":open", "open-side", 0, false)
	settleUnits(c)
	rot.Lock()
	u.due = c.now.Add(time.Hour)
	rot.Unlock()
	_, visit, _ := rotPlace(u)
	rotActive(u.lane)
	if len(pend) != 1 {
		t.Fatal("no wait drawn for the open")
	}
	pend[0]()
	rot.Lock()
	extra := rot.extra
	rotStepLocked(c.now)
	due := u.due
	rot.Unlock()
	if extra != 0 || rotLive(u) {
		t.Fatal("an opened side unit took a main extra place")
	}
	if !isClosed(visit) {
		t.Fatal("the opened side unit was not read after its wait")
	}
	if d := due.Sub(c.now); d < 16*time.Minute*85/100 {
		t.Fatalf("its next visit %s on, want its own round", d)
	}
}

// a runner that leaves and comes back in the run keeps its unit's next
// visit: listening again does not push a read out
func TestARejoinKeepsItsDue(t *testing.T) {
	setRotation(t, 0, 0, 0.75, 30*time.Second)
	setSide(t, 0, 16*time.Minute)
	c := &rotClock{}
	c.use(t)
	u := rotJoin(laneHidden+":back", "back-side", 0, false)
	settleUnits(c)
	rot.Lock()
	due := c.now.Add(3 * time.Minute)
	u.due = due
	rot.Unlock()
	for i := 0; i < 20; i++ {
		rotLeave(u, "back-side")
		u = rotJoin(laneHidden+":back", "back-side", 0, false)
		rot.Lock()
		got := u.due
		rot.Unlock()
		if !got.Equal(due) {
			t.Fatalf("a rejoin moved the next visit by %s", got.Sub(due))
		}
	}
}

// the stream counts set by hand for the test, the others' at 0, both back after
func holdStreams(t *testing.T) {
	t.Helper()
	ot, oo := torStreams.Load(), torStreamsOthers.Load()
	t.Cleanup(func() { torStreams.Store(ot); torStreamsOthers.Store(oo) })
	torStreamsOthers.Store(0)
}

// relays not ours under their floor sit on top of the cap: with ours at 280
// and the others at their floor the visits keep their full rate. past the
// floor the others' streams count with ours
func TestVisitsKeepTheirRateWithTheOthersFloorFilled(t *testing.T) {
	setRotation(t, 0, 0, 0.75, 30*time.Second)
	c := &rotClock{}
	c.use(t)
	us := joinUnits(4, func(i int) int64 { return 0 })
	settleUnits(c)
	holdStreams(t)
	set := func(ours, others int64) {
		torStreams.Store(ours + others)
		torStreamsOthers.Store(others)
	}
	set(280, torStreamOthersFloor)
	if !streamRoomForVisit() || !streamRoomForOneVisit() {
		t.Fatal("the others' floor took the visits' room")
	}
	rot.Lock()
	for _, u := range us {
		u.due = c.now
	}
	u, _, _ := rotStepLocked(c.now)
	if u == nil {
		rot.Unlock()
		t.Fatal("no visit with ours at 280 and the others at their floor")
	}
	u.inVisit = 1
	v, _, _ := rotStepLocked(c.now)
	rot.Unlock()
	if v == nil {
		t.Fatal("one visit at a time with ours at 280: the others' floor held the rest back")
	}
	// past the floor: 300 of ours and 12 of theirs fill the room
	set(300, torStreamOthersFloor+12)
	if streamRoomForVisit() || !streamRoomForOneVisit() {
		t.Fatal("the others past their floor do not count against the visits' room")
	}
	set(300, torStreamOthersFloor+19)
	if streamRoomForOneVisit() {
		t.Fatal("a visit past the cap with the others past their floor")
	}
	// with none of theirs the cap is ours alone
	set(torStreamCap-torStreamVisitRoom, 0)
	if streamRoomForVisit() {
		t.Fatal("a visit at full rate past the room")
	}
}

// a side unit whose next visit passed while nobody listened on it is drawn
// again over the next part of its round when it comes back: a rejoin a
// person's act caused never begins a visit at that moment
func TestARejoinPastItsDueIsDrawnAgain(t *testing.T) {
	setRotation(t, 0, 0, 0.75, 30*time.Second)
	setSide(t, 0, 16*time.Minute)
	c := &rotClock{}
	c.use(t)
	u := rotJoin(laneHidden+":late", "late-side", 0, false)
	settleUnits(c)
	rot.Lock()
	u.due = c.now.Add(-time.Minute)
	rot.Unlock()
	rotLeave(u, "late-side")
	u = rotJoin(laneHidden+":late", "late-side", 0, false)
	rot.Lock()
	due := u.due
	rot.Unlock()
	if !due.After(c.now) || due.Sub(c.now) > 16*time.Minute*15/100 {
		t.Fatalf("a rejoin past its due goes %s on, want within 15 %% of its round", due.Sub(c.now))
	}
}
