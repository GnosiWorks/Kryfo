// SPDX-License-Identifier: GPL-3.0-or-later
package main

// new tcp to a relay, paced. in fast mode our stores' batch sockets are
// direct, and after a drop or at the start they would all redial in one
// second, about one per eight contacts on each store: a burst a home
// router's flood guard may throttle. so a direct socket takes a place first:
// at once when the line is empty and the last went a gap ago, else best rank
// first. a place only starts a dial, so a stuck one holds nothing back. a
// send takes no place, the next one waits a gap after it. dials through tor
// add no tcp here: they take the tor line below.

import (
	"context"
	"errors"
	mrand "math/rand/v2"
	"slices"
	"sync"
	"sync/atomic"
	"time"
)

// 260 ms plus up to 80: about 3.3 a second, at most 4 in any second, no
// fixed beat. 38 sockets for 150 contacts on our two stores are out in
// ~12 s, 68 for 271 in ~20 s. 0 in the tests that do not measure it
var paceGap, paceJitter = newDur(260 * time.Millisecond), newDur(80 * time.Millisecond)

func newDur(d time.Duration) *atomic.Int64 {
	var v atomic.Int64
	v.Store(int64(d))
	return &v
}

// a place's rank, best first
const (
	// the open chat's batch, a batch written to lately
	paceFirst = iota
	// the start's first batch, the chats on top of the list
	paceTop
	paceRest
	// a redial after a drop the phone did not make: the relay can drop an
	// ip's sockets at will, so these take no rank and go in a drawn order,
	// or the open chat's batch coming back first would name it
	paceAny
)

// the place was not used: the relay went failing while the ticket waited,
// and failingDialBegin lets one dial a round to it, not one per socket
var errPaceSkip = errors.New("relay failing, no place")

// the longest a ticket waits in line in a check-in: the app stops waiting
// 120 s into the job, after the turns (15 s), the dial (30 s) and a long
// catch-up (40 s)
var checkInPaceWait = 20 * time.Second

// the gap between tickets whose check-in wait ran out: shorter than a
// place's, so they are out in time, but never all in one second
var paceDueGap = newDur(150 * time.Millisecond)

// how long a chat written to counts as waiting for an answer: its batch
// goes first
var paceSentFor = 10 * time.Minute

type paceTicket struct {
	rank int
	seq  uint64
	url  string
	lane string
	// u was failing at the join: this is the one dial failingDialBegin let
	// through, and it is not skipped
	probe bool
	// closed once its place came, at at, or once it was skipped
	ok   chan struct{}
	at   time.Time
	skip bool
	// a dial through tor: in the tor line (torLineJoin), not this one.
	// held: its place counts against the cap until done, under torLine
	tor  bool
	held bool
	// the line's generation it was placed in (torLineReset)
	gen int
	// a dial to one of our stores: no share limit in the tor line
	own bool
}

var dialPace struct {
	sync.Mutex
	q []*paceTicket
	// no place before this
	next time.Time
	// the last place given, or taken by a ticket whose wait ran out
	last  time.Time
	seq   uint64
	timer *time.Timer
	// batch lanes written to, until when they go first
	sent map[string]time.Time
}

// a direct dial to relay u on lane takes a place
func paceNeeded(lane, u string) bool {
	return paceGap.Load() > 0 && !relayOverTor(lane, u)
}

// a ticket in line, or nil when the dial needs no place
func paceJoin(lane, u string, rank int) *paceTicket {
	if !paceNeeded(lane, u) {
		return torLineJoin(lane, u, rank)
	}
	dialPace.Lock()
	defer dialPace.Unlock()
	dialPace.seq++
	t := &paceTicket{rank: rank, seq: dialPace.seq, url: u, lane: lane, probe: relayFailingNow(u), ok: make(chan struct{})}
	dialPace.q = append(dialPace.q, t)
	paceRunLocked()
	return t
}

// waits for t's place. a nil ticket has it. an error once ctx ends first:
// t has left the line then. errPaceSkip when its relay went failing
func (t *paceTicket) wait(ctx context.Context) error {
	if t == nil {
		return nil
	}
	if t.tor {
		return t.waitTor(ctx)
	}
	// in a check-in a ticket goes after checkInPaceWait whatever its place
	var bound <-chan time.Time
	if inCheckIn() {
		tm := time.NewTimer(checkInPaceWait)
		defer tm.Stop()
		bound = tm.C
	}
	select {
	case <-t.ok:
		return t.used()
	case <-ctx.Done():
	case <-bound:
		dialPace.Lock()
		if isClosed(t.ok) {
			dialPace.Unlock()
			return t.used()
		}
		t.leaveLocked()
		// the next place a short gap after the last one, not at once: at a
		// check-in's end every ticket's wait runs out within a second
		at := dialPace.last.Add(time.Duration(paceDueGap.Load()))
		if now := time.Now(); at.Before(now) {
			at = now
		}
		dialPace.last = at
		t.at = at
		close(t.ok)
		// the ones still in line keep their gap after it
		if next := at.Add(paceDraw()); next.After(dialPace.next) {
			dialPace.next = next
		}
		dialPace.Unlock()
		tm := time.NewTimer(time.Until(at))
		defer tm.Stop()
		select {
		case <-tm.C:
			return nil
		case <-ctx.Done():
			// the place came with the end: it is used, the dial is not made
			return ctx.Err()
		}
	}
	dialPace.Lock()
	defer dialPace.Unlock()
	if isClosed(t.ok) {
		// the place came with the end: it is used, the dial is not made
		return ctx.Err()
	}
	t.leaveLocked()
	return ctx.Err()
}

func (t *paceTicket) used() error {
	if t.skip {
		return errPaceSkip
	}
	return nil
}

func (t *paceTicket) leaveLocked() {
	dialPace.q = slices.DeleteFunc(dialPace.q, func(x *paceTicket) bool { return x == t })
}

// the time t's dial may count from: its place, or now for no ticket
func (t *paceTicket) placeAt() time.Time {
	if t == nil || t.at.IsZero() {
		return time.Now()
	}
	return t.at
}

// t moves up to rank, if that is better and it still waits
func (t *paceTicket) raise(rank int) {
	if t == nil {
		return
	}
	if t.tor {
		t.raiseTor(rank)
		return
	}
	dialPace.Lock()
	defer dialPace.Unlock()
	if rank < t.rank {
		t.rank = rank
	}
}

// a network change or the app to the front: the open chat's batch still
// in line goes first
func paceRaiseOpen() {
	lane := paceOpenLane()
	if lane == "" {
		return
	}
	dialPace.Lock()
	defer dialPace.Unlock()
	for _, t := range dialPace.q {
		if t.lane == lane && paceFirst < t.rank {
			t.rank = paceFirst
		}
	}
	paceRunLocked()
}

// a dial that took no place went now: the next place waits a gap after it
func paceCount(lane, u string) {
	if !paceNeeded(lane, u) {
		return
	}
	dialPace.Lock()
	defer dialPace.Unlock()
	if next := time.Now().Add(paceDraw()); next.After(dialPace.next) {
		dialPace.next = next
	}
	paceRunLocked()
}

func paceDraw() time.Duration {
	d, j := time.Duration(paceGap.Load()), paceJitter.Load()
	if paceQuickNow() {
		d, j = min(d, time.Duration(paceQuickGap.Load())), min(j, paceQuickJitter.Load())
	}
	if j > 0 {
		d += time.Duration(mrand.Int64N(j))
	}
	return d
}

// right after a network change every direct socket redials on a network
// whose router has seen none of them: at 2,000 contacts the last batch was
// back after ~2.5 min at the usual gap. for paceQuickFor after the change
// the gap is 130 ms plus up to 40, at most 7 in a second: well under the
// syn rate a home router's flood guard acts on (openwrt's default is 25 a
// second), and ~500 sockets are out in ~85 s
var (
	paceQuickGap, paceQuickJitter = newDur(130 * time.Millisecond), newDur(40 * time.Millisecond)
	paceQuickFor                  = 2 * time.Minute
	// unix nanoseconds of the last network change with a network after it
	paceQuickAt atomic.Int64
)

func paceQuickNow() bool {
	at := paceQuickAt.Load()
	return at != 0 && time.Since(time.Unix(0, at)) < paceQuickFor
}

// a network came, or the phone moved to another one
func paceNetChanged() { paceQuickAt.Store(time.Now().UnixNano()) }

// under dialPace: the best ticket gets its place if its time came, else a
// timer is set for then. one whose relay went failing leaves at once
func paceRunLocked() {
	for _, t := range dialPace.q {
		if !t.probe && relayFailingNow(t.url) {
			t.skip = true
			close(t.ok)
		}
	}
	dialPace.q = slices.DeleteFunc(dialPace.q, func(t *paceTicket) bool { return t.skip })
	if len(dialPace.q) == 0 {
		return
	}
	now := time.Now()
	if wait := dialPace.next.Sub(now); wait > 0 {
		if dialPace.timer == nil {
			dialPace.timer = time.AfterFunc(wait, func() {
				dialPace.Lock()
				defer dialPace.Unlock()
				dialPace.timer = nil
				paceRunLocked()
			})
		}
		return
	}
	best := 0
	for i, t := range dialPace.q {
		b := dialPace.q[best]
		if t.rank < b.rank || (t.rank == b.rank && t.seq < b.seq) {
			best = i
		}
	}
	if dialPace.q[best].rank == paceAny {
		// one drawn from them, not the first to come
		var drawn []int
		for i, t := range dialPace.q {
			if t.rank == paceAny {
				drawn = append(drawn, i)
			}
		}
		best = drawn[mrand.IntN(len(drawn))]
	}
	t := dialPace.q[best]
	dialPace.q = slices.Delete(dialPace.q, best, best+1)
	t.at = now
	if h := paceGrantHook; h != nil {
		h(t)
	}
	close(t.ok)
	dialPace.last = now
	dialPace.next = now.Add(paceDraw())
	paceRunLocked()
}

// pair c was written to: its batch goes first for a while, the answer
// comes in there
func paceNoteSent(c convPair) {
	if c.dev != nil {
		return
	}
	_, rcvPk, err := c.rcvAddress()
	if err != nil {
		return
	}
	set := contactSet(c.ident)
	n, ok := batchFind(set, rcvPk)
	if !ok {
		return
	}
	lane := batchLane(set, n)
	dialPace.Lock()
	defer dialPace.Unlock()
	if dialPace.sent == nil || len(dialPace.sent) > 1024 {
		dialPace.sent = map[string]time.Time{}
	}
	dialPace.sent[lane] = time.Now().Add(paceSentFor)
}

func paceSentLately(lane string) bool {
	dialPace.Lock()
	defer dialPace.Unlock()
	until, ok := dialPace.sent[lane]
	return ok && time.Now().Before(until)
}

// the lane the open chat's address listens on, "" for none: its batch
// goes first whichever of its addresses dials it
func paceOpenLane() string {
	f, _ := firstTag.Load().(string)
	if f == "" {
		return ""
	}
	knockNotesMu.Lock()
	defer knockNotesMu.Unlock()
	return knockNotes[f].lane
}

// called with each place given, under dialPace. for the tests
var paceGrantHook func(*paceTicket)

// u has failed since it last answered
func relayFailingNow(u string) bool {
	relayHealthMu.Lock()
	defer relayHealthMu.Unlock()
	return relayFails[u] > 0
}

// the rank of a runner's socket: tag its peer, lane its batch's or own.
// made: its turn came from the start, or from a network change or the app
// coming to the front (subTurn.made)
func paceRankFor(tag, lane string, made bool) int {
	if !made {
		return paceAny
	}
	switch {
	case isFirstTag(tag), lane == paceOpenLane(), paceSentLately(lane):
		return paceFirst
	case lane == startFirstLane():
		return paceTop
	}
	return paceRest
}

// dials through tor take a line of their own. each is a stream, often a
// circuit, then tls and a websocket upgrade, all through one guard
// connection, and tor builds 32 circuits at a time at most (an onion dial
// takes an intro and a rendezvous one). so at most torDialCap of them are
// out at once, one more going as one ends, best rank first, the redials
// drawn. the open chat's goes at once, past the cap. a stuck dial holds its
// place until its own timeout, which is the point: a jammed guard gets
// fewer new circuits, not more. after a wave of losses (torWaveFrom sockets
// through tor lost within torWaveFor) a place also waits torBrakeGap plus
// jitter after the last while losses come, then a shorter gap until the
// line is empty: the guard that comes back gets the wave as a trickle. there is no
// last slot: what does not fit waits in line, it never bunches at the end.
// sends take no place. a cap of 0 turns the line off
var torDialCap = func() *atomic.Int64 {
	var v atomic.Int64
	v.Store(12)
	return &v
}()

var (
	torWaveFrom                 = 6
	torWaveFor                  = 15 * time.Second
	torBrakeGap, torBrakeJitter = newDur(250 * time.Millisecond), newDur(250 * time.Millisecond)
	// once the losses stopped, what the wave left in line goes 100 ms plus
	// up to 50 apart, about 8 a second: 600 sockets in ~75 s, where all at
	// once would hand a guard that just came back the whole jam again
	torDrainGap, torDrainJitter = newDur(100 * time.Millisecond), newDur(50 * time.Millisecond)
)

var torLine struct {
	sync.Mutex
	q   []*paceTicket
	out int
	seq uint64
	// in a wave, no place before this
	next  time.Time
	timer *time.Timer
	// the last place a check-in's bound gave
	due time.Time
	gen int
	// a wave is on, or its backlog still waits
	waving bool
	// tor carried again after a stall: places a drain gap apart till then
	drainTill time.Time
	// lane|url -> when the socket through tor was lost
	lost map[string]time.Time
	// places out per relay not ours, and for all of them together
	outBy     map[string]int
	outOthers int
}

// the most places a relay not ours may hold in the tor line: a slow or
// dead one holds each for its dial's whole timeout, and our stores' dials
// must still find room
func torDialShare(cap int64) int {
	return max(1, int(cap)/3)
}

// the socket of lane to u was lost or its dial failed. only tor's count
func noteTorLoss(lane, u string) {
	if !relayOverTor(lane, u) {
		return
	}
	torLine.Lock()
	if torLine.lost == nil {
		torLine.lost = map[string]time.Time{}
	}
	torLine.lost[lane+"|"+u] = time.Now()
	torLine.Unlock()
}

// a wave is on. torLine held
func torWaveLocked(now time.Time) bool {
	n := 0
	for k, at := range torLine.lost {
		if now.Sub(at) >= torWaveFor {
			delete(torLine.lost, k)
			continue
		}
		n++
	}
	return n >= torWaveFrom
}

// tor carries again after a stall: the redials that follow drain through
// the line a gap apart (torDrainGap, ~8 a second), as a jam's backlog does
func torLineDrain() {
	torLine.Lock()
	torLine.drainTill = time.Now().Add(torDrainFor)
	torLine.Unlock()
}

// how long the redials after a stall go a drain gap apart. the runners join
// one by one as their kicks land, so the line may be empty in between
var torDrainFor = 30 * time.Second

// a wake, a new network, a mode switch: what was lost before says nothing
// of the route now
func torBrakeClear() {
	torLine.Lock()
	torLine.lost = nil
	torLine.next = time.Time{}
	torLine.waving = false
	torLine.drainTill = time.Time{}
	torLine.Unlock()
	torLineRun()
}

// a dial through tor takes its place in the line, nil when it needs none
func torLineJoin(lane, u string, rank int) *paceTicket {
	if torDialCap.Load() <= 0 || !relayOverTor(lane, u) {
		return nil
	}
	// before torLine: it takes nostrMu
	own := isOwnRelay(u)
	torLine.Lock()
	defer torLine.Unlock()
	torLine.seq++
	t := &paceTicket{rank: rank, seq: torLine.seq, url: u, lane: lane, ok: make(chan struct{}), tor: true, own: own}
	if rank == paceFirst {
		torGrantLocked(t, time.Now())
		return t
	}
	torLine.q = append(torLine.q, t)
	torRunLocked()
	return t
}

// the longest a place counts against the cap: past every dial's own
// timeout (onionDialWait 45 s), so a place nothing gave back cannot hold
// the line for good
var torPlaceMax = 90 * time.Second

// torLine held
func torGrantLocked(t *paceTicket, at time.Time) {
	t.at = at
	t.held = true
	t.gen = torLine.gen
	torLine.out++
	if !t.own {
		if torLine.outBy == nil {
			torLine.outBy = map[string]int{}
		}
		torLine.outBy[t.url]++
		torLine.outOthers++
	}
	time.AfterFunc(time.Until(at)+torPlaceMax, t.done)
	if h := torGrantHook; h != nil {
		h(t)
	}
	close(t.ok)
}

// called with each tor place given, under torLine. for the tests
var torGrantHook func(*paceTicket)

func torLineRun() {
	torLine.Lock()
	torRunLocked()
	torLine.Unlock()
}

// under torLine: places for the best tickets while the cap has room, in a
// wave one a gap apart
func torRunLocked() {
	for len(torLine.q) > 0 && int64(torLine.out) < torDialCap.Load() {
		now := time.Now()
		// a wave holds until what it left in line is out: a guard that
		// comes back gets the backlog a gap apart, not all at once
		fresh := torWaveLocked(now)
		if fresh {
			torLine.waving = true
		}
		wave := torBrakeGap.Load() > 0 && (torLine.waving || now.Before(torLine.drainTill))
		if wave {
			if wait := torLine.next.Sub(now); wait > 0 {
				if torLine.timer == nil {
					torLine.timer = time.AfterFunc(wait, func() {
						torLine.Lock()
						torLine.timer = nil
						torRunLocked()
						torLine.Unlock()
					})
				}
				return
			}
		}
		// a relay not ours at its share waits for one of its own to end
		// and all of them together leave a share for ours
		share := torDialShare(torDialCap.Load())
		othersMax := max(1, int(torDialCap.Load())-share)
		// and only while the stream budget has room past ours
		room := streamRoomForOthers()
		may := func(t *paceTicket) bool {
			return t.own || (room && torLine.outBy[t.url] < share && torLine.outOthers < othersMax)
		}
		best := -1
		for i, t := range torLine.q {
			if !may(t) {
				continue
			}
			if best < 0 {
				best = i
				continue
			}
			b := torLine.q[best]
			if t.rank < b.rank || (t.rank == b.rank && t.seq < b.seq) {
				best = i
			}
		}
		if best < 0 {
			return
		}
		if torLine.q[best].rank == paceAny {
			var drawn []int
			for i, t := range torLine.q {
				if t.rank == paceAny && may(t) {
					drawn = append(drawn, i)
				}
			}
			best = drawn[mrand.IntN(len(drawn))]
		}
		t := torLine.q[best]
		torLine.q = slices.Delete(torLine.q, best, best+1)
		torGrantLocked(t, now)
		if wave {
			gap, jit := torBrakeGap.Load(), torBrakeJitter.Load()
			if !fresh {
				// the losses stopped: the backlog drains quicker
				gap, jit = min(gap, torDrainGap.Load()), min(jit, torDrainJitter.Load())
			}
			torLine.next = now.Add(time.Duration(gap + mrand.Int64N(jit+1)))
		}
	}
	if len(torLine.q) == 0 && !torWaveLocked(time.Now()) {
		torLine.waving = false
	}
}

// a tor ticket's wait: its place, in a check-in no later than a place's in
// the direct line, those a short gap apart
func (t *paceTicket) waitTor(ctx context.Context) error {
	var bound <-chan time.Time
	if inCheckIn() {
		tm := time.NewTimer(checkInPaceWait)
		defer tm.Stop()
		bound = tm.C
	}
	select {
	case <-t.ok:
		return nil
	case <-ctx.Done():
		// out of the line and its place given back under one lock: a
		// place freed in between must not grant it after it left
		torLine.Lock()
		torLine.q = slices.DeleteFunc(torLine.q, func(x *paceTicket) bool { return x == t })
		t.releaseLocked()
		torRunLocked()
		torLine.Unlock()
		return ctx.Err()
	case <-bound:
	}
	torLine.Lock()
	if isClosed(t.ok) {
		torLine.Unlock()
		return nil
	}
	torLine.q = slices.DeleteFunc(torLine.q, func(x *paceTicket) bool { return x == t })
	at := torLine.due.Add(time.Duration(paceDueGap.Load()))
	if now := time.Now(); at.Before(now) {
		at = now
	}
	torLine.due = at
	torGrantLocked(t, at)
	torLine.Unlock()
	tm := time.NewTimer(time.Until(at))
	defer tm.Stop()
	select {
	case <-tm.C:
		return nil
	case <-ctx.Done():
		t.done()
		return ctx.Err()
	}
}

// the dial t gave a place to ended, either way: the next one goes. nil and
// direct tickets hold nothing
func (t *paceTicket) done() {
	if t == nil || !t.tor {
		return
	}
	torLine.Lock()
	if t.releaseLocked() {
		torRunLocked()
	}
	torLine.Unlock()
}

// under torLine: t's place no longer counts. true when it did
func (t *paceTicket) releaseLocked() bool {
	if !t.held {
		return false
	}
	t.held = false
	if t.gen != torLine.gen {
		return false
	}
	torLine.out--
	if !t.own {
		if torLine.outBy[t.url]--; torLine.outBy[t.url] <= 0 {
			delete(torLine.outBy, t.url)
		}
		torLine.outOthers--
	}
	return true
}

// the open chat joining a tor dial still in line: it goes now
func (t *paceTicket) raiseTor(rank int) {
	torLine.Lock()
	defer torLine.Unlock()
	if isClosed(t.ok) || rank >= t.rank {
		return
	}
	t.rank = rank
	if rank == paceFirst {
		torLine.q = slices.DeleteFunc(torLine.q, func(x *paceTicket) bool { return x == t })
		torGrantLocked(t, time.Now())
	}
}

// an empty line, for the tests: places a test left held count no more
func torLineReset() {
	torLine.Lock()
	torLine.gen++
	torLine.q, torLine.out, torLine.next, torLine.due, torLine.lost, torLine.waving = nil, 0, time.Time{}, time.Time{}, nil, false
	torLine.outBy, torLine.outOthers = nil, 0
	torLine.drainTill = time.Time{}
	torLine.Unlock()
}

// tor dials out now and waiting, for the tests and the debug counters
func torLineCounts() (out, waiting int) {
	torLine.Lock()
	defer torLine.Unlock()
	return torLine.out, len(torLine.q)
}
