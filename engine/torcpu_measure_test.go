// SPDX-License-Identifier: GPL-3.0-or-later
//go:build linux

package main

// what an idle tor costs in cpu while the app holds its streams open: the
// real tor with the app's arguments, n streams held through its socks port
// as the relay runners hold theirs, then the process's cpu seconds per
// minute. slow and on the network, so only on request:
//
//	HALO_TORCPU_MEASURE=1 TC_N=400 TC_CAP=12 TC_SETTLE=72 TC_MAX=3 \
//	  go test -run TestMeasureTorCPU -v -timeout 30m .
//
// TC_N streams (200), each a websocket to a relay. TC_TARGET exit (the
// relays by name, over exits), onion (our onion relay) or mix. TC_NAMES
// each (a socks name per stream, a circuit each, as the batches have) or
// one. TC_CAP dials waiting at once, as the tor line holds them (0: all at
// once, as 0.6.3 dialled). TC_SETTLE 5 s steps to wait for the streams to
// open (24). TC_MIN idle minutes measured (3). TC_ARGS more tor arguments,
// | separated. TC_MAX: fail when the last minute costs more cpu seconds
// than this. one run per process.

import (
	"context"
	"fmt"
	"net/http"
	"os"
	"path/filepath"
	"sort"
	"strconv"
	"strings"
	"sync"
	"sync/atomic"
	"syscall"
	"testing"
	"time"

	ws "github.com/coder/websocket"
	"github.com/cretz/bine/tor"
	"golang.org/x/net/proxy"
)

func cpuSecs() float64 {
	var ru syscall.Rusage
	syscall.Getrusage(syscall.RUSAGE_SELF, &ru)
	return float64(ru.Utime.Sec+ru.Stime.Sec) + float64(ru.Utime.Usec+ru.Stime.Usec)/1e6
}

// the busiest threads of this process, cpu seconds each
func busiestThreads(k int) string {
	ents, _ := os.ReadDir("/proc/self/task")
	type th struct {
		name string
		s    float64
	}
	var all []th
	for _, e := range ents {
		b, err := os.ReadFile(filepath.Join("/proc/self/task", e.Name(), "stat"))
		if err != nil {
			continue
		}
		s := string(b)
		r := strings.LastIndexByte(s, ')')
		l := strings.IndexByte(s, '(')
		f := strings.Fields(s[r+2:])
		if len(f) < 13 {
			continue
		}
		ut, _ := strconv.ParseFloat(f[11], 64)
		st, _ := strconv.ParseFloat(f[12], 64)
		all = append(all, th{s[l+1:r] + "/" + e.Name(), (ut + st) / 100})
	}
	sort.Slice(all, func(i, j int) bool { return all[i].s > all[j].s })
	var out []string
	for i := 0; i < k && i < len(all); i++ {
		out = append(out, fmt.Sprintf("%s=%.1f", all[i].name, all[i].s))
	}
	return strings.Join(out, " ")
}

func TestMeasureTorCPU(t *testing.T) {
	if os.Getenv("HALO_TORCPU_MEASURE") == "" {
		t.Skip("HALO_TORCPU_MEASURE not set")
	}
	envInt := func(k string, d int) int {
		if v, err := strconv.Atoi(os.Getenv(k)); err == nil && v >= 0 {
			return v
		}
		return d
	}
	n, mins := envInt("TC_N", 200), envInt("TC_MIN", 3)
	target := os.Getenv("TC_TARGET")
	if target == "" {
		target = "exit"
	}
	names := os.Getenv("TC_NAMES")
	if names == "" {
		names = "each"
	}
	dir, err := os.MkdirTemp("", "halo-torcpu-")
	if err != nil {
		t.Fatal(err)
	}
	defer os.RemoveAll(dir)
	if c := os.Getenv("FS_TORCACHE"); c != "" {
		os.MkdirAll(filepath.Join(dir, "tor"), 0o700)
		for _, f := range []string{"cached-certs", "cached-microdesc-consensus", "cached-microdescs", "cached-microdescs.new", "state"} {
			if b, err := os.ReadFile(filepath.Join(c, f)); err == nil {
				os.WriteFile(filepath.Join(dir, "tor", f), b, 0o600)
			}
		}
	}
	args := torArgs()
	if a := strings.Split(os.Getenv("TC_ARGS"), "|"); os.Getenv("TC_ARGS") != "" {
		args = append(args, a...)
	}
	t.Logf("tor args: %v", args)
	c0 := cpuSecs()
	tr, err := tor.Start(nil, &tor.StartConf{
		ProcessCreator: libtorCreator{},
		DataDir:        filepath.Join(dir, "tor"),
		ExtraArgs:      args,
	})
	if err != nil {
		t.Fatal(err)
	}
	defer tr.Close()
	ctx, cancel := context.WithTimeout(context.Background(), 5*time.Minute)
	defer cancel()
	if err := tr.EnableNetwork(ctx, true); err != nil {
		t.Fatal(err)
	}
	t.Logf("bootstrapped, cpu %.1f s", cpuSecs()-c0)
	info, err := tr.Control.GetInfo("net/listeners/socks")
	if err != nil || len(info) == 0 {
		t.Fatal(err)
	}
	socks := strings.Trim(strings.Fields(info[0].Val)[0], `"`)

	targets := map[string][]string{
		"exit":  {"nos.lol:443", "relay.primal.net:443", "nostr.mom:443", "nostr.oxtr.dev:443", "relay.kryfo.app:443"},
		"onion": {"z4waup3c6j6gknkjba72cqjjuffhgg6gtgqfu3vetzcvgoluvr42srid.onion:80"},
	}
	targets["mix"] = append(append([]string{}, targets["exit"]...), targets["onion"]...)
	tg := targets[target]
	// TC_CAP: at most this many dials waiting on tor at once, as the tor
	// line holds them (0: all at once, as 0.6.3 dials)
	var gate chan struct{}
	if c := envInt("TC_CAP", 0); c > 0 {
		gate = make(chan struct{}, c)
	}
	var open, redials, fails atomic.Int64
	stop := make(chan struct{})
	var wg sync.WaitGroup
	hold := func(i int) {
		defer wg.Done()
		name := "one"
		if names == "each" {
			name = fmt.Sprintf("s%d", i)
		}
		d, _ := proxy.SOCKS5("tcp", socks, &proxy.Auth{User: name, Password: name}, proxy.Direct)
		for first := true; ; first = false {
			select {
			case <-stop:
				return
			default:
			}
			if !first {
				redials.Add(1)
			}
			if gate != nil {
				gate <- struct{}{}
			}
			// a websocket held open as a relay socket is: tls, the upgrade,
			// a ping a minute. a bare tcp stream is closed by the far end
			// within seconds and only measures redials
			dctx, dcancel := context.WithTimeout(context.Background(), 45*time.Second)
			hc := &http.Client{Transport: &http.Transport{DialContext: d.(proxy.ContextDialer).DialContext}}
			u := "wss://" + strings.TrimSuffix(tg[i%len(tg)], ":443")
			if strings.HasSuffix(tg[i%len(tg)], ".onion:80") {
				u = "ws://" + tg[i%len(tg)]
			}
			c, _, err := ws.Dial(dctx, u, &ws.DialOptions{HTTPClient: hc})
			dcancel()
			if gate != nil {
				<-gate
			}
			if err != nil {
				fails.Add(1)
				select {
				case <-stop:
					return
				case <-time.After(10 * time.Second):
				}
				continue
			}
			open.Add(1)
			done := make(chan struct{})
			go func() {
				for {
					if _, _, err := c.Read(context.Background()); err != nil {
						break
					}
				}
				close(done)
			}()
			tick := time.NewTicker(time.Minute)
		held:
			for {
				select {
				case <-stop:
					c.CloseNow()
					tick.Stop()
					open.Add(-1)
					return
				case <-done:
					break held
				case <-tick.C:
					pctx, pc := context.WithTimeout(context.Background(), 30*time.Second)
					c.Ping(pctx)
					pc()
				}
			}
			tick.Stop()
			c.CloseNow()
			open.Add(-1)
		}
	}
	for i := 0; i < n; i++ {
		wg.Add(1)
		go hold(i)
	}
	// the streams settle as the app's do after a start
	for w := 0; w < envInt("TC_SETTLE", 24) && open.Load() < int64(n); w++ {
		time.Sleep(5 * time.Second)
	}
	t.Logf("settled: open %d of %d, fails %d, cpu so far %.1f s", open.Load(), n, fails.Load(), cpuSecs()-c0)
	// the last minute is the one judged: by then the streams are in and
	// tor is idle, or it never settles
	var last float64
	for m := 0; m < mins; m++ {
		a := cpuSecs()
		time.Sleep(time.Minute)
		d := cpuSecs() - a
		last = d
		circs, _ := tr.Control.GetInfo("circuit-status")
		nc := 0
		if len(circs) > 0 {
			nc = strings.Count(circs[0].Val, "\n") + 1
		}
		t.Logf("minute %d: cpu %.2f s, open %d, redials %d, fails %d, circuits %d, threads %s",
			m+1, d, open.Load(), redials.Load(), fails.Load(), nc, busiestThreads(3))
	}
	close(stop)
	if max, err := strconv.ParseFloat(os.Getenv("TC_MAX"), 64); err == nil && last > max {
		t.Fatalf("the last idle minute cost %.2f cpu seconds, more than %.2f", last, max)
	}
}
