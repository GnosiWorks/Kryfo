// SPDX-License-Identifier: GPL-3.0-or-later
package main

// tor says ready and no relay answers: the route watch must act on that by
// itself, whatever android says of the network (a computer says nothing),
// whatever the failures look like (timeouts, onion refusals tor gives from
// its own caches, or no dial at all because every runner is parked), and
// keep acting at bounded gaps, never in a storm

import (
	"errors"
	"fmt"
	"os"
	"strings"
	"sync/atomic"
	"testing"
	"time"
)

// what the dials do while the route is deaf
const (
	deafTimeouts = iota
	deafRefused
	deafSilent
)

type deafCell struct {
	desktop bool
	// android says on, not validated: a sign-in page
	unchecked bool
	// the route answered 31 min before the spell (else never in this process)
	answeredLong bool
	dials        int
}

func (c deafCell) String() string {
	net := "validated wifi"
	if c.desktop {
		net = "computer"
	}
	if c.unchecked {
		net = "sign-in page"
	}
	hist := "never answered"
	if c.answeredLong {
		hist = "answered 31 min ago"
	}
	d := []string{"timeouts", "onion refusals", "no dials"}[c.dials]
	return net + ", " + hist + ", " + d
}

// one deaf spell of 20 min on the test clock, from a route tor just called
// ready. returns the moments of every bounce, and of every step before one
func runDeafSpell(t *testing.T, c deafCell) (bounces, steps []time.Duration, newTor time.Duration) {
	bounces, steps, newTor, _ = runDeafSpellNewnym(t, c)
	return bounces, steps, newTor
}

// the same, with the moments of every NEWNYM among the bounces
func runDeafSpellNewnym(t *testing.T, c deafCell) (bounces, steps []time.Duration, newTor time.Duration, newnyms []time.Duration) {
	t.Helper()
	useStandIns(t, modePrivate, nil)
	pubs := []string{"wss://pub1.example", "wss://pub2.example"}
	setRelays(append([]string{ownOnion}, pubs...))
	resetRoute(t, "reachable", 100)
	deafClear()
	deafSpellsForget()
	otherOKReset()
	keepNetDetail(t)
	switch {
	case c.desktop:
		setNetDetailForTest(netInfo{})
	case c.unchecked:
		setNetDetailForTest(netInfo{On: true, Kind: "wifi", Net: 7, known: true})
	default:
		setNetDetailForTest(netInfo{On: true, Validated: true, Kind: "wifi", Net: 7, known: true})
	}
	t0 := time.Now()
	if c.answeredLong {
		answeredAt(t0.Add(-31 * time.Minute))
	}
	restartWantedAt.Store(0)
	t.Cleanup(func() { restartWantedAt.Store(0) })
	routeBump()
	timeout := errors.New("read tcp a->b: i/o timeout")
	refused := errors.New("socks connect tcp a->b: unknown error unknown code: 240")
	for now := t0; now.Before(t0.Add(20 * time.Minute)); now = now.Add(10 * time.Second) {
		switch c.dials {
		case deafTimeouts:
			torDialNoteAt("ours.onion:80", timeout, now)
			for _, u := range append([]string{ownOnion}, pubs...) {
				failAtClock(now, u)
			}
		case deafRefused:
			torDialNoteAt("ours.onion:80", refused, now)
			for _, u := range append([]string{ownOnion}, pubs...) {
				failAtClock(now, u)
			}
		}
		why := routeNeedsRescue(now)
		if newTor == 0 && (restartWanted() || strings.HasPrefix(why, deafRestartWhy)) {
			newTor = now.Sub(t0)
		}
		switch {
		case why == "":
		case deafStepWhy(why):
			steps = append(steps, now.Sub(t0))
		default:
			if strings.HasPrefix(why, deafNewnymWhy) {
				newnyms = append(newnyms, now.Sub(t0))
			}
			bounces = append(bounces, now.Sub(t0))
			// the bounce: a new route, tor ready again a moment later and
			// still carrying nothing
			routeBump()
		}
	}
	return bounces, steps, newTor, newnyms
}

// NEWNYM only where tor turns our own relay onions down
// from its memory, after the kick, at most once in 30 min. in the shape a
// phone sees it: the relay runners failing too, so the old ladder may get
// there first
func TestNewnymOnlyForRefusedOnionsInTheRealShape(t *testing.T) {
	for _, net := range []string{"valid", "desktop", "unchecked"} {
		for _, long := range []bool{false, true} {
			for _, dials := range []int{deafTimeouts, deafRefused, deafSilent} {
				c := deafCell{desktop: net == "desktop", unchecked: net == "unchecked", answeredLong: long, dials: dials}
				_, steps, _, nyms := runDeafSpellNewnym(t, c)
				switch {
				case dials != deafRefused && len(nyms) > 0:
					t.Errorf("%s: newnym at %v", c, nyms)
				case dials == deafRefused && len(nyms) != 1:
					t.Errorf("%s: %d newnyms in 20 min: %v", c, len(nyms), nyms)
				case dials == deafRefused && (len(steps) == 0 || steps[0] >= nyms[0]):
					t.Errorf("%s: newnym at %v before the kick (steps %v)", c, nyms, steps)
				}
			}
		}
	}
}

// a step that is no rescue of its own: new circuits, a probe. a NEWNYM
// for onions tor refuses from memory counts as a rescue
func deafStepWhy(why string) bool {
	for _, p := range []string{circuitsWhy, probeWhy} {
		if strings.HasPrefix(why, p) {
			return true
		}
	}
	return false
}

func TestADeafRouteIsAlwaysRescued(t *testing.T) {
	// DEAF_OFF=1: the rules from before the deaf spell, to see the holes
	if os.Getenv("DEAF_OFF") == "1" {
		deafRuleOn = false
		t.Cleanup(func() { deafRuleOn = true })
	}
	var bad []string
	for _, net := range []string{"valid", "desktop", "unchecked"} {
		for _, long := range []bool{false, true} {
			for _, dials := range []int{deafTimeouts, deafRefused, deafSilent} {
				c := deafCell{desktop: net == "desktop", unchecked: net == "unchecked", answeredLong: long, dials: dials}
				bounces, steps, newTor := runDeafSpell(t, c)
				t.Logf("%s: steps %v, bounces %v, new tor wanted at %s", c, steps, bounces, newTor)
				if len(bounces) == 0 {
					bad = append(bad, fmt.Sprintf("%s: never bounced in 20 min", c))
					continue
				}
				if bounces[0] > 150*time.Second {
					bad = append(bad, fmt.Sprintf("%s: first bounce after %s", c, bounces[0]))
				}
				for i := 1; i < len(bounces); i++ {
					gap := bounces[i] - bounces[i-1]
					// up to the new tor (or the wish for one) a few minutes
					// apart, then growing
					if i < deafRestartAt-1 && gap > deafGapMost+10*time.Second {
						bad = append(bad, fmt.Sprintf("%s: %s between bounces %d and %d", c, gap, i, i+1))
						break
					}
					if gap < time.Minute {
						bad = append(bad, fmt.Sprintf("%s: a storm, %s between bounces %d and %d", c, gap, i, i+1))
						break
					}
				}
				switch {
				case c.unchecked && newTor != 0:
					// a sign-in page is no tor to replace
					bad = append(bad, fmt.Sprintf("%s: a new tor asked for at %s", c, newTor))
				case !c.unchecked && (newTor == 0 || newTor > 11*time.Minute):
					bad = append(bad, fmt.Sprintf("%s: no new tor asked for by 11 min (%s)", c, newTor))
				}
				if n := len(bounces); n > 7 {
					bad = append(bad, fmt.Sprintf("%s: %d bounces in 20 min", c, n))
				}
			}
		}
	}
	for _, b := range bad {
		t.Error(b)
	}
}

// the route of a spell under way, on the test clock
func deafRoute(t *testing.T) time.Time {
	t.Helper()
	useStandIns(t, modePrivate, nil)
	setRelays([]string{ownOnion, "wss://pub1.example"})
	resetRoute(t, "reachable", 100)
	deafClear()
	deafSpellsForget()
	otherOKReset()
	keepNetDetail(t)
	setNetDetailForTest(netInfo{})
	restartWantedAt.Store(0)
	t.Cleanup(func() { restartWantedAt.Store(0) })
	routeBump()
	return time.Now()
}

// the spell's steps, one look every 10 s up to d
func runDeafSteps(t0 time.Time, d time.Duration) []string {
	var whys []string
	for now := t0; !now.After(t0.Add(d)); now = now.Add(10 * time.Second) {
		if why := routeNeedsRescue(now); why != "" {
			whys = append(whys, why)
			if !rescueIsStep(why) {
				routeBump()
			}
		}
	}
	return whys
}

func TestADeafSpellOutlivingItsBouncesAsksForANewTor(t *testing.T) {
	t0 := deafRoute(t)
	whys := runDeafSteps(t0, 15*time.Minute)
	if len(whys) < deafRestartAt || !strings.HasPrefix(whys[0], circuitsWhy) {
		t.Fatalf("steps %q", whys)
	}
	// an embedded tor: no new one, a bounce, and the app hears a new
	// process would help
	for _, w := range whys {
		if strings.HasPrefix(w, deafRestartWhy) {
			t.Fatalf("a new tor asked of an embedded one: %q", w)
		}
	}
	if !restartWanted() {
		t.Fatalf("no restart wanted after %q", whys)
	}
	// an answer ends the spell and the wish
	routeNoteOK()
	if restartWanted() {
		t.Fatal("still wanted after an answer")
	}
	routeMu.Lock()
	from := deafFrom
	routeMu.Unlock()
	if !from.IsZero() {
		t.Fatal("the spell outlived an answer")
	}
}

func TestADeafTorOfItsOwnProcessIsMadeAgain(t *testing.T) {
	old := torRestartable
	torRestartable = func() bool { return true }
	t.Cleanup(func() { torRestartable = old })
	routeMu.Lock()
	hardRestartAt = time.Time{}
	routeMu.Unlock()
	t0 := deafRoute(t)
	whys := runDeafSteps(t0, 15*time.Minute)
	n := 0
	for _, w := range whys {
		if strings.HasPrefix(w, deafRestartWhy) {
			n++
		}
	}
	if n != 1 {
		t.Fatalf("%d new tors in 15 min (one at most in %s): %q", n, hardRestartGap, whys)
	}
}

// tor.exe alive, its control port silent: the bounce cannot reach it, so
// the "tor has been off" rescue makes a new one
func TestASilentTorOfItsOwnProcessIsMadeAgain(t *testing.T) {
	old := torRestartable
	torRestartable = func() bool { return true }
	t.Cleanup(func() { torRestartable = old })
	routeMu.Lock()
	hardRestartAt = time.Time{}
	routeMu.Unlock()
	useStandIns(t, modePrivate, nil)
	resetRoute(t, "off", 0)
	mu.Lock()
	oldAddr := myAddr
	myAddr = "abc.onion"
	mu.Unlock()
	t.Cleanup(func() {
		mu.Lock()
		myAddr = oldAddr
		mu.Unlock()
		atomic.StoreInt64(&ctrlSilent, 0)
	})
	atomic.StoreInt64(&ctrlSilent, ctrlSilentDead)
	t0 := time.Now()
	routeNeedsRescue(t0)
	why := routeNeedsRescue(t0.Add(offFor + time.Second))
	if !strings.HasPrefix(why, deafRestartWhy) {
		t.Fatalf("a silent tor of its own got %q", why)
	}
	// the port answers again: a plain bounce
	atomic.StoreInt64(&ctrlSilent, 0)
	routeMu.Lock()
	hardRestartAt = time.Time{}
	routeMu.Unlock()
	why = routeNeedsRescue(t0.Add(time.Hour))
	if why == "" || strings.HasPrefix(why, deafRestartWhy) {
		t.Fatalf("an answering port got %q", why)
	}
}

// our onions turned down from tor's own memory: one NEWNYM, not every time
func TestOnionRefusalsGetOneNewnym(t *testing.T) {
	t0 := deafRoute(t)
	refused := errors.New("socks connect tcp a->b: unknown error unknown code: 242")
	for i := 0; i < onionStuckFails; i++ {
		torDialNoteAt("ours.onion:80", refused, t0)
	}
	whys := runDeafSteps(t0, 20*time.Minute)
	n := 0
	for _, w := range whys {
		if strings.HasPrefix(w, deafNewnymWhy) {
			n++
		}
	}
	if n != 1 || !strings.HasPrefix(whys[1], deafNewnymWhy) {
		t.Fatalf("%d newnyms: %q", n, whys)
	}
}

// a hiccup with streams to our relays still opening is no dead route; one
// that outlasts opensHoldFor is
func TestAHiccupWithStreamsOpeningKeepsTheRoute(t *testing.T) {
	useStandIns(t, modePrivate, nil)
	setRelays([]string{ownOnion, "wss://pub1.example"})
	resetRoute(t, "reachable", 100)
	routeNoteOK()
	t0 := time.Now()
	failAll(t0.Add(-30*time.Second), ownOnion, "wss://pub1.example")
	torDialNoteAt("ours.onion:80", nil, t0.Add(-5*time.Second))
	routeMu.Lock()
	held := !routeDeafLocked(t0)
	late := routeDeafLocked(t0.Add(opensHoldFor))
	routeMu.Unlock()
	if !held {
		t.Fatal("a stream opened after the failures and the route reads deaf")
	}
	if !late {
		t.Fatal("still held past opensHoldFor")
	}
	// nothing opened since the failures: in doubt at once
	torHealthClear()
	routeMu.Lock()
	deaf := routeDeafLocked(t0)
	routeMu.Unlock()
	if !deaf {
		t.Fatal("two relays failed 30 s ago, nothing opened, and the route reads fine")
	}
}

// new circuits clear the benches and drain the redials through the tor line
func TestNewCircuitsDrain(t *testing.T) {
	useStandIns(t, modePrivate, nil)
	torLineReset()
	rescueCircuits()
	torLine.Lock()
	till := torLine.drainTill
	torLine.Unlock()
	if time.Until(till) <= 0 {
		t.Fatal("the kick let the redials go without the drain")
	}
	torLineReset()
}

// an embedded tor whose control port went silent after a reconnect took it
// off the network: the app hears a new process is wanted
func TestASilentEmbeddedTorWantsANewProcess(t *testing.T) {
	old := torRestartable
	torRestartable = func() bool { return false }
	t.Cleanup(func() { torRestartable = old })
	useStandIns(t, modePrivate, nil)
	resetRoute(t, "off", 0)
	restartWantedAt.Store(0)
	t.Cleanup(func() { restartWantedAt.Store(0) })
	mu.Lock()
	oldAddr := myAddr
	myAddr = "abc.onion"
	mu.Unlock()
	t.Cleanup(func() {
		mu.Lock()
		myAddr = oldAddr
		mu.Unlock()
		atomic.StoreInt64(&ctrlSilent, 0)
	})
	atomic.StoreInt64(&ctrlSilent, ctrlSilentDead)
	t0 := time.Now()
	routeNeedsRescue(t0)
	why := routeNeedsRescue(t0.Add(offFor + time.Second))
	if why == "" || strings.HasPrefix(why, deafRestartWhy) {
		t.Fatalf("an embedded tor got %q", why)
	}
	if !restartWanted() {
		t.Fatal("a silent embedded tor did not ask for a new process")
	}
}

// the process-wide marks a spell leaves: the last NEWNYM, the last new tor
func deafSpellsForget() {
	routeMu.Lock()
	deafNewnymAt, hardRestartAt = time.Time{}, time.Time{}
	routeMu.Unlock()
	reconnectMu.Lock()
	lastBounceAt = time.Time{}
	reconnectMu.Unlock()
}

// a bounce the watch did not make (automatic, the dialer watch, a new
// tor.exe) holds the spell's next step for its gap too
func TestABounceFromElsewhereHoldsTheSpell(t *testing.T) {
	t0 := deafRoute(t)
	whys := runDeafSteps(t0, time.Minute)
	if len(whys) != 1 || !strings.HasPrefix(whys[0], circuitsWhy) {
		t.Fatalf("steps %q", whys)
	}
	// someone else bounced tor just now: the route is new and deaf at once
	reconnectMu.Lock()
	lastBounceAt = t0.Add(time.Minute + 50*time.Second)
	reconnectMu.Unlock()
	routeBump()
	if why := routeNeedsRescue(t0.Add(2 * time.Minute)); why != "" {
		t.Fatalf("stepped 10 s after another bounce: %q", why)
	}
	if why := routeNeedsRescue(t0.Add(2*time.Minute + 50*time.Second)); why == "" {
		t.Fatal("no step a gap after the other bounce")
	}
}

// the 30 min of the one NEWNYM outlive the spell: an answer, a new spell
// with the same refusals, and no second one before the half hour is out
func TestNewnymOncePerHalfHourAcrossSpells(t *testing.T) {
	t0 := deafRoute(t)
	refused := errors.New("socks connect tcp a->b: unknown error unknown code: 242")
	refuse := func(at time.Time) {
		for i := 0; i < onionStuckFails; i++ {
			torDialNoteAt("ours.onion:80", refused, at)
		}
	}
	refuse(t0)
	var first time.Time
	for now := t0; now.Before(t0.Add(5 * time.Minute)); now = now.Add(10 * time.Second) {
		if why := routeNeedsRescue(now); strings.HasPrefix(why, deafNewnymWhy) {
			first = now
			break
		} else if why != "" && !rescueIsStep(why) {
			routeBump()
		}
	}
	if first.IsZero() {
		t.Fatal("no newnym in the first spell")
	}
	// an answer ends the spell, a new one starts deaf a moment later
	routeNoteOK()
	t1 := first.Add(5 * time.Minute)
	routeBump()
	refuse(t1)
	for now := t1; now.Before(first.Add(deafNewnymGap)); now = now.Add(10 * time.Second) {
		why := routeNeedsRescue(now)
		if strings.HasPrefix(why, deafNewnymWhy) {
			t.Fatalf("a second newnym %s after the first", now.Sub(first))
		}
		if why != "" && !rescueIsStep(why) {
			routeBump()
			refuse(now)
		}
	}
	// past the half hour it may come again
	var again bool
	for now := first.Add(deafNewnymGap); now.Before(first.Add(deafNewnymGap + 20*time.Minute)); now = now.Add(10 * time.Second) {
		why := routeNeedsRescue(now)
		if strings.HasPrefix(why, deafNewnymWhy) {
			again = true
			break
		}
		if why != "" && !rescueIsStep(why) {
			routeBump()
			refuse(now)
		}
	}
	if !again {
		t.Fatal("no newnym after the half hour with our onions still refused")
	}
}

// timeouts, or refusals that are not most of the failures: never a NEWNYM
func TestNoNewnymForTimeoutsOrAFewRefusals(t *testing.T) {
	t0 := deafRoute(t)
	refused := errors.New("socks connect tcp a->b: unknown error unknown code: 242")
	timeout := errors.New("read tcp a->b: i/o timeout")
	torDialNoteAt("ours.onion:80", refused, t0)
	for i := 0; i < 4; i++ {
		torDialNoteAt("ours.onion:80", timeout, t0)
	}
	for _, w := range runDeafSteps(t0, 20*time.Minute) {
		if strings.HasPrefix(w, deafNewnymWhy) {
			t.Fatalf("newnym for timeouts: %q", w)
		}
	}
}
