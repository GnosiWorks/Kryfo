// SPDX-License-Identifier: GPL-3.0-or-later
//go:build torconf

// what a real tor does when its guard's path goes bad and stays bad across
// a bounce, the redmi's jam: a guard connection that takes bytes and
// carries none (or a trickle), new connections to it too. no relay of
// ours is touched: the probes are a clearnet stream to example.com and a
// stream to this test's own onion. the steps are taken by hand, one after
// the other, so each one's effect is seen on its own:
//
//	A tor alone with the sick guard
//	B a DisableNetwork bounce, the guard still sick
//	C the guard excluded (ExcludeNodes), still sick
//	D the guard well again, the exclusion gone: does the onion come back,
//	  or does tor hold its failed descriptor lookups
//	E SIGNAL NEWNYM, if the onion did not come back in D
//
//	HALO_SICK_MODE=hole|slow go test -tags torconf -run TestSickGuardTruth -v -timeout 60m .
package main

import (
	"context"
	"fmt"
	"net"
	"os"
	"strings"
	"sync"
	"testing"
	"time"

	"github.com/cretz/bine/control"
	"golang.org/x/net/proxy"
)

func sickPhase(name string, def time.Duration) time.Duration {
	if v := os.Getenv("HALO_SICK_" + name); v != "" {
		if d, err := time.ParseDuration(v); err == nil {
			return d
		}
	}
	return def
}

// one fresh stream through tor under a name of its own, so a new circuit
func sickProbe(target string, limit time.Duration) (time.Duration, error) {
	d, err := proxy.SOCKS5("tcp", fmt.Sprintf("127.0.0.1:%d", socksPin()),
		&proxy.Auth{User: fmt.Sprint("p", time.Now().UnixNano()), Password: "x"}, nil)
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

type sickLog struct {
	t0 time.Time
	mu sync.Mutex
	// per 10 s window
	built, failed, launched int
	reasons                 map[string]int
	hops                    map[string]int
}

func (l *sickLog) f(t *testing.T, f string, a ...any) {
	t.Logf("%6.1fs %s", time.Since(l.t0).Seconds(), fmt.Sprintf(f, a...))
}

func short(fp string) string {
	fp = strings.TrimPrefix(fp, "$")
	if i := strings.IndexAny(fp, "~="); i > 0 {
		fp = fp[:i]
	}
	if len(fp) > 6 {
		fp = fp[:6]
	}
	return fp
}

func TestSickGuardTruth(t *testing.T) {
	plane := newAirplane(t)
	torArgsExtra = []string{"--Socks5Proxy", plane.addr()}
	defer func() { torArgsExtra = nil }()
	setNetInfo(netInfo{On: true, Validated: true, Kind: "wifi", Net: 7})
	mode := sickHole
	if os.Getenv("HALO_SICK_MODE") == "slow" {
		mode = sickSlow
	}

	dir := t.TempDir()
	addr := startListener(dir)
	if strings.HasPrefix(addr, "error:") {
		t.Fatalf("start: %s", addr)
	}
	if pct, took := waitBoot(4 * time.Minute); pct < 100 {
		t.Skipf("tor only reached %d%% here", pct)
	} else {
		t.Logf("cold start: 100%% in %s, onion %s", took.Round(time.Millisecond), addr[:8])
	}
	mu.Lock()
	tn := torNode
	mu.Unlock()
	ec, _, err := ctrlDial(tn)
	if err != nil {
		t.Fatal(err)
	}
	cc, _, err := ctrlDial(tn)
	if err != nil {
		t.Fatal(err)
	}
	lg := &sickLog{t0: time.Now(), reasons: map[string]int{}, hops: map[string]int{}}
	ch := make(chan control.Event, 1024)
	if err := ec.AddEventListener(ch, control.EventCodeCircuit, control.EventCodeORConn,
		control.EventCodeGuard, control.EventCodeStatusClient, control.EventCodeStatusGeneral); err != nil {
		t.Fatal(err)
	}
	go func() {
		for ec.HandleNextEvent() == nil || true {
			time.Sleep(10 * time.Millisecond)
		}
	}()
	go func() {
		for ev := range ch {
			lg.mu.Lock()
			switch e := ev.(type) {
			case *control.CircuitEvent:
				hop := ""
				if len(e.Path) > 0 {
					hop = short(e.Path[0])
				}
				switch e.Status {
				case "LAUNCHED":
					lg.launched++
				case "BUILT":
					lg.built++
					lg.hops["built "+hop]++
				case "FAILED":
					lg.failed++
					lg.reasons[e.Reason+"/"+e.RemoteReason]++
					lg.hops["failed "+hop]++
				}
			case *control.ORConnEvent:
				lg.f(t, "ORCONN %s %s %s n=%d", short(e.Target), e.Status, e.Reason, e.NumCircuits)
			case *control.GuardEvent:
				lg.f(t, "GUARD %s %s %s", e.Type, short(e.Name), e.Status)
			case *control.StatusEvent:
				if !strings.Contains(e.Action, "BOOTSTRAP") {
					lg.f(t, "STATUS %s %v", e.Action, e.Arguments)
				}
			}
			lg.mu.Unlock()
		}
	}()

	onion := addr + ":80"
	clear := "example.com:80"
	// the probes: one of each every 10 s, each on its own, and the window's
	// circuit counts
	var stopProbe func()
	probes := func(phase string) {
		ctx, cancel := context.WithCancel(context.Background())
		stopProbe = cancel
		var firstOK sync.Map
		start := time.Now()
		go func() {
			for {
				for _, tg := range []string{clear, onion} {
					go func(tg string) {
						took, err := sickProbe(tg, 45*time.Second)
						kind := "clear"
						if tg == onion {
							kind = "onion"
						}
						res := "ok"
						if err != nil {
							res = err.Error()
						} else if _, had := firstOK.LoadOrStore(kind, true); !had {
							lg.f(t, "%s: FIRST %s ok %s after the phase began", phase, kind, time.Since(start).Round(time.Second))
						}
						lg.f(t, "%s probe %s %s in %s", phase, kind, res, took.Round(100*time.Millisecond))
					}(tg)
				}
				select {
				case <-ctx.Done():
					return
				case <-time.After(10 * time.Second):
				}
				lg.mu.Lock()
				lg.f(t, "%s circuits 10s: launched %d built %d failed %d %v %v", phase, lg.launched, lg.built, lg.failed, lg.reasons, lg.hops)
				lg.launched, lg.built, lg.failed = 0, 0, 0
				lg.reasons, lg.hops = map[string]int{}, map[string]int{}
				lg.mu.Unlock()
			}
		}()
	}

	// both probes working before anything goes wrong
	probes("0 well")
	up := time.Now()
	for time.Since(up) < 5*time.Minute {
		_, e1 := sickProbe(clear, 45*time.Second)
		_, e2 := sickProbe(onion, 60*time.Second)
		if e1 == nil && e2 == nil {
			break
		}
		time.Sleep(5 * time.Second)
	}
	plane.busiest()
	time.Sleep(30 * time.Second)
	stopProbe()
	guard, n := plane.busiest()
	var guardFP string
	{
		kv, err := cc.GetInfo("entry-guards")
		if err == nil && len(kv) > 0 {
			for _, line := range strings.Split(kv[0].Val, "\n") {
				f := strings.Fields(line)
				if len(f) == 0 {
					continue
				}
				fp := strings.TrimPrefix(strings.SplitN(f[0], "~", 2)[0], "$")
				ns, err := cc.GetInfo("ns/id/" + fp)
				if err != nil || len(ns) == 0 {
					continue
				}
				host, _, _ := net.SplitHostPort(guard)
				if strings.Contains(ns[0].Val, " "+host+" ") {
					guardFP = fp
				}
			}
		}
	}
	t.Logf("guard: %s carried %d bytes in 30 s, fingerprint known %t", "["+short(guardFP)+"]", n, guardFP != "")

	plane.setSick(guard, mode)
	probes("A sick")
	time.Sleep(sickPhase("A", 5*time.Minute))
	stopProbe()

	if os.Getenv("HALO_SICK_SKIPB") == "" {
		lg.f(t, "B: DisableNetwork 1 then 0, the guard still sick")
		cc.SetConf(control.KeyVals("DisableNetwork", "1")...)
		time.Sleep(500 * time.Millisecond)
		cc.SetConf(control.KeyVals("DisableNetwork", "0")...)
		probes("B bounced")
		time.Sleep(sickPhase("B", 2*time.Minute))
		stopProbe()
	}

	if guardFP != "" {
		lg.f(t, "C: ExcludeNodes the guard, still sick")
		if err := cc.SetConf(control.KeyVals("ExcludeNodes", "$"+guardFP)...); err != nil {
			lg.f(t, "C: setconf: %v", err)
		}
		probes("C excluded")
		time.Sleep(sickPhase("C", 3*time.Minute))
		stopProbe()
	}

	lg.f(t, "D: the guard well again, the exclusion gone")
	plane.setSick(guard, 0)
	cc.ResetConf(control.KeyVals("ExcludeNodes", "")...)
	probes("D well")
	time.Sleep(sickPhase("D", 4*time.Minute))
	stopProbe()

	if os.Getenv("HALO_SICK_SKIPE") != "" {
		return
	}
	lg.f(t, "E: SIGNAL NEWNYM")
	cc.Signal("NEWNYM")
	probes("E newnym")
	time.Sleep(sickPhase("E", 2*time.Minute))
	stopProbe()
}
