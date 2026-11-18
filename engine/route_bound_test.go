// SPDX-License-Identifier: GPL-3.0-or-later
package main

// what fast sends straight ends with the route: a registry call or a warm
// still on its way when the person switches to private never goes on in
// the clear. and what stays on tor on fast: the decoy's pair look, a hidden
// chat's hellos and openers.

import (
	"context"
	"encoding/hex"
	"io"
	"net"
	"net/http"
	"net/http/httptest"
	"strings"
	"sync"
	"testing"
	"time"
)

// a door that takes the connection and never answers, as a tls handshake
// that hangs: counts the sockets that came and the ones still open
type heldDoor struct {
	ln    net.Listener
	mu    sync.Mutex
	came  int
	open  int
	conns []net.Conn
}

func newHeldDoor(t *testing.T) *heldDoor {
	ln, err := net.Listen("tcp", "127.0.0.1:0")
	if err != nil {
		t.Fatal(err)
	}
	d := &heldDoor{ln: ln}
	go func() {
		for {
			c, err := ln.Accept()
			if err != nil {
				return
			}
			d.mu.Lock()
			d.came++
			d.open++
			d.conns = append(d.conns, c)
			d.mu.Unlock()
			go func() {
				io.Copy(io.Discard, c)
				c.Close()
				d.mu.Lock()
				d.open--
				d.mu.Unlock()
			}()
		}
	}()
	t.Cleanup(func() {
		ln.Close()
		d.mu.Lock()
		for _, c := range d.conns {
			c.Close()
		}
		d.mu.Unlock()
	})
	return d
}

func (d *heldDoor) counts() (came, open int) {
	d.mu.Lock()
	defer d.mu.Unlock()
	return d.came, d.open
}

// tor down for the test: a call that goes on after a switch to private
// finds no way out
func torDown(t *testing.T) {
	t.Helper()
	mu.Lock()
	node := torNode
	torNode = nil
	mu.Unlock()
	t.Cleanup(func() {
		mu.Lock()
		torNode = node
		mu.Unlock()
	})
	nostrResetClient()
}

func registryAt(t *testing.T, base string) {
	t.Helper()
	oldBase, oldSvc, oldWait := handleBase, servicesWait, handleWait
	handleBase = base
	servicesWait, handleWait = 3*time.Second, 3*time.Second
	t.Cleanup(func() { handleBase, servicesWait, handleWait = oldBase, oldSvc, oldWait })
}

func registryCalls() []serviceCall {
	look := handleBase + "/.well-known/kryfo.json?name=bob"
	return []serviceCall{
		{"lookup", "", func() string { return torGetJSON(look) }},
		{"own lookup", "", func() string { return ownHandleGetJSON(look) }},
		{"check", "", func() string { return handleCheck("wren") }},
		{"search", "", func() string { return searchPost(handleBase+"/handle/search", `{"q":"wren"}`) }},
		{"decoy lookup", "", func() string { return torGetJSONOn(look, decoyClient) }},
		{"decoy search", "", func() string {
			return torPostOn(handleBase+"/handle/search", `{"q":"wren"}`, decoyClient)
		}},
	}
}

// a registry call still connecting on fast when the person switches to
// private: its straight socket shuts with the route, and it never dials
// straight again
func TestRegistryDialEndsWithTheRoute(t *testing.T) {
	useStandIns(t, modeFast, newSocksStandIn(t), newRelayStandIn(t, 0))
	door := newHeldDoor(t)
	registryAt(t, "https://"+door.ln.Addr().String())
	torDown(t)
	for _, c := range registryCalls() {
		switchMode(modeFast)
		came, _ := door.counts()
		done := make(chan string, 1)
		go func() { done <- c.do() }()
		waitFor(t, c.what+" dialling the registry", 5*time.Second, func() bool {
			n, _ := door.counts()
			return n > came
		})
		switchMode(modePrivate)
		waitFor(t, c.what+": the straight socket shut with the route", time.Second, func() bool {
			_, open := door.counts()
			return open == 0
		})
		select {
		case r := <-done:
			if !strings.HasPrefix(r, "error") {
				t.Fatalf("%s: %s", c.what, r)
			}
		case <-time.After(8 * time.Second):
			t.Fatalf("%s outlived the route", c.what)
		}
		if n, _ := door.counts(); n != came+1 {
			t.Fatalf("%s dialled straight %d times", c.what, n-came)
		}
	}
}

// a registry call whose request went out on fast and whose answer is still
// to come: the switch to private cuts it, and the answer never lands
func TestRegistryAnswerEndsWithTheRoute(t *testing.T) {
	useStandIns(t, modeFast, newSocksStandIn(t), newRelayStandIn(t, 0))
	var mu sync.Mutex
	asked, cut := 0, 0
	release := make(chan struct{})
	srv := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
		// read through, so the server sees the client go
		io.Copy(io.Discard, r.Body)
		mu.Lock()
		asked++
		mu.Unlock()
		select {
		case <-release:
			w.Header().Set("Content-Type", "application/json")
			w.Write([]byte(`{"ok":true,"free":true,"results":[]}`))
		case <-r.Context().Done():
			mu.Lock()
			cut++
			mu.Unlock()
		}
	}))
	t.Cleanup(srv.Close)
	t.Cleanup(func() { close(release) })
	registryAt(t, srv.URL)
	torDown(t)
	counts := func() (int, int) {
		mu.Lock()
		defer mu.Unlock()
		return asked, cut
	}
	for _, c := range registryCalls() {
		switchMode(modeFast)
		a0, c0 := counts()
		done := make(chan string, 1)
		go func() { done <- c.do() }()
		waitFor(t, c.what+" asking the registry", 5*time.Second, func() bool {
			a, _ := counts()
			return a > a0
		})
		switchMode(modePrivate)
		waitFor(t, c.what+": cut with the route", time.Second, func() bool {
			_, n := counts()
			return n > c0
		})
		select {
		case r := <-done:
			if !strings.HasPrefix(r, "error") {
				t.Fatalf("%s: %s", c.what, r)
			}
		case <-time.After(8 * time.Second):
			t.Fatalf("%s outlived the route", c.what)
		}
		if a, _ := counts(); a != a0+1 {
			t.Fatalf("%s asked straight %d times", c.what, a-a0)
		}
	}
}

// a warm still connecting on fast when the person switches to private lets
// go of its socket with the route
func TestWarmHelloEndsWithTheRoute(t *testing.T) {
	own := newRelayStandIn(t, 0)
	own.upgradeDelay = 3 * time.Second
	useStandIns(t, modeFast, nil, own)
	warmHelloAt.Store(0)
	t.Cleanup(func() { warmHelloAt.Store(0) })
	warmHello()
	waitFor(t, "the warm reaching our relay", 5*time.Second, func() bool {
		return len(own.snapshot()) == 1
	})
	switchMode(modePrivate)
	waitFor(t, "the warm's socket shut with the route", time.Second, func() bool {
		c := own.snapshot()
		return len(c) == 1 && !c[0].closed.IsZero()
	})
}

// on fast the decoy's look at a pair box goes through tor, as a real one
// does: with tor down it reaches nothing, and never our relay straight
func TestDecoyPairLookKeepsTorOnFast(t *testing.T) {
	pairFast(t)
	r := newRelayStandIn(t, 0)
	r.keep = true
	// with a socks port the stand-in is not dialled in the clear for tests
	useStandIns(t, modeFast, newSocksStandIn(t), r)
	torDown(t)
	if res := decoyPairLook("07"); res != "unreached" {
		t.Fatalf("the decoy's look on fast with tor down: %q", res)
	}
	if n := len(r.snapshot()); n != 0 {
		t.Fatalf("%d sockets reached our relay straight", n)
	}
}

type who struct{ hex, fc string }

// someone to meet: their key and their first-contact address
func newWho(t *testing.T) who {
	x := newXid(t)
	_, fc, err := fcKeysFrom(x.priv, 0)
	if err != nil {
		t.Fatal(err)
	}
	return who{hex.EncodeToString(x.pub[:]), fc}
}

// on fast a hidden chat's person is still met over tor: a hello or an
// opener to someone the app calls hidden, or listened on as hidden, never
// goes straight
func TestHiddenAddsKeepTorOnFast(t *testing.T) {
	r := newRelayStandIn(t, 0)
	useStandIns(t, modeFast, newSocksStandIn(t), r)
	torDown(t)
	mk := func() who { return newWho(t) }
	a, b, c, d, e := mk(), mk(), mk(), mk(), mk()
	nostrMu.Lock()
	nostrHiddenSubs[subKey(mainIdent, b.hex)] = true
	nostrHiddenSubs[subKey(mainIdent, d.hex)] = true
	nostrMu.Unlock()
	t.Cleanup(func() {
		nostrMu.Lock()
		delete(nostrHiddenSubs, subKey(mainIdent, b.hex))
		delete(nostrHiddenSubs, subKey(mainIdent, d.hex))
		nostrMu.Unlock()
	})
	if res := nostrSendHelloAs(mainIdent, a.hex, a.fc, "hi", true); res == "ok" {
		t.Fatal("a hello the app calls hidden went straight")
	}
	if res := nostrSendFirstContactAs(mainIdent, c.hex, c.fc, "hi", true); res == "ok" {
		t.Fatal("an opener the app calls hidden went straight")
	}
	if res := nostrSendHello(mainIdent, b.hex, b.fc, "hi"); res == "ok" {
		t.Fatal("a hello to a hidden chat's person went straight")
	}
	if res := nostrSendFirstContact(mainIdent, d.hex, d.fc, "hi"); res == "ok" {
		t.Fatal("an opener to a hidden chat's person went straight")
	}
	if n := len(connsOn(r.snapshot(), []string{a.fc, b.fc, c.fc, d.fc})); n != 0 {
		t.Fatalf("%d hidden first contacts reached our relay straight", n)
	}
	// everyone else's go straight on fast, as before
	if res := nostrSendFirstContact(mainIdent, e.hex, e.fc, "hi"); res != "ok" {
		t.Fatalf("an everyday opener on fast: %s", res)
	}
}

// a call that takes the route while a switch to private is under way gets
// the old route with the old mode or the new with the new: never a straight
// client on a route the switch does not end
func TestRegistryRouteAndModeTogether(t *testing.T) {
	useStandIns(t, modeFast, newSocksStandIn(t))
	torClient := &http.Client{}
	of := registryClientOf(func(context.Context) (*http.Client, error) { return torClient, nil })
	stop := make(chan struct{})
	var wg sync.WaitGroup
	wg.Add(1)
	go func() {
		defer wg.Done()
		for {
			select {
			case <-stop:
				return
			default:
			}
			switchMode(modePrivate)
			switchMode(modeFast)
		}
	}()
	defer func() {
		close(stop)
		wg.Wait()
	}()
	end := time.Now().Add(3 * time.Second)
	for time.Now().Before(end) {
		c, err := of(context.Background())
		if err != nil {
			t.Fatal(err)
		}
		b, ok := c.Transport.(routeBound)
		if !ok {
			continue
		}
		// a straight client's route ends before private lands
		if currentMode() == modePrivate && !routeGone(b.routeC) {
			// the switch back to fast may have come in between
			if currentMode() == modePrivate && !routeGone(b.routeC) {
				t.Fatal("a straight client on a live route with private landed")
			}
		}
	}
}

// with tor up the decoy's look on fast reaches our relay, through tor
func TestDecoyPairLookOverTorOnFast(t *testing.T) {
	pairFast(t)
	r := newRelayStandIn(t, 0)
	r.keep = true
	socks := newSocksStandIn(t)
	useStandIns(t, modeFast, socks, r)
	if res := decoyPairLook("07"); res != "look" {
		t.Fatalf("the decoy's look on fast with tor up: %q", res)
	}
	conns := r.snapshot()
	if len(conns) == 0 {
		t.Fatal("the look reached nothing")
	}
	for _, c := range conns {
		if _, ok := socks.nameOf(c.remote); !ok {
			t.Fatal("the decoy's look went straight")
		}
	}
}

// with tor up a hidden chat's person's hello and opener arrive on fast,
// through tor
func TestHiddenAddsArriveOverTorOnFast(t *testing.T) {
	r := newRelayStandIn(t, 0)
	socks := newSocksStandIn(t)
	useStandIns(t, modeFast, socks, r)
	a, b := newWho(t), newWho(t)
	nostrMu.Lock()
	nostrHiddenSubs[subKey(mainIdent, b.hex)] = true
	nostrMu.Unlock()
	t.Cleanup(func() {
		nostrMu.Lock()
		delete(nostrHiddenSubs, subKey(mainIdent, b.hex))
		nostrMu.Unlock()
	})
	if res := nostrSendHelloAs(mainIdent, a.hex, a.fc, "hi", true); res != "ok" {
		t.Fatalf("a hidden hello on fast with tor up: %s", res)
	}
	if res := nostrSendFirstContact(mainIdent, b.hex, b.fc, "hi"); res != "ok" {
		t.Fatalf("a hidden opener on fast with tor up: %s", res)
	}
	for _, fc := range []string{a.fc, b.fc} {
		conns := connsOn(r.snapshot(), []string{fc})
		if len(conns) == 0 {
			t.Fatal("a hidden first contact never arrived")
		}
		for _, c := range conns {
			if _, ok := socks.nameOf(c.remote); !ok {
				t.Fatal("a hidden first contact went straight")
			}
		}
	}
}
