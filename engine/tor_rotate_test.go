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
	"sort"
	"strings"
	"sync"
	"testing"
	"time"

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
