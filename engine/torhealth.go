// SPDX-License-Identifier: GPL-3.0-or-later
package main

// tor's health as our own streams see it: every dial through tor ends in a
// stream opened or a failure, and that needs no control port, so it still
// speaks when the port is wedged. kept in memory only, times and counts,
// never a target: what a stream failed on is a socks code. the route watch
// reads it (routeNeedsRescue): a tor that opens no stream at all while
// streams are asked of it is a tor that stalled, whatever our relays say,
// and an onion that tor will not even look up while other streams open is
// tor's onion bookkeeping, not the network.

import (
	"context"
	"errors"
	"strconv"
	"strings"
	"sync"
	"time"
)

var torHealth struct {
	sync.Mutex
	// the last stream tor opened, any target, and the last to an onion
	lastOK, lastOnionOK time.Time
	// streams that failed since lastOK, and when the first of them did
	fails     int
	firstFail time.Time
	// onion streams tor turned down with an onion reason since lastOnionOK:
	// the descriptor not found (0xF0) or the introduction or rendezvous
	// failing (0xF2..0xF7). firstOnionFail is the first of them
	onionFails, descMissing int
	firstOnionFail          time.Time
	// dials out now, by when each began
	inFlight map[int64]time.Time
	nextID   int64
	// the route's start: a dial begun before it went on the old route
	since time.Time
}

// a dial through tor begins; its id ends it
func torDialBegin(now time.Time) int64 {
	torHealth.Lock()
	defer torHealth.Unlock()
	if torHealth.inFlight == nil {
		torHealth.inFlight = map[int64]time.Time{}
	}
	torHealth.nextID++
	torHealth.inFlight[torHealth.nextID] = now
	return torHealth.nextID
}

func torDialEnd(id int64) {
	torHealth.Lock()
	delete(torHealth.inFlight, id)
	torHealth.Unlock()
}

// a dial out this long with nothing opened since it began is a tor that
// builds no circuit: a healthy onion opens in 1-3 s, a cold one (descriptor,
// intro, rendezvous) well inside 15. with torHungDials of them this says
// so long before their own timeouts (20 s, 45 s) fail them. vars for tests
var (
	torHungFor   = 25 * time.Second
	torHungDials = 3
)

// how long tor has opened nothing while torHungDials waited past
// torHungFor, 0 when it is not so. under torHealth
func torHungLocked(now time.Time) time.Duration {
	n := 0
	var oldest time.Time
	for _, at := range torHealth.inFlight {
		if now.Sub(at) < torHungFor || !torHealth.lastOK.Before(at) || at.Before(torHealth.since) {
			continue
		}
		n++
		if oldest.IsZero() || at.Before(oldest) {
			oldest = at
		}
	}
	if n < torHungDials {
		return 0
	}
	return now.Sub(oldest)
}

// the socks reply codes tor's ExtendedErrors gives an onion that failed
const (
	socksDescNotFound = 0xF0
	socksOnionFirst   = 0xF0
	socksOnionLast    = 0xF7
)

// a socks reply code in x/net's error, 0 when there is none
func socksCode(err error) int {
	if err == nil {
		return 0
	}
	s := err.Error()
	i := strings.LastIndex(s, "unknown code: ")
	if i < 0 {
		return 0
	}
	f := strings.FieldsFunc(s[i+len("unknown code: "):], func(r rune) bool { return r < '0' || r > '9' })
	if len(f) == 0 {
		return 0
	}
	n, _ := strconv.Atoi(f[0])
	return n
}

// one dial through tor ended. a dial the caller called off says nothing
// about tor; one that ran out of time does
func torDialNote(addr string, err error, ctx context.Context) {
	if err != nil && ctx.Err() == context.Canceled && errors.Is(err, context.Canceled) {
		return
	}
	torDialNoteAt(addr, err, time.Now())
}

func torDialNoteAt(addr string, err error, now time.Time) {
	host := addr
	if h, _, ok := strings.Cut(addr, ":"); ok {
		host = h
	}
	onion := strings.HasSuffix(host, ".onion")
	torHealth.Lock()
	defer torHealth.Unlock()
	if err == nil {
		torHealth.lastOK = now
		torHealth.fails, torHealth.firstFail = 0, time.Time{}
		if onion {
			torHealth.lastOnionOK = now
			torHealth.onionFails, torHealth.descMissing = 0, 0
			torHealth.firstOnionFail = time.Time{}
		}
		return
	}
	code := socksCode(err)
	if onion && code >= socksOnionFirst && code <= socksOnionLast {
		if torHealth.onionFails == 0 {
			torHealth.firstOnionFail = now
		}
		torHealth.onionFails++
		if code == socksDescNotFound {
			torHealth.descMissing++
		}
	}
	if torHealth.fails == 0 {
		torHealth.firstFail = now
	}
	torHealth.fails++
}

// a new route: what the old one did proves nothing about it
func torHealthReset() {
	torHealth.Lock()
	torHealth.fails, torHealth.firstFail = 0, time.Time{}
	torHealth.onionFails, torHealth.descMissing = 0, 0
	torHealth.firstOnionFail = time.Time{}
	torHealth.since = time.Now()
	torHealth.Unlock()
}

// how long tor may open no stream at all, with at least torStallFails asked
// of it failing, before it counts as stalled. vars for the tests
var (
	torStallFor   = 45 * time.Second
	torStallFails = 4
)

// tor opened no stream for torStallFor while torStallFails failed. how long
// it has been, 0 when it is not stalled
func torStalledAt(now time.Time) time.Duration {
	torHealth.Lock()
	defer torHealth.Unlock()
	if d := torHungLocked(now); d > 0 {
		return d
	}
	if torHealth.fails < torStallFails || torHealth.firstFail.IsZero() {
		return 0
	}
	d := now.Sub(torHealth.firstFail)
	if d < torStallFor {
		return 0
	}
	return d
}

// an onion lookup tor turns down while it opens other streams: how long,
// 0 when that is not so. tor remembers every directory it asked for a
// descriptor for 15 minutes and asks none of them again meanwhile, and
// nothing but NEWNYM forgets that (hs_purge_last_hid_serv_requests)
var onionStuckFor = 90 * time.Second

func onionLookupStuckAt(now time.Time) time.Duration {
	torHealth.Lock()
	defer torHealth.Unlock()
	if torHealth.descMissing < 2 || torHealth.firstOnionFail.IsZero() {
		return 0
	}
	// tor carries other streams meanwhile: it is the bookkeeping, not the path
	if !torHealth.lastOK.After(torHealth.firstOnionFail) {
		return 0
	}
	d := now.Sub(torHealth.firstOnionFail)
	if d < onionStuckFor {
		return 0
	}
	return d
}

// the route watch's reason for a stalled tor, "" when it is not. read
// before routeMu (bridgeMu). with bridges a slow start of every stream is normal, so they get
// twice the time
func torStallWhy(now time.Time) string {
	d := torStalledAt(now)
	if d == 0 || (bridgesEnabled() && d < 2*torStallFor) {
		return ""
	}
	return "tor opened no stream for " + d.Round(time.Second).String()
}
