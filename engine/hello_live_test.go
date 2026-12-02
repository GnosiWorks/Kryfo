//go:build torconf

// SPDX-License-Identifier: GPL-3.0-or-later
package main

// a hello to an invite's first-contact address over the real tor and our
// real relays on private: what an add by qr or by handle sends, and what
// the other phone listens with. fast goes straight and is not tried here

import (
	"context"
	"crypto/rand"
	"encoding/hex"
	"os"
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

	list := "ws://z4waup3c6j6gknkjba72cqjjuffhgg6gtgqfu3vetzcvgoluvr42srid.onion," +
		"ws://cvwpee5zgbargtxd5wtbtnc6lkbgzxj5byfig3e53ic4t7su7r45n4yd.onion,wss://relay.kryfo.app," +
		"wss://nos.lol,wss://relay.primal.net,wss://nostr.mom,wss://nostr.oxtr.dev"
	freshInbox(t)
	if r := nostrInit(list); r != "ok" {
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
	body := "KHL1 live private to private " + invite[:6]
	ev := helloStored(t, newXid(t), me.pub, pk, body)
	ctx, cancel := context.WithTimeout(context.Background(), 60*time.Second)
	p0 := time.Now()
	n := nostrPublishMulti(ctx, laneHello, ev)
	cancel()
	t.Logf("published to %d relays in %s", n, time.Since(p0).Round(time.Millisecond))
	got := false
	for i := 0; i < 120 && !got; i++ {
		if got = inboxHasAt(tag, body); !got {
			time.Sleep(time.Second)
		}
	}
	t.Logf("arrived=%v %s after listen start", got, time.Since(l0).Round(time.Second))
	if n == 0 || !got {
		t.Fatalf("a hello on private: published to %d, arrived %v", n, got)
	}
}
