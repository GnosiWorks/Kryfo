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

// a stream through tor, counted until it closes
type countedConn struct {
	net.Conn
	once sync.Once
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
