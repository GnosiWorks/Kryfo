// SPDX-License-Identifier: GPL-3.0-or-later
package main

// a big address book through tor: our relays keep a live socket for up to
// ownLiveCap units, a unit being a batch of up to 8 of the main identity's
// contact addresses (batches.go). a hidden chat's and a decoy's are the
// side: ownSideCap places of their own, past them a fixed round and budget
// of their own, never the main ones. past the cap the rest rotate: each
// opens its socket at a drawn time, asks since its last read (the usual
// catch-up), and closes again. a unit always goes whole, on one socket, so
// a relay never sees more addresses together than it does today.
//
// the live set is chosen once a run, at a start or a mode switch, from the
// pinned chats and the latest heard, as the public relays' list is. a chat
// just added goes live for the rest of the run, one opened in a rotated
// unit too after a drawn 5-30 s, up to ownLiveExtra of them, and nobody
// leaves the live set while the process lives. which units are live is in
// memory only.
//
// the round is a step of rotLadder, fixed once a run: every phone on one
// step looks alike to a relay, whatever its count.
//
// visits keep to rotVisitRate for all of them together, each its own next
// time drawn after the last, never a fixed order. each visit takes a new
// socks name, so a new circuit: tor does not keep an idle onion circuit for
// a rotated unit to come back to (TestRotationCosts, idle 90 s: 19 of 24
// failed on the old one).

import (
	"log"
	mrand "math/rand/v2"
	"sort"
	"strconv"
	"strings"
	"sync"
	"time"
)

// units live per run before any rotates: 92 batches are 736 contacts, and
// 16 more places are the side's, kept whether it uses them or not: the
// same 108 on every phone. vars for the tests, under rot
var (
	ownLiveCap   = 92
	ownLiveExtra = 16
	// the side (hidden chats, a decoy's batches): its own places, and past
	// them its own fixed round and budget, the same on every phone
	ownSideCap   = 16
	rotSideRound = 16 * time.Minute
	rotSideRate  = 0.1
	rotSideBurst = 2.0
	// visits of the side's at once
	rotSideInFlight = 2
	// unit visits a second, both stores together: 1.5 onion sockets, about
	// 3 circuit builds a second, what a guard takes from one client for good
	rotVisitRate = 0.75
	rotBurst     = 3.0
	// on a direct route (fast) a visit is a tls handshake and no circuit:
	// 3 sockets a second, under the direct dial pace's 3.3
	rotVisitRateDirect = 1.5
	// no round shorter than this, however few rotate
	rotRoundMin = 30 * time.Second
	// at most this many units in a visit at once, each counted no longer
	// than rotVisitMax: a stalled tor gets no pile of visits
	rotInFlightMax = 6
	rotVisitMax    = 60 * time.Second
	// the run's units are counted once none joined for rotSettle, at most
	// rotSettleMax from the run's start
	rotSettle    = 3 * time.Second
	rotSettleMax = 30 * time.Second
)

type rotPick struct {
	run    int
	placed int8
	// a rotated unit's next visit, kept for its return
	due time.Time
}

type rotUnit struct {
	lane string
	// address -> runners on it
	addrs map[string]int
	// latest heard over its addresses, unix seconds
	heard int64
	// the run it was placed in, and how: 1 live, -1 rotated, 0 not yet
	run    int
	placed int8
	// due: its next visit. visitAt: when the last began. visits: how many
	due     time.Time
	visitAt time.Time
	visits  int
	// closed when a visit begins, and when it is placed
	visitC  chan struct{}
	placedC chan struct{}
	// a visit asked for now: the chat was opened, a check-in began
	now bool
	// a hidden chat's or a decoy's: the side's places, round and budget
	side bool
	// opened, its drawn wait not out yet
	opening bool
	// runners still in the visit begun at visitAt
	inVisit int
}

var rot struct {
	sync.Mutex
	units map[string]*rotUnit
	// addr -> its unit's lane
	byAddr map[string]string
	// the run's place per lane, kept when nobody listens on it for a while:
	// a unit that comes back takes no second place (as public_live's picks)
	picks  map[string]rotPick
	run    int
	runAt  time.Time
	joinAt time.Time
	// places the run gave, the side's, the live ones past the cap it gave
	taken, sideTaken, extra int
	// the visits' budgets, refilled at rotVisitRate and rotSideRate
	tokens, sideTokens float64
	tokenAt            time.Time
	// closed on any change the loop should look at
	wakeC   chan struct{}
	looping bool
	// a look at the count is due
	armed bool
	// visits begun, for the tests and the counters
	begun int
	// the stream room held visits back
	stalled bool
	// the run's round, a step of rotLadder, 0 till it is fixed
	round time.Duration
}

// a delayed call, a seam for the tests
var rotAfter = func(d time.Duration, f func()) { time.AfterFunc(d, f) }

// the round snaps up to a step every phone shares, so its length tells
// a relay no more than the step. in units of rotLadderUnit, past the top on
// by the same pattern (32, 48, 64, 96...)
var rotLadder = []int64{1, 2, 3, 4, 6, 8, 12, 16, 24}
var rotLadderUnit = time.Minute

func rotStep(d time.Duration) time.Duration {
	for _, s := range rotLadder {
		if v := time.Duration(s) * rotLadderUnit; d <= v {
			return v
		}
	}
	top := rotLadder[len(rotLadder)-1]
	for a, b := top*4/3, top*2; ; a, b = a*2, b*2 {
		if v := time.Duration(a) * rotLadderUnit; d <= v {
			return v
		}
		if v := time.Duration(b) * rotLadderUnit; d <= v {
			return v
		}
	}
}

// the main identity's contact batches: the everyday schedule. a hidden
// chat's unit and a decoy's are the side's: on one schedule with the main
// ones the round and the budget would tie them to this phone (and in fast
// to its ip)
func rotatedLane(lane string) bool {
	return strings.HasPrefix(lane, laneEveryday+":"+strconv.Itoa(mainIdent)+":")
}

func rotSideLane(lane string) bool { return rankedLane(lane) && !rotatedLane(lane) }

// under rot: the cap of u's kind, and how many of its kind there are
func rotCapOf(side bool) int {
	if side {
		return ownSideCap
	}
	return ownLiveCap
}

func rotKindLenLocked(side bool) int {
	n := 0
	for _, u := range rot.units {
		if u.side == side {
			n++
		}
	}
	return n
}

// under rot: the places of u's kind given
func rotTakenOf(side bool) *int {
	if side {
		return &rot.sideTaken
	}
	return &rot.taken
}

// under rot: u's round. the side's is fixed
func rotRoundOfLocked(u *rotUnit) time.Duration {
	if u.side {
		return rotSideRound
	}
	return rotRoundLocked()
}

// for the tests: the visit's start, under rot
var rotVisitHook func(lane string, at time.Time)

// the tests' switch for the visit's own since (ROTSINCE_OFF)
var rotSinceOff = false

// how far back from its last read a visit asks: the stamps' 10 h jitter
// and a sender's clock up to 4 h slow
const rotSinceBack = 14 * time.Hour

// the clock, a seam for the tests
var rotNow = time.Now

func rotInit() {
	if rot.units == nil {
		rot.units = map[string]*rotUnit{}
		rot.byAddr = map[string]string{}
		rot.picks = map[string]rotPick{}
		rot.wakeC = make(chan struct{})
		rot.tokens = rotBurst
		rot.sideTokens = rotSideBurst
	}
}

func rotWakeLocked() {
	rotInit()
	close(rot.wakeC)
	rot.wakeC = make(chan struct{})
}

// a runner of an own relay entry listens on addr in lane. fresh: just
// added, live till the next start. the unit it returns is the one to ask
func rotJoin(lane, addr string, heard int64, fresh bool) *rotUnit {
	rot.Lock()
	defer rot.Unlock()
	rotInit()
	u := rot.units[lane]
	if u == nil {
		u = &rotUnit{lane: lane, side: rotSideLane(lane), addrs: map[string]int{}, visitC: make(chan struct{}), placedC: make(chan struct{})}
		rot.units[lane] = u
		// back in the same run: the place it had
		if p, ok := rot.picks[lane]; ok && p.run == rot.run && p.placed != 0 {
			u.run, u.placed = p.run, p.placed
			if p.placed < 0 {
				// the next visit it had: listening again pushes no read out
				u.due = p.due
				if u.due.IsZero() {
					u.due = rotNow().Add(time.Duration(mrand.Int64N(int64(rotRoundOfLocked(u)) + 1)))
				} else if now := rotNow(); u.side && !u.due.After(now) {
					// passed while away: drawn over the next part of its
					// round, never at the rejoin a person's act caused
					u.due = now.Add(time.Millisecond + time.Duration(mrand.Int64N(int64(rotSideRound*15/100)+1)))
				}
				if !rot.looping {
					rot.looping = true
					go rotLoop()
				}
			}
		}
		if rot.runAt.IsZero() {
			rot.runAt = rotNow()
		}
		rot.joinAt = rotNow()
	}
	u.addrs[addr]++
	rot.byAddr[addr] = lane
	u.heard = max(u.heard, heard)
	if fresh && !(u.run == rot.run && u.placed > 0) {
		// the person's own act: live whatever the count
		u.run, u.placed = rot.run, 1
		close(u.placedC)
		u.placedC = make(chan struct{})
		rotWakeLocked()
	}
	return u
}

// the runner ends. a unit nobody listens on goes, its place stays given
func rotLeave(u *rotUnit, addr string) {
	rot.Lock()
	defer rot.Unlock()
	if u.addrs[addr]--; u.addrs[addr] <= 0 {
		delete(u.addrs, addr)
		if rot.byAddr[addr] == u.lane {
			delete(rot.byAddr, addr)
		}
	}
	if len(u.addrs) == 0 && rot.units[u.lane] == u {
		if u.run == rot.run && u.placed != 0 {
			rot.picks[u.lane] = rotPick{u.run, u.placed, u.due}
		}
		delete(rot.units, u.lane)
		rotWakeLocked()
	}
}

// a mode switch: every runner starts again, the live set is chosen anew
func rotNewRun() {
	rot.Lock()
	defer rot.Unlock()
	rotInit()
	rot.run++
	rot.taken, rot.sideTaken, rot.extra = 0, 0, 0
	rot.round = 0
	rot.picks = map[string]rotPick{}
	rot.runAt, rot.joinAt = rotNow(), time.Time{}
	rotWakeLocked()
}

// under rot. how long the run's count still waits
func rotSettleLocked(now time.Time) time.Duration {
	most := rotSettleMax - now.Sub(rot.runAt)
	if most <= 0 {
		return 0
	}
	if rot.joinAt.IsZero() {
		return min(rotSettle, most)
	}
	return min(rotSettle-now.Sub(rot.joinAt), most)
}

// under rot: whether u ranks within the cap. pinned first, then the latest
// heard, the lane breaking ties
func rotRankedLocked(u *rotUnit) bool {
	cap := rotCapOf(u.side)
	if rotKindLenLocked(u.side) <= cap {
		return true
	}
	pin := rotPinnedLocked(u)
	ahead := 0
	for _, o := range rot.units {
		if o == u || o.side != u.side {
			continue
		}
		op := rotPinnedLocked(o)
		if (op && !pin) || (op == pin && (o.heard > u.heard || (o.heard == u.heard && o.lane < u.lane))) {
			if ahead++; ahead >= cap {
				return false
			}
		}
	}
	return true
}

// under rot. livePinned is under liveMu, taken after rot only
func rotPinnedLocked(u *rotUnit) bool {
	liveMu.Lock()
	defer liveMu.Unlock()
	for a := range u.addrs {
		if livePinned[a] {
			return true
		}
	}
	return false
}

// under rot: the run's round, once fixed. before, what it would be now
func rotRoundLocked() time.Duration {
	if rot.round > 0 {
		return rot.round
	}
	return rotCountRoundLocked()
}

// under rot: the round from how many rotate, or are past the cap, snapped
// to its step
func rotCountRoundLocked() time.Duration {
	n := 0
	for _, u := range rot.units {
		if !u.side && u.run == rot.run && u.placed < 0 {
			n++
		}
	}
	n = max(n, rotKindLenLocked(false)-ownLiveCap)
	// a tenth spare, so the draws' spread does not queue for good
	r := time.Duration(float64(n) / (rotRate() * 0.9) * float64(time.Second))
	return rotStep(max(r, rotRoundMin))
}

// under rot: the round is fixed for the run, once a unit rotates. who
// joins or goes live after moves nothing; visits a second only fall
func rotFixRoundLocked() {
	if rot.round == 0 {
		rot.round = rotCountRoundLocked()
	}
}

// visits a second for the route now. modeNeedsTor takes no lock rot guards
func rotRate() float64 {
	if modeNeedsTor() {
		return rotVisitRate
	}
	return rotVisitRateDirect
}

// a visit's next, drawn: the round, 15 % either way
func rotDraw(round time.Duration) time.Duration {
	return round*85/100 + time.Duration(mrand.Int64N(int64(round*30/100)+1))
}

// where u stands: live, or rotated with the channel its next visit closes.
// before the run's count is in, a unit reads live (a start dials every
// socket anyway) and placed closes once it is placed: a socket of a unit
// placed rotated then closes once it caught up
func rotPlace(u *rotUnit) (live bool, visit, placed <-chan struct{}) {
	rot.Lock()
	defer rot.Unlock()
	if u.run == rot.run && u.placed != 0 {
		return u.placed > 0, u.visitC, nil
	}
	now := rotNow()
	if w := rotSettleLocked(now); w > 0 {
		rotArmLocked(w)
		return true, nil, u.placedC
	}
	rotPlaceLocked(u, now, rotRankedLocked(u))
	return u.placed > 0, u.visitC, nil
}

// under rot: u placed now, live if it ranks and the cap has room
func rotPlaceLocked(u *rotUnit, now time.Time, ranked bool) {
	u.run = rot.run
	// at or below the cap every unit is live, whatever was counted
	cap, taken := rotCapOf(u.side), rotTakenOf(u.side)
	if rotKindLenLocked(u.side) <= cap || (ranked && *taken < cap) {
		u.placed = 1
		*taken++
	} else {
		u.placed = -1
		if !u.side {
			rotFixRoundLocked()
		}
		// the first visit anywhere in the first round
		u.due = now.Add(time.Duration(mrand.Int64N(int64(rotRoundOfLocked(u)) + 1)))
		if !rot.looping {
			rot.looping = true
			go rotLoop()
		}
	}
	close(u.placedC)
	u.placedC = make(chan struct{})
	rotWakeLocked()
}

// under rot: the count is looked at again in d
func rotArmLocked(d time.Duration) {
	if rot.armed {
		return
	}
	rot.armed = true
	time.AfterFunc(d, rotDecide)
}

// the run's count is in: every unit not placed yet is placed, best first
func rotDecide() {
	rot.Lock()
	defer rot.Unlock()
	rot.armed = false
	now := rotNow()
	if w := rotSettleLocked(now); w > 0 {
		rotArmLocked(w)
		return
	}
	var wait []*rotUnit
	for _, u := range rot.units {
		if !(u.run == rot.run && u.placed != 0) {
			wait = append(wait, u)
		}
	}
	pin := map[*rotUnit]bool{}
	for _, u := range wait {
		pin[u] = rotPinnedLocked(u)
	}
	sort.Slice(wait, func(i, j int) bool {
		a, b := wait[i], wait[j]
		if pin[a] != pin[b] {
			return pin[a]
		}
		if a.heard != b.heard {
			return a.heard > b.heard
		}
		return a.lane < b.lane
	})
	// the round is drawn from all of them: placed rotated first. each kind
	// to its own places
	all := [2]bool{rotKindLenLocked(false) <= ownLiveCap, rotKindLenLocked(true) <= ownSideCap}
	for _, u := range wait {
		u.run = rot.run
		k := 0
		if u.side {
			k = 1
		}
		if taken := rotTakenOf(u.side); all[k] || *taken < rotCapOf(u.side) {
			u.placed = 1
			*taken++
		} else {
			u.placed = -1
			if !u.side {
				rotFixRoundLocked()
			}
		}
	}
	for _, u := range wait {
		if u.placed < 0 {
			u.due = now.Add(time.Duration(mrand.Int64N(int64(rotRoundOfLocked(u)) + 1)))
			if !rot.looping {
				rot.looping = true
				go rotLoop()
			}
		}
		close(u.placedC)
		u.placedC = make(chan struct{})
	}
	if len(wait) > 0 {
		rotWakeLocked()
	}
}

// whether u is live now
func rotLive(u *rotUnit) bool {
	rot.Lock()
	defer rot.Unlock()
	return u.run == rot.run && u.placed > 0
}

// an opened chat's read waits this long, drawn each open
var rotOpenMin, rotOpenMax = 5 * time.Second, 30 * time.Second

// the chat on lane was opened: after a drawn wait its unit goes live for the
// rest of the run while there is room, else is read once. never at once, or
// the relay sees the open. a send begins nothing: its batch's read would
// land in the second the send lands at the peer's address
func rotActive(lane string) {
	if lane == "" {
		return
	}
	rot.Lock()
	defer rot.Unlock()
	u := rot.units[lane]
	if u == nil || u.run != rot.run || u.placed >= 0 || u.opening {
		return
	}
	u.opening = true
	run := rot.run
	d := rotOpenMin + time.Duration(mrand.Int64N(int64(rotOpenMax-rotOpenMin)+1))
	rotAfter(d, func() { rotOpened(u, run) })
}

// an opened chat's wait is out
func rotOpened(u *rotUnit, run int) {
	rot.Lock()
	defer rot.Unlock()
	u.opening = false
	if rot.units[u.lane] != u || u.run != run || run != rot.run || u.placed >= 0 {
		return
	}
	if !u.side && rot.extra < ownLiveExtra {
		rot.extra++
		u.placed = 1
		log.Printf("nostr: an opened chat's batch stays live (%d of %d)", rot.extra, ownLiveExtra)
		// its runners wake and stay
		rotBeginLocked(u, rotNow())
	} else {
		u.now = true
	}
	rotWakeLocked()
}

// the open chat's address
func rotOpenChat() { rotActive(paceOpenLane()) }

// a check-in began: every rotated unit is read in it, as every live one.
// past the budget, the in-flight cap and the stream room: the app opens the
// window only with tor asleep in the background, where a start dials every
// socket anyway, so keep it so
func rotCheckIn() {
	rot.Lock()
	defer rot.Unlock()
	rotInit()
	for _, u := range rot.units {
		if u.run == rot.run && u.placed < 0 {
			u.now = true
		}
	}
	rotWakeLocked()
}

// under rot: u's visit begins at now. a new socks name, so a new circuit
func rotBeginLocked(u *rotUnit, now time.Time) {
	u.now = false
	u.visitAt = now
	u.visits++
	// the runners that wake for it count themselves in (rotVisitJoin)
	u.inVisit = 0
	u.due = now.Add(rotDraw(rotRoundOfLocked(u)))
	rot.begun++
	if h := rotVisitHook; h != nil {
		h(u.lane, now)
	}
	renewLaneName(u.lane)
	close(u.visitC)
	u.visitC = make(chan struct{})
}

// a runner woke for u's visit: it counts until its read is over
func rotVisitJoin(u *rotUnit) {
	rot.Lock()
	u.inVisit++
	rot.Unlock()
}

// an address's read in u's visit is over, caught up or not
func rotVisitDone(u *rotUnit) {
	rot.Lock()
	defer rot.Unlock()
	if u.inVisit > 0 {
		u.inVisit--
		if u.inVisit == 0 {
			rotWakeLocked()
		}
	}
}

// under rot: units of a kind in a visit now
func rotInFlightLocked(now time.Time, side bool) int {
	n := 0
	for _, u := range rot.units {
		if u.side == side && u.inVisit > 0 && now.Sub(u.visitAt) < rotVisitMax {
			n++
		}
	}
	return n
}

// under rot: the next visit to begin and how long until it may. nil: none
// waits. a check-in's or an opened chat's goes at once, past the budget
func rotNextLocked(now time.Time) (*rotUnit, time.Duration) {
	dt := now.Sub(rot.tokenAt).Seconds()
	if rot.tokenAt.IsZero() {
		dt = 0
	}
	rot.tokens = min(rotBurst, rot.tokens+dt*rotRate())
	rot.sideTokens = min(rotSideBurst, rot.sideTokens+dt*rotSideRate)
	rot.tokenAt = now
	// the room is back after a stall: the side's overdue visits are drawn
	// over the next part of their round, or they would begin in the instant
	// the main ones do, at a time this phone's load picked
	room := streamRoomForVisit()
	if rot.stalled && room {
		rot.stalled = false
		for _, u := range rot.units {
			if u.side && u.run == rot.run && u.placed < 0 && !u.now && !u.due.After(now) {
				u.due = now.Add(time.Millisecond + time.Duration(mrand.Int64N(int64(rotSideRound*15/100)+1)))
			}
		}
	}
	// past the room one visit at a time, so held sockets never stop the
	// rotation for good
	inFlight := rotInFlightLocked(now, false) + rotInFlightLocked(now, true)
	oneMore := !room && inFlight == 0 && streamRoomForOneVisit()
	// the next of each kind, each on its own budget
	var best [2]*rotUnit
	var urgent []*rotUnit
	for _, u := range rot.units {
		if u.run != rot.run || u.placed >= 0 {
			continue
		}
		if u.now {
			urgent = append(urgent, u)
			continue
		}
		k := 0
		if u.side {
			k = 1
		}
		if b := best[k]; b == nil || u.due.Before(b.due) || (u.due.Equal(b.due) && u.lane < b.lane) {
			best[k] = u
		}
	}
	if len(urgent) > 0 {
		sort.Slice(urgent, func(i, j int) bool { return urgent[i].lane < urgent[j].lane })
		return urgent[0], 0
	}
	var next *rotUnit
	var nextWait time.Duration
	for k, b := range best {
		if b == nil {
			continue
		}
		tokens, rate, inMax := rot.tokens, rotRate(), rotInFlightMax
		if k == 1 {
			tokens, rate, inMax = rot.sideTokens, rotSideRate, rotSideInFlight
		}
		wait := b.due.Sub(now)
		if tokens < 1 {
			wait = max(wait, time.Duration((1-tokens)/rate*float64(time.Second))+time.Millisecond)
		}
		if rotInFlightLocked(now, k == 1) >= inMax || !(room || oneMore) {
			// looked at again when one ends, or a second on
			wait = max(wait, time.Second)
			if !room {
				rot.stalled = true
			}
		}
		wait = max(wait, 0)
		if next == nil || wait < nextWait {
			next, nextWait = b, wait
		}
	}
	return next, nextWait
}

// under rot: one step at now. the visit begun, or how long to wait
func rotStepLocked(now time.Time) (begun *rotUnit, wait time.Duration, idle bool) {
	u, w := rotNextLocked(now)
	if u == nil {
		return nil, 0, true
	}
	if w > 0 {
		return nil, w, false
	}
	if !u.now {
		if u.side {
			rot.sideTokens--
		} else {
			rot.tokens--
		}
	}
	rotBeginLocked(u, now)
	return u, 0, false
}

func rotLoop() {
	for {
		rot.Lock()
		_, wait, idle := rotStepLocked(rotNow())
		if idle {
			rot.looping = false
			rot.Unlock()
			return
		}
		wake := rot.wakeC
		rot.Unlock()
		if wait <= 0 {
			continue
		}
		t := time.NewTimer(wait)
		select {
		case <-t.C:
		case <-wake:
			t.Stop()
		}
	}
}

// for the counters and the tests: units live, rotated, visits begun
func rotCounts() (live, rotated, begun int) {
	rot.Lock()
	defer rot.Unlock()
	for _, u := range rot.units {
		if u.run != rot.run {
			continue
		}
		switch {
		case u.placed > 0:
			live++
		case u.placed < 0:
			rotated++
		}
	}
	return live, rotated, rot.begun
}

// for the tests: nothing of a run before
func rotReset() {
	rot.Lock()
	defer rot.Unlock()
	rot.units, rot.byAddr, rot.picks = nil, nil, nil
	rot.run, rot.taken, rot.sideTaken, rot.extra, rot.begun, rot.armed = 0, 0, 0, 0, 0, false
	rot.stalled = false
	rot.round = 0
	rot.runAt, rot.joinAt, rot.tokenAt = time.Time{}, time.Time{}, time.Time{}
	rotInit()
}

// when u's latest visit began, the zero time for none
func rotVisitAt(u *rotUnit) time.Time {
	rot.Lock()
	defer rot.Unlock()
	return u.visitAt
}

// whether addr's unit is live in this run, for the cover's targets: a
// rotated unit reads twelve hours again at each visit
func rotAddrLive(addr string) bool {
	rot.Lock()
	defer rot.Unlock()
	lane, ok := rot.byAddr[addr]
	// the main identity's contact batches alone, never a hidden chat's unit
	if !ok || !strings.HasPrefix(lane, laneEveryday+":"+strconv.Itoa(mainIdent)+":") {
		return false
	}
	u := rot.units[lane]
	return u != nil && u.run == rot.run && u.placed > 0
}
