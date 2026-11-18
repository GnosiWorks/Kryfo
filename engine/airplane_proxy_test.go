// SPDX-License-Identifier: GPL-3.0-or-later
//go:build torconf

package main

import (
	"encoding/binary"
	"io"
	"net"
	"strconv"
	"sync"
	"sync/atomic"
	"testing"
	"time"
)

// a socks5 proxy tor is pointed at with Socks5Proxy, so a test can take the
// whole network away and give it back. down is airplane mode as android
// does it: every open connection is torn down and every new one refused at
// once with "network unreachable".
type airplane struct {
	ln   net.Listener
	down atomic.Bool
	// a network that takes connections and carries nothing, as a captive
	// portal or a dead in-flight wifi does
	hole  atomic.Bool
	mu    sync.Mutex
	live  map[net.Conn]bool
	dials atomic.Int64
	fails atomic.Int64
	// a wifi that passes no tcp and says nothing: what is open goes quiet
	// for good, as a router that lost its mapping keeps it, and a connect
	// made meanwhile never hears back, even after the wifi is fine again
	stalled atomic.Bool
	stallN  atomic.Int64
	// targets gone sick, old and new connections alike, as a guard whose
	// path jams stays jammed across a bounce: sickHole carries nothing,
	// sickSlow a trickle. bytes carried per target, to find the guard
	sickMu sync.Mutex
	sick   map[string]int
	bytes  map[string]int64
}

const (
	sickHole = 1
	sickSlow = 2
)

// target goes sick (mode) or well again (0)
func (a *airplane) setSick(target string, mode int) {
	a.sickMu.Lock()
	defer a.sickMu.Unlock()
	if a.sick == nil {
		a.sick = map[string]int{}
	}
	if mode == 0 {
		delete(a.sick, target)
		return
	}
	a.sick[target] = mode
}

func (a *airplane) sickOf(target string) int {
	a.sickMu.Lock()
	defer a.sickMu.Unlock()
	return a.sick[target]
}

func (a *airplane) count(target string, n int) {
	a.sickMu.Lock()
	if a.bytes == nil {
		a.bytes = map[string]int64{}
	}
	a.bytes[target] += int64(n)
	a.sickMu.Unlock()
}

// the target that carried the most since the last look, the guard
func (a *airplane) busiest() (string, int64) {
	a.sickMu.Lock()
	defer a.sickMu.Unlock()
	best, n := "", int64(0)
	for k, v := range a.bytes {
		if v > n {
			best, n = k, v
		}
	}
	a.bytes = map[string]int64{}
	return best, n
}

func newAirplane(t *testing.T) *airplane {
	t.Helper()
	ln, err := net.Listen("tcp", "127.0.0.1:0")
	if err != nil {
		t.Fatalf("listen: %v", err)
	}
	a := &airplane{ln: ln, live: map[net.Conn]bool{}}
	go a.serve()
	t.Cleanup(func() { _ = ln.Close() })
	return a
}

func (a *airplane) addr() string { return a.ln.Addr().String() }

// a network that swallows everything, on or off
func (a *airplane) blackhole(on bool) {
	a.hole.Store(on)
	if on {
		a.cut(true)
		a.down.Store(false)
	}
}

// tcp gone without a word, on or off. off, new connections work again
func (a *airplane) stall(on bool) {
	if on {
		a.stallN.Add(1)
	}
	a.stalled.Store(on)
}

// carries src to dst until the connection is frozen by a stall begun after
// it was made: from then on what is sent is lost, and nothing comes back
func (a *airplane) carry(dst, src net.Conn, made int64, target string) {
	buf := make([]byte, 32<<10)
	for {
		n, err := src.Read(buf)
		switch a.sickOf(target) {
		case sickHole:
			n = 0
		case sickSlow:
			// about 2 kB/s each way, as a lossy path with a full queue
			for off := 0; off < n && a.stallN.Load() == made; off += 512 {
				time.Sleep(250 * time.Millisecond)
				if _, werr := dst.Write(buf[off:min(n, off+512)]); werr != nil {
					return
				}
			}
			a.count(target, n)
			n = 0
		}
		if n > 0 {
			a.count(target, n)
		}
		if n > 0 && a.stallN.Load() == made {
			if _, werr := dst.Write(buf[:n]); werr != nil {
				return
			}
		}
		if err != nil {
			return
		}
	}
}

// airplane mode on or off
func (a *airplane) cut(on bool) {
	a.down.Store(on)
	if !on {
		return
	}
	a.mu.Lock()
	for c := range a.live {
		_ = c.Close()
	}
	a.live = map[net.Conn]bool{}
	a.mu.Unlock()
}

func (a *airplane) track(c net.Conn) bool {
	a.mu.Lock()
	defer a.mu.Unlock()
	if a.down.Load() {
		return false
	}
	a.live[c] = true
	return true
}

func (a *airplane) forget(c net.Conn) {
	a.mu.Lock()
	delete(a.live, c)
	a.mu.Unlock()
}

func (a *airplane) serve() {
	for {
		c, err := a.ln.Accept()
		if err != nil {
			return
		}
		go a.handle(c)
	}
}

func (a *airplane) handle(c net.Conn) {
	defer c.Close()
	_ = c.SetDeadline(time.Now().Add(10 * time.Second))
	hdr := make([]byte, 2)
	if _, err := io.ReadFull(c, hdr); err != nil || hdr[0] != 5 {
		return
	}
	if _, err := io.ReadFull(c, make([]byte, hdr[1])); err != nil {
		return
	}
	if _, err := c.Write([]byte{5, 0}); err != nil {
		return
	}
	req := make([]byte, 4)
	if _, err := io.ReadFull(c, req); err != nil || req[1] != 1 {
		return
	}
	var host string
	switch req[3] {
	case 1:
		b := make([]byte, 4)
		if _, err := io.ReadFull(c, b); err != nil {
			return
		}
		host = net.IP(b).String()
	case 4:
		b := make([]byte, 16)
		if _, err := io.ReadFull(c, b); err != nil {
			return
		}
		host = net.IP(b).String()
	case 3:
		n := make([]byte, 1)
		if _, err := io.ReadFull(c, n); err != nil {
			return
		}
		b := make([]byte, n[0])
		if _, err := io.ReadFull(c, b); err != nil {
			return
		}
		host = string(b)
	default:
		return
	}
	pb := make([]byte, 2)
	if _, err := io.ReadFull(c, pb); err != nil {
		return
	}
	target := net.JoinHostPort(host, strconv.Itoa(int(binary.BigEndian.Uint16(pb))))
	a.dials.Add(1)
	if a.hole.Load() {
		_ = c.SetDeadline(time.Time{})
		_, _ = io.Copy(io.Discard, c)
		return
	}
	reply := func(code byte) {
		_, _ = c.Write([]byte{5, code, 0, 1, 0, 0, 0, 0, 0, 0})
	}
	if a.down.Load() {
		a.fails.Add(1)
		reply(3)
		return
	}
	if a.stalled.Load() {
		// the syn is lost and so is every retry of it
		_ = c.SetDeadline(time.Time{})
		_, _ = io.Copy(io.Discard, c)
		return
	}
	made := a.stallN.Load()
	up, err := net.DialTimeout("tcp", target, 10*time.Second)
	if err != nil {
		a.fails.Add(1)
		reply(5)
		return
	}
	defer up.Close()
	if !a.track(c) {
		a.fails.Add(1)
		reply(3)
		return
	}
	defer a.forget(c)
	a.mu.Lock()
	a.live[up] = true
	a.mu.Unlock()
	defer a.forget(up)
	reply(0)
	_ = c.SetDeadline(time.Time{})
	done := make(chan struct{}, 2)
	go func() { a.carry(up, c, made, target); done <- struct{}{} }()
	go func() { a.carry(c, up, made, target); done <- struct{}{} }()
	<-done
}
