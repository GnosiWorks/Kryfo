// SPDX-License-Identifier: GPL-3.0-or-later
package main

// a fixed stream budget through tor, whatever the number of contacts or
// group members. every stream tor opens for us is counted while it lives.
// what holds them is bounded where it is made: our relays' live sockets by
// the live cap (own_rotate.go), rotated visits by their schedule, which
// begins none while the budget is near full, publish sockets by pubCap,
// with the open chat's sends first. relays not ours take a place in the tor
// line only while they hold fewer than their own share and the budget has
// room. our relays and sends are never held back here: a dial is never
// gated inside.

import (
	"context"
	"net"
	"net/url"
	"strings"
	"sync"
	"sync/atomic"
	"time"
)

// the most streams through tor at once. vars for the tests
var (
	torStreamCap = int64(320)
	// a visit begins only with this much room left
	torStreamVisitRoom = int64(8)
)

// streams through tor open now, and the most since the counter was read
var torStreams, torStreamsPeak atomic.Int64

// streams to relays not ours open now, publish sockets apart (pubCap's)
var torStreamsOthers atomic.Int64

// what relays not ours may always hold, whatever ours hold: the public live
// set (4 relays x (publicLiveCap + the first-contact, room and pair
// sockets)). past it they take what the total leaves. a var for the tests
var torStreamOthersFloor = int64(48)

// a dial for a publish socket: counted under pubCap, not as an other's
type pubStreamKey struct{}

func asPubStream(ctx context.Context) context.Context {
	return context.WithValue(ctx, pubStreamKey{}, true)
}

func pubStreamOf(ctx context.Context) bool {
	v, _ := ctx.Value(pubStreamKey{}).(bool)
	return v
}

// a stream to our relays or the files host
func ourStreamAddr(addr string) bool {
	host := addr
	if h, _, err := net.SplitHostPort(addr); err == nil {
		host = h
	}
	if ownRelayAddr(addr) {
		return true
	}
	for _, b := range dropHosts {
		if u, err := url.Parse(b); err == nil && strings.EqualFold(u.Hostname(), host) {
			return true
		}
	}
	return false
}

func streamOpened() {
	n := torStreams.Add(1)
	for {
		p := torStreamsPeak.Load()
		if n <= p || torStreamsPeak.CompareAndSwap(p, n) {
			return
		}
	}
}

// the peak since the last read, and the count now
func streamPeakTake() (peak, now int64) {
	now = torStreams.Load()
	return torStreamsPeak.Swap(now), now
}

// the streams the visits' room is counted on: the others' under their floor
// sit on top of the cap, so the public live set never holds visits back.
// the total can pass the cap by the floor and one visit's two
func streamsForVisits() int64 {
	return torStreams.Load() - min(torStreamsOthers.Load(), torStreamOthersFloor)
}

// a rotated visit may begin
func streamRoomForVisit() bool {
	return streamsForVisits() < torStreamCap-torStreamVisitRoom
}

// one visit's two sockets still fit under the cap
func streamRoomForOneVisit() bool {
	return streamsForVisits() <= torStreamCap-2
}

// a relay not ours may take a place in the tor line: always within its
// floor, past it while the total leaves two visits' room
func streamRoomForOthers() bool {
	return torStreamsOthers.Load() < torStreamOthersFloor || torStreams.Load() < streamOthersTotal()
}

func streamOthersTotal() int64 { return torStreamCap - 2*torStreamVisitRoom }

// a stream through tor, counted until it closes. it also says when bytes
// move on it for real (torFlowAt)
type countedConn struct {
	net.Conn
	once sync.Once
	// to our relays or the files host; counted as an other's
	ours, other bool
	// this stream's bytes each way in the flow window now, the window (unix
	// seconds / flowWindow), and when this run of writes began
	mu            sync.Mutex
	win           int64
	read, written int64
	// when this run of reads, of writes, began
	readingSince, writingSince time.Time
}

// a transfer moving over tor is the route carrying, whatever the probes say:
// a big upload can hold the relays' pongs back for minutes, and a rescue
// then would cut the transfer. counted only where the far end must be in it,
// and only on what moved lately, never on a stream's history: past
// flowReadPast read in one window of a stream reading for flowWriteAfter (a
// download; a catch-up's burst is over before), a read on a
// stream that wrote past flowWritePast in the window (the answers to a
// stream of slices), or a write past flowWritePast in the window on a
// stream writing for flowWriteAfter: tor takes no more of a stream's bytes
// once its window is out until the far end acks, and the buffers on the way
// fill in milliseconds. pings, pongs and probes never count: relays down
// while tor carries stays readable
var (
	torFlowAt      atomic.Int64
	torFlowFresh   = 20 * time.Second
	flowWindow     = int64(10)
	flowReadPast   = int64(32 << 10)
	flowWritePast  = int64(32 << 10)
	flowWriteAfter = 5 * time.Second
	// the clock, a seam for the tests
	flowNow = time.Now
)

func noteTorFlowAt(t time.Time) { torFlowAt.Store(t.UnixNano()) }

// bytes moved for us within torFlowFresh before now. a stamp after now (a
// clock set back) says nothing
func torFlowingAt(now time.Time) bool {
	at := torFlowAt.Load()
	if at == 0 {
		return false
	}
	d := now.Sub(time.Unix(0, at))
	return d >= 0 && d < torFlowFresh
}

// under c.mu: the window now, the counts started again in a new one
func (c *countedConn) windowLocked(now time.Time) {
	if w := now.Unix() / flowWindow; w != c.win {
		// a pause: a new run
		if c.written == 0 || w != c.win+1 {
			c.writingSince = time.Time{}
		}
		if c.read == 0 || w != c.win+1 {
			c.readingSince = time.Time{}
		}
		c.win, c.read, c.written = w, 0, 0
	}
}

func (c *countedConn) Read(b []byte) (int, error) {
	n, err := c.Conn.Read(b)
	if n > 0 {
		now := flowNow()
		c.mu.Lock()
		c.windowLocked(now)
		if c.readingSince.IsZero() {
			c.readingSince = now
		}
		c.read += int64(n)
		// a catch-up's burst is no transfer: reads going on flowWriteAfter
		moving := (c.read >= flowReadPast && now.Sub(c.readingSince) >= flowWriteAfter) || c.written >= flowWritePast
		c.mu.Unlock()
		// only ours: a stranger's fast stream says nothing of our relays
		if moving && c.ours {
			noteTorFlowAt(now)
		}
	}
	return n, err
}

func (c *countedConn) Write(b []byte) (int, error) {
	c.mu.Lock()
	c.windowLocked(flowNow())
	if c.writingSince.IsZero() {
		c.writingSince = flowNow()
	}
	c.mu.Unlock()
	n, err := c.Conn.Write(b)
	if n > 0 {
		now := flowNow()
		c.mu.Lock()
		c.windowLocked(now)
		c.written += int64(n)
		moving := c.written >= flowWritePast && !c.writingSince.IsZero() && now.Sub(c.writingSince) >= flowWriteAfter
		c.mu.Unlock()
		if moving && c.ours {
			noteTorFlowAt(now)
		}
	}
	return n, err
}

func (c *countedConn) Close() error {
	c.once.Do(func() {
		others := int64(-1)
		if c.other {
			others = torStreamsOthers.Add(-1)
		}
		streamFreed(torStreams.Add(-1), others)
	})
	return c.Conn.Close()
}

// a stream closed, n now open, others of them not ours (-1: it was ours):
// back under the line's room, what waits there may go
func streamFreed(n, others int64) {
	if n == streamOthersTotal()-1 || others == torStreamOthersFloor-1 {
		go torLineRun()
	}
}

func countStream(c net.Conn, addr string, pub bool) net.Conn {
	streamOpened()
	ours := ourStreamAddr(addr)
	other := !ours && !pub
	if other {
		torStreamsOthers.Add(1)
	}
	return &countedConn{Conn: c, ours: ours, other: other}
}
