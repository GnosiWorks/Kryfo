// SPDX-License-Identifier: GPL-3.0-or-later
package main

import (
	"context"
	"encoding/hex"
	"io"
	"net"
	"sort"
	"strings"
	"sync/atomic"
	"testing"
	"time"

	"github.com/cretz/bine/control"
	"github.com/cretz/bine/tor"
	"golang.org/x/net/proxy"
)

// private: our store reached by its onion and by its clearnet name over
// tor. the clearnet name stands by while the onion carries, comes in when
// the onion fails, carries what reaches it, and stands by again once the
// onion is back
func TestClearnetStandsByWhileTheOnionCarries(t *testing.T) {
	socks := newSocksStandIn(t)
	onionRelay := newRelayStandIn(t, 0)
	clearRelay := newRelayStandIn(t, 0)
	useStandIns(t, modePrivate, socks)
	onion := "ownstore.onion"
	socks.mu.Lock()
	socks.route[onion] = strings.TrimPrefix(onionRelay.url(), "ws://")
	socks.mu.Unlock()
	otherFirstHosts.Store(strings.ToLower(strings.TrimPrefix(clearRelay.url(), "ws://")), true)
	setRelays([]string{"ws://" + onion, clearRelay.url()})
	old := clearnetGrace
	clearnetGrace = 2 * time.Second
	t.Cleanup(func() { clearnetGrace = old })
	ctx, cancel := context.WithCancel(context.Background())
	defer cancel()
	me := testMain()
	const n = 3
	var peers []xid
	var rcvs []string
	for i := 0; i < n; i++ {
		peer := newXid(t)
		rcv := mustRcv(t, peer)
		peers = append(peers, peer)
		rcvs = append(rcvs, rcv)
		go nostrSubscribeRunner(alone(ctx), hex.EncodeToString(peer.pub[:]), mainPair(peer.pub), rcv)
	}
	waitFor(t, "every address caught up on the onion", 30*time.Second, func() bool {
		catchupMu.Lock()
		defer catchupMu.Unlock()
		for _, r := range rcvs {
			if _, done := catchupLast[catchupKey("ws://"+onion, r)]; !done {
				return false
			}
		}
		return true
	})
	time.Sleep(clearnetGrace + time.Second)
	if c := clearRelay.snapshot(); len(c) != 0 {
		t.Fatalf("the clearnet name was dialled %d times while the onion carried", len(c))
	}
	// the onion's pass let the store's clearnet key go: the anchor file is
	// not held for an entry that stands by
	urls := []string{"ws://" + onion, clearRelay.url()}
	for _, r := range rcvs {
		if f, held := catchupFloor(storeCatchupKeys(urls, storeFirst, r)); held {
			t.Fatalf("the first store still owes from %d for %s with its clearnet name standing by", f, r[:8])
		}
	}

	// the onion goes: its sockets drop and every dial is turned away
	onionRelay.mu.Lock()
	onionRelay.down = true
	onionRelay.mu.Unlock()
	onionRelay.dropAll()
	waitFor(t, "the clearnet name listening for everyone", 30*time.Second, func() bool {
		on := clearRelay.listening()
		for _, r := range rcvs {
			if on[r] == 0 {
				return false
			}
		}
		return true
	})
	clearRelay.pushLive(wrapTo(t, peers[0], me.pub, "came by the clearnet name"))
	waitFor(t, "the wrap on the clearnet name in", 10*time.Second, func() bool {
		return inboxHas(hex.EncodeToString(peers[0].pub[:]) + "|came by the clearnet name")
	})

	// the onion back: the clearnet sockets close again
	onionRelay.mu.Lock()
	onionRelay.down = false
	onionRelay.mu.Unlock()
	kickRelays()
	waitFor(t, "the clearnet name standing by again", 60*time.Second, func() bool {
		return len(clearRelay.listening()) == 0
	})
}

// fast reads our names in the clear only: no onion, nothing stands by
func TestOnionWaysOnlyWhereAStoreHasBoth(t *testing.T) {
	useStandIns(t, modeBalanced, nil)
	if w := onionWays([]string{"wss://relay.kryfo.app", "wss://relay2.kryfo.app", "wss://nos.lol"}); len(w) != 0 {
		t.Fatalf("fast's list has %d ways", len(w))
	}
	w := onionWays([]string{"ws://" + ownOnionHost, "ws://" + secondOnionHost, "wss://relay.kryfo.app", "wss://nos.lol"})
	if len(w) != 1 || w[storeFirst] == nil {
		t.Fatalf("private's list: %v", w)
	}
}

// private, the route in doubt: every live socket probes, each at its own
// moment within the spread, not in one instant
func TestRouteAskSpreadsTheProbes(t *testing.T) {
	socks := newSocksStandIn(t)
	relay := newRelayStandIn(t, 0)
	useStandIns(t, modePrivate, socks, relay)
	old := routeAskSpread.Load()
	routeAskSpread.Store(int64(2 * time.Second))
	t.Cleanup(func() { routeAskSpread.Store(old) })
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
	time.Sleep(300 * time.Millisecond)
	asked := time.Now()
	routeAskLive()
	var at []time.Time
	waitFor(t, "every socket probed", 10*time.Second, func() bool {
		at = at[:0]
		for _, c := range relay.snapshot() {
			for _, q := range c.reqs {
				if q.at.After(asked) && q.filter.LimitZero {
					at = append(at, q.at)
				}
			}
		}
		return len(at) >= n
	})
	sort.Slice(at, func(i, j int) bool { return at[i].Before(at[j]) })
	if span := at[len(at)-1].Sub(at[0]); span < 500*time.Millisecond {
		t.Fatalf("%d probes within %s", len(at), span)
	}
	if last := at[len(at)-1].Sub(asked); last > 2500*time.Millisecond {
		t.Fatalf("the last probe %s after the ask", last)
	}
}

// tor takes the connection and never answers the socks request: a dial
// whose ctx ended lets its connection go, it is not parked on the reply
func TestTorDialLetsGoWhenTorNeverAnswers(t *testing.T) {
	ln, err := net.Listen("tcp", "127.0.0.1:0")
	if err != nil {
		t.Fatal(err)
	}
	defer ln.Close()
	closed := make(chan struct{}, 8)
	go func() {
		for {
			c, err := ln.Accept()
			if err != nil {
				return
			}
			go func() {
				defer c.Close()
				// the greeting is answered, the connect never is
				b := make([]byte, 3)
				if _, err := io.ReadFull(c, b); err != nil {
					return
				}
				c.Write([]byte{5, 0})
				io.Copy(io.Discard, c)
				closed <- struct{}{}
			}()
		}
	}()
	pd, err := proxy.SOCKS5("tcp", ln.Addr().String(), nil, nil)
	if err != nil {
		t.Fatal(err)
	}
	d := &tor.Dialer{Dialer: pd}
	ctx, cancel := context.WithTimeout(context.Background(), 300*time.Millisecond)
	defer cancel()
	start := time.Now()
	if _, err := torDialCtx(d)(ctx, "tcp", "relay.example:443"); err == nil {
		t.Fatal("a dial tor never answered went through")
	}
	if d := time.Since(start); d > 2*time.Second {
		t.Fatalf("the dial took %s", d)
	}
	select {
	case <-closed:
	case <-time.After(3 * time.Second):
		t.Fatal("the connection to tor stayed open after the dial gave up")
	}
}

// the debug counts: circuits, streams and guard conns by their events,
// nothing kept of a path or a target, and nothing at all with the debug
// switch off
func TestTorCountsDebugOnly(t *testing.T) {
	old := atomic.LoadInt32(&debugOn)
	t.Cleanup(func() {
		atomic.StoreInt32(&debugOn, old)
		torCounts.Lock()
		torCounts.on, torCounts.circ, torCounts.stream = false, nil, nil
		torCounts.Unlock()
	})
	atomic.StoreInt32(&debugOn, 0)
	if torCountsNow() != nil {
		t.Fatal("counts with the debug switch off")
	}
	torCounts.Lock()
	torCounts.circ, torCounts.stream, torCounts.on = map[string]string{}, map[string]bool{}, true
	torCounts.Unlock()
	for _, raw := range []string{"1 LAUNCHED", "2 LAUNCHED", "3 LAUNCHED", "1 BUILT $AAAA~guard,$BBBB~mid", "2 FAILED", "3 EXTENDED $AAAA~guard"} {
		torCountsTake(control.ParseCircuitEvent(raw))
	}
	for _, raw := range []string{"10 NEW 0 relay.example:443", "11 NEW 0 other.example:443", "10 SUCCEEDED 1 relay.example:443", "11 FAILED 0 other.example:443"} {
		torCountsTake(control.ParseStreamEvent(raw))
	}
	torCountsTake(control.ParseORConnEvent("$AAAA~guard CONNECTED"))
	torCountsTake(control.ParseORConnEvent("$CCCC~other FAILED"))
	v := torCountsRoll()
	v.LineOut, v.LineWaiting = 0, 0
	want := torCountsView{CircOpen: 1, CircPending: 1, CircBuilt: 1, CircFailed: 1, StreamOpen: 1, StreamNew: 2, StreamFail: 1, ORConnOpen: 1, ORConnFail: 1}
	if v != want {
		t.Fatalf("counts %+v, want %+v", v, want)
	}
	if again := torCountsRoll(); again.CircBuilt != 0 || again.StreamNew != 0 || again.CircOpen != 1 {
		t.Fatalf("the minute's counts did not start again: %+v", again)
	}
	torCounts.Lock()
	for id := range torCounts.circ {
		if strings.ContainsAny(id, "$~:.") {
			t.Fatalf("a path kept: %q", id)
		}
	}
	torCounts.Unlock()
	if torCountsNow() != nil {
		t.Fatal("counts in the transport state with the debug switch off")
	}
	atomic.StoreInt32(&debugOn, 1)
	if c := torCountsNow(); c == nil || c.CircOpen != 1 {
		t.Fatalf("debug state %+v", c)
	}
}

// two live sockets: they probe at once, the verdict's whole wait is left
// for their answers
func TestRouteAskFewSocketsProbeAtOnce(t *testing.T) {
	socks := newSocksStandIn(t)
	relay := newRelayStandIn(t, 0)
	useStandIns(t, modePrivate, socks, relay)
	old := routeAskSpread.Load()
	routeAskSpread.Store(int64(5 * time.Second))
	t.Cleanup(func() { routeAskSpread.Store(old) })
	ctx, cancel := context.WithCancel(context.Background())
	defer cancel()
	var rcvs []string
	for i := 0; i < 2; i++ {
		peer := newXid(t)
		rcv := mustRcv(t, peer)
		rcvs = append(rcvs, rcv)
		go nostrSubscribeRunner(alone(ctx), hex.EncodeToString(peer.pub[:]), mainPair(peer.pub), rcv)
	}
	waitFor(t, "both sockets up", 30*time.Second, func() bool {
		catchupMu.Lock()
		defer catchupMu.Unlock()
		for _, r := range rcvs {
			if _, done := catchupLast[catchupKey(relay.url(), r)]; !done {
				return false
			}
		}
		return true
	})
	if n := liveSockets(); n < 2 || n >= routeAskSpreadFrom {
		t.Fatalf("%d live sockets", n)
	}
	time.Sleep(300 * time.Millisecond)
	asked := time.Now()
	routeAskLive()
	waitFor(t, "both probed at once", time.Second, func() bool {
		n := 0
		for _, c := range relay.snapshot() {
			for _, q := range c.reqs {
				if q.at.After(asked) && q.filter.LimitZero {
					n++
				}
			}
		}
		return n >= 2
	})
}

// private: the onion socket stays open but stops answering (a dead
// rendezvous circuit). the first failed probe brings the clearnet name in,
// not three late pings minutes later; an answering onion sends it back
func TestAStalledOnionGetsItsClearnetAtTheFirstProbe(t *testing.T) {
	socks := newSocksStandIn(t)
	onionRelay := newRelayStandIn(t, 0)
	clearRelay := newRelayStandIn(t, 0)
	useStandIns(t, modePrivate, socks)
	onion := "ownstall.onion"
	socks.mu.Lock()
	socks.route[onion] = strings.TrimPrefix(onionRelay.url(), "ws://")
	socks.mu.Unlock()
	otherFirstHosts.Store(strings.ToLower(strings.TrimPrefix(clearRelay.url(), "ws://")), true)
	setRelays([]string{"ws://" + onion, clearRelay.url()})
	oldGrace, oldWait := clearnetGrace, probeWait
	clearnetGrace, probeWait = time.Hour, 2*time.Second
	t.Cleanup(func() { clearnetGrace, probeWait = oldGrace, oldWait })
	ctx, cancel := context.WithCancel(context.Background())
	defer cancel()
	peer := newXid(t)
	rcv := mustRcv(t, peer)
	go nostrSubscribeRunner(alone(ctx), hex.EncodeToString(peer.pub[:]), mainPair(peer.pub), rcv)
	waitFor(t, "caught up on the onion", 30*time.Second, func() bool {
		catchupMu.Lock()
		defer catchupMu.Unlock()
		_, done := catchupLast[catchupKey("ws://"+onion, rcv)]
		return done
	})
	time.Sleep(500 * time.Millisecond)
	if len(clearRelay.snapshot()) != 0 {
		t.Fatal("the clearnet name dialled while the onion carried")
	}
	// the onion stops answering on its open socket; the route is asked
	onionRelay.mu.Lock()
	onionRelay.probesQuiet = true
	onionRelay.mu.Unlock()
	asked := time.Now()
	routeAskLive()
	waitFor(t, "the clearnet name listening", probeWait+10*time.Second, func() bool {
		return clearRelay.listening()[rcv] > 0
	})
	if d := time.Since(asked); d > probeWait+8*time.Second {
		t.Fatalf("the clearnet name came %s after the ask", d)
	}
	if len(onionRelay.snapshot()) != 1 {
		t.Fatalf("the onion's socket was cycled %d times before its clearnet came", len(onionRelay.snapshot())-1)
	}
	// the onion answers again: the next answered probe sends the clearnet
	// name back to stand by
	onionRelay.mu.Lock()
	onionRelay.probesQuiet = false
	onionRelay.mu.Unlock()
	routeAskLive()
	waitFor(t, "the clearnet name standing by again", probeWait+10*time.Second, func() bool {
		return clearRelay.listening()[rcv] == 0
	})
	if len(onionRelay.snapshot()) != 1 {
		t.Fatalf("the onion's socket was cycled %d times on the way back", len(onionRelay.snapshot())-1)
	}
}
