// SPDX-License-Identifier: GPL-3.0-or-later
package main

import (
	"context"
	"encoding/hex"
	"io"
	"log"
	"os"
	"strconv"
	"testing"
	"time"
)

// an idle batch of 8 on our relay over tor: how often its one socket is
// probed and pinged while nothing comes. every probe is a req, an eose and
// a close, each at least one tor cell. measured in real time, so it runs
// only when asked (HALO_HUNT_PROBE=minutes)
func TestHuntIdleBatchProbeCadence(t *testing.T) {
	mins, _ := strconv.Atoi(os.Getenv("HALO_HUNT_PROBE"))
	if mins <= 0 {
		t.Skip("set HALO_HUNT_PROBE=<minutes> to measure")
	}
	log.SetOutput(io.Discard)
	defer log.SetOutput(os.Stderr)
	socks := newSocksStandIn(t)
	own := newRelayStandIn(t, 0)
	useStandIns(t, modePrivate, socks, own)
	freshInbox(t)
	freshBatches(t)
	ctx, cancel := context.WithCancel(context.Background())
	defer func() {
		cancel()
		runnersGone(t)
	}()
	var rcvs []string
	for i := 0; i < batchMax; i++ {
		p := newXid(t)
		rcv := mustRcv(t, p)
		rcvs = append(rcvs, rcv)
		go nostrSubscribeRunner(ctx, hex.EncodeToString(p.pub[:]), mainPair(p.pub), rcv)
	}
	waitFor(t, "every address listening", 60*time.Second, func() bool {
		l := own.listening()
		for _, a := range rcvs {
			if l[a] == 0 {
				return false
			}
		}
		return true
	})
	// the windows and the move to the live req settle first
	time.Sleep(10 * time.Second)
	from := time.Now()
	time.Sleep(time.Duration(mins) * time.Minute)
	to := time.Now()

	probes, pings, other, socksOpen := 0, 0, 0, 0
	for _, c := range own.snapshot() {
		if c.closed.IsZero() {
			socksOpen++
		}
		for _, q := range c.reqs {
			if q.at.Before(from) || q.at.After(to) {
				continue
			}
			if q.filter.LimitZero && len(q.filter.Tags["p"]) == 1 {
				probes++
			} else {
				other++
			}
		}
		for _, p := range c.pings {
			if !p.Before(from) && !p.After(to) {
				pings++
			}
		}
	}
	span := to.Sub(from).Minutes()
	perMin := float64(probes) / span / float64(max(socksOpen, 1))
	// a probe: req + eose + close; a ping: ping + pong. one tor cell each,
	// 514 bytes plus tls and tcp, about 600 on the wire
	cells := float64(probes*3+pings*2) / span
	t.Logf("%d sockets open, over %.1f min: %d probes (%.2f per socket a minute), %d pings, %d other reqs",
		socksOpen, span, probes, perMin, pings, other)
	t.Logf("about %.1f cells a minute for one idle batch: %.1f MB a day both ways", cells, cells*600*60*24/1e6)
	// the quiet timer is 75 s on our relay: one probe per socket per 75 s is
	// the most a batch should cost
	if perMin > 60.0/75.0*1.1 {
		t.Errorf("an idle batch's socket is probed %.2f times a minute, its own quiet timer allows %.2f", perMin, 60.0/75.0)
	}
}
