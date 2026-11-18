// SPDX-License-Identifier: GPL-3.0-or-later
package main

import (
	"context"
	"encoding/hex"
	"sort"
	"strconv"
	"sync"
	"testing"
	"time"
)

func batchLaneForTest(i int) string { return laneEveryday + ":t:" + strconv.Itoa(i) }

// the brake on, at its real gap, for one test
func brakeOn(t *testing.T) {
	t.Helper()
	oldGap, oldJit := torBrakeGap.Load(), torBrakeJitter.Load()
	torBrakeGap.Store(int64(250 * time.Millisecond))
	torBrakeJitter.Store(int64(250 * time.Millisecond))
	torLineReset()
	t.Cleanup(func() {
		torBrakeGap.Store(oldGap)
		torBrakeJitter.Store(oldJit)
		torLineReset()
	})
}

// the line at a cap of its own for one test
func torCapOn(t *testing.T, n int64) {
	t.Helper()
	old := torDialCap.Load()
	torLineReset()
	torDialCap.Store(n)
	t.Cleanup(func() { torDialCap.Store(old); torLineReset() })
}

// tickets joined and waited on in the background; at holds when each got
// its place
type lineRun struct {
	mu sync.Mutex
	at []time.Time
	tk []*paceTicket
	wg sync.WaitGroup
}

func (r *lineRun) join(t *testing.T, ctx context.Context, lane, u string, rank int, hold bool) *paceTicket {
	t.Helper()
	tk := paceJoin(lane, u, rank)
	if tk == nil {
		t.Fatal("a dial through tor took no place")
	}
	r.wg.Add(1)
	go func() {
		defer r.wg.Done()
		if err := tk.wait(ctx); err != nil {
			return
		}
		r.mu.Lock()
		r.at = append(r.at, tk.placeAt())
		r.tk = append(r.tk, tk)
		r.mu.Unlock()
		if !hold {
			tk.done()
		}
	}()
	return tk
}

func (r *lineRun) placed() int {
	r.mu.Lock()
	defer r.mu.Unlock()
	return len(r.at)
}

// at most the cap of dials through tor are out at once; one ending lets
// the next go, best rank first; the open chat's goes past the cap; one
// whose runner ended leaves the line; direct dials never take a place
func TestTorLineCapsDialsInFlight(t *testing.T) {
	useStandIns(t, modePrivate, nil)
	torCapOn(t, 3)
	own := "wss://relay.kryfo.app"
	setRelays([]string{own})
	clearTestHosts.Clear()
	var r lineRun
	ctx := context.Background()
	for i := 0; i < 6; i++ {
		r.join(t, ctx, batchLaneForTest(i), own, paceAny, true)
	}
	top := r.join(t, ctx, batchLaneForTest(50), own, paceTop, true)
	gone, leave := context.WithCancel(ctx)
	r.join(t, gone, batchLaneForTest(51), own, paceRest, true)
	waitFor(t, "three out", 2*time.Second, func() bool { return r.placed() == 3 })
	time.Sleep(100 * time.Millisecond)
	if out, waiting := torLineCounts(); r.placed() != 3 || out != 3 || waiting != 5 {
		t.Fatalf("placed %d, out %d, waiting %d", r.placed(), out, waiting)
	}
	// the open chat goes now, past the cap
	open := paceJoin(laneEveryday, own, paceFirst)
	if err := open.wait(ctx); err != nil {
		t.Fatal(err)
	}
	if out, _ := torLineCounts(); out != 4 {
		t.Fatalf("out %d with the open chat's", out)
	}
	open.done()
	open.done()
	if out, _ := torLineCounts(); out != 3 {
		t.Fatalf("out %d after the open chat's ended (twice)", out)
	}
	leave()
	waitFor(t, "the ended one left", 2*time.Second, func() bool { _, w := torLineCounts(); return w == 4 })
	// one ends: the best waiting goes, the top chats before the redials
	r.mu.Lock()
	first := r.tk[0]
	r.mu.Unlock()
	first.done()
	waitFor(t, "the next one placed", 2*time.Second, func() bool { return r.placed() == 4 })
	r.mu.Lock()
	next := r.tk[3]
	r.mu.Unlock()
	if next != top {
		t.Fatal("a redial went before the top chats' dial")
	}
	// direct dials are the pace line's
	transportMode.Store(modeBalanced)
	if tk := torLineJoin(laneEveryday, own, paceRest); tk != nil {
		t.Fatal("a direct dial in the tor line")
	}
	transportMode.Store(modePrivate)
	r.mu.Lock()
	for _, tk := range r.tk {
		tk.done()
	}
	r.mu.Unlock()
	waitFor(t, "the rest placed", 2*time.Second, func() bool { return r.placed() == 7 })
	r.mu.Lock()
	for _, tk := range r.tk {
		tk.done()
	}
	r.mu.Unlock()
	r.wg.Wait()
	if out, waiting := torLineCounts(); out != 0 || waiting != 0 {
		t.Fatalf("out %d, waiting %d at the end", out, waiting)
	}
}

// a few losses are no wave: places go as fast as dials end. past
// torWaveFrom each place comes a gap after the last, the open chat's at
// once, and a big wave never bunches at an end: every gap holds however
// long the line
func TestTorLineSpreadsAWave(t *testing.T) {
	useStandIns(t, modePrivate, nil)
	brakeOn(t)
	torCapOn(t, 12)
	torBrakeGap.Store(int64(40 * time.Millisecond))
	torBrakeJitter.Store(int64(20 * time.Millisecond))
	own := "wss://relay.kryfo.app"
	setRelays([]string{own, "wss://relay2.kryfo.app"})
	clearTestHosts.Clear()
	ctx := context.Background()
	for i := 0; i < torWaveFrom-1; i++ {
		noteTorLoss(batchLaneForTest(i), own)
	}
	var calm lineRun
	start := time.Now()
	for i := 0; i < 10; i++ {
		calm.join(t, ctx, batchLaneForTest(300+i), own, paceRest, false)
	}
	calm.wg.Wait()
	if d := time.Since(start); d > 200*time.Millisecond {
		t.Fatalf("ten dials with no wave took %s", d)
	}
	noteTorLoss(batchLaneForTest(torWaveFrom), own)
	// the same socket lost twice is one loss
	noteTorLoss(batchLaneForTest(torWaveFrom), own)
	open := paceJoin(laneEveryday, own, paceFirst)
	if err := open.wait(ctx); err != nil || time.Since(open.placeAt()) > 50*time.Millisecond {
		t.Fatal("the open chat's batch waits out a wave")
	}
	open.done()
	// a wave far longer than the old brake's 45 s window would allow at
	// this gap: no place closer than the gap to the one before
	const n = 60
	var r lineRun
	start = time.Now()
	for i := 0; i < n; i++ {
		r.join(t, ctx, batchLaneForTest(100+i), own, paceAny, false)
	}
	// one more joins and the open chat lifts it
	late := paceJoin(batchLaneForTest(200), own, paceRest)
	late.raise(paceFirst)
	if err := late.wait(ctx); err != nil || time.Since(start) > 100*time.Millisecond {
		t.Fatalf("the open chat raised in a wave waited %s (%v)", time.Since(start), err)
	}
	late.done()
	// keep the wave on while it drains
	stop := make(chan struct{})
	go func() {
		for i := 0; ; i++ {
			select {
			case <-stop:
				return
			case <-time.After(100 * time.Millisecond):
				noteTorLoss(batchLaneForTest(400+i%torWaveFrom), own)
			}
		}
	}()
	r.wg.Wait()
	close(stop)
	sort.Slice(r.at, func(i, j int) bool { return r.at[i].Before(r.at[j]) })
	for i := 1; i < len(r.at); i++ {
		if gap := r.at[i].Sub(r.at[i-1]); gap < 35*time.Millisecond {
			t.Fatalf("places %d and %d only %s apart", i-1, i, gap)
		}
	}
	if span := r.at[n-1].Sub(r.at[0]); span < (n-1)*40*time.Millisecond || span > (n-1)*90*time.Millisecond {
		t.Fatalf("%d places over %s", n, span)
	}
	// a wake, a new network, a mode switch end the wave
	relayClearBenches()
	var after lineRun
	start = time.Now()
	for i := 0; i < 10; i++ {
		after.join(t, ctx, batchLaneForTest(500+i), own, paceRest, false)
	}
	after.wg.Wait()
	if d := time.Since(start); d > 200*time.Millisecond {
		t.Fatalf("the wave outlived a bench clear: %s", d)
	}
}

// the losses age out: a wave over is no gap
func TestTorBrakeEndsWithTheLosses(t *testing.T) {
	useStandIns(t, modePrivate, nil)
	brakeOn(t)
	own := "wss://relay.kryfo.app"
	setRelays([]string{own})
	clearTestHosts.Clear()
	old := torWaveFor
	torWaveFor = 1500 * time.Millisecond
	t.Cleanup(func() { torWaveFor = old })
	lost := time.Now()
	for i := 0; i < torWaveFrom; i++ {
		noteTorLoss(batchLaneForTest(i), own)
	}
	ctx := context.Background()
	var r lineRun
	for i := 0; i < 3; i++ {
		r.join(t, ctx, batchLaneForTest(100+i), own, paceRest, false)
	}
	r.wg.Wait()
	sort.Slice(r.at, func(i, j int) bool { return r.at[i].Before(r.at[j]) })
	if r.at[2].Sub(r.at[0]) < 400*time.Millisecond {
		t.Fatal("no gap in a wave")
	}
	time.Sleep(time.Until(lost.Add(1600 * time.Millisecond)))
	var calm lineRun
	start := time.Now()
	for i := 0; i < 3; i++ {
		calm.join(t, ctx, batchLaneForTest(200+i), own, paceRest, false)
	}
	calm.wg.Wait()
	if time.Since(start) > 100*time.Millisecond {
		t.Fatal("the gap held after the losses aged out")
	}
}

// private, twelve sockets through tor cut at once, as a guard jam does:
// they all come back, spread out, never all in one second
func TestTorCutRedialsSpreadOut(t *testing.T) {
	socks := newSocksStandIn(t)
	relay := newRelayStandIn(t, 0)
	useStandIns(t, modePrivate, socks, relay)
	brakeOn(t)
	ctx, cancel := context.WithCancel(context.Background())
	defer cancel()
	const n = 12
	var rcvs []string
	for i := 0; i < n; i++ {
		peer := newXid(t)
		rcv := mustRcv(t, peer)
		rcvs = append(rcvs, rcv)
		go nostrSubscribeRunner(alone(ctx), hex.EncodeToString(peer.pub[:]), mainPair(peer.pub), rcv)
	}
	waitFor(t, "every socket up", 30*time.Second, func() bool {
		catchupMu.Lock()
		defer catchupMu.Unlock()
		for _, r := range rcvs {
			if _, done := catchupLast[catchupKey(relay.url(), r)]; !done {
				return false
			}
		}
		return true
	})
	cut := time.Now()
	socks.cut()
	var back []time.Time
	waitFor(t, "every socket back", 40*time.Second, func() bool {
		back = back[:0]
		for _, c := range relay.snapshot() {
			if c.opened.After(cut) && len(c.reqs) > 0 {
				back = append(back, c.opened)
			}
		}
		return len(back) >= n
	})
	sort.Slice(back, func(i, j int) bool { return back[i].Before(back[j]) })
	if span := back[n-1].Sub(back[0]); span < (n-1)*200*time.Millisecond {
		t.Fatalf("%d redials within %s: a wave", n, span)
	}
	for i := 4; i < len(back); i++ {
		if back[i].Sub(back[i-4]) < 800*time.Millisecond {
			t.Fatalf("five redials within 800 ms: %v", back[i-4:i+1])
		}
	}
}

// a wave's backlog keeps its gap after the losses aged out: a guard that
// comes back is not handed the whole line at once
func TestTorLineDrainsAWaveGapped(t *testing.T) {
	useStandIns(t, modePrivate, nil)
	brakeOn(t)
	torCapOn(t, 2)
	torBrakeGap.Store(int64(200 * time.Millisecond))
	torBrakeJitter.Store(0)
	oldDrain, oldDrainJ := torDrainGap.Load(), torDrainJitter.Load()
	torDrainGap.Store(int64(40 * time.Millisecond))
	torDrainJitter.Store(0)
	t.Cleanup(func() { torDrainGap.Store(oldDrain); torDrainJitter.Store(oldDrainJ) })
	own := "wss://relay.kryfo.app"
	setRelays([]string{own})
	clearTestHosts.Clear()
	old := torWaveFor
	torWaveFor = 200 * time.Millisecond
	t.Cleanup(func() { torWaveFor = old })
	for i := 0; i < torWaveFrom; i++ {
		noteTorLoss(batchLaneForTest(i), own)
	}
	ctx := context.Background()
	// two dials hold the cap, as through a jammed guard; the rest wait
	var r lineRun
	held := []*paceTicket{
		r.join(t, ctx, batchLaneForTest(100), own, paceRest, true),
		r.join(t, ctx, batchLaneForTest(101), own, paceRest, true),
	}
	for i := 0; i < 20; i++ {
		r.join(t, ctx, batchLaneForTest(200+i), own, paceRest, false)
	}
	// the losses age out while the guard is jammed, then it comes back
	time.Sleep(400 * time.Millisecond)
	waitFor(t, "the two held", time.Second, func() bool { return r.placed() == 2 })
	back := time.Now()
	for _, tk := range held {
		tk.done()
	}
	r.wg.Wait()
	sort.Slice(r.at, func(i, j int) bool { return r.at[i].Before(r.at[j]) })
	var after []time.Time
	for _, at := range r.at {
		if at.After(back) {
			after = append(after, at)
		}
	}
	if len(after) != 20 {
		t.Fatalf("%d placed after the guard came back", len(after))
	}
	for i := 1; i < len(after); i++ {
		if g := after[i].Sub(after[i-1]); g < 35*time.Millisecond || g > 150*time.Millisecond {
			t.Fatalf("the backlog went %s apart at %d, want the drain's gap", g, i)
		}
	}
	// drained: the next dial goes at once
	start := time.Now()
	var calm lineRun
	calm.join(t, ctx, batchLaneForTest(300), own, paceRest, false)
	calm.wg.Wait()
	if time.Since(start) > 30*time.Millisecond {
		t.Fatal("the gap outlived its backlog")
	}
}

// waits cancelled while places free: every place comes back, none is held
// by a ticket that left (each cancel leaves the line and gives its place
// back under one lock)
func TestTorLineCancelsGiveEveryPlaceBack(t *testing.T) {
	useStandIns(t, modePrivate, nil)
	torCapOn(t, 1)
	own := "wss://relay.kryfo.app"
	setRelays([]string{own})
	clearTestHosts.Clear()
	for i := 0; i < 5000; i++ {
		holder := paceJoin(batchLaneForTest(1), own, paceRest)
		if err := holder.wait(context.Background()); err != nil {
			t.Fatal(err)
		}
		ctx, cancel := context.WithCancel(context.Background())
		w := paceJoin(batchLaneForTest(2), own, paceRest)
		errc := make(chan error, 1)
		go func() { errc <- w.wait(ctx) }()
		// the holder's place frees as the waiter's runner ends
		freed := make(chan struct{})
		go func() { holder.done(); close(freed) }()
		cancel()
		if err := <-errc; err == nil {
			w.done()
		}
		<-freed
		if out, waiting := torLineCounts(); out != 0 || waiting != 0 {
			t.Fatalf("round %d: %d out, %d waiting after every dial ended", i, out, waiting)
		}
	}
}

// tor carried again after a stall: the redials that join the line one by
// one, with it empty in between, still go a drain gap apart
func TestTorBackRedialsGoADrainGapApart(t *testing.T) {
	useStandIns(t, modePrivate, nil)
	brakeOn(t)
	torCapOn(t, 12)
	oldDrain, oldDrainJ := torDrainGap.Load(), torDrainJitter.Load()
	torDrainGap.Store(int64(40 * time.Millisecond))
	torDrainJitter.Store(0)
	t.Cleanup(func() { torDrainGap.Store(oldDrain); torDrainJitter.Store(oldDrainJ) })
	own := "wss://relay.kryfo.app"
	setRelays([]string{own})
	clearTestHosts.Clear()
	torLineDrain()
	ctx := context.Background()
	var r lineRun
	for i := 0; i < 8; i++ {
		r.join(t, ctx, batchLaneForTest(300+i), own, paceRest, false)
		time.Sleep(5 * time.Millisecond)
	}
	r.wg.Wait()
	sort.Slice(r.at, func(i, j int) bool { return r.at[i].Before(r.at[j]) })
	for i := 1; i < len(r.at); i++ {
		if gap := r.at[i].Sub(r.at[i-1]); gap < 35*time.Millisecond {
			t.Fatalf("places %d and %d %s apart, want the drain gap", i-1, i, gap)
		}
	}
}
