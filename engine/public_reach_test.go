// SPDX-License-Identifier: GPL-3.0-or-later
package main

import (
	"context"
	"encoding/hex"
	"slices"
	"strings"
	"testing"
	"time"
)

// a wrap that reached only a public relay comes in the foreground: relays
// not ours keep the sockets the public live set needs (the stand-ins sit
// behind onion names, or they would count as ours)
func TestPublicRelaysGetTheirSockets(t *testing.T) { publicReach(t) }

// the same with the stream cap out of the way
func TestPublicRelaysGetTheirSocketsUncapped(t *testing.T) {
	old := torStreamCap
	torStreamCap = 100000
	t.Cleanup(func() { torStreamCap = old })
	publicReach(t)
}

func publicReach(t *testing.T) {
	socks := newSocksStandIn(t)
	own := newRelayStandIn(t, 0)
	p1 := newRelayStandIn(t, 0)
	p2 := newRelayStandIn(t, 0)
	useStandIns(t, modePrivate, socks, own)
	shortTurns(t)
	freshInbox(t)
	o1, o2 := "publicaaaa.onion", "publicbbbb.onion"
	socks.mu.Lock()
	socks.route[o1] = strings.TrimPrefix(p1.url(), "ws://")
	socks.route[o2] = strings.TrimPrefix(p2.url(), "ws://")
	socks.mu.Unlock()
	setRelays([]string{own.url(), "ws://" + o1, "ws://" + o2})
	const n = 3
	var peers []xid
	var rcvs []string
	for i := 0; i < n; i++ {
		p := newXid(t)
		peers = append(peers, p)
		rcvs = append(rcvs, mustRcv(t, p))
		p2.store(wrapTo(t, p, myXPub, "only on p2"))
	}
	ctx, cancel := context.WithCancel(context.Background())
	defer cancel()
	for i, p := range peers {
		go nostrSubscribeRunner(alone(ctx), hex.EncodeToString(p.pub[:]), mainPair(p.pub), rcvs[i])
	}
	deadline := time.Now().Add(30 * time.Second)
	got := 0
	for time.Now().Before(deadline) {
		got = 0
		nostrMu.Lock()
		for _, p := range peers {
			if slices.Contains(nostrInbox, hex.EncodeToString(p.pub[:])+"|only on p2") {
				got++
			}
		}
		nostrMu.Unlock()
		if got == n {
			break
		}
		time.Sleep(200 * time.Millisecond)
	}
	open1, open2 := 0, 0
	for _, a := range rcvs {
		open1 += openOn(p1, a)
		open2 += openOn(p2, a)
	}
	t.Logf("others %d; sockets p1 %d, p2 %d; wraps from p2 %d of %d", torStreamsOthers.Load(), open1, open2, got, n)
	if got != n {
		t.Fatalf("%d of %d wraps that reached only a public relay came in", got, n)
	}
}

// a publish socket to a public relay is the publish cap's, not one of the
// others' places
func TestAPublishSocketIsNotAnOthersStream(t *testing.T) {
	before := torStreamsOthers.Load()
	c := countStream(nopConn{}, "public.example:443", true)
	if torStreamsOthers.Load() != before {
		t.Fatal("a publish socket took an others' place")
	}
	c.Close()
	if torStreamsOthers.Load() != before {
		t.Fatal("its close moved the others' count")
	}
	if !pubStreamOf(asPubStream(context.Background())) || pubStreamOf(context.Background()) {
		t.Fatal("a publish dial is not told from another")
	}
}
