//go:build torconf

// SPDX-License-Identifier: GPL-3.0-or-later
package main

// a hello to an invite's first-contact address over the real tor and our
// real relays, on fast and on private: what an add by qr or by handle
// sends, and what the other phone listens with

import (
	"context"
	"crypto/rand"
	"encoding/hex"
	"os"
	"strings"
	"testing"
	"time"

	nostr2 "github.com/nbd-wtf/go-nostr"
)

func TestHelloOverTorLive(t *testing.T) {
	dir, err := os.MkdirTemp("", "halo-hello")
	if err != nil {
		t.Fatal(err)
	}
	defer os.RemoveAll(dir)
	me := newXid(t)
	mu.Lock()
	setMainForTest(me.priv, me.pub)
	mu.Unlock()

	started := time.Now()
	if out := startListener(dir); out == "" || out[:5] == "error" {
		t.Fatalf("tor would not start: %s", out)
	}
	setTransportMode(modePrivate)
	for i := 0; i < 240 && !torReadyNow(); i++ {
		time.Sleep(time.Second)
	}
	t.Logf("tor ready = %v after %s", torReadyNow(), time.Since(started).Round(time.Second))

	lists := map[string]string{
		modeBalanced: "wss://relay.kryfo.app,wss://relay2.kryfo.app|wss://nos.lol,wss://relay.primal.net,wss://nostr.mom,wss://nostr.oxtr.dev",
		modePrivate: "ws://z4waup3c6j6gknkjba72cqjjuffhgg6gtgqfu3vetzcvgoluvr42srid.onion," +
			"ws://cvwpee5zgbargtxd5wtbtnc6lkbgzxj5byfig3e53ic4t7su7r45n4yd.onion,wss://relay.kryfo.app," +
			"wss://nos.lol,wss://relay.primal.net,wss://nostr.mom,wss://nostr.oxtr.dev",
	}
	// sender mode -> listener mode
	for _, c := range [][2]string{
		{modeBalanced, modeBalanced},
		{modePrivate, modePrivate},
		{modeBalanced, modePrivate},
		{modePrivate, modeBalanced},
	} {
		send, listen := c[0], c[1]
		t.Run(send+"_to_"+listen, func(t *testing.T) {
			freshInbox(t)
			setTransportMode(listen)
			if r := nostrInit(lists[listen]); r != "ok" {
				t.Fatal(r)
			}
			sk := nostr2.GeneratePrivateKey()
			pk, err := fcKeyPk(sk)
			if err != nil {
				t.Fatal(err)
			}
			b := make([]byte, 16)
			rand.Read(b)
			invite := hex.EncodeToString(b)
			defer unsubscribeFcKey(mainIdent, invite)
			l0 := time.Now()
			if err := subscribeFcKey(mainIdent, invite, sk); err != nil {
				t.Fatal(err)
			}
			tag := fcSubKey(mainIdent, invite)
			time.Sleep(20 * time.Second)
			// the sender's route: its list, its mode
			setTransportMode(send)
			if r := nostrInit(lists[send]); r != "ok" {
				t.Fatal(r)
			}
			// a phone is on its route already: the switch settles first
			if send != listen {
				time.Sleep(15 * time.Second)
			}
			body := "KHL1 live " + send + " to " + listen + " " + invite[:6]
			ev := helloStored(t, newXid(t), me.pub, pk, body)
			ctx, cancel := context.WithTimeout(context.Background(), 60*time.Second)
			p0 := time.Now()
			n := nostrPublishMulti(ctx, laneHello, ev)
			cancel()
			t.Logf("published to %d relays in %s", n, time.Since(p0).Round(time.Millisecond))
			// back to the listener's route, as its phone would be
			setTransportMode(listen)
			nostrInit(lists[listen])
			got := false
			for i := 0; i < 120 && !got; i++ {
				got = inboxHasAt(tag, body)
				if !got {
					time.Sleep(time.Second)
				}
			}
			t.Logf("listener %s: arrived=%v %s after listen start", listen, got, time.Since(l0).Round(time.Second))
			if !got {
				t.Errorf("hello %s -> %s never arrived", send, listen)
			}
		})
	}
}

// a phone that starts on fast with bridges on automatic, as most do: tor
// has to reach the network by itself, or no first contact ever goes or
// comes. run alone (torconf-tests.sh TestFastStartReachesTor)
func TestFastStartReachesTor(t *testing.T) {
	dir, err := os.MkdirTemp("", "halo-faststart")
	if err != nil {
		t.Fatal(err)
	}
	defer os.RemoveAll(dir)
	me := newXid(t)
	mu.Lock()
	setMainForTest(me.priv, me.pub)
	mu.Unlock()
	setTransportMode(modeBalanced)
	if r := nostrInit("wss://relay.kryfo.app,wss://relay2.kryfo.app|wss://nos.lol"); r != "ok" {
		t.Fatal(r)
	}
	// automatic, as a phone keeps it and the start hands it over
	modeMu.Lock()
	r := applyBridgeMode(bmAuto, `{"consent":"no"}`)
	modeMu.Unlock()
	if r != "ok" {
		t.Fatalf("bridge mode: %s", r)
	}
	started := time.Now()
	if out := startListener(dir); out == "" || out[:5] == "error" {
		t.Fatalf("tor would not start: %s", out)
	}
	pct := func() string { return strings.Split(statusLine(), "|")[1] }
	for i := 0; i < 240 && pct() != "100"; i++ {
		time.Sleep(time.Second)
	}
	t.Logf("fast start: %s after %s, hold %q", statusLine(), time.Since(started).Round(time.Second), networkHold())
	if pct() != "100" {
		t.Fatalf("tor never bootstrapped on fast: %s, hold %q", statusLine(), networkHold())
	}
	// and a first contact comes in on fast
	freshInbox(t)
	sk := nostr2.GeneratePrivateKey()
	pk, err := fcKeyPk(sk)
	if err != nil {
		t.Fatal(err)
	}
	invite := strings.Repeat("ab", 16)
	defer unsubscribeFcKey(mainIdent, invite)
	if err := subscribeFcKey(mainIdent, invite, sk); err != nil {
		t.Fatal(err)
	}
	time.Sleep(20 * time.Second)
	body := "KHL1 fast start"
	ev := helloStored(t, newXid(t), me.pub, pk, body)
	ctx, cancel := context.WithTimeout(context.Background(), 60*time.Second)
	n := nostrPublishMulti(ctx, laneHello, ev)
	cancel()
	tag := fcSubKey(mainIdent, invite)
	got := false
	for i := 0; i < 90 && !got; i++ {
		if got = inboxHasAt(tag, body); !got {
			time.Sleep(time.Second)
		}
	}
	t.Logf("published to %d, arrived %v", n, got)
	if n == 0 || !got {
		t.Fatalf("a hello on fast: published to %d, arrived %v", n, got)
	}
}
