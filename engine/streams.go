// SPDX-License-Identifier: GPL-3.0-or-later
package main

// a fixed stream budget through tor, whatever the number of contacts or
// group members. every stream tor opens for us is counted while it lives.
// what holds them is bounded where it is made: our relays' live sockets by
// the live cap (own_rotate.go), rotated visits by their schedule, which
// begins none while the budget is near full, publish sockets by pubCap,
// with the open chat's sends first. relays not ours take a place in the tor
// line only while the budget has room past a share kept for ours. our
// relays and sends are never held back here: a dial is never gated inside.

import (
	"net"
	"sync"
	"sync/atomic"
	"time"
)

// the most streams through tor at once. vars for the tests
var (
	torStreamCap = int64(320)
	// what relays not ours leave free for ours and the sends
	torStreamOwnShare = int64(96)
	// a visit begins only with this much room left
	torStreamVisitRoom = int64(8)
)

// streams through tor open now, and the most since the counter was read
var torStreams, torStreamsPeak atomic.Int64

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

// a rotated visit may begin
func streamRoomForVisit() bool {
	return torStreams.Load() < torStreamCap-torStreamVisitRoom
}

// a relay not ours may take a place in the tor line
func streamRoomForOthers() bool {
	return torStreams.Load() < torStreamCap-torStreamOwnShare
}

// a stream through tor, counted until it closes. it also says when bytes
// move on it for real (torFlowAt)
type countedConn struct {
	net.Conn
	once sync.Once
	// bytes each way, and when the first byte went. under the conn's own use
	read, written atomic.Int64
	firstWrite    atomic.Int64
}

// a transfer moving over tor is the route carrying, whatever the probes say:
// a big upload can hold the relays' pongs back for minutes, and a rescue
// then would cut the transfer. counted only where the far end must be in
// it: bytes read past readPast on one stream (a download, a catch-up), a
// read on a stream that wrote past flowWritePast (the answers to a stream of
// slices), or a write that completes flowWriteAfter after the stream's
// first and past flowWritePast: tor stops taking a stream's bytes once its
// window is out until the far end acks, and the buffers on the way fill in
// milliseconds, so writes that still complete later are acked. pings and
// small frames never count: relays down while tor carries stays readable
var (
	torFlowAt      atomic.Int64
	torFlowFresh   = 20 * time.Second
	flowReadPast   = int64(64 << 10)
	flowWritePast  = int64(256 << 10)
	flowWriteAfter = 5 * time.Second
)

func noteTorFlowAt(t time.Time) { torFlowAt.Store(t.UnixNano()) }

// bytes moved for us within torFlowFresh of now
func torFlowingAt(now time.Time) bool {
	at := torFlowAt.Load()
	return at != 0 && now.Sub(time.Unix(0, at)) < torFlowFresh
}

func (c *countedConn) Read(b []byte) (int, error) {
	n, err := c.Conn.Read(b)
	if n > 0 {
		if r := c.read.Add(int64(n)); r >= flowReadPast || c.written.Load() >= flowWritePast {
			noteTorFlowAt(time.Now())
		}
	}
	return n, err
}

func (c *countedConn) Write(b []byte) (int, error) {
	now := time.Now()
	c.firstWrite.CompareAndSwap(0, now.UnixNano())
	n, err := c.Conn.Write(b)
	if n > 0 {
		w := c.written.Add(int64(n))
		if w >= flowWritePast && time.Since(time.Unix(0, c.firstWrite.Load())) >= flowWriteAfter {
			noteTorFlowAt(time.Now())
		}
	}
	return n, err
}

func (c *countedConn) Close() error {
	c.once.Do(func() {
		// back under the line's room: what waits there may go
		if n := torStreams.Add(-1); n == torStreamCap-torStreamOwnShare-1 {
			go torLineRun()
		}
	})
	return c.Conn.Close()
}

func countStream(c net.Conn) net.Conn {
	streamOpened()
	return &countedConn{Conn: c}
}
