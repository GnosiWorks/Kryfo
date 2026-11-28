// SPDX-License-Identifier: GPL-3.0-or-later
//go:build torconf

// what a rotated batch costs on a real tor: a stream to an onion under a
// socks name of its own, first on a new circuit, then again on the circuit
// tor keeps for that name. the numbers behind the rotation plan
// (TORBP-064.md, scale points). this test's own onion stands in for our
// relay's: client side only, nothing of ours is asked.
//
//	go test -tags torconf -run TestRotationCosts -v -timeout 30m .
package main

import (
	"context"
	"fmt"
	"io"
	"log"
	"net"
	"os"
	"sort"
	"strconv"
	"strings"
	"sync"
	"sync/atomic"
	"testing"
	"time"

	"github.com/cretz/bine/tor"
	"golang.org/x/net/proxy"
)

func rotProbe(name, target string, limit time.Duration) (time.Duration, error) {
	d, err := proxy.SOCKS5("tcp", fmt.Sprintf("127.0.0.1:%d", socksPin()),
		&proxy.Auth{User: name, Password: name}, nil)
	if err != nil {
		return 0, err
	}
	ctx, cancel := context.WithTimeout(context.Background(), limit)
	defer cancel()
	t0 := time.Now()
	c, err := d.(proxy.ContextDialer).DialContext(ctx, "tcp", target)
	if err != nil {
		return time.Since(t0), err
	}
	c.Close()
	return time.Since(t0), nil
}

func rotRound(t *testing.T, label, target string, names []string, par int) {
	var mu sync.Mutex
	var ok []time.Duration
	fails := 0
	sem := make(chan struct{}, par)
	var wg sync.WaitGroup
	t0 := time.Now()
	for _, n := range names {
		wg.Add(1)
		sem <- struct{}{}
		go func(n string) {
			defer wg.Done()
			defer func() { <-sem }()
			d, err := rotProbe(n, target, 60*time.Second)
			mu.Lock()
			if err != nil {
				fails++
			} else {
				ok = append(ok, d)
			}
			mu.Unlock()
		}(n)
	}
	wg.Wait()
	sort.Slice(ok, func(i, j int) bool { return ok[i] < ok[j] })
	q := func(p float64) time.Duration {
		if len(ok) == 0 {
			return 0
		}
		return ok[int(p*float64(len(ok)-1))].Round(10 * time.Millisecond)
	}
	t.Logf("%s: %d names, %d at a time: %d ok %d failed, p50 %s p90 %s max %s, round %s",
		label, len(names), par, len(ok), fails, q(0.5), q(0.9), q(1), time.Since(t0).Round(100*time.Millisecond))
}

func TestRotationCosts(t *testing.T) {
	setNetInfo(netInfo{On: true, Validated: true, Kind: "wifi", Net: 7})
	addr := startListener(t.TempDir())
	if strings.HasPrefix(addr, "error:") {
		t.Fatalf("start: %s", addr)
	}
	if pct, took := waitBoot(4 * time.Minute); pct < 100 {
		t.Skipf("tor only reached %d%% here", pct)
	} else {
		t.Logf("cold start: 100%% in %s", took.Round(time.Millisecond))
	}
	onion := addr + ":80"
	// the onion published and reachable before anything is timed
	for up := time.Now(); time.Since(up) < 5*time.Minute; time.Sleep(5 * time.Second) {
		if _, err := rotProbe("warm", onion, 60*time.Second); err == nil {
			break
		}
	}
	var names []string
	for i := 0; i < 24; i++ {
		names = append(names, fmt.Sprintf("b%d-%d", i, time.Now().UnixNano()))
	}
	rotRound(t, "A new circuits", onion, names, 8)
	rotRound(t, "B the same names at once (kept circuits)", onion, names, 8)
	rotRound(t, "B12 the same, 12 at a time", onion, names, 12)
	time.Sleep(90 * time.Second)
	rotRound(t, "C after 90 s idle", onion, names, 8)
	time.Sleep(5 * time.Minute)
	rotRound(t, "D after 5 min idle", onion, names, 8)
	time.Sleep(6 * time.Minute)
	rotRound(t, "E after 11.5 min (past MaxCircuitDirtiness)", onion, names, 8)
}

// the rotation's rate on a real tor (the merge gate): 1000
// contacts past the cap are about 130 rotated units, visited at 0.75 a
// second for both stores, so 1.5 new onion circuits a second, each under a
// socks name of its own, while ~200 live sockets stay open. this test's own
// onion stands in for our relays (its service side builds circuits too,
// through the same guard: worse than a phone has it). ROT_MIN minutes, 30 by
// default. pass: under 5 % of visits fail, their p90 under 15 s, and the
// live streams live through it
//
//	ROT_MIN=30 go test -tags torconf -run TestRotationRateOnRealTor -v -timeout 60m .
func TestRotationRateOnRealTor(t *testing.T) {
	mins := 30
	if v := os.Getenv("ROT_MIN"); v != "" {
		mins, _ = strconv.Atoi(v)
	}
	// ROT_LOG: the engine's log to a file, to read what tor and the onion
	// connection did
	if p := os.Getenv("ROT_LOG"); p != "" {
		if f, err := os.Create(p); err == nil {
			log.SetOutput(f)
			defer func() { log.SetOutput(os.Stderr); f.Close() }()
		}
	}
	// no relay of ours answers here, so the route watch would bounce tor
	// every few minutes and cut every stream (2026-11-27: the live set gone
	// by minute 2): its rescues are counted, not run
	var held atomic.Int64
	oldB, oldC, oldN, oldR := rescueBounce, rescueCircuits, rescueNewnym, rescueRestart
	rescueBounce = func(string) { held.Add(1) }
	rescueCircuits = func() { held.Add(1) }
	rescueNewnym = func() { held.Add(1) }
	rescueRestart = func(string) { held.Add(1) }
	defer func() { rescueBounce, rescueCircuits, rescueNewnym, rescueRestart = oldB, oldC, oldN, oldR }()
	setNetInfo(netInfo{On: true, Validated: true, Kind: "wifi", Net: 7})
	addr := startListener(t.TempDir())
	if strings.HasPrefix(addr, "error:") {
		t.Fatalf("start: %s", addr)
	}
	if pct, took := waitBoot(4 * time.Minute); pct < 100 {
		t.Skipf("tor only reached %d%% here", pct)
	} else {
		t.Logf("cold start: 100%% in %s", took.Round(time.Millisecond))
	}
	onion := addr + ":80"
	for up := time.Now(); time.Since(up) < 5*time.Minute; time.Sleep(5 * time.Second) {
		if _, err := rotProbe("warm", onion, 60*time.Second); err == nil {
			break
		}
	}
	// the live set's far end: an onion of this test's own that holds every
	// stream as our relays hold a phone's socket (the app's own door shuts
	// a quiet stream within seconds and takes 8 at a time). detached: the
	// app's own onion connection may be dialled again meanwhile, and a
	// service tied to the old one would go with it
	mu.Lock()
	tn := torNode
	mu.Unlock()
	var hold *tor.OnionService
	if err := onionDo(tn, "ADD_ONION", onionAddDeadline(), func(tc *tor.Tor) error {
		var e error
		hold, e = tc.Listen(context.Background(), &tor.ListenConf{NoWait: true, Version3: true, RemotePorts: []int{80}, Detach: true})
		return e
	}); err != nil {
		t.Fatalf("the hold onion: %v", err)
	}
	go func() {
		for {
			c, err := hold.Accept()
			if err != nil {
				return
			}
			go func() {
				defer c.Close()
				io.Copy(io.Discard, c)
			}()
		}
	}()
	holdAddr := hold.ID + ".onion:80"
	for up := time.Now(); ; time.Sleep(5 * time.Second) {
		if _, err := rotProbe("warm-hold", holdAddr, 60*time.Second); err == nil {
			break
		}
		if time.Since(up) > 5*time.Minute {
			t.Fatal("the hold onion never answered")
		}
	}
	dialTo := func(name, to string, limit time.Duration) (net.Conn, time.Duration, error) {
		d, err := proxy.SOCKS5("tcp", fmt.Sprintf("127.0.0.1:%d", socksPin()), &proxy.Auth{User: name, Password: name}, nil)
		if err != nil {
			return nil, 0, err
		}
		ctx, cancel := context.WithTimeout(context.Background(), limit)
		defer cancel()
		t0 := time.Now()
		c, err := d.(proxy.ContextDialer).DialContext(ctx, "tcp", to)
		return c, time.Since(t0), err
	}
	// the live set: 100 units on 2 stores, opened 8 at a time as the tor line does
	var live []net.Conn
	var lmu sync.Mutex
	sem := make(chan struct{}, 8)
	var wg sync.WaitGroup
	for i := 0; i < 200; i++ {
		wg.Add(1)
		sem <- struct{}{}
		go func(i int) {
			defer wg.Done()
			defer func() { <-sem }()
			c, _, err := dialTo(fmt.Sprintf("live%d-%d", i, time.Now().UnixNano()), holdAddr, 60*time.Second)
			if err == nil {
				lmu.Lock()
				live = append(live, c)
				lmu.Unlock()
			}
		}(i)
	}
	wg.Wait()
	t.Logf("live set: %d of 200 streams open", len(live))
	defer func() {
		for _, c := range live {
			c.Close()
		}
	}()
	// a ping a stream every 30 s, as the app's relay sockets have
	pctx, pstop := context.WithCancel(context.Background())
	defer pstop()
	go func() {
		for {
			select {
			case <-pctx.Done():
				return
			case <-time.After(30 * time.Second):
			}
			lmu.Lock()
			for _, c := range live {
				c.SetWriteDeadline(time.Now().Add(10 * time.Second))
				c.Write([]byte{0})
			}
			lmu.Unlock()
		}
	}()
	// a live stream the far end closed reads EOF at once
	alive := func() int {
		n := 0
		lmu.Lock()
		defer lmu.Unlock()
		for _, c := range live {
			c.SetReadDeadline(time.Now().Add(10 * time.Millisecond))
			if _, err := c.Read(make([]byte, 1)); err != nil {
				if ne, ok := err.(net.Error); ok && ne.Timeout() {
					n++
				}
			}
		}
		return n
	}
	var mu sync.Mutex
	var took []time.Duration
	fails, all := 0, 0
	minute := func(label string) {
		mu.Lock()
		s := append([]time.Duration(nil), took...)
		f, a := fails, all
		took, fails, all = nil, 0, 0
		mu.Unlock()
		sort.Slice(s, func(i, j int) bool { return s[i] < s[j] })
		q := func(p float64) time.Duration {
			if len(s) == 0 {
				return 0
			}
			return s[int(p*float64(len(s)-1))].Round(10 * time.Millisecond)
		}
		t.Logf("%s: %d visits, %d failed, p50 %s p90 %s max %s; live streams alive %d", label, a, f, q(0.5), q(0.9), q(1), alive())
	}
	end := time.Now().Add(time.Duration(mins) * time.Minute)
	tick := time.NewTicker(time.Second * 2 / 3)
	defer tick.Stop()
	next := time.Now().Add(time.Minute)
	var totalFail, totalAll, aliveAt1 int
	var allTook []time.Duration
	m := 0
	for time.Now().Before(end) {
		<-tick.C
		go func() {
			c, d, err := dialTo(fmt.Sprintf("v-%d", time.Now().UnixNano()), onion, 45*time.Second)
			mu.Lock()
			all++
			totalAll++
			if err != nil {
				fails++
				totalFail++
			} else {
				took = append(took, d)
				allTook = append(allTook, d)
			}
			mu.Unlock()
			if c != nil {
				// the visit's read, then the socket closes
				time.Sleep(3 * time.Second)
				c.Close()
			}
		}()
		if time.Now().After(next) {
			m++
			if m == 1 {
				aliveAt1 = alive()
			}
			minute(fmt.Sprintf("min %d", m))
			next = next.Add(time.Minute)
		}
	}
	time.Sleep(50 * time.Second)
	minute("tail")
	sort.Slice(allTook, func(i, j int) bool { return allTook[i] < allTook[j] })
	p90 := time.Duration(0)
	if len(allTook) > 0 {
		p90 = allTook[int(0.9*float64(len(allTook)-1))]
	}
	a := alive()
	t.Logf("all: %d visits, %d failed (%.1f %%), p90 %s; live streams alive at minute 1 %d, at the end %d of %d; route rescues held %d", totalAll, totalFail, 100*float64(totalFail)/float64(max(totalAll, 1)), p90.Round(10*time.Millisecond), aliveAt1, a, len(live), held.Load())
	if float64(totalFail) > 0.05*float64(totalAll) || p90 > 15*time.Second || len(live) < 190 || a < len(live)*95/100 {
		t.Fatal("the rotation's rate does not hold on this tor")
	}
}
