// SPDX-License-Identifier: GPL-3.0-or-later
package main

// a request reaches the person it is for: a hello (a qr add) and an opener
// (a link or @name add, once something is written) to their first-contact
// address, from fast with tor down or from private, heard on fast with tor
// down or on private, sent before they listen, while they listen, and while
// their app is gone between two starts

import (
	"encoding/hex"
	"testing"
	"time"
)

func TestARequestReachesTheOtherSideOnEveryRoute(t *testing.T) {
	routes := []string{modeBalanced, modePrivate}
	for _, from := range routes {
		for _, to := range routes {
			for _, when := range []string{"stored", "live", "restart"} {
				for _, kind := range []string{"hello", "opener"} {
					t.Run(from+" to "+to+" "+when+" "+kind, func(t *testing.T) {
						requestReaches(t, from, to, when, kind)
					})
				}
			}
		}
	}
}

func requestReaches(t *testing.T, from, to, when, kind string) {
	socks := newSocksStandIn(t)
	a := newRelayStandIn(t, 0)
	b := newRelayStandIn(t, 0)
	for _, r := range []*relayStandIn{a, b} {
		r.keep, r.relayOut = true, true
	}
	useStandIns(t, from, socks, a, b)
	freshInbox(t)
	mu.Lock()
	node := torNode
	mu.Unlock()
	t.Cleanup(func() {
		mu.Lock()
		torNode = node
		mu.Unlock()
	})
	// fast with tor held off the network, as a cold start on fast is;
	// private with tor up
	be := func(mode string) {
		transportMode.Store(mode)
		mu.Lock()
		if mode == modePrivate {
			torNode = node
		} else {
			torNode = nil
		}
		mu.Unlock()
		nostrResetClient()
	}
	me, err := identityOf(mainIdent)
	if err != nil {
		t.Fatal(err)
	}
	sk, pk, err := nip17FirstContactKeysAs(newXid(t), 0)
	if err != nil {
		t.Fatal(err)
	}
	invite := hex.EncodeToString(make([]byte, 16))
	tag := fcSubKey(mainIdent, invite)
	t.Cleanup(func() { unsubscribeFcKey(mainIdent, invite) })
	listen := func() {
		be(to)
		if err := subscribeFcKey(mainIdent, invite, sk); err != nil {
			t.Fatal(err)
		}
		waitFor(t, "the address listened on", 15*time.Second, func() bool {
			return len(connsOn(a.snapshot(), []string{pk})) > 0
		})
	}
	// it comes from another phone: nothing here knows it as sent, not even
	// while the stand-in fans it out before its ok
	hearOwnRequests.Store(true)
	t.Cleanup(func() { hearOwnRequests.Store(false) })
	body := kind + " " + from + " " + to + " " + when
	send := func() {
		be(from)
		var res string
		if kind == "hello" {
			res = nostrSendHello(mainIdent, hex.EncodeToString(me.pub[:]), pk, body)
		} else {
			res = nostrSendFirstContact(mainIdent, hex.EncodeToString(me.pub[:]), pk, body)
		}
		if res != "ok" {
			t.Fatalf("the %s did not go: %s", kind, res)
		}
	}
	switch when {
	case "stored":
		send()
		listen()
	case "live":
		listen()
		send()
	case "restart":
		listen()
		coldStop(t, tag, pk, a, b)
		send()
		listen()
	}
	waitFor(t, "the "+kind+" in the inbox", 20*time.Second, func() bool {
		return inboxHasAt(tag, body)
	})
}
