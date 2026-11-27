// SPDX-License-Identifier: GPL-3.0-or-later
//go:build loadtest

package main

// what the soak's relays and machine did each second, past the engine: a
// probe wrap a second to each relay-live on a socket of its own (the dial
// and upgrade, then the ok), a 4 kB write and fsync on the relays' disk,
// this process's sleep overshoot, and the engine's publish line. a slow
// wrap or post then reads against them: a relay that took seconds to say
// ok to a socket the engine never touched was slow before the engine.

import (
	"context"
	"fmt"
	"os"
	"path/filepath"
	"sort"
	"strings"
	"sync"
	"sync/atomic"
	"testing"
	"time"

	"fiatjaf.com/nostr"
)

type ltSec struct {
	// per relay: the probe's dial and upgrade, its ok; -1 for an error
	dial, ok [2]time.Duration
	errs     [2]int
	fsync    time.Duration
	// this process's worst sleep overshoot
	gauge time.Duration
	// the publish line: waiters, sockets, sockets still dialling
	waiters, socks, dialling int
	// the tor stand-in: the worst connect to a relay and wait for its
	// first byte after the phone's first, and streams begun
	tcp, first time.Duration
	streams    int
}

type ltProbe struct {
	mu   sync.Mutex
	secs map[int64]*ltSec
	t0   time.Time
}

func (p *ltProbe) at(sec int64) *ltSec {
	s := p.secs[sec]
	if s == nil {
		s = &ltSec{}
		p.secs[sec] = s
	}
	return s
}

func (p *ltProbe) put(at time.Time, f func(s *ltSec)) {
	p.mu.Lock()
	f(p.at(at.Unix()))
	p.mu.Unlock()
}

// probe wraps made here: the wrap helpers fail the test, which only this
// goroutine may do
func ltProbeWraps(t *testing.T, n int) []nostr.Event {
	var jobs []func() nostr.Event
	for i := 0; i < n; i++ {
		jobs = append(jobs, func() nostr.Event {
			to := newXid(t)
			return wrapToAt(t, newXid(t), to.pub, "probe", time.Now())
		})
	}
	return ltWraps(t, jobs)
}

func ltStartProbe(ctx context.Context, t *testing.T, mins int, tr *ltJamChild, relays []*ltRelay) *ltProbe {
	p := &ltProbe{secs: map[int64]*ltSec{}, t0: time.Now()}
	var used atomic.Int64
	wraps := ltProbeWraps(t, (mins+20)*60*len(relays))
	next := func() (nostr.Event, bool) {
		i := used.Add(1) - 1
		if int(i) >= len(wraps) {
			return nostr.Event{}, false
		}
		return wraps[i], true
	}
	for i, r := range relays {
		go func() {
			for ctx.Err() == nil {
				ev, ok := next()
				if !ok {
					return
				}
				go func() {
					t0 := time.Now()
					cctx, cancel := context.WithTimeout(ctx, 60*time.Second)
					defer cancel()
					rl, err := nostr.RelayConnect(cctx, r.direct(), nostr.RelayOptions{})
					d := time.Since(t0)
					if err != nil {
						p.put(t0, func(s *ltSec) { s.errs[i]++; s.dial[i] = max(s.dial[i], d) })
						return
					}
					defer rl.Close()
					t1 := time.Now()
					err = rl.Publish(cctx, ev)
					o := time.Since(t1)
					p.put(t0, func(s *ltSec) {
						s.dial[i] = max(s.dial[i], d)
						s.ok[i] = max(s.ok[i], o)
						if err != nil {
							s.errs[i]++
						}
					})
				}()
				time.Sleep(time.Second)
			}
		}()
	}
	go func() {
		f := filepath.Join(relays[0].dir, "fsync-probe")
		buf := make([]byte, 4096)
		for ctx.Err() == nil {
			t0 := time.Now()
			if fh, err := os.OpenFile(f, os.O_CREATE|os.O_WRONLY|os.O_TRUNC, 0o600); err == nil {
				fh.Write(buf)
				fh.Sync()
				fh.Close()
			}
			d := time.Since(t0)
			p.put(t0, func(s *ltSec) { s.fsync = max(s.fsync, d) })
			time.Sleep(250 * time.Millisecond)
		}
	}()
	go func() {
		for ctx.Err() == nil {
			t0 := time.Now()
			time.Sleep(50 * time.Millisecond)
			d := time.Since(t0) - 50*time.Millisecond
			p.put(t0, func(s *ltSec) { s.gauge = max(s.gauge, d) })
		}
	}()
	go func() {
		for ctx.Err() == nil {
			pubMu.Lock()
			w, n, dl := len(pubWaiters), len(pubSocks), 0
			for _, s := range pubSocks {
				if !s.dialled() {
					dl++
				}
			}
			pubMu.Unlock()
			p.put(time.Now(), func(s *ltSec) {
				s.waiters, s.socks, s.dialling = max(s.waiters, w), max(s.socks, n), max(s.dialling, dl)
			})
			time.Sleep(100 * time.Millisecond)
		}
	}()
	go func() {
		for ctx.Err() == nil {
			time.Sleep(5 * time.Second)
			m := map[int64]ltChildSec{}
			tr.get("/secs", &m)
			p.mu.Lock()
			for sec, c := range m {
				s := p.at(sec)
				s.tcp, s.first, s.streams = max(s.tcp, c.TCP), max(s.first, c.First), s.streams+c.N
			}
			p.mu.Unlock()
		}
	}()
	return p
}

// the worst of each over [from, to]
func (p *ltProbe) worst(from, to time.Time) ltSec {
	var w ltSec
	p.mu.Lock()
	defer p.mu.Unlock()
	for sec := from.Unix(); sec <= to.Unix(); sec++ {
		s := p.secs[sec]
		if s == nil {
			continue
		}
		for i := range 2 {
			w.dial[i], w.ok[i], w.errs[i] = max(w.dial[i], s.dial[i]), max(w.ok[i], s.ok[i]), w.errs[i]+s.errs[i]
		}
		w.fsync, w.gauge = max(w.fsync, s.fsync), max(w.gauge, s.gauge)
		w.waiters, w.socks, w.dialling = max(w.waiters, s.waiters), max(w.socks, s.socks), max(w.dialling, s.dialling)
		w.tcp, w.first, w.streams = max(w.tcp, s.tcp), max(w.first, s.first), w.streams+s.streams
	}
	return w
}

func (s ltSec) String() string {
	ms := func(d time.Duration) string { return fmt.Sprintf("%d", d.Milliseconds()) }
	return fmt.Sprintf("probe dial/ok ms r1 %s/%s r2 %s/%s errs %d/%d, fsync %s ms, gauge %s ms, line waiters %d socks %d dialling %d, tor stand-in tcp %s ms first byte %s ms streams %d",
		ms(s.dial[0]), ms(s.ok[0]), ms(s.dial[1]), ms(s.ok[1]), s.errs[0], s.errs[1], ms(s.fsync), ms(s.gauge),
		s.waiters, s.socks, s.dialling, ms(s.tcp), ms(s.first), s.streams)
}

// every second as a line, for the notes
func (p *ltProbe) dump(path string) {
	p.mu.Lock()
	defer p.mu.Unlock()
	var keys []int64
	for k := range p.secs {
		keys = append(keys, k)
	}
	sort.Slice(keys, func(i, j int) bool { return keys[i] < keys[j] })
	var b strings.Builder
	b.WriteString("t\tsoak_s\tdial1\tok1\tdial2\tok2\terr1\terr2\tfsync\tgauge\twaiters\tsocks\tdialling\ttcp\tfirst\tstreams\n")
	for _, k := range keys {
		s := p.secs[k]
		fmt.Fprintf(&b, "%s\t%d\t%d\t%d\t%d\t%d\t%d\t%d\t%d\t%d\t%d\t%d\t%d\t%d\t%d\t%d\n",
			time.Unix(k, 0).Format("15:04:05"), k-p.t0.Unix(), s.dial[0].Milliseconds(), s.ok[0].Milliseconds(),
			s.dial[1].Milliseconds(), s.ok[1].Milliseconds(), s.errs[0], s.errs[1], s.fsync.Milliseconds(),
			s.gauge.Milliseconds(), s.waiters, s.socks, s.dialling, s.tcp.Milliseconds(), s.first.Milliseconds(), s.streams)
	}
	os.WriteFile(path, []byte(b.String()), 0o644)
}

// the probe's oks over the whole soak: how often a relay alone took past d
func (p *ltProbe) slowOKs(d time.Duration) (n, of int, worst time.Duration) {
	p.mu.Lock()
	defer p.mu.Unlock()
	for _, s := range p.secs {
		for i := range 2 {
			if s.ok[i] > 0 || s.dial[i] > 0 {
				of++
				if s.ok[i]+s.dial[i] > d {
					n++
				}
				worst = max(worst, s.ok[i]+s.dial[i])
			}
		}
	}
	return
}
