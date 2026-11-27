// SPDX-License-Identifier: GPL-3.0-or-later
package main

import (
	"context"
	"encoding/hex"
	"encoding/json"
	"net"
	"path/filepath"
	"slices"
	"strconv"
	"sync/atomic"
	"testing"
	"time"

	"fiatjaf.com/nostr"
)

// only the main identity's contact batches rotate: a hidden chat's unit
// and a decoy's never take the everyday schedule or its budget
func TestOnlyTheMainIdentitysBatchesRotate(t *testing.T) {
	if !rotatedLane(batchLane(contactSet(mainIdent), 3)) {
		t.Fatal("a main contact batch does not rotate")
	}
	for _, lane := range []string{
		hiddenLane("rotfix-hidden"),
		batchLane(contactSet(1), 0),
		batchLane(contactSet(2), 7),
		batchLane(openerSet(0), 0),
		laneFirstContact,
	} {
		if rotatedLane(lane) {
			t.Fatalf("%s rotates", lane)
		}
	}
}

// a hidden chat past the cap, on fast: its socket stays, goes through tor,
// takes no visit and no place in the rotation
func TestAHiddenChatPastTheCapStaysLiveOverTorOnFast(t *testing.T) {
	setRotation(t, 0, 0, 4, 1500*time.Millisecond)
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
	// a few rounds of the short schedule
	time.Sleep(6 * time.Second)
	if openOn(own, rcv) == 0 || everOn(own, rcv) != 1 {
		t.Fatalf("open %d, read %d times: a hidden chat's socket rotated", openOn(own, rcv), everOn(own, rcv))
	}
	rot.Lock()
	n, begun := len(rot.units), rot.begun
	rot.Unlock()
	if n != 0 || begun != 0 {
		t.Fatalf("%d units in the rotation, %d visits: a hidden chat joined it", n, begun)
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

// relays not ours are held by their own count, not the total: a big book's
// live sockets alone must not keep every public relay out
func TestRelaysNotOursGoByTheirOwnCount(t *testing.T) {
	ot, oo := torStreams.Load(), torStreamsOthers.Load()
	t.Cleanup(func() { torStreams.Store(ot); torStreamsOthers.Store(oo) })
	// what ours may hold at most leaves the others 12
	if m := streamOthersMax(); m != 12 {
		t.Fatalf("relays not ours may hold %d", m)
	}
	torStreams.Store(290)
	torStreamsOthers.Store(10)
	if !streamRoomForOthers() {
		t.Fatal("290 streams, 10 of them not ours: a public relay may not dial")
	}
	torStreamsOthers.Store(streamOthersMax())
	if streamRoomForOthers() {
		t.Fatal("relays not ours at their share still dial")
	}
	torStreamsOthers.Store(10)
	torStreams.Store(torStreamCap)
	if streamRoomForOthers() {
		t.Fatal("a public relay dials at the full budget")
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
		c := countStream(fakeIO{}, addr).(*countedConn)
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
