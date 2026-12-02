// SPDX-License-Identifier: GPL-3.0-or-later
package main

// tor's health as the streams to our own relays see it: every dial through
// tor to one of them ends in a stream opened or a failure, and a relay that
// answers on a live socket says tor carries. none of it needs the control
// port, so it still speaks when the port is wedged. a peer's door, a knock,
// a public relay or an update do not count: an offline contact must not be
// able to bounce our tor. kept in memory only, times and counts, never a
// target: what a stream failed on is a socks code. the route watch reads it
// (routeNeedsRescue): a tor that opens no stream to our relays while they
// are asked of it is a tor that stalled.

import (
	"context"
	"net"
	"net/url"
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
	// the last kick for a tor that carried again
	lastBackKick time.Time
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

// a dial out this long with nothing opened or answered since it began is a
// tor that builds no circuit: a warm onion opens in 1-3 s, a cold one
// (descriptor, intro, rendezvous) took up to 42 s on a real tor. with
// torHungDials of them this says so before the onion timeout (45 s) fails
// them. vars for tests
var (
	torHungFor   = 40 * time.Second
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

// x/net's words for the standard socks replies
var socksTexts = map[int]string{
	1: "general SOCKS server failure",
	2: "connection not allowed by ruleset",
	3: "network unreachable",
	4: "host unreachable",
	5: "connection refused",
	6: "TTL expired",
}

// a reply that says tor reached as far as it could and got an answer: the
// relay refused, the onion has no descriptor or turned the introduction
// down. those are about the far end, not about tor carrying; a timeout
// (no code, 6 TTL expired, 0xF6/0xF7 intro or rendezvous timed out) is
func socksFarEnd(code int) bool {
	return code != 0 && code != 6 && code != 0xF6 && code != 0xF7
}

// a socks reply code in x/net's error, 0 when there is none
func socksCode(err error) int {
	if err == nil {
		return 0
	}
	s := err.Error()
	for code, text := range socksTexts {
		if strings.HasSuffix(s, "unknown error "+text) {
			return code
		}
	}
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
// about tor; one that ran out of time does. the caller asks only for our
// relays (ownRelayAddr)
func torDialNote(addr string, err error, ctx context.Context) {
	if err != nil && ctx.Err() == context.Canceled {
		return
	}
	torDialNoteAt(addr, err, time.Now())
}

// ---- tor carrying for others (t1) ----
//
// our relays down looks like a deaf tor from our side: nothing of ours
// answers. what tells them apart is tor itself carrying other streams the
// app makes anyway (a contact's door, a public relay, a service): no stream
// of our own for it, nothing to a third party. when it opened one lately,
// tor is not the trouble. only the time is kept, never a target

var otherOK struct {
	sync.Mutex
	at time.Time
}

// one dial through tor to something not ours ended
func torOtherNoteAt(addr string, err error, now time.Time) {
	host := addr
	if h, _, e := net.SplitHostPort(addr); e == nil {
		host = h
	}
	if err != nil {
		// a clearnet host's own refusal: an exit reached it. an onion's
		// codes may come from tor's memory, and a timeout says nothing
		code := socksCode(err)
		if strings.HasSuffix(host, ".onion") || (code != 4 && code != 5) {
			return
		}
	}
	otherOK.Lock()
	if now.After(otherOK.at) {
		otherOK.at = now
	}
	otherOK.Unlock()
}

// when tor last carried a stream not ours, zero for never
func otherOKAt() time.Time {
	otherOK.Lock()
	defer otherOK.Unlock()
	return otherOK.at
}

func otherOKReset() {
	otherOK.Lock()
	otherOK.at = time.Time{}
	otherOK.Unlock()
}

// addr (host:port) is one of our relay's entries in the list now set
func ownRelayAddr(addr string) bool {
	host := addr
	if h, _, err := net.SplitHostPort(addr); err == nil {
		host = h
	}
	nostrMu.Lock()
	urls := nostrRelays
	nostrMu.Unlock()
	for _, o := range ownRelays(urls) {
		if p, err := url.Parse(o); err == nil && strings.EqualFold(p.Hostname(), host) {
			return true
		}
	}
	return false
}

// relay u answered on a live socket through tor: tor carries what it
// built. it holds off the stall rule's bounce, which would cut that socket
// with every other: a tor whose new streams hang while old ones carry is
// slow or half working, and a bounce turns that into nothing for minutes
func torHealthAlive(u string) {
	torHealth.Lock()
	torHealth.lastOK = time.Now()
	torHealth.fails, torHealth.firstFail = 0, time.Time{}
	torHealth.Unlock()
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
		// tor carries again after a stall: the runners backing off from
		// it dial now, not when their naps end
		if torHealth.fails >= torStallFails && now.Sub(torHealth.lastBackKick) >= time.Minute {
			torHealth.lastBackKick = now
			go torCarriesAgain()
		}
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
	// the far end answered through tor: tor carried that far
	if socksFarEnd(socksCode(err)) {
		return
	}
	if torHealth.fails == 0 {
		torHealth.firstFail = now
	}
	torHealth.fails++
}

// tor dropped its onion memory (a NEWNYM): the onion refusals so far start
// over. torHealth is a leaf lock, taken under routeMu too
func torOnionForget() {
	torHealth.Lock()
	torHealth.onionFails, torHealth.onionCoded = 0, 0
	torHealth.firstOnionFail = time.Time{}
	torHealth.Unlock()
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
//     (hs_client_purge_state). it drops the vanguards too, so it is never
//     a light step: the deaf spell sends it only when our relay onions are
//     refused like this, after the kick, once in 30 min (route.go).
//   - the guard: the onion streams time out with no reason while others
//     open over circuits tor still has. tor does not leave a guard whose
//     connection takes bytes and carries none (5 minutes and counting in
//     that test); taking it out of use does.
//
// so after onionStuckFor of it: "onion" when most failures carried an onion
// reason, "guard" when they timed out, "" when it is not so. no step acts on
// it yet: the real-tor run that showed it probed an onion served by the same
// tor behind the same guard, so service and client are not apart. the debug
// counts say it, for a phone to measure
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

// fast's bounces for a stalled tor, with gaps of their own: private's route
// watch counts relay answers that fast never gives it. the gap doubles with
// each bounce no stream opened after, from rescueGap(0)
var fastStall struct {
	sync.Mutex
	at time.Time
	n  int
}

func fastStallDue(now time.Time) bool {
	torHealth.Lock()
	lastOK := torHealth.lastOK
	torHealth.Unlock()
	fastStall.Lock()
	defer fastStall.Unlock()
	if !fastStall.at.IsZero() && lastOK.After(fastStall.at) {
		fastStall.n = 0
	}
	if !fastStall.at.IsZero() && now.Sub(fastStall.at) < rescueGap(fastStall.n) {
		return false
	}
	fastStall.at = now
	fastStall.n++
	return true
}

// a var for the tests
// the benches go, so every runner dials now, and the line drains them a
// gap apart: without the clear a 2,000-contact phone took 11 min to have
// every address back after a stall; with it and no drain, 126 dials went
// in one second (tor load test)
var torCarriesAgain = func() {
	relayClearBenches()
	// after the clear, which ends any wave: the redials drain a gap apart
	torLineDrain()
	kickRelays()
}
