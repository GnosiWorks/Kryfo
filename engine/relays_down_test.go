// SPDX-License-Identifier: GPL-3.0-or-later
package main

// the deaf spell: refusals that need time, the restart wish, relays down
// while tor carries the rest

import (
	"errors"
	"strings"
	"sync/atomic"
	"testing"
	"time"
)

// review t5: refusals count only once they have gone on for onionStuckFor,
// as the onion spell has it: three in one second are no memory of tor's
func TestOnionRefusalsNeedTime(t *testing.T) {
	useStandIns(t, modePrivate, nil)
	torHealthClear()
	t.Cleanup(torHealthClear)
	t0 := time.Now()
	refused := errors.New("socks connect tcp a->b: unknown error unknown code: 242")
	for i := 0; i < onionStuckFails; i++ {
		torDialNoteAt("ours.onion:80", refused, t0)
	}
	if onionRefusedNow(t0.Add(time.Second)) {
		t.Fatal("refused a second after the first refusal")
	}
	if !onionRefusedNow(t0.Add(onionStuckFor)) {
		t.Fatal("not refused after onionStuckFor")
	}
}

// review t6: a spell ended by anything (a new network, a wake, a pause)
// takes the wish for a new process with it
func TestASpellsEndTakesTheRestartWish(t *testing.T) {
	deafRoute(t)
	noteRestartWanted(time.Now())
	deafClear()
	if restartWanted() {
		t.Fatal("restart still wanted after the spell ended")
	}
}

// review t2: a silent embedded tor on a sign-in page asks for no new
// process, as the ready branch does
func TestASilentEmbeddedTorOnASignInPageWantsNoProcess(t *testing.T) {
	old := torRestartable
	torRestartable = func() bool { return false }
	t.Cleanup(func() { torRestartable = old })
	useStandIns(t, modePrivate, nil)
	keepNetDetail(t)
	setNetDetailForTest(netInfo{On: true, Kind: "wifi", Net: 7, known: true})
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
	routeNeedsRescue(t0.Add(offFor + time.Second))
	if restartWanted() {
		t.Fatal("a sign-in page asked for a new process")
	}
}

// our relays down while tor carries everything else
// is no deaf tor. bounces go on at the spell's gaps, but no NEWNYM, no new
// tor.exe and no new process: those would hit every Private user at once
// and help nothing. the status says the relays are down
func TestRelaysDownWhileTorCarriesIsNoDeafTor(t *testing.T) {
	for _, c := range []struct{ own, runners bool }{{false, false}, {true, false}, {false, true}, {true, true}} {
		own := c.own
		old := torRestartable
		torRestartable = func() bool { return own }
		t0 := deafRoute(t)
		refused := errors.New("socks connect tcp a->b: unknown error unknown code: 242")
		var whys []string
		for now := t0; now.Before(t0.Add(40 * time.Minute)); now = now.Add(10 * time.Second) {
			torDialNoteAt("ours.onion:80", refused, now)
			// the relay runners failing too: the old ladder's shape
			if c.runners {
				failAtClock(now, ownOnion)
				failAtClock(now, "wss://pub1.example")
			}
			// a contact's door and a public relay open through tor
			torOtherNoteAt("peer.onion:80", nil, now)
			if why := routeNeedsRescue(now); why != "" {
				whys = append(whys, why)
				if !rescueIsStep(why) {
					routeBump()
				}
			}
		}
		torRestartable = old
		bounces, nyms := 0, 0
		for _, w := range whys {
			switch {
			case strings.HasPrefix(w, deafRestartWhy):
				t.Errorf("own process %t: %q while tor carries", own, w)
			case strings.HasPrefix(w, deafNewnymWhy):
				// review f1: the one NEWNYM comes first, the refusals going on
				// after it are what reads as our relays down
				nyms++
			case !rescueIsStep(w):
				bounces++
			}
		}
		if nyms != 1 {
			t.Errorf("own process %t: %d newnyms in 40 min, want the one: %q", own, nyms, whys)
		}
		if restartWanted() {
			t.Errorf("own process %t: a new process wanted while tor carries", own)
		}
		if bounces == 0 || bounces > 8 {
			t.Errorf("own process %t: %d bounces in 40 min: %q", own, bounces, whys)
		}
		if !relaysDownNow(t0.Add(40 * time.Minute)) {
			t.Errorf("own process %t: the relays do not read down", own)
		}
	}
}

// a guard that half works: our onion streams time out with no code while
// some clearnet streams still open (TOR-BULLETPROOF run 2). that is tor's
// trouble, not our relays': the restart step comes all the same
func TestAHalfWorkingGuardIsNoRelayOutage(t *testing.T) {
	t0 := deafRoute(t)
	timeout := errors.New("read tcp a->b: i/o timeout")
	var wanted time.Duration
	for now := t0; now.Before(t0.Add(12 * time.Minute)); now = now.Add(10 * time.Second) {
		torDialNoteAt("ours.onion:80", timeout, now)
		torOtherNoteAt("example.org:443", nil, now)
		if why := routeNeedsRescue(now); why != "" && !rescueIsStep(why) {
			routeBump()
		}
		if wanted == 0 && restartWanted() {
			wanted = now.Sub(t0)
		}
	}
	if wanted == 0 || wanted > 11*time.Minute {
		t.Fatalf("no restart wanted by 11 min for a half-working guard (%s)", wanted)
	}
	if relaysDownNow(t0.Add(12 * time.Minute)) {
		t.Fatal("a half-working guard reads as our relays down")
	}
}

// the same spell with nothing else carried is a deaf tor: the restart step
// comes as before, and the relays do not read down
func TestADeafTorWithNothingCarriedStillGetsItsRestart(t *testing.T) {
	t0 := deafRoute(t)
	whys := runDeafSteps(t0, 15*time.Minute)
	if !restartWanted() {
		t.Fatalf("no restart wanted for a deaf tor: %q", whys)
	}
	if relaysDownNow(t0.Add(15 * time.Minute)) {
		t.Fatal("a deaf tor reads as relays down")
	}
}

// what counts as tor carrying for others: a stream that opened, or a
// clearnet host's own refusal. never an onion refused from tor's memory,
// never a timeout, never one of our relays
func TestWhatCountsAsCarriedForOthers(t *testing.T) {
	useStandIns(t, modePrivate, nil)
	setRelays([]string{ownOnion})
	otherOKReset()
	t0 := time.Now()
	torOtherNoteAt("peer.onion:80", errors.New("socks connect tcp a->b: unknown error unknown code: 240"), t0)
	torOtherNoteAt("example.org:443", errors.New("read tcp a->b: i/o timeout"), t0)
	if !otherOKAt().IsZero() {
		t.Fatal("a refusal from memory or a timeout counted as carried")
	}
	torOtherNoteAt("example.org:443", errors.New("socks connect tcp a->b: unknown error connection refused"), t0)
	if !otherOKAt().Equal(t0) {
		t.Fatal("a clearnet host's refusal did not count")
	}
}

// review f1: our onions refused from tor's own memory after a silent wifi,
// while public relays and doors open again, look like our relays down. the
// one NEWNYM comes first: relays down is read only once the refusals go on
// after it. here they stop: our relay answers, nothing ever reads down
func TestStaleOnionMemoryGetsItsNewnymBeforeRelaysDown(t *testing.T) {
	t0 := deafRoute(t)
	refused := errors.New("socks connect tcp a->b: unknown error unknown code: 240")
	var nymAt time.Time
	for now := t0; now.Before(t0.Add(10 * time.Minute)); now = now.Add(10 * time.Second) {
		if nymAt.IsZero() {
			torDialNoteAt("ours.onion:80", refused, now)
		}
		torOtherNoteAt("peer.onion:80", nil, now)
		if nymAt.IsZero() && relaysDownNow(now) {
			t.Fatalf("relays down read at %s, before any newnym", now.Sub(t0))
		}
		why := routeNeedsRescue(now)
		if strings.HasPrefix(why, deafNewnymWhy) {
			nymAt = now
			// tor forgot its onion memory: our relay answers
			torDialNoteAt("ours.onion:80", nil, now.Add(5*time.Second))
			routeNoteOK()
			continue
		}
		if why != "" && !rescueIsStep(why) {
			routeBump()
		}
	}
	if nymAt.IsZero() {
		t.Fatal("no newnym for our onions refused from memory")
	}
	if relaysDownNow(t0.Add(10 * time.Minute)) {
		t.Fatal("our relays read down after the newnym cured it")
	}
}

// re-review r1: the status line's look reads the refusal flag before the
// route lock. a NEWNYM taken in between starts the refusals over, and the
// stale flag must not latch relays down
func TestAStaleRefusalFlagDoesNotLatchAfterTheNewnym(t *testing.T) {
	t0 := deafRoute(t)
	refused := errors.New("socks connect tcp a->b: unknown error unknown code: 240")
	var nymAt time.Time
	for now := t0; now.Before(t0.Add(10*time.Minute)) && nymAt.IsZero(); now = now.Add(10 * time.Second) {
		torDialNoteAt("ours.onion:80", refused, now)
		torOtherNoteAt("peer.onion:80", nil, now)
		why := routeNeedsRescue(now)
		if strings.HasPrefix(why, deafNewnymWhy) {
			nymAt = now
		} else if why != "" && !rescueIsStep(why) {
			routeBump()
		}
	}
	if nymAt.IsZero() {
		t.Fatal("no newnym")
	}
	// the flag as read before the lock: still true from before the NEWNYM
	at := nymAt.Add(70 * time.Second)
	torOtherNoteAt("peer.onion:80", nil, at)
	routeMu.Lock()
	down := relaysDownLocked(at, otherOKAt(), true)
	routeMu.Unlock()
	if down {
		t.Fatal("relays down latched on refusals from before the newnym")
	}
}

// re-review r2: a NEWNYM of an earlier spell, past its half hour, is not
// this spell's: the next spell takes its own before it reads relays down
func TestAnEarlierSpellsNewnymDoesNotCount(t *testing.T) {
	t0 := deafRoute(t)
	routeMu.Lock()
	deafNewnymAt = t0.Add(-40 * time.Minute)
	routeMu.Unlock()
	refused := errors.New("socks connect tcp a->b: unknown error unknown code: 240")
	for now := t0; now.Before(t0.Add(10 * time.Minute)); now = now.Add(10 * time.Second) {
		torDialNoteAt("ours.onion:80", refused, now)
		torOtherNoteAt("peer.onion:80", nil, now)
		if relaysDownNow(now) {
			routeMu.Lock()
			nym := deafNewnymAt
			routeMu.Unlock()
			if nym.Before(t0) {
				t.Fatalf("relays down at %s on an earlier spell's newnym", now.Sub(t0))
			}
		}
		why := routeNeedsRescue(now)
		if why != "" && !rescueIsStep(why) && !strings.HasPrefix(why, deafNewnymWhy) {
			routeBump()
		}
	}
}
