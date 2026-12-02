// SPDX-License-Identifier: GPL-3.0-or-later
package main

// transport tiers. tor stays the default, but it is slow and blocked outright
// in some places, so someone can knowingly trade it away.
//
//	private   tor for everything. nobody learns your ip. slow first connect.
//	balanced  the app's "fast": plain tls to our two relays, and nothing
//	          else. they see your ip. your contacts do not, other relays do
//	          not, and the message is still sealed the same way. public
//	          relays only through tor, while our first relay is down.
//
// the old fast mode, plain tls to every relay, is gone: asked for, it is
// balanced.
//
// the engine only decides whether to route through tor. which relays to talk
// to is chosen on the dart side, where the list lives.

import "C"

import (
	"crypto/tls"
	"log"
	"net"
	"net/http"
	"sync/atomic"
	"time"
)

const (
	modePrivate  = "private"
	modeBalanced = "balanced"
	// the old fast mode's name: asked for, it is balanced
	modeOldFast = "fast"
)

var transportMode atomic.Value // string

func currentMode() string {
	if v, ok := transportMode.Load().(string); ok && v != "" {
		return v
	}
	return modePrivate
}

// in the other modes the app must not wait on a tor bootstrap that may never
// finish.
func modeNeedsTor() bool {
	return currentMode() == modePrivate
}

// a plain client for the non-tor tiers. no proxy, ordinary tls, so the
// connection looks like any other https to anyone watching the wire.
func directNostrClient() *http.Client {
	return &http.Client{
		Transport: &http.Transport{
			DialContext: (&net.Dialer{
				Timeout:   15 * time.Second,
				KeepAlive: 30 * time.Second,
			}).DialContext,
			TLSHandshakeTimeout:   10 * time.Second,
			ResponseHeaderTimeout: 15 * time.Second,
			// http/2 has no websocket upgrade. a relay behind a proxy that
			// offers h2 would negotiate it and then hang on the handshake.
			ForceAttemptHTTP2: false,
			TLSNextProto:      map[string]func(string, *tls.Conn) http.RoundTripper{},
		},
		Timeout:       60 * time.Second,
		CheckRedirect: noRedirect,
	}
}

// private, balanced or fast. anything else is treated as private, because a
// typo must never quietly drop someone out of tor.
//
//export HaloSetTransportMode
func HaloSetTransportMode(cMode *C.char) *C.char {
	return C.CString(setTransportMode(goStr(cMode)))
}

// HaloSetTransportMode in plain go, for the tests
func setTransportMode(m string) string {
	switch m {
	case modePrivate, modeBalanced:
	case modeOldFast:
		// relay and fast are one route now: nothing goes to public relays
		// in the clear, whatever an old setting says
		m = modeBalanced
	default:
		m = modePrivate
	}
	prev := switchMode(m)
	if prev != m {
		// back on onion after a spell elsewhere, tor's dialer is usually
		// stale and that is not reliably detectable, so rebuild now rather
		// than fail sends until the watchdog notices.
		if m == modePrivate && prev != modePrivate {
			log.Println("transport: back on onion, rebuilding tor")
			// the cooldown guards against a looping watchdog, not against
			// someone deliberately choosing a route.
			atomic.StoreInt64(&lastTorRestart, 0)
			go reconnectTorFor(whyMode)
		}
	}
	return m
}

// the mode lands, and what was bound to the old route lets go. the route
// ends before the mode is stored, and the new route is taken only after
// it: a connection on the new route has its list and its client from the
// new mode
func switchMode(m string) (prev string) {
	prev = currentMode()
	if prev == m {
		return prev
	}
	endRouteThen(func() { transportMode.Store(m) })
	// what answered the old way proves nothing about this one
	routeBump()
	// every runner starts again: the public relays' list is chosen anew
	liveNewRun()
	rotNewRun()
	log.Printf("transport: mode %s -> %s", prev, m)
	// the cached client is bound to one route; drop it so the next
	// connection is built the new way.
	nostrResetClient()
	resetTrafficClock()
	return prev
}

//export HaloTransportMode
func HaloTransportMode() *C.char {
	return C.CString(currentMode())
}
