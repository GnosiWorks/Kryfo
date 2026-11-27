// SPDX-License-Identifier: GPL-3.0-or-later
package main

import (
	"bytes"
	"context"
	"errors"
	"log"
	"net/http"
	"os"
	"strings"
	"testing"
	"time"
)

// the row's state: only the gates that hold for a while say held. the
// app's own word is the app's, and the moments between dummies are not
// a pause
func TestCoverHeldNamesOnlyTheStandingGates(t *testing.T) {
	r := newCoverRig(t, 2)
	if w := coverHeld(); w != "" {
		t.Fatalf("every gate open: %q", w)
	}
	cover.Lock()
	cover.on = false
	cover.Unlock()
	if w := coverHeld(); w != "" {
		t.Fatalf("the app's word: %q", w)
	}
	cover.Lock()
	cover.on = true
	cover.Unlock()
	for _, g := range []struct {
		why string
		set func() func()
	}{
		{"route", func() func() {
			transportMode.Store(modeBalanced)
			return func() { transportMode.Store(modePrivate) }
		}},
		{"public", func() func() {
			setRelays([]string{r.a.url(), r.b.url(), "wss://nos.lol"})
			return func() { setRelays([]string{r.a.url(), r.b.url()}) }
		}},
		{"relay", func() func() {
			cover.Lock()
			cover.infoYes = false
			cover.Unlock()
			return func() { cover.Lock(); cover.infoYes = true; cover.Unlock() }
		}},
		{"knock", func() func() {
			cover.Lock()
			coverKnockAtLocked()
			cover.knockAt = coverNow()
			cover.Unlock()
			return func() { cover.Lock(); cover.knockAt = time.Time{}; cover.Unlock() }
		}},
		{"blocks", func() func() {
			cover.Lock()
			cover.blockedTold = false
			cover.Unlock()
			return func() { cover.Lock(); cover.blockedTold = true; cover.Unlock() }
		}},
		{"linked", func() func() {
			identsMu.Lock()
			linkedIdents[mainIdent] = linkedIdent{dev: 5}
			identsMu.Unlock()
			return func() { identsMu.Lock(); delete(linkedIdents, mainIdent); identsMu.Unlock() }
		}},
	} {
		undo := g.set()
		w := coverHeld()
		undo()
		if w != g.why {
			t.Fatalf("%s: held %q", g.why, w)
		}
	}
	for _, g := range []struct {
		name string
		set  func() func()
	}{
		{"busy", func() func() {
			cover.Lock()
			cover.busy = true
			cover.Unlock()
			return func() { cover.Lock(); cover.busy = false; cover.Unlock() }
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
		{"offline", func() func() {
			statusMu.Lock()
			torStatus = "starting"
			statusMu.Unlock()
			return func() { statusMu.Lock(); torStatus = "reachable"; statusMu.Unlock() }
		}},
	} {
		undo := g.set()
		w := coverHeld()
		undo()
		if w != "" {
			t.Fatalf("%s is a moment, not a pause: %q", g.name, w)
		}
	}
}

// an install that had a knock mode before 0.6.4 left no stamp: the app
// asks for one at its first start, once
func TestCoverStampsOldKnocksOnce(t *testing.T) {
	newCoverRig(t, 2)
	dir := savedDataDir()
	if dir == "" {
		t.Fatal("no data dir")
	}
	os.Remove(coverKnockFile(dir))
	cover.Lock()
	cover.knockDir, cover.knockAt = nil, time.Time{}
	cover.Unlock()
	coverOldKnocks()
	coverFire()
	if _, _, _, d := coverCounts(); d["knock"] != 1 {
		t.Fatalf("no stamp: drops %v", d)
	}
	if _, err := os.Stat(coverKnockFile(dir)); err != nil {
		t.Fatalf("not kept: %v", err)
	}
	// a month on, the next start asks again: the stamp there stays as it is
	now := time.Now()
	coverNow = func() time.Time { return now.Add(coverKnockQuiet + time.Minute) }
	coverInfoRefresh()
	cover.Lock()
	cover.knockDir, cover.knockAt = nil, time.Time{}
	cover.Unlock()
	coverOldKnocks()
	coverOne(t)
	if sent, _, _, d := coverCounts(); sent != 1 {
		t.Fatalf("stamped again: sent %d, drops %v", sent, d)
	}
}

// a stamp asked for before the data dir is known goes into its file once
// the dir is there
func TestCoverStampWaitsForTheDataDir(t *testing.T) {
	newCoverRig(t, 2)
	dir := savedDataDir()
	os.Remove(coverKnockFile(dir))
	t.Cleanup(func() { setSavedDataDir(dir) })
	for _, stamp := range []func(){coverRestored, coverOldKnocks} {
		setSavedDataDir("")
		cover.Lock()
		cover.knockDir, cover.knockAt = nil, time.Time{}
		cover.Unlock()
		stamp()
		setSavedDataDir(dir)
		_, _, _, before := coverCounts()
		coverFire()
		if _, _, _, d := coverCounts(); d["knock"] != before["knock"]+1 {
			t.Fatalf("lost with the dir: drops %v", d)
		}
		if _, err := os.Stat(coverKnockFile(dir)); err != nil {
			t.Fatalf("not kept: %v", err)
		}
		os.Remove(coverKnockFile(dir))
	}
}

// the route a dummy goes on is the one its gate saw: a switch between the
// two sends nothing
func TestCoverKeepsTheRouteItsGateSaw(t *testing.T) {
	r := newCoverRig(t, 2)
	t.Cleanup(func() { coverPastGateHook = nil })
	// a mode switch: the route ends, and the list comes again
	coverPastGateHook = func() {
		endRouteThen(func() {})
		setRelays([]string{r.a.url(), r.b.url()})
	}
	coverFire()
	waitFor(t, "the dummy's publish over", 20*time.Second, func() bool { return !coverBusyNow() })
	time.Sleep(300 * time.Millisecond)
	if n := len(takenBy(r.a)) + len(takenBy(r.b)); n != 0 {
		t.Fatalf("%d copies went on the next route", n)
	}
}

// busy holds until the slowest copy lands, so a registration waiting on it
// never goes out before a dummy's last copy
func TestCoverBusyUntilTheLastCopy(t *testing.T) {
	r := newCoverRig(t, 2)
	r.b.mu.Lock()
	r.b.okDelay = 2 * time.Second
	r.b.mu.Unlock()
	coverFire()
	waitFor(t, "the first copy", 20*time.Second, func() bool { return len(takenBy(r.a)) > 0 })
	// the slow store's ok is still on its way
	time.Sleep(time.Second)
	if !coverBusyNow() {
		t.Fatal("busy cleared before the slow copy landed")
	}
	waitFor(t, "busy cleared", 20*time.Second, func() bool { return !coverBusyNow() })
}

// a dummy that fails benches nothing and counts nothing against tor or the
// route: those are real traffic's
func TestCoverFailuresBenchNothing(t *testing.T) {
	r := newCoverRig(t, 2)
	for _, s := range []*relayStandIn{r.a, r.b} {
		s.mu.Lock()
		s.refuse = "blocked: no"
		s.mu.Unlock()
	}
	coverOne(t)
	relayHealthMu.Lock()
	fa, fb := relayFails[r.a.url()], relayFails[r.b.url()]
	relayHealthMu.Unlock()
	for _, s := range []*relayStandIn{r.a, r.b} {
		s.mu.Lock()
		s.refuse = ""
		s.mu.Unlock()
	}
	if fa != 0 || fb != 0 || relayCold(r.a.url()) || relayCold(r.b.url()) {
		t.Fatalf("a dummy's failures counted: relays %d %d", fa, fb)
	}
}

// a dummy's dial that fails counts nothing against tor; one that works
// counts as any does
func TestCoverDialFailuresAreNotTors(t *testing.T) {
	torHealth.Lock()
	was := torHealth.fails
	torHealth.fails = 0
	torHealth.Unlock()
	t.Cleanup(func() { torHealth.Lock(); torHealth.fails = was; torHealth.Unlock() })
	fails := func() int { torHealth.Lock(); defer torHealth.Unlock(); return torHealth.fails }
	bad := errors.New("socks connect tcp: general failure")
	torDialNoteAs(true, "relay.example:443", bad, context.Background())
	if n := fails(); n != 0 {
		t.Fatalf("a dummy's failure counted: %d", n)
	}
	torDialNoteAs(false, "relay.example:443", bad, context.Background())
	if n := fails(); n != 1 {
		t.Fatalf("a real failure not counted: %d", n)
	}
	torDialNoteAs(true, "relay.example:443", nil, context.Background())
	if n := fails(); n != 0 {
		t.Fatalf("a dummy's success not counted: %d", n)
	}
}

// no line in the log names a dummy
func TestCoverLogsNoLineOfItsOwn(t *testing.T) {
	newCoverRig(t, 2)
	var buf bytes.Buffer
	log.SetOutput(&buf)
	coverOne(t)
	coverOne(t)
	log.SetOutput(os.Stderr)
	if strings.Contains(buf.String(), "cover client") {
		t.Fatalf("logged: %s", buf.String())
	}
}

// a dummy's own client dials quietly: tor refusing it counts nothing, a
// real lane's refusal does
func TestCoverLaneDialsQuietly(t *testing.T) {
	socks := newSocksStandIn(t)
	own := newRelayStandIn(t, 0)
	useStandIns(t, modePrivate, socks, own)
	torHealth.Lock()
	was := torHealth.fails
	torHealth.fails = 0
	torHealth.Unlock()
	t.Cleanup(func() { torHealth.Lock(); torHealth.fails = was; torHealth.Unlock() })
	fails := func() int { torHealth.Lock(); defer torHealth.Unlock(); return torHealth.fails }
	socks.refuse.Store(true)
	get := func(lane string) {
		c, err := torClientFor(lane)
		if err != nil {
			t.Fatal(err)
		}
		ctx, cancel := context.WithTimeout(context.Background(), 5*time.Second)
		defer cancel()
		req, _ := http.NewRequestWithContext(ctx, "GET", "http"+strings.TrimPrefix(own.url(), "ws"), nil)
		if res, err := c.Do(req); err == nil {
			res.Body.Close()
			t.Fatal("tor refused, the dial went through")
		}
	}
	get(coverLane())
	if n := fails(); n != 0 {
		t.Fatalf("a dummy's refused dial counted: %d", n)
	}
	get("")
	if n := fails(); n == 0 {
		t.Fatal("a real refused dial not counted")
	}
}

// the stores are asked while the app's gates are open, whatever the
// switch: a row with its own switch (the decoy's) reads what the real
// one would. gates shut and the switch off, nothing is asked
func TestCoverInfoAskedWithTheSwitchOff(t *testing.T) {
	r := newCoverRig(t, 1)
	cover.Lock()
	cover.on, cover.infoYes = false, false
	cover.Unlock()
	if coverInfoWanted() {
		t.Fatal("asked with the switch off and the gates shut")
	}
	old, oldFirst := coverInfoRetry, coverInfoFirst
	coverInfoRetry, coverInfoFirst = 100*time.Millisecond, 200*time.Millisecond
	t.Cleanup(func() { coverInfoRetry, coverInfoFirst = old, oldFirst })
	coverGatesSet(true)
	if !coverInfoWanted() {
		t.Fatal("not asked with the gates open")
	}
	waitFor(t, "the loop asked", 20*time.Second, func() bool {
		cover.Lock()
		defer cover.Unlock()
		return cover.infoYes
	})
	if w := coverHeld(); w != "" {
		t.Fatalf("stores yes, switch off: %q", w)
	}
	for _, s := range []*relayStandIn{r.a, r.b} {
		s.mu.Lock()
		s.info = []string{"sfw-only"}
		s.mu.Unlock()
	}
	if got := coverInfoRefresh(); got != "no" {
		t.Fatalf("the stores' info: %q", got)
	}
	if w := coverHeld(); w != "relay" {
		t.Fatalf("stores no, switch off: %q", w)
	}
	coverGatesSet(false)
	waitFor(t, "the loop gone", 5*time.Second, func() bool {
		cover.Lock()
		defer cover.Unlock()
		return !cover.infoLooping
	})
	if coverInfoWanted() {
		t.Fatal("asked with the gates shut again")
	}
}
