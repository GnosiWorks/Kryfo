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
	"log"
	"strconv"
	"strings"
	"sync"
	"time"

	"github.com/cretz/bine/control"
)

var torHealth struct {
	sync.Mutex
	// the last stream tor opened, any target, and the last to an onion
	lastOK, lastOnionOK time.Time
	// streams that failed since lastOK, and when the first of them did
	fails     int
	firstFail time.Time
	// onion streams that failed since lastOnionOK, those of them tor
	// turned down with an onion reason (descriptor not found 0xF0,
	// introduction or rendezvous failed 0xF2..0xF7), and the first
	onionFails, onionCoded int
	firstOnionFail         time.Time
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
	socksOnionFirst = 0xF0
	socksOnionLast  = 0xF7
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
			torHealth.onionFails, torHealth.onionCoded = 0, 0
			torHealth.firstOnionFail = time.Time{}
		}
		return
	}
	if onion {
		if torHealth.onionFails == 0 {
			torHealth.firstOnionFail = now
		}
		torHealth.onionFails++
		if code := socksCode(err); code >= socksOnionFirst && code <= socksOnionLast {
			torHealth.onionCoded++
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
	torHealth.onionFails, torHealth.onionCoded = 0, 0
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

// every onion failing while other streams open: tor carries, our onions
// do not. two kinds, seen on a real tor behind a guard whose path went dead
// (tor_sickguard_test, TOR-BULLETPROOF.md):
//   - tor's onion bookkeeping: once the introduction points failed through
//     the dead guard, tor turns every stream to the onion down at once
//     (0xF2) for about two minutes after the path is fine again, and a
//     descriptor its directories failed to give is not asked again for 15
//     minutes (0xF0). only SIGNAL NEWNYM forgets both
//     (hs_client_purge_state), and it costs more than it saves: no step.
//   - the guard: the onion streams time out with no reason while others
//     open over circuits tor still has. tor does not leave a guard whose
//     connection takes bytes and carries none (5 minutes and counting in
//     that test); taking it out of use does.
//
// so after onionStuckFor of it: "onion" when most failures carried an onion
// reason, "guard" when they timed out, "" when it is not so
var (
	onionStuckFor   = 60 * time.Second
	onionStuckFails = 3
)

func onionSpellAt(now time.Time) string {
	torHealth.Lock()
	defer torHealth.Unlock()
	if torHealth.onionFails < onionStuckFails || torHealth.firstOnionFail.IsZero() {
		return ""
	}
	// tor carries other streams meanwhile: not a stalled tor
	if !torHealth.lastOK.After(torHealth.firstOnionFail) {
		return ""
	}
	if now.Sub(torHealth.firstOnionFail) < onionStuckFor {
		return ""
	}
	if 2*torHealth.onionCoded >= torHealth.onionFails {
		return "onion"
	}
	return "guard"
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

// a guard that will not carry us. a bounce gives tor new connections, but
// to the same guard: one that refuses our circuits (its DoS defence marks
// an address for an hour once it builds circuits fast over two connections:
// consensus DoSCircuitCreation rate 2/s, burst 60) or whose path stays
// jammed is picked again. so a stall that outlives a bounce on this network
// takes the guard out of use for a while (ExcludeNodes, never with bridges,
// never over an exclusion of anyone else's) and bounces again: tor goes on
// with its next primary guard, and the first comes back later. kept in
// memory only, the fingerprint never said anywhere
var (
	guardOut struct {
		sync.Mutex
		fp    string
		at    time.Time
		timer *time.Timer
	}
	// how long a guard stays out, and the least time between two
	guardOutFor = 2 * time.Hour
	guardOutGap = 30 * time.Minute
)

// what the route watch says for a stall that outlived a bounce
const guardWhy = "guard: "

// the guard step: the guard out if it may go, then the bounce either way
var guardStep = func(why string) {
	guardTakeOut()
	rescueBounce(why)
}

func guardTakeOut() {
	if bridgesEnabled() || torIsPaused() {
		return
	}
	guardOut.Lock()
	recent := !guardOut.at.IsZero() && time.Since(guardOut.at) < guardOutGap
	guardOut.Unlock()
	if recent {
		return
	}
	mu.Lock()
	t := torNode
	mu.Unlock()
	if t == nil || t.Control == nil {
		return
	}
	var fp string
	err := ctrlDo(t, "GETINFO entry-guards", func(c *control.Conn) error {
		kv, err := c.GetInfo("entry-guards")
		if err != nil {
			return err
		}
		if len(kv) > 0 {
			fp = primaryGuard(kv[0].Val)
		}
		if fp == "" {
			return nil
		}
		// someone else's exclusion stays as it is
		cur, err := c.GetConf("ExcludeNodes")
		if err != nil {
			return err
		}
		for _, k := range cur {
			if k.Val != "" {
				fp = ""
				return nil
			}
		}
		return c.SetConf(control.KeyVals("ExcludeNodes", "$"+fp)...)
	})
	if err != nil || fp == "" {
		return
	}
	log.Println("halo: a guard that carries nothing is out of use for a while")
	guardOut.Lock()
	guardOut.fp, guardOut.at = fp, time.Now()
	if guardOut.timer != nil {
		guardOut.timer.Stop()
	}
	guardOut.timer = time.AfterFunc(guardOutFor, guardBack)
	guardOut.Unlock()
}

// the guard taken out comes back: its time is over, or a new network came
// (a new address, a new path)
func guardBack() {
	guardOut.Lock()
	fp := guardOut.fp
	guardOut.fp = ""
	if guardOut.timer != nil {
		guardOut.timer.Stop()
		guardOut.timer = nil
	}
	guardOut.Unlock()
	if fp == "" {
		return
	}
	mu.Lock()
	t := torNode
	mu.Unlock()
	if t == nil || t.Control == nil {
		return
	}
	_ = ctrlDo(t, "RESETCONF ExcludeNodes", func(c *control.Conn) error {
		cur, err := c.GetConf("ExcludeNodes")
		if err != nil {
			return err
		}
		// changed since by someone else: theirs stays
		for _, k := range cur {
			if k.Val != "$"+fp {
				return nil
			}
		}
		return c.ResetConf(&control.KeyVal{Key: "ExcludeNodes"})
	})
}

// the guard tor builds on: the first of entry-guards that is up
func primaryGuard(v string) string {
	for _, line := range strings.Split(v, "\n") {
		f := strings.Fields(line)
		if len(f) < 2 || f[1] != "up" {
			continue
		}
		fp := strings.TrimPrefix(f[0], "$")
		if i := strings.IndexAny(fp, "~="); i >= 0 {
			fp = fp[:i]
		}
		if len(fp) == 40 {
			return fp
		}
	}
	return ""
}

// the route watch's words for the onion step
const guardSwapWhy = "guard swap: "

// the step's own clock: a guard taken out once in guardOutGap
var onionSteps struct {
	sync.Mutex
	swapAt time.Time
}

// the onion step the route watch takes now, "" for none. records it.
// tor's own onion bookkeeping (most failures with an onion reason) gets no
// step: it clears by itself in about two minutes, and SIGNAL NEWNYM, the
// one thing that purges it, left the onion unreachable for more than two
// minutes more on a real tor (TOR-BULLETPROOF.md, run 1 phase E)
func onionStepWhy(now time.Time) string {
	if onionSpellAt(now) != "guard" || bridgesEnabled() {
		return ""
	}
	onionSteps.Lock()
	defer onionSteps.Unlock()
	if !onionSteps.swapAt.IsZero() && now.Sub(onionSteps.swapAt) < guardOutGap {
		return ""
	}
	onionSteps.swapAt = now
	return guardSwapWhy + "every onion times out while other streams open"
}

// the guard out of use, no bounce: streams that carry keep their circuits,
// new circuits take the next guard
var guardSwap = func() {
	guardTakeOut()
	torOnionSpellOver()
	relayClearBenches()
	kickRelays()
}

// an onion step was taken: the next verdict counts from now
func torOnionSpellOver() {
	torHealth.Lock()
	torHealth.onionFails, torHealth.onionCoded = 0, 0
	torHealth.firstOnionFail = time.Time{}
	torHealth.Unlock()
}
