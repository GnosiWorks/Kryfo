// SPDX-License-Identifier: GPL-3.0-or-later
package main

import (
	"fmt"
	"log"
	mrand "math/rand/v2"
	"strconv"
	"strings"
	"sync"
	"sync/atomic"
	"time"

	"github.com/cretz/bine/control"
)

// whether the route through tor actually carries anything. tor's own report
// is not enough: it can say bootstrapped while every relay connection through
// it fails. so the judgement comes from relay connections succeeding or
// failing. no probe of its own: a probe is battery, and a phone that pings on
// a timer can be told apart from one that does not.

var (
	routeMu sync.Mutex
	// relays whose connect failed while tor claimed ready, since the last
	// connect that worked. distinct relays, not attempts: one relay that is
	// down for its own reasons must not make the whole route look dead.
	failedSinceOK = map[string]bool{}
	firstFailAt   time.Time
	// bumped whenever the route is torn down on purpose. a route is only
	// trusted once a relay has connected since the latest bump, so nothing
	// reads the tor that is about to go as the tor that came back.
	routeGen int64
	okGen    int64 = -1
	// rescues in a row with no relay answer between, the last, and the wait after it
	rescues    int
	lastRescue time.Time
	rescueWait time.Duration
	// this dead spell's window before a rescue, jittered
	deadWait time.Duration
	// the last new-circuits step and how long until another may come
	circuitsAt   time.Time
	circuitsNext time.Duration
	// the last probe step and how long until another may come
	probeAt   time.Time
	probeNext time.Duration
	// this spell's first step (new circuits or a probe) and how long it gets before a bounce
	spellStepAt   time.Time
	spellStepHold time.Duration
	// the route generation each relay last answered in
	answeredIn = map[string]int64{}
	// the bootstrap percentage when it last moved, and when that was
	stallPct   = -1
	stallSince time.Time
	// when tor was first seen off while nobody asked for it to be
	offSince time.Time
	// the last answer that proved the route, on the monotonic clock
	lastAnswerAt time.Time
	// the last failure that spoke for the route
	lastFailAt time.Time
)

// a relay connect worked. the route carries traffic, whatever came before.
func routeNoteOK() { routeNoteOKAt(-1) }

// a connect of route generation gen (below zero: now) worked. one from before a bounce does not count
func routeNoteOKAt(gen int64) bool {
	routeMu.Lock()
	if gen >= 0 && gen != routeGen {
		routeMu.Unlock()
		return false
	}
	for k := range failedSinceOK {
		delete(failedSinceOK, k)
	}
	firstFailAt = time.Time{}
	okGen = routeGen
	lastAnswerAt = time.Now()
	deafClearLocked()
	rescues = 0
	deadWait = 0
	// a route that carried again starts the gaps from the first
	rescueWait = rescueJitter(rescueGap(0))
	routeMu.Unlock()
	startSteps.routeProven()
	wakeRouteProven()
	correctStaleStart()
	return true
}

// relay u answered through tor on a connection of route generation gen: the route carries
func routeAliveOn(gen int64, u string) {
	if !modeNeedsTor() || atomic.LoadInt32(&bounceOff) == 1 {
		return
	}
	torHealthAlive(u)
	if routeNoteOKAt(gen) {
		routeAnswered(u, gen)
		txMu.Lock()
		lastRelayOK = time.Now()
		txMu.Unlock()
	}
}

// whether the route is in doubt since t, when the bootstrap stood at pct:
// nothing answered through tor after t, the bootstrap has not climbed past
// pct, and something failed after t or the route is not proven
func routeDoubtedSince(t time.Time, pct int) bool {
	statusMu.RLock()
	st, now := torStatus, bootstrapPct
	statusMu.RUnlock()
	ok := routeOK()
	routeMu.Lock()
	answered, failed := lastAnswerAt, lastFailAt
	routeMu.Unlock()
	return doubtedSince(t, answered, failed, ok, st == "starting" && now > pct)
}

// a bootstrap that climbed since t is left to climb
func doubtedSince(t, answered, failed time.Time, ok, climbed bool) bool {
	return !answered.After(t) && !climbed && (failed.After(t) || !ok)
}

// relay u answered in route generation gen (below zero: now)
func routeAnswered(u string, gen int64) {
	routeMu.Lock()
	if gen < 0 {
		gen = routeGen
	}
	if gen == routeGen {
		answeredIn[u] = gen
	}
	routeMu.Unlock()
}

// set from the start of a bounce until tor is back on the network. a connect
// that finishes in that window went through the tor that is going.
var bounceOff int32

// a relay has just connected through tor, so tor can carry traffic whatever
// its own status says, and the status follows the relay. a status stuck at
// "starting" holds back paused uploads and gets a working tor bounced.
//
// what counts is whether the connect came after tor was back on the network,
// even while the reconnect is still finishing, since that is where the
// relays reconnect. reconnectOn bumps the route generation a second time at
// exactly that point, so okGen == routeGen says so, and bounceOff covers the
// window before it. the route watch also applies this on every tick, for a
// connect that landed while bounceOff was still set.
func correctStaleStart() {
	if !modeNeedsTor() || torIsPaused() || atomic.LoadInt32(&bounceOff) == 1 {
		return
	}
	routeMu.Lock()
	proven := okGen == routeGen
	routeMu.Unlock()
	if !proven {
		return
	}
	statusMu.Lock()
	// off too: a reconnect that gave up half way says off while the tor
	// under it carries relays
	stale := torStatus == "starting" || torStatus == "off"
	if stale {
		bootstrapPct = 100
	}
	statusMu.Unlock()
	if stale {
		log.Println("halo: a relay connected through tor while it said starting, so it is up")
		setStatus(upStatus())
	}
}

// a relay failed while tor said ready. only our relay, or one that answered on this route, speaks for tor
func routeNoteFail(u string) { routeNoteFailFrom(u, time.Time{}) }

// the same for an attempt that began at began (zero: unknown). one begun
// before the route's last answer was that relay's own: the route carried
// after it began
func routeNoteFailFrom(u string, began time.Time) {
	own := isOwnRelay(u)
	routeMu.Lock()
	defer routeMu.Unlock()
	if !began.IsZero() && okGen == routeGen && began.Before(lastAnswerAt) {
		return
	}
	// while nothing has answered on this route, every failure counts: a dead tor is always rescued
	if g, ok := answeredIn[u]; !own && okGen == routeGen && (!ok || g != routeGen) {
		return
	}
	if len(failedSinceOK) == 0 {
		firstFailAt = time.Now()
		deadWait = rescueJitter(deadFor)
	}
	failedSinceOK[u] = true
	lastFailAt = time.Now()
	// the route in doubt now: the live sockets say whether it carries
	if len(failedSinceOK) == 2 && (routeAskAt.IsZero() || time.Since(routeAskAt) >= routeAskGap) {
		routeAskAt = time.Now()
		routeAskLive()
	}
}

// in private, once two relays failed since the route's last answer, every
// live socket asks its probe, at most once a routeAskGap: a route that
// carries but was quiet says so before the pill reads no relay. the verdict
// waits routeAskWait for their answers. vars for the tests
var (
	routeAskGap  = time.Minute
	routeAskWait = 15 * time.Second
	// each socket probes at a moment drawn in this, well inside the wait
	routeAskSpread = newDur(5 * time.Second)
	// the last ask, under routeMu
	routeAskAt time.Time
	routeAsk   = struct {
		sync.Mutex
		c chan struct{}
	}{c: make(chan struct{})}
)

// the moment a socket probes when n are live: a few probe at once, as
// they did, so a small phone keeps the whole verdict wait for the answer
func routeAskSpreadFor(n int) time.Duration {
	if d := routeAskSpread.Load(); d > 0 && n >= routeAskSpreadFrom {
		return time.Duration(mrand.Int64N(d + 1))
	}
	return 0
}

// the fewest live sockets the probes are spread for
const routeAskSpreadFrom = 4

// closed at the next ask
func routeAskChan() <-chan struct{} {
	routeAsk.Lock()
	defer routeAsk.Unlock()
	return routeAsk.c
}

func routeAskLive() {
	routeAsk.Lock()
	close(routeAsk.c)
	routeAsk.c = make(chan struct{})
	routeAsk.Unlock()
}

// the phone slept: a dead spell begun before it starts again from the wake
func routeSlept() {
	torHealthReset()
	routeMu.Lock()
	for k := range failedSinceOK {
		delete(failedSinceOK, k)
	}
	firstFailAt = time.Time{}
	deadWait = 0
	deafClearLocked()
	routeMu.Unlock()
}

// the route is about to be torn down on purpose. returns the new generation.
func routeBump() int64 {
	torHealthReset()
	routeMu.Lock()
	routeGen++
	g := routeGen
	deadWait = 0
	for k := range failedSinceOK {
		delete(failedSinceOK, k)
	}
	firstFailAt = time.Time{}
	routeMu.Unlock()
	return g
}

// true when the route can carry traffic now, judged by relays rather than by
// tor. outside private mode nothing depends on tor, so it is always true.
func routeOK() bool {
	ok, _ := routeVerdict(torStatusNow())
	return ok
}

// the verdict for tor status st, and the generation it was given for, read
// under one lock so the status line never pairs one with another's
func routeVerdict(st string) (bool, int64) {
	routeMu.Lock()
	defer routeMu.Unlock()
	if !modeNeedsTor() {
		return true, routeGen
	}
	if st != "bootstrapped" && st != "publishing" && st != "reachable" {
		return false, routeGen
	}
	// nothing has connected since the latest bounce, or ever, or two relays
	// failed and nothing answers: an ask under way, or tor still opening
	// streams to our relays, is a hiccup
	return !routeDeafLocked(time.Now()), routeGen
}

func torStatusNow() string {
	statusMu.RLock()
	defer statusMu.RUnlock()
	return torStatus
}

// status|bootstrap|hsdir uploads|route carries traffic|route generation|
// our relays down while tor carries (t1), from one reading of tor's
// status: the app derives every view from it
func statusLine() string {
	statusMu.RLock()
	st, pct, up := torStatus, bootstrapPct, hsdirUploads
	statusMu.RUnlock()
	// after this tor's first publish the address stays up through a bounce:
	// tor keeps the descriptor and its intro points, and uploads again on
	// its own clock, so publishing would stand for an hour or two
	if st == "publishing" && publishedOnce.Load() {
		st = "reachable"
	}
	ok, gen := routeVerdict(st)
	n := 0
	if ok {
		n = 1
	}
	down := 0
	if !ok && relaysDownNow(time.Now()) {
		down = 1
	}
	return fmt.Sprintf("%s|%d|%d|%d|%d|%d", st, pct, up, n, gen, down)
}

func routeGeneration() int64 {
	routeMu.Lock()
	defer routeMu.Unlock()
	return routeGen
}

// how long relays may all fail while tor claims ready before the route is
// rebuilt, and the least time between two rebuilds. the gap doubles with
// every rescue that did not bring a relay back, so a network that is gone
// is not bounced every minute until the battery is.
const deadFor = 60 * time.Second

func rescueGap(n int) time.Duration {
	d := time.Minute << uint(n)
	if n > 4 || d > 15*time.Minute {
		return 15 * time.Minute
	}
	return d
}

// a tenth either way, so phones that lost a relay together do not act together. a var for the tests
var rescueJitter = func(d time.Duration) time.Duration {
	return d*9/10 + time.Duration(mrand.Int64N(int64(d/5)+1))
}

// how long a dead spell's new circuits get before the bounce, and the least time between two such steps
var (
	circuitsFor = time.Minute
	circuitsGap = 10 * time.Minute
	// the least time between two probe steps
	probeGap = 5 * time.Minute
)

// what the steps before a bounce say they are
const (
	circuitsWhy = "new circuits: "
	probeWhy    = "probe: "
)

// on a network android validated where the route carried lately, a dead
// route is tor's own state far more often than the network's, as when a
// wifi passed no tcp for a while and said nothing. the waits stop growing
// there for a while, so the route comes back within minutes of the network.
// never with bridges, and never where tor did not carry lately: a censored
// network android validates would get a bounce every few minutes for good
var (
	rescueGapLive  = 3 * time.Minute
	stallLimitLive = 6 * time.Minute
	// how long after the route's last answer the waits stay short
	liveProvenFor = 30 * time.Minute
)

// android has said the default network is there and reaches the internet,
// and no bridge is in use. before its first word, as on a computer: no
func netValidated() bool {
	n, ok := netDetailTrusted()
	return ok && n.On && n.Validated && !n.Limited && !bridgesEnabled()
}

// when the network now in place came, by the last change said
func netSince() time.Time {
	netMu.Lock()
	defer netMu.Unlock()
	return netChangedAt
}

// the route answered on this network within liveProvenFor of now. routeMu
func provenHereLately(now, since time.Time) bool {
	return !lastAnswerAt.IsZero() && lastAnswerAt.After(since) && now.Sub(lastAnswerAt) < liveProvenFor
}

// how long a bootstrap may sit at one percentage before it is bounced. it is
// judged by the percentage not moving, never by how long bootstrapping takes:
// bridges on a slow or censored network can climb for many minutes, and every
// step up restarts this clock. the limit itself backs off too.
func stallLimit(n int) time.Duration {
	d := 3 * time.Minute << uint(n)
	if n > 3 || d > 30*time.Minute {
		return 30 * time.Minute
	}
	return d
}

var routeWatchOnce sync.Once

func startRouteWatch() {
	routeWatchOnce.Do(func() { go routeWatch() })
}

func routeWatch() {
	for {
		time.Sleep(10 * time.Second)
		correctStaleStart()
		if netValveDue(time.Now()) {
			go netValveTry()
		}
		why := routeNeedsRescue(time.Now())
		switch {
		case why == "":
		case strings.HasPrefix(why, circuitsWhy):
			log.Printf("halo: route rescue: %s", why)
			go rescueCircuits()
		case strings.HasPrefix(why, probeWhy):
			// every live socket asks its probe, waiting runners dial now
			log.Printf("halo: route rescue: %s", why)
			kickRelays()
		case strings.HasPrefix(why, deafNewnymWhy):
			log.Printf("halo: route rescue: %s", why)
			go rescueNewnym()
		case strings.HasPrefix(why, deafRestartWhy):
			log.Printf("halo: route rescue: %s", why)
			atomic.StoreInt64(&lastTorRestart, 0)
			go rescueRestart(rescueKind(strings.TrimPrefix(why, deafRestartWhy)))
		default:
			log.Printf("halo: route rescue: %s", why)
			atomic.StoreInt64(&lastTorRestart, 0)
			go rescueBounce(rescueKind(why))
		}
	}
}

// the route watch's bounce. a var: the load test's tor stand-in has no
// control port and bounces itself
var rescueBounce func(why string)

func init() { rescueBounce = func(why string) { reconnectTorFor(why) } }

// the decision, apart from the loop so it can be tested with a clock. "" when
// nothing should happen, otherwise the reason. records the rescue it allows.
func routeNeedsRescue(now time.Time) string {
	// a spell from before a sleep is not judged on
	wakeCheck()
	// fast keeps tor for its rooms, hidden chats and public relays: a tor
	// that stalls there gets the stall rule's bounce, and nothing else of
	// private's watch
	fast := !modeNeedsTor()
	if torIsPaused() {
		// asleep on purpose: the spell is over, the wake starts afresh
		deafClear()
		return ""
	}
	// no network: nothing can get through, and a rescue then only spends
	// tor's guards and the back-off. the change that brings one bounces
	if netOffline.Load() {
		return ""
	}
	// automatic owns the bounces while it tries: not counted as a rescue
	if autoGateHeld() {
		return ""
	}
	if atomic.LoadInt32(&reconnectRunning) == 1 || atomic.LoadInt32(&torRestarting) == 1 {
		return ""
	}
	statusMu.RLock()
	st, pct := torStatus, bootstrapPct
	statusMu.RUnlock()
	// before routeMu: it takes mu
	up := st == "off" && torUp()
	live := netValidated()
	// a network android validated, no bridges: there, or where the route
	// carried lately, a stall may be judged fast. a cold start on a
	// censored or a bridged network keeps the slower rules
	valid := live
	since := netSince()
	stallWhy := torStallWhy(now)
	ready := st == "bootstrapped" || st == "publishing" || st == "reachable"
	// before routeMu: bridgeMu, torHealth, reconnectMu, netInfoMu
	bridged := bridgesEnabled()
	onionCoded := onionRefusedNow(now)
	bouncedAt := lastBounceTime()
	unchecked := netUnchecked()
	others := otherOKAt()
	if fast {
		if stallWhy == "" || !ready || !valid || !torUp() {
			return ""
		}
		if !fastStallDue(now) {
			return ""
		}
		return stallWhy
	}

	routeMu.Lock()
	defer routeMu.Unlock()
	live = live && provenHereLately(now, since)

	if st != "starting" {
		stallPct = -1
	}
	if st != "off" {
		offSince = time.Time{}
	}
	gapOver := lastRescue.IsZero() || now.Sub(lastRescue) >= rescueWait
	switch {
	case st == "bootstrapped" || st == "publishing" || st == "reachable":
		// bytes of ours moving over tor: no spell, no step that could cut
		// the transfer (a big upload holds the probes' pongs back)
		if torFlowingAt(now) {
			deafClearLocked()
			return ""
		}
		why := readyRescueLocked(now, stallWhy, valid, since, gapOver, live)
		if why == "" {
			return deafRescueLocked(now, deafLook{live: live, bridged: bridged, onionCoded: onionCoded, bouncedAt: bouncedAt, unchecked: unchecked, others: others})
		}
		// the old rules' steps and bounces are the spell's too: its gaps
		// count from them, and its ladder goes on from where they left it
		switch {
		case !rescueIsStep(why):
			kicked := deafSteps >= 1
			deafSteps = max(deafSteps, 1) + 1
			// our onions refused from tor's memory: a bounce clears none
			// of it, the one NEWNYM in half an hour does. before the
			// relays-down look (review f1): stale memory and a relay that
			// is down look alike until the memory is gone
			if kicked && !deafRelaysDown && deafNewnymDueLocked(now, onionCoded) {
				deafStepAt = now
				return deafNewnymWhy + why
			}
			// tor carries for others: our relays are down, and nothing
			// past a bounce helps (t1)
			if relaysDownLocked(now, others, onionCoded) {
				deafStepAt = now
				return why
			}
			// as far as the spell's own bounces would have taken it: a new
			// tor, or the wish for one
			if deafRuleOn && deafSteps >= deafRestartAt && !unchecked {
				if hardRestartDueLocked(now) {
					deafStepAt = now
					return deafRestartWhy + why
				}
				noteRestartWanted(now)
			}
		case deafSteps == 0:
			deafSteps = 1
		}
		deafStepAt = now
		return why
	case st == "starting":
		if pct != stallPct {
			stallPct, stallSince = pct, now
			return ""
		}
		limit := stallLimit(rescues)
		if live && limit > stallLimitLive {
			limit = stallLimitLive
		}
		if now.Sub(stallSince) < limit {
			return ""
		}
		why := "bootstrap has not moved from " + strconv.Itoa(pct) + "% for " +
			now.Sub(stallSince).Round(time.Second).String()
		noteRescue(now, live)
		stallPct = -1
		return why
	case up:
		// a tor this process started is off and nobody paused it: a
		// reconnect gave up half way, and tor may have taken the network
		// off after it gave up. the app's watchdog only does first starts
		if offSince.IsZero() {
			offSince = now
			return ""
		}
		if now.Sub(offSince) < offFor {
			return ""
		}
		if !gapOver {
			return ""
		}
		why := "tor has been off for " + now.Sub(offSince).Round(time.Second).String()
		noteRescue(now, live)
		deafStepAt = now
		// its control port does not answer either: a bounce cannot reach
		// it, a tor of its own process can be ended and started anew
		if ctrlSilentCount() >= ctrlSilentDead {
			if hardRestartDueLocked(now) {
				return deafRestartWhy + why
			}
			// an embedded tor whose port is gone: only a new process
			// brings one, the bounce is tried all the same. not on a
			// sign-in page, as in the ready branch: the next network asks
			if !torRestartable() && !unchecked {
				noteRestartWanted(now)
			}
		}
		return why
	}
	// an off tor that never started is the app's watchdog: it starts it
	return ""
}

// the ready branch's rules from before the deaf spell: the stall rule and the
// relays' dead spell. under routeMu
func readyRescueLocked(now time.Time, stallWhy string, valid bool, since time.Time, gapOver, live bool) string {
	// tor itself opens no stream, whatever the relays: their spell
	// rule waits on two relays failing and a minute, and its first
	// step, new circuits, builds them on the same stuck guard path.
	// straight to the bounce, under the same gaps
	if why := stallWhy; why != "" && (valid || provenHereLately(now, since)) {
		if !gapOver {
			return ""
		}
		noteRescue(now, live)
		return why
	}
	dead := deadWait
	if dead == 0 {
		dead = deadFor
	}
	if len(failedSinceOK) < 2 || now.Sub(firstFailAt) < dead {
		return ""
	}
	failing := now.Sub(firstFailAt).Round(time.Second).String()
	// no bounce yet in this spell: new circuits first, or a probe when they came lately
	if rescues == 0 {
		if spellStepAt.Before(firstFailAt) {
			circuits := circuitsAt.IsZero() || now.Sub(circuitsAt) >= circuitsNext
			// a probe lately: the live sockets' own probes answer meanwhile
			if !circuits && !probeAt.IsZero() && now.Sub(probeAt) < probeNext {
				return ""
			}
			spellStepAt, spellStepHold = now, rescueJitter(circuitsFor)
			if circuits {
				circuitsAt, circuitsNext = now, rescueJitter(circuitsGap)
				return circuitsWhy + "every relay has failed for " + failing
			}
			probeAt, probeNext = now, rescueJitter(probeGap)
			return probeWhy + "every relay has failed for " + failing
		}
		if now.Sub(spellStepAt) < spellStepHold {
			return ""
		}
	}
	if !gapOver {
		return ""
	}
	why := "tor says ready but every relay has failed for " + failing
	noteRescue(now, live)
	return why
}

// a bounce is let go: the next one waits longer, on a validated network
// (live) no longer than rescueGapLive. under routeMu
func noteRescue(now time.Time, live bool) {
	rescues++
	lastRescue = now
	gap := rescueGap(rescues)
	if live && gap > rescueGapLive {
		gap = rescueGapLive
	}
	rescueWait = rescueJitter(gap)
}

// the transport screen's name for a rescue's reason
func rescueKind(why string) string {
	switch {
	case strings.HasPrefix(why, "bootstrap"):
		return whyStall
	case strings.HasPrefix(why, "tor has been off"):
		return whyTorOff
	}
	return whyRelays
}

// new socks names give new streams new circuits; no NEWNYM, which would
// drop the vanguards and onion descriptors. every runner dials now, its
// bench gone (benched while the route was dead, it did nothing wrong),
// drained through the tor line a gap apart: a bench clear without the
// drain was a wave (tor load test)
var rescueCircuits = func() {
	if torIsPaused() {
		return
	}
	noteBounce(whyCircuits)
	freshLaneNames()
	nostrDropClients()
	relayClearBenches()
	// after the clear, which ends any wave
	torLineDrain()
	kickRelays()
}

// how long tor may sit off before the watch brings it back
const offFor = 15 * time.Second

// a tor runs in this process and has an address, is a client's, or waits
// to try its onion again
func torUp() bool {
	mu.Lock()
	defer mu.Unlock()
	return torNode != nil && (myAddr != "" || torClientOnly() || onionRetrying.Load())
}

// a new network is a fresh start. the back-off grown while there was none,
// a flight's worth of rescues, must not hold off the first one on the ground
func routeFreshNetwork() {
	routeMu.Lock()
	rescues = 0
	lastRescue = time.Time{}
	rescueWait = 0
	circuitsAt = time.Time{}
	circuitsNext = 0
	spellStepAt = time.Time{}
	probeAt, probeNext = time.Time{}, 0
	stallPct = -1
	offSince = time.Time{}
	deafClearLocked()
	routeMu.Unlock()
}

// android says the network changed. tor's open connections belong to the
// network that went, and tor finds that out one timeout at a time. bounce it
// the way orbot does: DisableNetwork 1 then 0.
//
// a network that flaps must not be bounced on every flap, so the bounce waits
// for five quiet seconds after the last change, and two network bounces are
// never less than twenty seconds apart. the last change always gets one.
var (
	netMu         sync.Mutex
	netChangedAt  time.Time
	netWorker     bool
	lastNetBounce time.Time
	// when tor last went on the network, and the network the watch said
	// was there then
	netOnAt  time.Time
	netOnNet netInfo
)

// vars rather than consts so the test can run the debounce in milliseconds
var (
	netQuiet = 5 * time.Second
	netGap   = 20 * time.Second
)

// the app said there is no network at all: airplane mode, or nothing in
// range. a bounce then proves nothing, so it waits for the network to come
var netOffline atomic.Bool

// when the network went, zero while there is one, and the tries the valve
// made since. netGoneMu
var (
	netGoneMu    sync.Mutex
	netGoneAt    time.Time
	netValveN    int
	netValveLast time.Time
)

// whether there is a network now, from whichever call says so. true when
// there was none before
func setOffline(off bool) (was bool) {
	netGoneMu.Lock()
	defer netGoneMu.Unlock()
	was = netOffline.Swap(off)
	switch {
	case off && !was:
		netGoneAt, netValveN, netValveLast = time.Now(), 0, time.Time{}
	case !off:
		netGoneAt = time.Time{}
	}
	return was
}

// what the plain call said last
const (
	connUnsaid int32 = iota
	connOn
	connOff
)

var connSaid atomic.Int32

// tor stays off the network for want of one, unless the valve is trying it
func netAway() bool { return netOffline.Load() && !netValveOpen.Load() }

// a change the app saw, and whether a network is there after it
func networkChangedTo(online bool) {
	// android's watch on the default network has the say once it has
	// spoken: this older call can say none while a network is there
	// the watch has the say: a word of the plain call that differs is a
	// dispute for the valve, not a change of network
	if n, ok := netDetailTrusted(); ok && n.On != online {
		return
	}
	was := setOffline(!online)
	if online {
		paceNetChanged()
	}
	networkChanged()
	if !online {
		// at once, not after the quiet window: every guard tor tries with
		// no network is marked down, and tor waits ten minutes before it
		// tries a primary guard again
		go netPark()
		return
	}
	if was {
		netBack()
	}
}

// the network came back. runners that slept through the outage dial
// again, through tor once the bounce has put it back on the network
func netBack() {
	// off the private route a streak counted on the way into the outage says
	// nothing of the network that is back. private's tor bounce does this
	if !modeNeedsTor() {
		relayClearBenches()
	}
	if !modeNeedsTor() || !torParked.Load() {
		kickRelaysMade()
	}
}

// tor off the network while there is none. reconnectOn leaves it off and
// the network-change bounce puts it back on. a var for the tests, set in
// init: a park reaches a reconnect, which can park
var netPark func()

func init() { netPark = parkForNoNetwork }

func parkForNoNetwork() {
	if !netAway() || !modeNeedsTor() || torIsPaused() || torParked.Load() {
		return
	}
	mu.Lock()
	up := torNode != nil && torNode.Control != nil
	mu.Unlock()
	if !up || !netAway() {
		return
	}
	log.Println("halo: no network, taking tor off it")
	// past automatic's gate: going off the network is safe in any mode, and
	// an attempt under way is stopped by the outage anyway
	reconnectTorBy(true, true, whyNoNet)
}

// tor was left off the network because there was none
var torParked atomic.Bool

// tor left off the network for want of one. a network that came meanwhile
// found it not parked yet and bounced nothing, so it is looked at again
func netParked() {
	torParked.Store(true)
	if !netAway() {
		networkChanged()
	}
}

// DisableNetwork 0 commands tor took, counted under the control lock
var netOns atomic.Int64

// tor was told DisableNetwork 1 and has not gone on since. it starts that
// way. under the control lock
var torNetOff atomic.Bool

func init() { torNetOff.Store(true) }

// tor took DisableNetwork 1: every connection it held is closed
func netWentOff() { torNetOff.Store(true) }

// tor went on the network. a park that came meanwhile found it parked
// still and left it, so it is looked at again. under the control lock
func netWentOn() {
	netOns.Add(1)
	torParked.Store(false)
	// a 0 to a tor that was on already keeps what it held on the old network
	if torNetOff.Swap(false) {
		n, _ := netDetailNow()
		netMu.Lock()
		netOnAt, netOnNet = time.Now(), n
		netMu.Unlock()
	}
	if netAway() {
		go netPark()
	}
}

// offline this long by the app's word, tor is tried anyway in case the
// word was wrong, and again after each wait, twice as long up to the most
var (
	netValveAfter = 10 * time.Minute
	netValveMost  = time.Hour
)

// set while the valve tries tor with no network said to be there
var netValveOpen atomic.Bool

// the least wait for a valve while the plain call has said nothing: the
// watch alone saying none is believed for longer
var netValveUnsaid = 30 * time.Minute

// the watch says none while the plain call sees a network
func netDisputed() bool {
	d, ok := netDetailTrusted()
	return ok && !d.On && connSaid.Load() == connOn
}

// what connectivity sees, from the app on every event: whether the two
// calls disagree, and no change of its own
func connectivitySaw(on bool) {
	if on {
		connSaid.Store(connOn)
	} else {
		connSaid.Store(connOff)
	}
}

// whether the valve tries now. records the try it allows
func netValveDue(now time.Time) bool {
	if !netOffline.Load() || !torParked.Load() || netValveOpen.Load() || !modeNeedsTor() || torIsPaused() {
		return false
	}
	// each try marks guards down: only when the two calls disagree, or
	// one of them never spoke. none by both is none
	least := time.Duration(0)
	if _, known := netDetailNow(); known {
		switch connSaid.Load() {
		case connOff:
			return false
		case connUnsaid:
			least = netValveUnsaid
		}
	}
	netGoneMu.Lock()
	defer netGoneMu.Unlock()
	if netGoneAt.IsZero() {
		return false
	}
	wait := netValveAfter << uint(netValveN)
	if netValveN > 6 || wait > netValveMost {
		wait = netValveMost
	}
	if wait < least {
		wait = least
	}
	from := netGoneAt
	if !netValveLast.IsZero() {
		from = netValveLast
	}
	if now.Sub(from) < wait {
		return false
	}
	netValveN++
	netValveLast = now
	return true
}

// how long the valve takes a network as there: a bounce or automatic's
// pass gets that long to bring a relay through
var netValveFor = 3 * time.Minute

// the network taken as there for netValveFor, as on any change: the bounce
// or automatic's pass tries tor. a relay through it means the network was
// there after all. otherwise tor is parked again. a var for the tests, set
// in init as the others
var netValveTry func()

func init() { netValveTry = valveTryTor }

// valve tries still going, so a test can see one out before it puts back
// what the try reads
var valveTries atomic.Int32

func valveTryTor() {
	valveTries.Add(1)
	defer valveTries.Add(-1)
	if !netValveOpen.CompareAndSwap(false, true) {
		return
	}
	log.Println("halo: no network for long, trying tor anyway")
	networkChanged()
	autoKick()
	ok := netValveProven()
	netValveOpen.Store(false)
	if ok {
		log.Println("halo: a relay got through, the network is there")
		netDisprove()
		setOffline(false)
		kickRelays()
		return
	}
	if netAway() {
		netPark()
	}
}

// a relay through tor while the valve is open, before netValveFor is out
// and while the app has not spoken
func netValveProven() bool {
	gen := routeBump()
	step := netKnobsNow().step
	end := time.Now().Add(netValveFor)
	for time.Now().Before(end) {
		if !netOffline.Load() || !modeNeedsTor() || torIsPaused() {
			return false
		}
		routeMu.Lock()
		ok := okGen >= gen
		routeMu.Unlock()
		if ok {
			return true
		}
		time.Sleep(step)
	}
	return false
}

func networkChanged() {
	// no server can cause one: the open chat goes first again
	phoneMade()
	// direct was welcome on the old network, maybe not on this one. a
	// check-in under way puts this network's way back at once. both wait on
	// tor's control port, so neither holds up the caller
	if autoDirectOK.Swap(false) {
		go netLeaveDirect(netOns.Load())
	}
	if inCheckIn() {
		putCheckInStepSoon()
	}
	// a snowflake client keeps the nat type it found on the old network
	dropSnowflakeClients()
	routeFreshNetwork()
	// what proved the old network proves nothing about this one
	routeBump()
	netEpoch.Add(1)
	// automatic holds tor off a new network until a pass proves a way:
	// that pass starts now, not at the loop's next look
	autoKick()
	netMu.Lock()
	netChangedAt = time.Now()
	if netWorker {
		netMu.Unlock()
		return
	}
	netWorker = true
	netMu.Unlock()
	go netBounceWorker()
}

func netBounceWorker() {
	for {
		now, _ := netDetailNow()
		netMu.Lock()
		wait := time.Until(netChangedAt.Add(netQuiet))
		if gap := time.Until(lastNetBounce.Add(netGap)); gap > wait {
			wait = gap
		}
		if wait > 0 {
			netMu.Unlock()
			time.Sleep(wait)
			continue
		}
		netWorker = false
		// tor went on the network after the last change, on the network that
		// is there now: all it holds was made on this one. a bounce asked for
		// before tor came up has nothing left to do
		if netOnAt.After(netChangedAt) && !torParked.Load() && sameNetwork(netOnNet, now) {
			netMu.Unlock()
			log.Println("halo: tor went on this network after the change, no bounce")
			// the check still runs: tor has to prove itself here all the same.
			// the change bumped the route and nothing tore the sockets down:
			// they ask their probes now, so the proof comes within kickSpread
			// and not with the next idle probe minutes away
			kickRelaysMade()
			go netCheckFor(netEpoch.Load())
			return
		}
		lastNetBounce = time.Now()
		bounce := netBounce
		netMu.Unlock()

		// fast bounces no tor: its sockets made on the network that went
		// ask their probes now, and a dead one redials on this one
		if !modeNeedsTor() && !netAway() {
			kickRelaysMade()
			return
		}
		// floors and back-offs were reset with the change. offline, the
		// bounce and its check wait for the change that brings a network
		if !modeNeedsTor() || torIsPaused() || netAway() {
			return
		}
		// automatic starts its own pass on the new network, or has one
		// under way: one bounce for the change, the pass's
		if autoGateHeld() || autoTakesChange() {
			log.Println("halo: network bounce left to automatic")
			return
		}
		bounce()
		return
	}
}

// automatic's direct step was out on the old network: tor leaves the
// network at once, as this one may be where direct is blocked, and the
// bounce or automatic's pass puts it back with this network's way. a var
// for the tests
var netLeaveDirect = func(ons int64) {
	if mode, _, _ := bridgeMode(); mode != bmAuto || !modeNeedsTor() || torIsPaused() {
		return
	}
	mu.Lock()
	t := torNode
	mu.Unlock()
	if t == nil || t.Control == nil {
		return
	}
	err := ctrlDo(t, "DisableNetwork 1", func(c *control.Conn) error {
		// tor went on since the change, with this network's own step,
		// or a direct step was put back for it
		if netOns.Load() != ons || autoDirectOK.Load() {
			return nil
		}
		if err := c.SetConf(control.KeyVals("DisableNetwork", "1")...); err != nil {
			return err
		}
		netWentOff()
		return nil
	})
	if err != nil {
		log.Printf("halo: tor would not leave the network: %v", err)
	}
}

// a var so the debounce can be tested without a tor. set in init: the
// bounce reaches a park, and a park starts the debounce again
var netBounce func()

func init() { netBounce = bounceForNetwork }

// the check alone, for a bounce left out. set in init as netBounce
var netCheckFor func(int64) string

func init() { netCheckFor = netCheck }

func bounceForNetwork() {
	log.Println("halo: network changed, bouncing tor")
	epoch := netEpoch.Load()
	netKnobsNow().reconnect()
	netCheck(epoch)
}

// every change counted, so the check for a network that has gone already
// stands down for the check of the one that came
var netEpoch atomic.Int64

// the reconnect a network change gets: past the floor, the back-off and any
// reconnect still running, which began on the network that went
var netReconnect = func() string {
	routeFreshNetwork()
	return reconnectTorAs(true, whyNetwork)
}

// how long tor gets to prove itself on a new network, and how many bounces
// it gets to do it in. after that the route watch has it
var (
	netProof      = 90 * time.Second
	netProofTries = 2
	netProofStep  = 2 * time.Second
)

// the bounce's settings as they are now. the tests change them under
// netMu, while a bounce of an earlier test may still be running
type netKnobs struct {
	proof     time.Duration
	tries     int
	step      time.Duration
	reconnect func() string
}

func netKnobsNow() netKnobs {
	netMu.Lock()
	defer netMu.Unlock()
	return netKnobs{netProof, netProofTries, netProofStep, netReconnect}
}

// a relay connected through the route the last bounce built
func routeProven() bool {
	routeMu.Lock()
	defer routeMu.Unlock()
	return okGen == routeGen
}

var netCheckOutcome atomic.Value // string, for the transport screen

func lastNetCheck() string {
	if v, ok := netCheckOutcome.Load().(string); ok {
		return v
	}
	return ""
}

// whether tor really works on the new network, bounded. no probe of its own:
// the relays the bounce kicked are the proof. "ok", "unproven", or
// "superseded" when a newer change took over
func netCheck(epoch int64) string {
	k := netKnobsNow()
	began := time.Now()
	for try := 1; ; try++ {
		end := time.Now().Add(k.proof)
		for time.Now().Before(end) {
			if netEpoch.Load() != epoch || !modeNeedsTor() || torIsPaused() || netAway() {
				return "superseded"
			}
			if routeProven() {
				netCheckOutcome.Store(fmt.Sprintf("ok after %s", time.Since(began).Round(time.Second)))
				return "ok"
			}
			time.Sleep(k.step)
		}
		if try >= k.tries {
			netCheckOutcome.Store(fmt.Sprintf("no relay through tor in %s", time.Since(began).Round(time.Second)))
			log.Printf("halo: tor not proven on the new network after %d bounces", try)
			return "unproven"
		}
		log.Printf("halo: no relay through tor %s after the bounce, bouncing again", k.proof)
		k.reconnect()
	}
}

// ---- the deaf spell ----
//
// tor says ready and no relay answers through it: the pill reads "Waiting
// for a relay". the rules above act on failures, and only where android
// vouched for the network or the route carried lately: a computer says
// nothing of its network, a process that never had an answer has no
// "lately", an onion tor refuses from its own caches is no stall, and a
// runner parked on a bench dials nothing at all. so a spell like that could
// sit for good. this times the spell itself, from the first look that saw
// it, through the bounces it gets, until something answers: first every
// runner dials now on new circuits, then a bounce, then bounces a few
// minutes apart, and where tor is a process of its own, a new tor. where
// it is not (android, linux), the app is told a restart would help

// the steps that are no bounce
const (
	deafNewnymWhy  = "newnym: "
	deafRestartWhy = "restart: "
)

// when the spell began (zero: none), its steps so far and the last one, the
// last NEWNYM and the last new tor. routeMu
var (
	deafFrom      time.Time
	deafSteps     int
	deafStepAt    time.Time
	deafNewnymAt  time.Time
	hardRestartAt time.Time
	// this spell is our relays down, not tor (t1)
	deafRelaysDown bool
)

// vars for the tests. new circuits at a minute, the first bounce a minute
// after, then bounces deafGapNext and deafGapMost apart; a new tor at the
// fourth step at most every hardRestartGap, then deafGapLate and
// deafGapLast apart. bridges get twice the time
var (
	deafRuleOn     = true
	deafKickAfter  = time.Minute
	deafGapFirst   = time.Minute
	deafGapNext    = 3 * time.Minute
	deafGapMost    = 5 * time.Minute
	deafGapLate    = 10 * time.Minute
	deafGapLast    = 15 * time.Minute
	deafRestartAt  = 4
	hardRestartGap = 30 * time.Minute
	// SIGNAL NEWNYM drops the vanguards and every onion descriptor; it is
	// the only thing that clears tor's memory of failed introductions and
	// of directories asked lately. so only when tor refuses our onions from
	// that memory, and rarely
	deafNewnymGap = 30 * time.Minute
)

// tor is a process of its own here. a var for the tests
var torRestartable = torHardRestartable

// control calls in a row nothing answered: past this the port is gone
const ctrlSilentDead = 2

// a step that is no bounce
func rescueIsStep(why string) bool {
	for _, p := range []string{circuitsWhy, probeWhy, deafNewnymWhy} {
		if strings.HasPrefix(why, p) {
			return true
		}
	}
	return false
}

// the spell is over: an answer, a new network, a wake, a pause
func deafClear() {
	routeMu.Lock()
	deafClearLocked()
	routeMu.Unlock()
}

func deafClearLocked() {
	deafFrom, deafSteps, deafStepAt = time.Time{}, 0, time.Time{}
	deafRelaysDown = false
	// what the spell wished for goes with it: a new network, a wake or a
	// pause gets its own look first
	restartWantedAt.Store(0)
}

// the route is deaf at now: nothing answered since the latest bounce, or
// two relays failed with no answer since and the live sockets' ask is
// over. routeMu
func routeDeafLocked(now time.Time) bool {
	// a transfer moving over tor: the route carries, whatever the probes
	if torFlowingAt(now) {
		return false
	}
	if okGen != routeGen {
		return true
	}
	asking := !routeAskAt.IsZero() && now.Sub(routeAskAt) < routeAskWait
	return len(failedSinceOK) >= 2 && now.Sub(firstFailAt) > relaysDoubtFor && !asking && !torStillOpens(now)
}

// how long two relays may fail with no answer before the route is in doubt
const relaysDoubtFor = 20 * time.Second

// a hiccup is not a dead route: tor keeps opening streams to our relays
// after the failures, so the sockets are on their way back. held for this
// long at most
var opensHoldFor = 90 * time.Second

// tor opened a stream to our relays after the latest failure, within
// opensHoldFor of the first. routeMu
func torStillOpens(now time.Time) bool {
	if now.Sub(firstFailAt) >= opensHoldFor {
		return false
	}
	torHealth.Lock()
	ok := torHealth.lastOK
	torHealth.Unlock()
	return ok.After(lastFailAt)
}

// a new tor may be made now. routeMu
func hardRestartDueLocked(now time.Time) bool {
	if !torRestartable() {
		return false
	}
	if !hardRestartAt.IsZero() && now.Sub(hardRestartAt) < hardRestartGap {
		return false
	}
	hardRestartAt = now
	return true
}

// the gap after step n of a spell (1: after the kick). past the new tor
// the gaps grow again: a network where nothing answers for half an hour is
// not bounced every few minutes for good
func deafGap(n int) time.Duration {
	switch {
	case n == 1:
		return deafGapFirst
	case n == 2:
		return deafGapNext
	case n < deafRestartAt:
		return deafGapMost
	case n == deafRestartAt:
		return deafGapLate
	}
	return deafGapLast
}

// what the deaf spell reads from outside routeMu
type deafLook struct {
	// the network carried lately (noteRescue's live)
	live bool
	// bridges in use
	bridged bool
	// our onions turned down by tor's own memory
	onionCoded bool
	// the last bounce anyone made: automatic, the dialer watch, a new
	// tor.exe, the button
	bouncedAt time.Time
	// android says the network does not reach the internet (a sign-in
	// page): bounces only, never a new tor or process for it
	unchecked bool
	// when tor last carried a stream not ours (otherOKAt)
	others time.Time
}

// the deaf spell's step now, "" for none. routeMu
func deafRescueLocked(now time.Time, l deafLook) string {
	live, bridged, onionCoded := l.live, l.bridged, l.onionCoded
	if !deafRuleOn {
		return ""
	}
	if !routeDeafLocked(now) {
		deafClearLocked()
		return ""
	}
	if deafFrom.IsZero() {
		deafFrom = now
		return ""
	}
	scale := time.Duration(1)
	if bridged {
		scale = 2
	}
	d := now.Sub(deafFrom)
	spell := d.Round(time.Second).String()
	if deafSteps == 0 {
		if d < deafKickAfter*scale {
			return ""
		}
		deafSteps, deafStepAt = 1, now
		return circuitsWhy + "no relay answered for " + spell
	}
	// new circuits of the old rules get their own time first
	if !spellStepAt.IsZero() && now.Sub(spellStepAt) < spellStepHold {
		return ""
	}
	last := deafStepAt
	for _, at := range []time.Time{lastRescue, l.bouncedAt} {
		if at.After(last) {
			last = at
		}
	}
	if now.Sub(last) < deafGap(deafSteps)*scale {
		return ""
	}
	deafSteps++
	deafStepAt = now
	noteRescue(now, live)
	why := "tor says ready but no relay answered for " + spell
	// the one NEWNYM first (review f1): tor's onion memory after a dead
	// spell looks like our relays down until it is gone
	if !deafRelaysDown && deafNewnymDueLocked(now, onionCoded) {
		return deafNewnymWhy + why
	}
	// tor carries for others: our relays are down. bounces at the spell's
	// gaps only, no new tor, no new process (t1). the check comes before
	// every step past a bounce
	if relaysDownLocked(now, l.others, l.onionCoded) {
		return why
	}
	if deafSteps >= deafRestartAt && !l.unchecked {
		if hardRestartDueLocked(now) {
			return deafRestartWhy + why
		}
		noteRestartWanted(now)
	}
	return why
}

// the one NEWNYM in deafNewnymGap, for our relay onions tor turns down
// from its own memory, and only after the kick (the callers' word).
// taken when it says yes. routeMu
func deafNewnymDueLocked(now time.Time, onionCoded bool) bool {
	if !deafRuleOn || !onionCoded {
		return false
	}
	if !deafNewnymAt.IsZero() && now.Sub(deafNewnymAt) < deafNewnymGap {
		return false
	}
	deafNewnymAt = now
	// what tor refused from the memory it now drops says nothing more:
	// refusals after this are new ones
	torOnionForget()
	return true
}

// how lately tor must have carried a stream not ours to count as carrying
var othersFresh = 5 * time.Minute

// tor carried a stream not ours since the spell began, and lately. routeMu
func torCarriesOthersLocked(now, others time.Time) bool {
	if others.IsZero() || now.Sub(others) >= othersFresh {
		return false
	}
	from := deafFrom
	if from.IsZero() {
		from = now.Add(-othersFresh)
	}
	return !others.Before(from)
}

// our relays down, not tor: in a deaf spell, tor carries for others and
// turns our onions down with an onion code. a guard that half works (our
// onion streams time out, clearnet still opens some) is not this: it gets
// the steps past a bounce. kept for the rest of the spell once seen, so
// the pill does not flip on every bounce. routeMu
func relaysDownLocked(now, others time.Time, onionCoded bool) bool {
	if deafRelaysDown {
		return true
	}
	// only once a NEWNYM cleared tor's onion memory and the refusals came
	// again after it (the counts start over at the NEWNYM, review f1). the
	// NEWNYM is this spell's, or one so recent that no other may come yet
	// (re-review r2)
	if deafNewnymAt.IsZero() {
		return false
	}
	ours := !deafFrom.IsZero() && !deafNewnymAt.Before(deafFrom)
	if !ours && now.Sub(deafNewnymAt) >= deafNewnymGap {
		return false
	}
	// the flag the caller read before routeMu may be from before the
	// NEWNYM: the refusals are looked at again here (re-review r1).
	// torHealth is a leaf lock
	if !onionCoded || !onionRefusedSince(now, deafNewnymAt) {
		return false
	}
	if torCarriesOthersLocked(now, others) {
		deafRelaysDown = true
	}
	return deafRelaysDown
}

// the same for the status line, outside a rescue: a spell under way and
// tor ready, or one already read as relays down
func relaysDownNow(now time.Time) bool {
	ready := false
	switch torStatusNow() {
	case "bootstrapped", "publishing", "reachable":
		ready = true
	}
	others := otherOKAt()
	coded := onionRefusedNow(now)
	routeMu.Lock()
	defer routeMu.Unlock()
	if deafRelaysDown {
		return true
	}
	if !ready || !routeDeafLocked(now) {
		return false
	}
	return relaysDownLocked(now, others, coded)
}

// the same, with the refusals begun after from
func onionRefusedSince(now, from time.Time) bool {
	torHealth.Lock()
	first := torHealth.firstOnionFail
	torHealth.Unlock()
	return !first.IsZero() && first.After(from) && onionRefusedNow(now)
}

// our onions turned down by tor itself, most of the failures since the
// last onion stream opened carrying an onion reason
func onionRefusedNow(now time.Time) bool {
	torHealth.Lock()
	defer torHealth.Unlock()
	if torHealth.onionFails < onionStuckFails || torHealth.firstOnionFail.IsZero() {
		return false
	}
	// a burst in one second is no memory of tor's yet
	if now.Sub(torHealth.firstOnionFail) < onionStuckFor {
		return false
	}
	return 2*torHealth.onionCoded >= torHealth.onionFails
}

// unix ms of the last spell that a new process would help, 0 for none. the
// app's restart out of sight reads it (transportState restart_wanted)
var restartWantedAt atomic.Int64

func noteRestartWanted(now time.Time) {
	if restartWantedAt.Load() == 0 {
		log.Println("halo: tor says ready and nothing answers past every bounce, a new process would help")
	}
	restartWantedAt.Store(now.UnixMilli())
}

// a new process is wanted: a spell that outlived the bounces, not answered
// since, in the last half hour
func restartWanted() bool {
	at := restartWantedAt.Load()
	return at != 0 && time.Since(time.UnixMilli(at)) < 30*time.Minute
}

// tor's onion memory goes (failed introductions, directories asked
// lately), then the kick
var rescueNewnym = func() {
	mu.Lock()
	t := torNode
	mu.Unlock()
	if t != nil && t.Control != nil && !torIsPaused() {
		if err := ctrlDo(t, "SIGNAL NEWNYM", func(c *control.Conn) error {
			return c.Signal("NEWNYM")
		}); err != nil {
			log.Printf("halo: newnym: %v", err)
		}
	}
	rescueCircuits()
}

// a new tor where tor is a process of its own: the old one ends, and its
// end starts the next (tor_gone.go). elsewhere a bounce, and the app hears
// that a new process would help
var rescueRestart = func(why string) {
	if torHardRestart() {
		noteBounce(whyTorOff)
		return
	}
	rescueBounce(why)
}

// when a reconnect last took the slot, zero for never
func lastBounceTime() time.Time {
	reconnectMu.Lock()
	defer reconnectMu.Unlock()
	return lastBounceAt
}

// android has spoken and says this network does not reach the internet
func netUnchecked() bool {
	n, ok := netDetailTrusted()
	return ok && n.On && (!n.Validated || n.Limited)
}
