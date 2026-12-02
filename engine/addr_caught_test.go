// SPDX-License-Identifier: GPL-3.0-or-later
package main

// a linked device's phone pair reads as caught up only once each of our
// stores walked it to the bottom and the app kept what came, each address
// on its own

import (
	"encoding/hex"
	"encoding/json"
	"strconv"
	"strings"
	"testing"
	"time"
)

func TestAddrCaughtAfterTheWalk(t *testing.T) {
	r := newRelayStandIn(t, 0)
	r.mu.Lock()
	r.keep = true
	r.mu.Unlock()
	useStandIns(t, modeFast, nil, r)
	w := newDevWorld(t)
	nostrMu.Lock()
	nostrInbox, nostrInboxDone = nil, nil
	nostrMu.Unlock()
	seed := hex.EncodeToString(fixedSeed(3))
	opener := w.aHex + "/1/5"
	seeded := opener + "." + seed
	addrCaughtClear()
	t.Cleanup(addrCaughtClear)

	if got := addrCaughtOf(dvA5, opener); got != "0" {
		t.Fatalf("before any listen: %s", got)
	}
	// the phone's last word waits on the relay before the device listens
	if res := nostrSend(dvA1, w.aHex+"/5/1."+seed, "last"); res != "ok" {
		t.Fatal(res)
	}
	nostrMu.Lock()
	nostrSentIDs = map[string]bool{}
	nostrMu.Unlock()
	if res := nostrSubscribe(dvA5, opener, false); res != "ok" {
		t.Fatal(res)
	}
	defer nostrUnsubscribe(dvA5, opener)
	waitFor(t, "the opener walked", 10*time.Second, func() bool {
		return addrCaughtOf(dvA5, opener) == "1"
	})
	// the seeded address is another one: not caught by the opener's walk
	if got := addrCaughtOf(dvA5, seeded); got != "0" {
		t.Fatalf("seeded before its listen: %s", got)
	}
	if res := nostrSubscribe(dvA5, seeded, false); res != "ok" {
		t.Fatal(res)
	}
	defer nostrUnsubscribe(dvA5, seeded)
	waitFor(t, "the seeded walked", 10*time.Second, func() bool {
		return addrCaughtOf(dvA5, seeded) != "0"
	})
	// what the walk brought is in the inbox by then, and not kept yet
	if got := addrCaughtOf(dvA5, seeded); got != "p" {
		t.Fatalf("caught with its line still waiting: %s", got)
	}
	nostrMu.Lock()
	in := false
	for _, l := range nostrInbox {
		if strings.HasSuffix(l, "|last") {
			in = true
		}
	}
	nostrMu.Unlock()
	if !in {
		t.Fatal("caught up without the line the relay held")
	}
	// handed over and not kept yet still waits
	raw := nostrPoll()
	if raw == "" {
		t.Fatal("nothing to poll")
	}
	if got := addrCaughtOf(dvA5, seeded); got != "p" {
		t.Fatalf("caught with its line handed over: %s", got)
	}
	var b pollOut
	if err := json.Unmarshal([]byte(raw), &b); err != nil {
		t.Fatal(err)
	}
	if r := nostrAck(b.K, ""); r != "ok" {
		t.Fatal(r)
	}
	if got := addrCaughtOf(dvA5, seeded); got != "1" {
		t.Fatalf("kept: %s", got)
	}
	if got := addrCaughtOf(dvA5, "nothex/1/5"); !strings.HasPrefix(got, "error: ") {
		t.Fatalf("a bad arg: %s", got)
	}
}

// the phone's send ends at the first store that took it: one store walked
// is not enough while the other is in the list, and a public relay never
// counts
func TestAddrCaughtWantsEveryStore(t *testing.T) {
	a, b, pub := newRelayStandIn(t, 0), newRelayStandIn(t, 0), newRelayStandIn(t, 0)
	for _, r := range []*relayStandIn{a, b} {
		r.mu.Lock()
		r.down = true
		r.mu.Unlock()
	}
	useStandIns(t, modeFast, nil, a, b, pub)
	old, oldSpread := secondRelayHost.get(), secondFirstSpread
	secondRelayHost.put(strings.TrimPrefix(b.url(), "ws://"))
	secondFirstSpread = 0
	t.Cleanup(func() {
		runnersGone(t)
		secondRelayHost.put(old)
		secondFirstSpread = oldSpread
	})
	w := newDevWorld(t)
	freshInbox(t)
	addrCaughtClear()
	t.Cleanup(addrCaughtClear)
	opener := w.aHex + "/1/5"

	// only the public relay answers: nothing
	if res := nostrSubscribe(dvA5, opener, false); res != "ok" {
		t.Fatal(res)
	}
	defer nostrUnsubscribe(dvA5, opener)
	time.Sleep(1500 * time.Millisecond)
	if got := addrCaughtOf(dvA5, opener); got != "0" {
		t.Fatalf("a public relay walked it: %s", got)
	}
	// the first store: one of two
	a.mu.Lock()
	a.down = false
	a.mu.Unlock()
	waitFor(t, "the first store walked", 20*time.Second, func() bool {
		return addrCaughtOf(dvA5, opener) == "p"
	})
	// the second store down: one store stays one store
	time.Sleep(2 * time.Second)
	if got := addrCaughtOf(dvA5, opener); got != "p" {
		t.Fatalf("the second store down: %s", got)
	}
}

// both stores walked, a public relay beside them: caught
func TestAddrCaughtBothStores(t *testing.T) {
	a, b, pub := newRelayStandIn(t, 0), newRelayStandIn(t, 0), newRelayStandIn(t, 0)
	useStandIns(t, modeFast, nil, a, b, pub)
	old, oldSpread := secondRelayHost.get(), secondFirstSpread
	secondRelayHost.put(strings.TrimPrefix(b.url(), "ws://"))
	secondFirstSpread = 0
	t.Cleanup(func() {
		runnersGone(t)
		secondRelayHost.put(old)
		secondFirstSpread = oldSpread
	})
	w := newDevWorld(t)
	freshInbox(t)
	addrCaughtClear()
	t.Cleanup(addrCaughtClear)
	opener := w.aHex + "/1/5"
	if res := nostrSubscribe(dvA5, opener, false); res != "ok" {
		t.Fatal(res)
	}
	defer nostrUnsubscribe(dvA5, opener)
	waitFor(t, "both stores walked", 20*time.Second, func() bool {
		return addrCaughtOf(dvA5, opener) == "1"
	})
	for _, st := range []string{storeFirst, storeSecond} {
		if _, ok := addrsCaught.Load(w.aHex + "|" + st); ok {
			t.Fatal("keyed by the arg, not the address")
		}
	}
}

// the phone pair holds more than one answer's worth (own copies, file
// slices) and the first page back goes quiet once, as over a slow circuit,
// on a socket that keeps answering probes. the walk is asked again on that
// socket and the address is caught: a linked computer's start check waits
// on nothing else
func TestAddrCaughtPastAPageThatWentQuietOnce(t *testing.T) {
	withPageQuiet(t, 300*time.Millisecond)
	withWalkAgain(t, 200*time.Millisecond)
	r := newRelayStandIn(t, 0)
	r.mu.Lock()
	r.keep = true
	r.mu.Unlock()
	useStandIns(t, modeFast, nil, r)
	t.Cleanup(func() { runnersGone(t) })
	w := newDevWorld(t)
	freshInbox(t)
	addrCaughtClear()
	t.Cleanup(addrCaughtClear)
	seed := hex.EncodeToString(fixedSeed(3))
	seeded := w.aHex + "/1/5." + seed
	for i := 0; i < 130; i++ {
		if res := nostrSend(dvA1, w.aHex+"/5/1."+seed, "copy "+strconv.Itoa(i)); res != "ok" {
			t.Fatal(res)
		}
	}
	nostrMu.Lock()
	nostrSentIDs = map[string]bool{}
	nostrMu.Unlock()
	// the first answer is full, so a page is asked: that one goes quiet
	r.mu.Lock()
	r.asked, r.stallAt = 0, 2
	r.mu.Unlock()
	if res := nostrSubscribe(dvA5, seeded, false); res != "ok" {
		t.Fatal(res)
	}
	defer nostrUnsubscribe(dvA5, seeded)
	stop := make(chan struct{})
	defer close(stop)
	go func() {
		for {
			select {
			case <-stop:
				return
			case <-time.After(100 * time.Millisecond):
			}
			if raw := nostrPoll(); raw != "" {
				var b pollOut
				if json.Unmarshal([]byte(raw), &b) == nil {
					nostrAck(b.K, "")
				}
			}
		}
	}()
	waitFor(t, "the walk asked again and caught", 10*time.Second, func() bool {
		return addrCaughtOf(dvA5, seeded) == "1"
	})
	// the sends went on a socket of their own
	reading := 0
	for _, c := range r.snapshot() {
		if len(c.reqs) > 0 {
			reading++
		}
	}
	if reading != 1 {
		t.Fatalf("%d reading connections: the walk should go on on the socket it has", reading)
	}
}

func withWalkAgain(t *testing.T, d time.Duration) {
	old := walkAgainSet.Swap(int64(d))
	t.Cleanup(func() { walkAgainSet.Store(old) })
}
