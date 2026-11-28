// SPDX-License-Identifier: GPL-3.0-or-later
package main

import (
	"errors"
	"os"
	"strings"
	"testing"
	"time"
)

// a photo going out over tor, and the chat said "Still
// connecting" with a reconnect. a slow upload of several minutes holds the
// relays' probes back; while its bytes move nothing reads as a dead route:
// no pill change, no step that could cut the transfer. FLOW_OFF=1: the
// watch without the transfer's word, as dev-062 is
func TestASlowUploadIsNoDeafRoute(t *testing.T) {
	if os.Getenv("FLOW_OFF") == "1" {
		old := torFlowFresh
		torFlowFresh = 0
		t.Cleanup(func() { torFlowFresh = old })
	}
	t.Cleanup(func() { torFlowAt.Store(0) })
	t0 := deafRoute(t)
	routeNoteOK()
	timeout := errors.New("read tcp a->b: i/o timeout")
	// six minutes of upload: the probes on our relays time out, the
	// upload's bytes keep moving
	for now := t0; now.Before(t0.Add(6 * time.Minute)); now = now.Add(10 * time.Second) {
		torDialNoteAt("ours.onion:80", timeout, now)
		failAtClock(now, ownOnion)
		failAtClock(now, "wss://pub1.example")
		noteTorFlowAt(now)
		if why := routeNeedsRescue(now); why != "" {
			t.Fatalf("a rescue %s into the upload: %s", now.Sub(t0), why)
		}
		routeMu.Lock()
		deaf := routeDeafLocked(now)
		routeMu.Unlock()
		if deaf {
			t.Fatalf("the route reads deaf %s into the upload", now.Sub(t0))
		}
		if restartWanted() {
			t.Fatal("a new process wanted during the upload")
		}
	}
	// the upload over and the relays still silent: the watch acts again
	t1 := t0.Add(6 * time.Minute)
	acted := false
	for now := t1; now.Before(t1.Add(5 * time.Minute)); now = now.Add(10 * time.Second) {
		failAtClock(now, ownOnion)
		failAtClock(now, "wss://pub1.example")
		if why := routeNeedsRescue(now); why != "" && !strings.HasPrefix(why, "x") {
			acted = true
			break
		}
	}
	if !acted {
		t.Fatal("nothing done in 5 min after the bytes stopped")
	}
}

// what counts as bytes moving: a download's, a stream of slices' answers, a
// big write still completing after the buffers would have filled, all in
// the window now. never a ping or a small frame, and never a stream's
// history: a batch socket that caught up a megabyte once and then only
// pongs is no transfer
func TestWhatCountsAsATransferMoving(t *testing.T) {
	t.Cleanup(func() { torFlowAt.Store(0); flowNow = time.Now })
	now := time.Unix(1_800_000_000, 0)
	flowNow = func() time.Time { return now }
	torFlowAt.Store(0)
	small := &countedConn{Conn: fakeIO{}, ours: true}
	small.Read(make([]byte, 200))
	small.Write(make([]byte, 200))
	if torFlowAt.Load() != 0 {
		t.Fatal("a small frame counted as a transfer")
	}
	down := &countedConn{Conn: fakeIO{}, ours: true}
	for i := 0; i < 5; i++ {
		down.Read(make([]byte, 16<<10))
	}
	if torFlowAt.Load() != 0 {
		t.Fatal("a burst of 80 KB at once (a catch-up) counted as a transfer")
	}
	now = now.Add(6 * time.Second)
	for i := 0; i < 3; i++ {
		down.Read(make([]byte, 16<<10))
	}
	if torFlowAt.Load() == 0 {
		t.Fatal("a download still reading after 6 s did not count")
	}
	// the same socket a minute on: a megabyte behind it, a pong now
	torFlowAt.Store(0)
	for i := 0; i < 64; i++ {
		down.Read(make([]byte, 16<<10))
	}
	torFlowAt.Store(0)
	now = now.Add(time.Minute)
	down.Read(make([]byte, 64))
	down.Write(make([]byte, 64))
	if torFlowAt.Load() != 0 {
		t.Fatal("a pong on a socket with a megabyte of history counted as a transfer")
	}
	// a big upload: its first burst fills the buffers and says nothing
	up := &countedConn{Conn: fakeIO{}, ours: true}
	up.Write(make([]byte, 512<<10))
	if torFlowAt.Load() != 0 {
		t.Fatal("a write into the buffers counted at once")
	}
	// still writing 6 s on: the far end acks
	now = now.Add(6 * time.Second)
	for i := 0; i < 3; i++ {
		up.Write(make([]byte, 16<<10))
	}
	if torFlowAt.Load() == 0 {
		t.Fatal("an upload still writing after 6 s did not count")
	}
	// a long upload ended; its socket pings a minute later
	torFlowAt.Store(0)
	now = now.Add(time.Minute)
	up.Write(make([]byte, 64))
	up.Read(make([]byte, 64))
	if torFlowAt.Load() != 0 {
		t.Fatal("a ping after an upload counted as a transfer")
	}
	// a stamp from after now (a clock set back) is no flow
	noteTorFlowAt(now.Add(time.Hour))
	if torFlowingAt(now) {
		t.Fatal("a stamp from the future reads as bytes moving")
	}
}

type fakeIO struct{ nopConn }

func (fakeIO) Read(b []byte) (int, error)  { return len(b), nil }
func (fakeIO) Write(b []byte) (int, error) { return len(b), nil }
