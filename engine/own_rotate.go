// SPDX-License-Identifier: GPL-3.0-or-later
package main

// a big address book through tor: our relays keep a live socket for up to
// ownLiveCap units, a unit being a batch of up to 8 contact addresses
// (batches.go) or a hidden chat's address. past the cap the rest rotate:
// each opens its socket at a drawn time, asks since its anchor (the usual
// catch-up), and closes again. a unit always goes whole, on one socket, so
// a relay never sees more addresses together than it does today.
//
// the live set is chosen once a run, at a start or a mode switch, from the
// pinned chats and the latest heard, as the public relays' list is. a chat
// opened or just added in a rotated unit goes live for the rest of the run,
// up to ownLiveExtra of them, and nobody leaves the live set while the
// process lives. which units are live is in memory only.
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

// units live per run before any rotates: 100 batches are 800 contacts.
// vars for the tests, under rot
var (
	ownLiveCap   = 100
	ownLiveExtra = 16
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
	// places the run gave, the live ones past the cap it gave
	taken, extra int
	// the visits' budget, refilled at rotVisitRate
	tokens  float64
	tokenAt time.Time
	// closed on any change the loop should look at
	wakeC   chan struct{}
	looping bool
	// a look at the count is due
	armed bool
	// visits begun, for the tests and the counters
	begun int
}

// for the tests: the visit's start, under rot
var rotVisitHook func(lane string, at time.Time)

// the tests' switch for the visit's own since (ROTSINCE_OFF)
var rotSinceOff = false

// the clock, a seam for the tests
var rotNow = time.Now

func rotInit() {
	if rot.units == nil {
		rot.units = map[string]*rotUnit{}
		rot.byAddr = map[string]string{}
		rot.picks = map[string]rotPick{}
		rot.wakeC = make(chan struct{})
		rot.tokens = rotBurst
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
		u = &rotUnit{lane: lane, addrs: map[string]int{}, visitC: make(chan struct{}), placedC: make(chan struct{})}
		rot.units[lane] = u
		// back in the same run: the place it had
		if p, ok := rot.picks[lane]; ok && p.run == rot.run && p.placed != 0 {
			u.run, u.placed = p.run, p.placed
			if p.placed < 0 {
				u.due = rotNow().Add(time.Duration(mrand.Int64N(int64(rotRoundLocked()) + 1)))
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
			rot.picks[u.lane] = rotPick{u.run, u.placed}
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
	rot.taken, rot.extra = 0, 0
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
	if len(rot.units) <= ownLiveCap {
		return true
	}
	pin := rotPinnedLocked(u)
	ahead := 0
	for _, o := range rot.units {
		if o == u {
			continue
		}
		op := rotPinnedLocked(o)
		if (op && !pin) || (op == pin && (o.heard > u.heard || (o.heard == u.heard && o.lane < u.lane))) {
			if ahead++; ahead >= ownLiveCap {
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

// under rot: the round now, from how many rotate
func rotRoundLocked() time.Duration {
	n := 0
	for _, u := range rot.units {
		if u.run == rot.run && u.placed < 0 {
			n++
		}
	}
	// a tenth spare, so the draws' spread does not queue for good
	r := time.Duration(float64(n) / (rotRate() * 0.9) * float64(time.Second))
	return max(r, rotRoundMin)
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
	if len(rot.units) <= ownLiveCap || (ranked && rot.taken < ownLiveCap) {
		u.placed = 1
		rot.taken++
	} else {
		u.placed = -1
		// the first visit anywhere in the first round
		u.due = now.Add(time.Duration(mrand.Int64N(int64(rotRoundLocked()) + 1)))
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
	// the round is drawn from all of them: placed rotated first
	all := len(rot.units) <= ownLiveCap
	for _, u := range wait {
		u.run = rot.run
		if all || rot.taken < ownLiveCap {
			u.placed = 1
			rot.taken++
		} else {
			u.placed = -1
		}
	}
	for _, u := range wait {
		if u.placed < 0 {
			u.due = now.Add(time.Duration(mrand.Int64N(int64(rotRoundLocked()) + 1)))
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

// the chat on lane was opened, or written to from the open chat: its unit
// goes live for the rest of the run while there is room, else visits now
func rotActive(lane string) {
	if lane == "" {
		return
	}
	rot.Lock()
	defer rot.Unlock()
	u := rot.units[lane]
	if u == nil || u.run != rot.run || u.placed >= 0 {
		return
	}
	if rot.extra < ownLiveExtra {
		rot.extra++
		u.placed = 1
		log.Printf("nostr: an opened chat's batch stays live (%d of %d)", rot.extra, ownLiveExtra)
	} else {
		u.now = true
	}
	// live or not, it is read now
	rotBeginLocked(u, rotNow())
	rotWakeLocked()
}

// the open chat's address
func rotOpenChat() { rotActive(paceOpenLane()) }

// a check-in began: every rotated unit is read in it, as every live one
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
	u.due = now.Add(rotDraw(rotRoundLocked()))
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

// under rot: units in a visit now
func rotInFlightLocked(now time.Time) int {
	n := 0
	for _, u := range rot.units {
		if u.inVisit > 0 && now.Sub(u.visitAt) < rotVisitMax {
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
	rot.tokenAt = now
	var best *rotUnit
	var urgent []*rotUnit
	for _, u := range rot.units {
		if u.run != rot.run || u.placed >= 0 {
			continue
		}
		if u.now {
			urgent = append(urgent, u)
			continue
		}
		if best == nil || u.due.Before(best.due) || (u.due.Equal(best.due) && u.lane < best.lane) {
			best = u
		}
	}
	if len(urgent) > 0 {
		sort.Slice(urgent, func(i, j int) bool { return urgent[i].lane < urgent[j].lane })
		return urgent[0], 0
	}
	if best == nil {
		return nil, 0
	}
	wait := best.due.Sub(now)
	if t := rot.tokens; t < 1 {
		wait = max(wait, time.Duration((1-t)/rotRate()*float64(time.Second))+time.Millisecond)
	}
	if rotInFlightLocked(now) >= rotInFlightMax || !streamRoomForVisit() {
		// looked at again when one ends, or a second on
		wait = max(wait, time.Second)
	}
	return best, max(wait, 0)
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
		rot.tokens--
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
	rot.run, rot.taken, rot.extra, rot.begun, rot.armed = 0, 0, 0, 0, false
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
