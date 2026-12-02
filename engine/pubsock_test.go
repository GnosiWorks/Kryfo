// SPDX-License-Identifier: GPL-3.0-or-later
package main

import (
	"context"
	"encoding/hex"
	"net/http"
	"os"
	"slices"
	"sync"
	"testing"
	"time"

	"fiatjaf.com/nostr"
)

// publishes the wraps n at a time, the way media_send.dart does, and fails
// on any that no relay took
func publishAll(t *testing.T, lane string, evs []nostr.Event, n int) {
	t.Helper()
	var wg sync.WaitGroup
	ch := make(chan nostr.Event)
	fails := make(chan string, len(evs))
	for w := 0; w < n; w++ {
		wg.Add(1)
		go func() {
			defer wg.Done()
			for ev := range ch {
				ctx, cancel := context.WithTimeout(context.Background(), 20*time.Second)
				if nostrPublishMulti(ctx, lane, ev) == 0 {
					fails <- ev.ID.Hex()
				}
				cancel()
			}
		}()
	}
	for _, ev := range evs {
		ch <- ev
	}
	close(ch)
	wg.Wait()
	close(fails)
	for id := range fails {
		t.Errorf("%s: no relay took it", id[:12])
	}
}

func wrapsTo(t *testing.T, from xid, to [32]byte, n int) ([]nostr.Event, string) {
	t.Helper()
	var evs []nostr.Event
	for i := 0; i < n; i++ {
		evs = append(evs, wrapTo(t, from, to, "slice"))
	}
	return evs, wrapAddr(evs[0])
}

// waits until every relay holds n events
func waitAccepted(t *testing.T, n int, relays ...*relayStandIn) {
	t.Helper()
	waitFor(t, "every relay has every wrap", 20*time.Second, func() bool {
		for _, r := range relays {
			r.mu.Lock()
			got := r.accepted
			r.mu.Unlock()
			if got < n {
				return false
			}
		}
		return true
	})
}

// a burst to one address goes out on one socket per relay. a burst to
// another address, or on another lane, never shares it, and no publish
// socket is a subscription socket.
func TestPublishSocketPerRecipientAndLane(t *testing.T) {
	socks := newSocksStandIn(t)
	a := newRelayStandIn(t, 0)
	b := newRelayStandIn(t, 0)
	useStandIns(t, modePrivate, socks, a, b)
	me, err := identityOf(mainIdent)
	if err != nil {
		t.Fatal(err)
	}
	ctx, cancel := context.WithCancel(context.Background())
	defer cancel()
	l := startLanes(t, ctx, 1, 1)

	toA, addrA := wrapsTo(t, me, newXid(t).pub, 12)
	toB, addrB := wrapsTo(t, me, newXid(t).pub, 12)
	rk := l.roomKeys[0]
	room := roomLane(hex.EncodeToString(rk.pub[:]))
	toC, addrC := wrapsTo(t, rk, newXid(t).pub, 6)
	// the same address from another lane: never the everyday socket
	toA2, _ := wrapsTo(t, me, newXid(t).pub, 1)
	toA2[0] = toA[0]

	var wg sync.WaitGroup
	for _, job := range []struct {
		lane string
		evs  []nostr.Event
	}{{laneEveryday, toA}, {laneEveryday, toB}, {room, toC}} {
		wg.Add(1)
		go func(lane string, evs []nostr.Event) {
			defer wg.Done()
			publishAll(t, lane, evs, 5)
		}(job.lane, job.evs)
	}
	wg.Wait()
	waitAccepted(t, 30, a, b)
	publishAll(t, "room:other", toA2, 1)
	waitAccepted(t, 31, a, b)

	for name, r := range map[string]*relayStandIn{"a": a, "b": b} {
		per := map[string]int{}
		laneOf := map[string]string{}
		for _, c := range r.snapshot() {
			if len(c.published) == 0 {
				continue
			}
			if len(c.subIDs) > 0 {
				t.Errorf("relay %s: a subscription socket published", name)
			}
			if len(c.published) != 1 {
				t.Fatalf("relay %s: one socket published to %d addresses", name, len(c.published))
			}
			n, ok := socks.nameOf(c.remote)
			if !ok || n == "" {
				t.Fatalf("relay %s: a publish went out without a socks name", name)
			}
			for addr := range c.published {
				per[addr]++
				laneOf[addr+" "+n] = addr
			}
		}
		if per[addrA] != 2 || per[addrB] != 1 || per[addrC] != 1 {
			t.Errorf("relay %s: sockets per address a=%d (want 2: everyday and the other lane) b=%d c=%d, want one each",
				name, per[addrA], per[addrB], per[addrC])
		}
		everyday, roomName := laneName(laneEveryday), laneName(room)
		if laneOf[addrA+" "+everyday] == "" || laneOf[addrB+" "+everyday] == "" {
			t.Errorf("relay %s: an everyday burst did not go under the everyday name", name)
		}
		if laneOf[addrC+" "+roomName] == "" {
			t.Errorf("relay %s: the room's burst did not go under the room's name", name)
		}
		if laneOf[addrA+" "+laneName("room:other")] == "" {
			t.Errorf("relay %s: the other lane's wrap did not go under its own name", name)
		}
	}
}

// the socket goes once the burst has been quiet for pubIdle, and the next
// wrap to the same address dials a new one
func TestPublishSocketClosesWhenIdle(t *testing.T) {
	old := pubIdle
	pubIdle = 300 * time.Millisecond
	defer func() { pubIdle = old }()
	socks := newSocksStandIn(t)
	r := newRelayStandIn(t, 0)
	useStandIns(t, modePrivate, socks, r)
	me, _ := identityOf(mainIdent)
	evs, _ := wrapsTo(t, me, newXid(t).pub, 4)

	publishAll(t, laneEveryday, evs[:3], 3)
	waitAccepted(t, 3, r)
	waitFor(t, "the quiet socket closed", 5*time.Second, func() bool {
		cs := r.snapshot()
		return len(cs) == 1 && !cs[0].closed.IsZero()
	})
	publishAll(t, laneEveryday, evs[3:], 1)
	waitAccepted(t, 4, r)
	if n := len(r.snapshot()); n != 2 {
		t.Fatalf("%d sockets, want the first and one new", n)
	}
}

// a relay that drops the kept socket costs the next wrap nothing: it goes
// out on a new one
func TestPublishSocketRedialsAfterDrop(t *testing.T) {
	socks := newSocksStandIn(t)
	r := newRelayStandIn(t, 0)
	useStandIns(t, modePrivate, socks, r)
	me, _ := identityOf(mainIdent)
	evs, _ := wrapsTo(t, me, newXid(t).pub, 6)

	publishAll(t, laneEveryday, evs[:3], 3)
	waitAccepted(t, 3, r)
	r.dropAll()
	waitFor(t, "the socket noticed", 5*time.Second, func() bool {
		pubMu.Lock()
		defer pubMu.Unlock()
		for _, s := range pubSocks {
			if s.r != nil && s.r.IsConnected() {
				return false
			}
		}
		return true
	})
	publishAll(t, laneEveryday, evs[3:], 3)
	waitAccepted(t, 6, r)
	if n := len(r.snapshot()); n != 2 {
		t.Fatalf("%d sockets, want the dropped one and one new", n)
	}
}

// a kept socket that stops answering, the way a dead circuit does, is let
// go, and the wrap goes out on a new one
func TestPublishSocketThatGoesQuietIsReplaced(t *testing.T) {
	old := pubQuiet.Load()
	pubQuiet.Store(int64(400 * time.Millisecond))
	defer pubQuiet.Store(old)
	socks := newSocksStandIn(t)
	r := newRelayStandIn(t, 0)
	useStandIns(t, modePrivate, socks, r)
	me, _ := identityOf(mainIdent)
	evs, _ := wrapsTo(t, me, newXid(t).pub, 4)

	publishAll(t, laneEveryday, evs[:2], 2)
	waitAccepted(t, 2, r)
	r.muteAll()
	start := time.Now()
	publishAll(t, laneEveryday, evs[2:], 2)
	waitAccepted(t, 4, r)
	if d := time.Since(start); d > 5*time.Second {
		t.Fatalf("the quiet socket held the wraps for %s", d)
	}
	cs := r.snapshot()
	if len(cs) != 2 {
		t.Fatalf("%d sockets, want the quiet one and one new", len(cs))
	}
	waitFor(t, "the quiet socket closed", 5*time.Second, func() bool {
		return !r.snapshot()[0].closed.IsZero()
	})
}

// a socket that sat idle longer than pubQuiet is not taken for a dead one
// when the next burst starts on it
func TestIdleSocketIsNotQuiet(t *testing.T) {
	oldQ, oldI := pubQuiet.Load(), pubIdle
	pubQuiet.Store(int64(200 * time.Millisecond))
	pubIdle = time.Minute
	defer func() { pubQuiet.Store(oldQ); pubIdle = oldI }()
	socks := newSocksStandIn(t)
	socks.lag = 60 * time.Millisecond
	r := newRelayStandIn(t, 0)
	useStandIns(t, modePrivate, socks, r)
	me, _ := identityOf(mainIdent)
	evs, _ := wrapsTo(t, me, newXid(t).pub, 2)
	publishAll(t, laneEveryday, evs[:1], 1)
	time.Sleep(500 * time.Millisecond)
	publishAll(t, laneEveryday, evs[1:], 1)
	waitAccepted(t, 2, r)
	if n := len(r.snapshot()); n != 1 {
		t.Fatalf("%d sockets, want the idle one kept", n)
	}
}

// a mode change or a tor bounce closes every kept socket, and a room that is
// gone closes its own and nobody else's
func TestPublishSocketsGoWithTheirRoute(t *testing.T) {
	socks := newSocksStandIn(t)
	r := newRelayStandIn(t, 0)
	useStandIns(t, modePrivate, socks, r)
	me, _ := identityOf(mainIdent)
	evs, addr := wrapsTo(t, me, newXid(t).pub, 2)
	rk := newXid(t)
	room := roomLane(hex.EncodeToString(rk.pub[:]))
	roomEvs, roomAddr := wrapsTo(t, rk, newXid(t).pub, 2)

	publishAll(t, laneEveryday, evs, 2)
	publishAll(t, room, roomEvs, 2)
	waitAccepted(t, 4, r)
	closedOn := func(a string) bool {
		for _, c := range r.snapshot() {
			if c.published[a] {
				return !c.closed.IsZero()
			}
		}
		return false
	}
	dropLane(room)
	waitFor(t, "the room's socket closed", 5*time.Second, func() bool { return closedOn(roomAddr) })
	if closedOn(addr) {
		t.Fatal("dropping a room closed the everyday socket")
	}
	nostrResetClient()
	waitFor(t, "the everyday socket closed", 5*time.Second, func() bool { return closedOn(addr) })
}

// a wrap that names no single recipient gets a socket of its own
func TestWrapAddr(t *testing.T) {
	one := nostr.Event{Tags: nostr.Tags{{"p", "aa"}, {"expiration", "1"}}}
	two := nostr.Event{Tags: nostr.Tags{{"p", "aa"}, {"p", "bb"}}}
	if wrapAddr(one) != "aa" || wrapAddr(two) != "" || wrapAddr(nostr.Event{}) != "" {
		t.Fatal("wrapAddr")
	}
}

// a wrap whose own time runs out while it waits behind others leaves the
// socket to the rest of the burst
func TestWrapOutOfTimeKeepsTheSocket(t *testing.T) {
	socks := newSocksStandIn(t)
	socks.lag = 300 * time.Millisecond
	r := newRelayStandIn(t, 0)
	useStandIns(t, modePrivate, socks, r)
	me, _ := identityOf(mainIdent)
	evs, _ := wrapsTo(t, me, newXid(t).pub, 2)
	publishAll(t, laneEveryday, evs[:1], 1)
	client, err := torNostrClientFor(laneEveryday)
	if err != nil {
		t.Fatal(err)
	}
	ctx, cancel := context.WithTimeout(context.Background(), 100*time.Millisecond)
	defer cancel()
	if publishTo(ctx, laneEveryday, r.url(), client, evs[1]) == nil {
		t.Fatal("a wrap with 100ms had its ok over a 600ms round trip")
	}
	publishAll(t, laneEveryday, evs[1:], 1)
	if n := len(r.snapshot()); n != 1 {
		t.Fatalf("%d sockets, want the one kept", n)
	}
}

// a group post: a wrap to each of many addresses at once. no more publish
// sockets through tor than pubCap at any moment, every wrap lands, and a
// send from the open chat does not wait behind the post
func TestAGroupPostKeepsToThePublishCap(t *testing.T) {
	socks := newSocksStandIn(t)
	a := newRelayStandIn(t, 0)
	useStandIns(t, modePrivate, socks, a)
	oldCap, oldIdle := pubCap, pubIdle
	pubCap, pubIdle = 4, time.Minute
	// PUB_OFF=1: no cap, as dev-062 is
	if os.Getenv("PUB_OFF") == "1" {
		pubCap = 1 << 20
	}
	t.Cleanup(func() { pubCap, pubIdle = oldCap, oldIdle })
	me, err := identityOf(mainIdent)
	if err != nil {
		t.Fatal(err)
	}
	var evs []nostr.Event
	for i := 0; i < 24; i++ {
		e, _ := wrapsTo(t, me, newXid(t).pub, 1)
		evs = append(evs, e...)
	}
	most := 0
	stop := make(chan struct{})
	watched := make(chan struct{})
	go func() {
		defer close(watched)
		for {
			select {
			case <-stop:
				return
			default:
			}
			pubMu.Lock()
			n := 0
			n = len(pubSocks)
			pubMu.Unlock()
			most = max(most, n)
			time.Sleep(time.Millisecond)
		}
	}()
	var wg sync.WaitGroup
	for _, ev := range evs {
		wg.Add(1)
		go func(ev nostr.Event) {
			defer wg.Done()
			ctx, cancel := context.WithTimeout(context.Background(), 20*time.Second)
			defer cancel()
			if nostrPublishMulti(ctx, laneEveryday, ev) == 0 {
				t.Errorf("%s: no relay took it", ev.ID.Hex()[:12])
			}
		}(ev)
	}
	// the open chat's send while the post goes out
	first, _ := wrapsTo(t, me, newXid(t).pub, 1)
	t0 := time.Now()
	ctx, cancel := context.WithTimeout(asFirstSend(context.Background()), 20*time.Second)
	if nostrPublishMulti(ctx, laneEveryday, first[0]) == 0 {
		t.Error("the open chat's send did not land")
	}
	cancel()
	firstTook := time.Since(t0)
	wg.Wait()
	close(stop)
	<-watched
	waitAccepted(t, 25, a)
	t.Logf("at most %d publish sockets for 24 addresses, the open chat's send in %s", most, firstTook.Round(time.Millisecond))
	if most > 4 {
		t.Fatalf("%d publish sockets through tor at once, the cap is 4", most)
	}
}

// a one-to-one written while a big group post goes out is not served after
// the post: the places go round the bursts. PUBFAIR_OFF=1: one line, first
// come first served, as before
func TestAOneToOneDoesNotWaitBehindAGroupPost(t *testing.T) {
	socks := newSocksStandIn(t)
	// each publish takes a round trip a slow circuit takes
	socks.lag = 40 * time.Millisecond
	a := newRelayStandIn(t, 0)
	useStandIns(t, modePrivate, socks, a)
	oldCap, oldIdle, oldGap := pubCap, pubIdle, pubBurstGap
	pubCap, pubIdle = 4, time.Minute
	if os.Getenv("PUBFAIR_OFF") == "1" {
		pubBurstGap = 0
	}
	t.Cleanup(func() { pubCap, pubIdle, pubBurstGap = oldCap, oldIdle, oldGap })
	me, err := identityOf(mainIdent)
	if err != nil {
		t.Fatal(err)
	}
	var post []nostr.Event
	for i := 0; i < 120; i++ {
		e, _ := wrapsTo(t, me, newXid(t).pub, 1)
		post = append(post, e...)
	}
	one, _ := wrapsTo(t, me, newXid(t).pub, 1)
	var mu sync.Mutex
	var order []string
	land := func(ev nostr.Event, name string, wg *sync.WaitGroup) {
		defer wg.Done()
		ctx, cancel := context.WithTimeout(context.Background(), 30*time.Second)
		defer cancel()
		if nostrPublishMulti(ctx, laneEveryday, ev) == 0 {
			t.Errorf("%s: no relay took it", name)
		}
		mu.Lock()
		order = append(order, name)
		mu.Unlock()
	}
	var wg sync.WaitGroup
	for _, ev := range post {
		wg.Add(1)
		go land(ev, "post", &wg)
	}
	time.Sleep(150 * time.Millisecond)
	wg.Add(1)
	go land(one[0], "one", &wg)
	wg.Wait()
	at := slices.Index(order, "one")
	t.Logf("the one-to-one landed %d of %d", at+1, len(order))
	if at < 0 || at > 40 {
		t.Fatalf("the one-to-one landed %d of %d: it waited behind the post", at+1, len(order))
	}
}

// a place given in line to a key whose socket came meanwhile is not used:
// it goes to the next in line, not lost until another socket closes
func TestAPlaceGrantedToAKeyThatGotItsSocketGoesOn(t *testing.T) {
	oldCap := pubCap
	pubCap = 2
	t.Cleanup(func() { pubCap = oldCap })
	client := &http.Client{}
	busy := &pubSock{key: pubKey{"t", "ws://127.0.0.1:1", "busy"}, client: client, ready: make(chan struct{}), busy: 1}
	busy2 := &pubSock{key: pubKey{"t", "ws://127.0.0.1:1", "busy2"}, client: client, ready: make(chan struct{}), busy: 1}
	pubMu.Lock()
	pubSocks[busy.key], pubSocks[busy2.key] = busy, busy2
	pubMu.Unlock()
	k1 := pubKey{"t", "ws://127.0.0.1:1", "one"}
	k2 := pubKey{"t", "ws://127.0.0.1:1", "two"}
	ctx1, cancel1 := context.WithCancel(context.Background())
	ctx2, cancel2 := context.WithCancel(context.Background())
	done := make(chan struct{}, 2)
	go func() { pubGet(ctx1, k1, client); done <- struct{}{} }()
	waitFor(t, "the first in line", 2*time.Second, func() bool {
		pubMu.Lock()
		defer pubMu.Unlock()
		return len(pubWaiters) == 1
	})
	go func() { pubGet(ctx2, k2, client); done <- struct{}{} }()
	waitFor(t, "the second in line", 2*time.Second, func() bool {
		pubMu.Lock()
		defer pubMu.Unlock()
		return len(pubWaiters) == 2
	})
	// both busy sockets go and k1's socket appears, still dialling: room
	// for one more, granted to k1 first
	s1 := &pubSock{key: k1, client: client, ready: make(chan struct{}), busy: 1}
	pubMu.Lock()
	delete(pubSocks, busy.key)
	delete(pubSocks, busy2.key)
	pubSocks[k1] = s1
	pubRoomLocked()
	pubMu.Unlock()
	waitFor(t, "the place k1 did not use goes to k2", 2*time.Second, func() bool {
		pubMu.Lock()
		defer pubMu.Unlock()
		return len(pubWaiters) == 0
	})
	cancel1()
	cancel2()
	<-done
	<-done
	pubMu.Lock()
	for k, s := range pubSocks {
		if k.lane == "t" {
			delete(pubSocks, k)
			if s.idle != nil {
				s.idle.Stop()
			}
		}
	}
	pubReserved = 0
	pubWaiters = nil
	pubMu.Unlock()
}
