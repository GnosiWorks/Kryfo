// SPDX-License-Identifier: GPL-3.0-or-later
//go:build loadtest

package main

// the tor load test: private, every socket through a tor stand-in that
// jams the way a guard path does, our two stores behind their onions and
// the first one's clearnet name, the real relay-live behind each. one
// phone with LT_N contacts, the same addresses and backlog as
// TestLoadRelay (its seeded store is used again).
//
//	scripts/loadtest-tor.sh [-e ref] [-n 500,2000]
//
// phases:
//  1. cold start: every address in. then a settle, and the streams through
//     tor counted by where they go.
//  2. guard jam: every stream cut, and for LT_JAM_S (60) seconds tor builds
//     at most 32 circuits at a time, each taking LT_JAM_MS (8000) ms; what
//     waits past that waits in tor, as a client's pending circuits do.
//     then tor is well again and one wrap goes to every address: all in
//     within the bound (120 s at 500, 300 s at 2,000) of the jam's end.
//
// measured per phase: stream connects asked of tor (all, peak in one
// second, peak in ten), streams open at most, process cpu, open fds and
// goroutines at most. a redial wave is the peak connects; a jam the app
// feeds is connects that never finish.

import (
	"bufio"
	"bytes"
	"context"
	"encoding/hex"
	"encoding/json"
	"fmt"
	"io"
	"log"
	"math/rand"
	"net"
	"net/http"
	"os"
	"os/exec"
	"path/filepath"
	"runtime"
	"strconv"
	"strings"
	"sync"
	"sync/atomic"
	"syscall"
	"testing"
	"time"

	"fiatjaf.com/nostr"
	nostr2 "github.com/nbd-wtf/go-nostr"
)

// a tor stand-in with a guard that can jam, onions routed to local ports
type ltJamTor struct {
	ln    net.Listener
	route map[string]string
	errs  atomic.Int64

	mu      sync.Mutex
	clients map[net.Conn]string
	// the socks name each open stream came under: tor isolates by it, so
	// the names to one onion are the circuits a real tor builds to it
	users map[net.Conn]string
	// connects asked per second, since the counter was reset
	perSec  map[int64]int
	askedBy map[string]int
	asked   int
	done    int
	failed  int
	open    int
	peak    int

	jam      atomic.Bool
	jamDelay time.Duration
	// a stalled tor: a stream asked is taken and never answered
	hole atomic.Bool
	// circuits being built while jammed
	pending chan struct{}
	// circ: a new socks name to an onion pays a circuit's build first, as
	// a real tor's new rendezvous does (TestRotationCosts: p50 ~3 s, p90
	// ~10 s). names: when each name last had a stream, for what is new
	circ    atomic.Bool
	names   map[string]time.Time
	circNew int
	circSec map[int64]int
	// new circuits by where
	circBy map[string]int
	secs    map[int64]ltChildSec
}

// a name with no stream for this long builds a new circuit: tor keeps no
// idle onion circuit to come back to (TestRotationCosts, 90 s)
const ltCircIdle = 90 * time.Second

// a circuit's build to an onion, drawn as measured: mostly 2-4.5 s, one in
// five 4.5-12 s
func ltCircDraw() time.Duration {
	if rand.Intn(5) == 0 {
		return 4500*time.Millisecond + time.Duration(rand.Int63n(int64(7500*time.Millisecond)))
	}
	return 2*time.Second + time.Duration(rand.Int63n(int64(2500*time.Millisecond)))
}

func (s *ltJamTor) serve(c net.Conn) {
	defer c.Close()
	br := bufio.NewReader(c)
	read := func(n int) []byte {
		b := make([]byte, n)
		if _, err := io.ReadFull(br, b); err != nil {
			return nil
		}
		return b
	}
	h := read(2)
	if h == nil || h[0] != 5 {
		return
	}
	methods := read(int(h[1]))
	user := ""
	if bytes.IndexByte(methods, 2) >= 0 {
		c.Write([]byte{5, 2})
		v := read(2)
		if v == nil {
			return
		}
		u := read(int(v[1]))
		if u == nil {
			return
		}
		user = string(u)
		pl := read(1)
		if pl == nil || read(int(pl[0])) == nil {
			return
		}
		c.Write([]byte{1, 0})
	} else {
		c.Write([]byte{5, 0})
	}
	req := read(4)
	if req == nil {
		return
	}
	var host string
	switch req[3] {
	case 1:
		host = net.IP(read(4)).String()
	case 3:
		l := read(1)
		if l == nil {
			return
		}
		host = string(read(int(l[0])))
	case 4:
		host = net.IP(read(16)).String()
	}
	p := read(2)
	if p == nil {
		return
	}
	target := net.JoinHostPort(host, strconv.Itoa(int(p[0])<<8|int(p[1])))
	kind := "clearnet"
	if to, ok := s.route[host]; ok {
		target, kind = to, host[:6]
	}
	s.mu.Lock()
	s.asked++
	now := time.Now()
	s.perSec[now.Unix()]++
	if s.askedBy == nil {
		s.askedBy = map[string]int{}
	}
	s.askedBy[kind]++
	// a new circuit: a name new to this onion, or idle past ltCircIdle
	newCirc := false
	if kind != "clearnet" {
		if s.names == nil {
			s.names = map[string]time.Time{}
		}
		nk := user + " " + kind
		if at, ok := s.names[nk]; !ok || now.Sub(at) > ltCircIdle {
			newCirc = true
			s.circNew++
			if s.circBy == nil {
				s.circBy = map[string]int{}
			}
			s.circBy[kind]++
			if s.circSec == nil {
				s.circSec = map[int64]int{}
			}
			s.circSec[now.Unix()]++
		}
		s.names[nk] = now
	}
	s.mu.Unlock()
	if newCirc && s.circ.Load() && !s.hole.Load() {
		time.Sleep(ltCircDraw())
	}
	if s.hole.Load() {
		s.mu.Lock()
		s.clients[c] = "held"
		s.mu.Unlock()
		io.Copy(io.Discard, br)
		s.mu.Lock()
		delete(s.clients, c)
		s.mu.Unlock()
		return
	}
	if s.jam.Load() {
		// a circuit through a jammed guard: one of tor's pending slots, for
		// as long as the guard takes
		s.pending <- struct{}{}
		time.Sleep(s.jamDelay/2 + time.Duration(rand.Int63n(int64(s.jamDelay))))
		<-s.pending
	}
	dial0 := time.Now()
	up, err := net.DialTimeout("tcp", target, 5*time.Second)
	if kind != "clearnet" || strings.HasPrefix(target, "127.0.0.1:") {
		s.noteSec(dial0, time.Since(dial0), 0)
	}
	if err != nil {
		s.mu.Lock()
		s.failed++
		s.mu.Unlock()
		c.Write([]byte{5, 5, 0, 1, 0, 0, 0, 0, 0, 0})
		return
	}
	defer up.Close()
	if _, err := c.Write([]byte{5, 0, 0, 1, 0, 0, 0, 0, 0, 0}); err != nil {
		return
	}
	s.mu.Lock()
	s.done++
	s.open++
	s.peak = max(s.peak, s.open)
	s.clients[c] = kind
	if s.users == nil {
		s.users = map[net.Conn]string{}
	}
	s.users[c] = user
	s.mu.Unlock()
	defer func() {
		s.mu.Lock()
		s.open--
		delete(s.clients, c)
		delete(s.users, c)
		if kind != "clearnet" && s.names != nil {
			s.names[user+" "+kind] = time.Now()
		}
		s.mu.Unlock()
	}()
	// the relay's first byte after the phone's first: its upgrade, the
	// accept as the relay's own loop takes it
	var sent atomic.Int64
	fin := make(chan struct{}, 2)
	go func() { io.Copy(&ltFirstW{w: up, at: &sent}, br); fin <- struct{}{} }()
	go func() {
		buf := make([]byte, 32<<10)
		n, err := up.Read(buf)
		if n > 0 {
			if at := sent.Load(); at > 0 {
				s.noteSec(time.Unix(0, at), 0, time.Since(time.Unix(0, at)))
			}
			if _, werr := c.Write(buf[:n]); werr != nil {
				err = werr
			}
		}
		if err == nil {
			io.Copy(c, up)
		}
		fin <- struct{}{}
	}()
	<-fin
}

// stamps the first write through it
type ltFirstW struct {
	w  io.Writer
	at *atomic.Int64
}

func (f *ltFirstW) Write(b []byte) (int, error) {
	if f.at.Load() == 0 {
		f.at.Store(time.Now().UnixNano())
	}
	return f.w.Write(b)
}

// per second: the worst connect to a relay, the worst wait for its first
// byte, streams begun
type ltChildSec struct {
	TCP, First time.Duration
	N          int
}

func (s *ltJamTor) noteSec(at time.Time, tcp, first time.Duration) {
	s.mu.Lock()
	defer s.mu.Unlock()
	if s.secs == nil {
		s.secs = map[int64]ltChildSec{}
	}
	v := s.secs[at.Unix()]
	v.TCP, v.First = max(v.TCP, tcp), max(v.First, first)
	if tcp > 0 {
		v.N++
	}
	s.secs[at.Unix()] = v
}

func (s *ltJamTor) takeSecs() map[int64]ltChildSec {
	s.mu.Lock()
	defer s.mu.Unlock()
	v := s.secs
	s.secs = nil
	return v
}

// every stream drops, as when the guard connection goes
func (s *ltJamTor) cut() {
	s.mu.Lock()
	defer s.mu.Unlock()
	for c := range s.clients {
		c.Close()
	}
}

// streams open now, by where they go
func (s *ltJamTor) byKind() map[string]int {
	s.mu.Lock()
	defer s.mu.Unlock()
	out := map[string]int{}
	names := map[string]map[string]bool{}
	for c, k := range s.clients {
		out[k]++
		if names[k] == nil {
			names[k] = map[string]bool{}
		}
		names[k][s.users[c]] = true
	}
	// "circuits <kind>": the socks names open to it, a real tor's circuits
	for k, n := range names {
		if k != "held" {
			out["circuits "+k] = len(n)
		}
	}
	return out
}

// the stand-in in a process of its own: two of the three descriptors a
// stream holds are its, and this one may hold 4,096 at most
type ltJamChild struct {
	cmd  *exec.Cmd
	sock int
	ctl  string
	ms   time.Duration
}

func startLtJamChild(t *testing.T, route map[string]string) *ltJamChild {
	ctlPort, sockPort := freePort(t), freePort(t)
	var rs []string
	for k, v := range route {
		rs = append(rs, k+"="+v)
	}
	cmd := exec.Command(os.Args[0], "-test.run=^TestLtJamChild$")
	cmd.Env = append(os.Environ(), "LT_JAM_CHILD=1", "LT_JAM_CTL="+strconv.Itoa(ctlPort),
		"LT_JAM_SOCKS="+strconv.Itoa(sockPort), "LT_JAM_ROUTE="+strings.Join(rs, ","))
	cmd.Stdout, cmd.Stderr = os.Stderr, os.Stderr
	if err := cmd.Start(); err != nil {
		t.Fatal(err)
	}
	t.Cleanup(func() { cmd.Process.Kill(); cmd.Wait() })
	c := &ltJamChild{cmd: cmd, sock: sockPort, ctl: "http://127.0.0.1:" + strconv.Itoa(ctlPort), ms: time.Duration(ltEnv("LT_JAM_MS", 8000)) * time.Millisecond}
	for i := 0; ; i++ {
		if _, err := http.Get(c.ctl + "/kind"); err == nil {
			break
		}
		if i > 100 {
			t.Fatal("the tor stand-in did not start")
		}
		time.Sleep(100 * time.Millisecond)
	}
	return c
}

func (c *ltJamChild) port() int { return c.sock }

// the stand-in can run out of descriptors under an app that keeps too many
// sockets: a call to it gives up instead of holding the test
var ltCtl = &http.Client{Timeout: 10 * time.Second}

func (c *ltJamChild) get(path string, out any) {
	r, err := ltCtl.Get(c.ctl + path)
	if err != nil {
		return
	}
	defer r.Body.Close()
	if out != nil {
		json.NewDecoder(r.Body).Decode(out)
	}
}

func (c *ltJamChild) setJam(on bool) {
	if on {
		c.get("/jam?on=1", nil)
	} else {
		c.get("/jam?on=0", nil)
	}
}
func (c *ltJamChild) cut() { c.get("/cut", nil) }
func (c *ltJamChild) setHole(on bool) {
	if on {
		c.get("/hole?on=1", nil)
	} else {
		c.get("/hole?on=0", nil)
	}
}
func (c *ltJamChild) setCirc(on bool) {
	if on {
		c.get("/circ?on=1", nil)
	} else {
		c.get("/circ?on=0", nil)
	}
}
func (c *ltJamChild) byKind() map[string]int {
	m := map[string]int{}
	c.get("/kind", &m)
	return m
}
func (c *ltJamChild) take() ltTorTally {
	var v ltTorTally
	c.get("/take", &v)
	return v
}

// the stand-in's own process, started by startLtJamChild
func TestLtJamChild(t *testing.T) {
	if os.Getenv("LT_JAM_CHILD") == "" {
		t.Skip("the tor stand-in's process only")
	}
	route := map[string]string{}
	for _, kv := range strings.Split(os.Getenv("LT_JAM_ROUTE"), ",") {
		if k, v, ok := strings.Cut(kv, "="); ok {
			route[k] = v
		}
	}
	ln, err := net.Listen("tcp", "127.0.0.1:"+os.Getenv("LT_JAM_SOCKS"))
	if err != nil {
		t.Fatal(err)
	}
	s := &ltJamTor{ln: ln, route: route, clients: map[net.Conn]string{}, perSec: map[int64]int{},
		jamDelay: time.Duration(ltEnv("LT_JAM_MS", 8000)) * time.Millisecond, pending: make(chan struct{}, 32)}
	go ltAccept(ln, &s.errs, s.serve)
	mux := http.NewServeMux()
	mux.HandleFunc("/jam", func(w http.ResponseWriter, r *http.Request) { s.jam.Store(r.URL.Query().Get("on") == "1") })
	mux.HandleFunc("/hole", func(w http.ResponseWriter, r *http.Request) { s.hole.Store(r.URL.Query().Get("on") == "1") })
	mux.HandleFunc("/cut", func(w http.ResponseWriter, r *http.Request) { s.cut() })
	mux.HandleFunc("/circ", func(w http.ResponseWriter, r *http.Request) { s.circ.Store(r.URL.Query().Get("on") == "1") })
	mux.HandleFunc("/kind", func(w http.ResponseWriter, r *http.Request) { json.NewEncoder(w).Encode(s.byKind()) })
	mux.HandleFunc("/secs", func(w http.ResponseWriter, r *http.Request) { json.NewEncoder(w).Encode(s.takeSecs()) })
	mux.HandleFunc("/take", func(w http.ResponseWriter, r *http.Request) { json.NewEncoder(w).Encode(s.take()) })
	http.ListenAndServe("127.0.0.1:"+os.Getenv("LT_JAM_CTL"), mux)
}

type ltTorTally struct {
	Asked, Done, Failed, Peak, Peak1, Peak10 int
	Kinds                                    map[string]int
	// new circuits to onions, and the most in any 60 s, and by where
	Circ, Circ60 int
	CircBy       map[string]int
}

func (s *ltJamTor) take() ltTorTally {
	s.mu.Lock()
	defer s.mu.Unlock()
	v := ltTorTally{Asked: s.asked, Done: s.done, Failed: s.failed, Peak: s.peak, Kinds: s.askedBy}
	s.askedBy = map[string]int{}
	for sec, n := range s.perSec {
		v.Peak1 = max(v.Peak1, n)
		w := 0
		for i := int64(0); i < 10; i++ {
			w += s.perSec[sec+i]
		}
		v.Peak10 = max(v.Peak10, w)
	}
	v.Circ, v.CircBy = s.circNew, s.circBy
	s.circBy = map[string]int{}
	for sec := range s.circSec {
		w := 0
		for i := int64(0); i < 60; i++ {
			w += s.circSec[sec+i]
		}
		v.Circ60 = max(v.Circ60, w)
	}
	s.asked, s.done, s.failed, s.peak = 0, 0, 0, s.open
	s.perSec = map[int64]int{}
	s.circNew, s.circSec = 0, map[int64]int{}
	return v
}

// this process's cpu time
func ltCPU() time.Duration {
	var ru syscall.Rusage
	syscall.Getrusage(syscall.RUSAGE_SELF, &ru)
	return time.Duration(ru.Utime.Nano() + ru.Stime.Nano())
}

func ltFDs() int {
	es, _ := os.ReadDir("/proc/self/fd")
	return len(es)
}

// the most fds and goroutines seen while it runs
type ltPeaks struct {
	fds, gor atomic.Int64
}

func (p *ltPeaks) watch(ctx context.Context) {
	for {
		select {
		case <-ctx.Done():
			return
		case <-time.After(time.Second):
		}
		if n := int64(ltFDs()); n > p.fds.Load() {
			p.fds.Store(n)
		}
		if n := int64(runtime.NumGoroutine()); n > p.gor.Load() {
			p.gor.Store(n)
		}
	}
}

func (p *ltPeaks) take() (fds, gor int64) { return p.fds.Swap(0), p.gor.Swap(0) }

// a public relay's onion for the stand-in: its kind there is "public"
const ltPublicOnion = "publicrelayaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa.onion"

func TestLoadTor(t *testing.T) {
	bin := os.Getenv("LT_RELAY_BIN")
	if bin == "" {
		t.Skip("LT_RELAY_BIN not set")
	}
	n := ltEnv("LT_N", 500)
	// LT_GROUP: a group of that many members, none of them a contact, on
	// today's per-member fan-out: a pairwise address each, batched as a
	// contact's
	group := ltEnv("LT_GROUP", 0)
	jamFor := time.Duration(ltEnv("LT_JAM_S", 60)) * time.Second
	within := 120 * time.Second
	if n > 500 {
		within = 300 * time.Second
	}
	logPath := filepath.Join(t.TempDir(), "engine.log")
	if p := os.Getenv("LT_OUT"); p != "" {
		logPath = strings.TrimSuffix(p, ".txt") + ".engine.log"
	}
	logFile, err := os.Create(logPath)
	if err != nil {
		t.Fatal(err)
	}
	logBuf := bufio.NewWriterSize(logFile, 1<<20)
	elog := &ltLog{w: logBuf, hits: map[string]int{}}
	log.SetOutput(elog)
	defer func() {
		log.SetOutput(os.Stderr)
		elog.mu.Lock()
		logBuf.Flush()
		elog.mu.Unlock()
		logFile.Close()
	}()

	r1 := newLtRelay(t, "relay1", bin, 0)
	r2 := newLtRelay(t, "relay2", bin, 0)
	// straight to the relays, past their fronts: three descriptors a
	// socket in this process, under the 4,096 it may hold at 2,000 contacts
	route := map[string]string{
		ownOnionHost:    strings.TrimPrefix(r1.direct(), "ws://"),
		secondOnionHost: strings.TrimPrefix(r2.direct(), "ws://"),
	}
	// a relay not ours in the list, as the app's (LT_PUBLIC=0: none)
	pub := ltEnv("LT_PUBLIC", 1) == 1
	var r3 *ltRelay
	if pub {
		r3 = newLtRelay(t, "public", bin, 0)
		route[ltPublicOnion] = strings.TrimPrefix(r3.direct(), "ws://")
	}
	tr := startLtJamChild(t, route)
	ltUse(t, tr.port(), r1.direct(), r2.direct())
	transportMode.Store(modePrivate)
	// private's list: our stores' onions, the first one's clearnet name
	urls := []string{"ws://" + ownOnionHost, "ws://" + secondOnionHost, r1.direct()}
	if pub {
		urls = append(urls, "ws://"+ltPublicOnion)
	}
	setRelays(urls)
	ltProd(t)
	freshInbox(t)
	freshBatches(t)

	var report []string
	note := func(f string, a ...any) {
		s := fmt.Sprintf(f, a...)
		report = append(report, s)
		t.Log(s)
	}
	fail := func(f string, a ...any) {
		note("FAIL "+f, a...)
		t.Fail()
	}
	note("n=%d private relay=%s jam=%s jam circuits %s within=%s", n, bin, jamFor, tr.ms, within)
	// LT_NOHEAL=1: the route watch as dev-062 has it, none of torhealth's steps
	if os.Getenv("LT_NOHEAL") == "1" {
		torStallFails, onionStuckFails = 1<<30, 1<<30
		torHungDials = 1 << 30
		note("torhealth steps off (dev-062's route watch)")
	}

	// the same addresses and backlog as TestLoadRelay
	me := testMain()
	var addrs []ltAddr
	type start struct {
		key string
		run func(ctx context.Context)
	}
	var starts []start
	hiddenOf := map[string]bool{}
	var contactPeers []xid
	// the soak's picks: each address's peer, receive address and kind
	type ltWho struct {
		peer xid
		rcv  string
		kind string
		make func(t *testing.T, body string, at time.Time) nostr.Event
	}
	var whos []ltWho
	for i := 0; i < n; i++ {
		p := ltXid("contact " + strconv.Itoa(i))
		// LT_HIDDEN=0: no hidden chats
		hidden := i%20 == 7 && ltEnv("LT_HIDDEN", 1) == 1
		ph := hex.EncodeToString(p.pub[:])
		contactPeers = append(contactPeers, p)
		hiddenOf[ph] = hidden
		kind := "contact"
		if hidden {
			kind = "hidden"
		}
		mk := func(t *testing.T, body string, at time.Time) nostr.Event {
			return wrapToAt(t, p, me.pub, body, at)
		}
		addrs = append(addrs, ltAddr{kind: kind, tor: true, make: mk})
		whos = append(whos, ltWho{peer: p, kind: kind, make: mk})
	}
	for i := 0; i < group; i++ {
		p := ltXid("group member " + strconv.Itoa(i))
		contactPeers = append(contactPeers, p)
		mk := func(t *testing.T, body string, at time.Time) nostr.Event {
			return wrapToAt(t, p, me.pub, body, at)
		}
		addrs = append(addrs, ltAddr{kind: "group", tor: true, make: mk})
		whos = append(whos, ltWho{peer: p, kind: "group", make: mk})
	}
	for i := range whos {
		_, rcv, err := nip17RcvAddressAs(me, whos[i].peer.pub)
		if err != nil {
			t.Fatal(err)
		}
		whos[i].rcv = rcv
	}
	rk := ltXid("room")
	lane := roomLane(hex.EncodeToString(rk.pub[:]))
	for i := 0; i < 49; i++ {
		rp := ltXid("member " + strconv.Itoa(i))
		_, rcv, err := nip17RcvAddressAs(rk, rp.pub)
		if err != nil {
			t.Fatal(err)
		}
		key := roomSubKey(rk, hex.EncodeToString(rp.pub[:]))
		addrs = append(addrs, ltAddr{kind: "room", tor: true, make: func(t *testing.T, body string, at time.Time) nostr.Event {
			return wrapToAt(t, rp, rk.pub, body, at)
		}})
		starts = append(starts, start{key, func(ctx context.Context) {
			nostrSubscribeRunnerFn(shareOn(ctx, "room"), lane, key, rcv, func(gw nostr2.Event) (string, error) {
				return nip17UnwrapAs(rk, rp.pub, gw)
			})
		}})
	}
	fcSk, fcPk, err := nip17FirstContactKeysAs(me, 0)
	if err != nil {
		t.Fatal(err)
	}
	addrs = append(addrs, ltAddr{kind: "fc", tor: true, make: func(t *testing.T, body string, at time.Time) nostr.Event {
		return openerTo(t, newXid(t), fcPk, body)
	}})
	starts = append(starts, start{"firstcontact", func(ctx context.Context) {
		nostrSubscribeRunnerFc(ctx, "firstcontact", fcSk, fcPk)
	}})

	now := time.Now()
	var seqN atomic.Int64
	mark := func() string { return "LT:" + strconv.FormatInt(seqN.Add(1), 10) }
	var want []string
	var jobs []func() nostr.Event
	kindOf := map[string]string{}
	rng := rand.New(rand.NewSource(1))
	back := func() time.Time { return now.Add(-time.Duration(rng.Int63n(int64(36 * time.Hour)))) }
	for i, a := range addrs {
		k := 1
		switch {
		case a.kind == "room":
			k = 20
		case a.kind == "fc":
			k = 1000
		case a.kind == "group":
			k = 1
		case i%20 == 3:
			k = 2000
		case i%5 == 1:
			k = 100 + rng.Intn(201)
		}
		for j := 0; j < k; j++ {
			// the stamp drawn here, in TestLoadRelay's order, so the
			// markers are the seeded store's
			m, at := mark(), back()
			kindOf[m] = a.kind
			want = append(want, m)
			jobs = append(jobs, func() nostr.Event { return a.make(t, m, at) })
		}
	}
	cacheName := "lt-" + strconv.Itoa(n) + "-v1"
	if group > 0 {
		cacheName = "lt-" + strconv.Itoa(n) + "-g" + strconv.Itoa(group) + "-v1"
	}
	cache := filepath.Join(os.Getenv("LT_CACHE"), cacheName)
	if os.Getenv("LT_CACHE") == "" {
		cache = ""
	}
	if st, err := os.Stat(filepath.Join(cache, "data")); cache != "" && err == nil && time.Since(st.ModTime()) < 24*time.Hour {
		note("seed: %d wraps from %s", len(jobs), cache)
	} else {
		t0 := time.Now()
		evs := ltWraps(t, jobs)
		r1.start()
		ltSeed(t, evs, r1.direct())
		r1.kill()
		note("seed: %d wraps stored in %s", len(evs), time.Since(t0).Round(time.Second))
		if cache != "" {
			os.RemoveAll(cache)
			os.MkdirAll(cache, 0o700)
			if out, err := exec.Command("cp", "-a", filepath.Join(r1.dir, "data"), cache+"/").CombinedOutput(); err != nil {
				t.Fatalf("cache: %v %s", err, out)
			}
		} else {
			cache = r1.dir
		}
	}
	jobs = nil
	for _, r := range []*ltRelay{r1, r2} {
		if filepath.Join(cache, "data") != filepath.Join(r.dir, "data") {
			os.RemoveAll(filepath.Join(r.dir, "data"))
			if out, err := exec.Command("cp", "-a", filepath.Join(cache, "data"), r.dir+"/").CombinedOutput(); err != nil {
				t.Fatalf("copy: %v %s", err, out)
			}
		}
		r.start()
		r.selfCheck(t)
	}
	// the relay not ours starts empty
	if r3 != nil {
		r3.start()
	}

	ctx, cancel := context.WithCancel(context.Background())
	defer cancel()
	in := &ltInbox{seen: map[string]time.Time{}}
	go in.poll(ctx)
	peaks := &ltPeaks{}
	go peaks.watch(ctx)

	bound := within
	waitIn := func(phase string, from time.Time, marks []string) {
		within := bound
		end := from.Add(within)
		for {
			left := in.missing(marks)
			if left == 0 {
				note("%s: all %d in after %s", phase, len(marks), time.Since(from).Round(100*time.Millisecond))
				return
			}
			if time.Now().After(end) {
				by := map[string]int{}
				in.mu.Lock()
				for _, m := range marks {
					if _, ok := in.seen[m]; !ok {
						by[kindOf[m]]++
					}
				}
				in.mu.Unlock()
				fail("%s: %d of %d not in after %s %v", phase, left, len(marks), within, by)
				for time.Now().Before(end.Add(within)) && in.missing(marks) > 0 {
					time.Sleep(time.Second)
				}
				note("%s: %d still not in after twice the bound", phase, in.missing(marks))
				return
			}
			time.Sleep(200 * time.Millisecond)
		}
	}
	cpu0, wall0 := ltCPU(), time.Now()
	// 20 in a second after the jam and the stall: the test's own bounce
	// redials 16-17 there on every engine since 0a88c0cdd (the a/b rerun)
	waveLimit := map[string][2]int{"2a while jammed": {8, 40}, "2b after the jam": {20, 120}, "3 stall": {20, 120}}
	tally := func(phase string) {
		v := tr.take()
		fds, gor := peaks.take()
		cpu, wall := ltCPU()-cpu0, time.Since(wall0)
		cpu0, wall0 = ltCPU(), time.Now()
		note("%s: tor connects %d (%d through, %d failed), peak %d in 1 s, %d in 10 s; streams open at most %d", phase, v.Asked, v.Done, v.Failed, v.Peak1, v.Peak10, v.Peak)
		note("%s: tor connects by where: %v", phase, v.Kinds)
		// a redial wave: while the guard is jammed every connect is a
		// circuit on it, after it the backlog must not come at once.
		// hotfix-0611 asked 148 in 10 s while jammed
		if lim, ok := waveLimit[phase]; ok && (v.Peak1 > lim[0] || v.Peak10 > lim[1]) {
			fail("%s: a redial wave, %d connects in 1 s and %d in 10 s (at most %d and %d)", phase, v.Peak1, v.Peak10, lim[0], lim[1])
		}
		note("%s: cpu %.0f s over %.0f s (%.0f%% of a core, the relays apart); fds at most %d, goroutines at most %d",
			phase, cpu.Seconds(), wall.Seconds(), 100*cpu.Seconds()/wall.Seconds(), fds, gor)
		for _, r := range []*ltRelay{r1, r2} {
			// past the fronts these two are not seen; the engine log's are
			rl, tm, cut := r.rateLimited.Swap(0), r.tooMany.Swap(0), r.cut.Swap(0)
			s := fmt.Sprintf("%s: %s %d rate-limited, %d too many subs, peak rss %d MB",
				phase, r.name, rl, tm, r.peakKB.Load()>>10)
			if rl > 0 || tm > 0 || cut > 0 {
				fail("%s", s)
			} else {
				note("%s", s)
			}
		}
		elog.mu.Lock()
		note("%s: engine log: %v", phase, elog.hits)
		clear(elog.hits)
		elog.mu.Unlock()
	}
	someOf := func(every int) (marks []string, evs []nostr.Event) {
		var js []func() nostr.Event
		for i, a := range addrs {
			if i%every == 0 {
				m := mark()
				kindOf[m] = a.kind
				js = append(js, func() nostr.Event { return a.make(t, m, time.Now()) })
				marks = append(marks, m)
			}
		}
		return marks, ltWraps(t, js)
	}

	// 1: cold start
	t1 := time.Now()
	for i, p := range contactPeers {
		ph := hex.EncodeToString(p.pub[:])
		if r := nostrSubscribeAs(mainIdent, ph, false, hiddenOf[ph]); r != "ok" {
			t.Fatalf("contact %d: %s", i, r)
		}
	}
	for _, s := range starts {
		startSub(s.key, s.run)
	}
	waitIn("1 cold start", t1, want)
	time.Sleep(60 * time.Second)
	settled := tr.byKind()
	note("1 cold start: streams through tor after a minute's settle, by where: %v", settled)
	// the stand-in's own process lagged (its counts read 0 while the engine
	// was carrying): nothing this run says of streams is true, so it is void
	if len(settled) == 0 {
		note("VOID: the tor stand-in's counts read 0 after phase 1, its process lagged; run again")
		if p := os.Getenv("LT_OUT"); p != "" {
			os.WriteFile(p, []byte(strings.Join(report, "\n")+"\n"), 0o644)
		}
		t.Skip("void run")
	}
	{
		live, rotated, _ := rotCounts()
		note("1 cold start: units on our relays live %d, rotated %d, round %s", live, rotated, ltRotRound())
	}
	tally("1 cold start")
	if mins := ltEnv("LT_SOAK", 0); mins > 0 {
		ltSoak(t, ltSoakIn{tr: tr, in: in, note: note, fail: fail, mark: mark,
			r1: r1, r2: r2, r3: r3, pub: pub, mins: mins, whos: func() (out []ltSoakWho) {
				for _, w := range whos {
					out = append(out, ltSoakWho{peer: w.peer, rcv: w.rcv, kind: w.kind, make: w.make})
				}
				return out
			}(), sendP95: time.Duration(ltEnv("LT_SEND_P95_MS", 0)) * time.Millisecond})
		cancel()
		if p := os.Getenv("LT_OUT"); p != "" {
			os.WriteFile(p, []byte(strings.Join(report, "\n")+"\n"), 0o644)
		}
		return
	}
	// a rotated unit reads at its visit: the bound is at least its worst
	// gap and a minute for the visit and the catch-up
	if w := ltRotRound()*115/100 + time.Minute; w > bound {
		note("bound %s: the rotation's round %s past the cap", w.Round(time.Second), ltRotRound().Round(time.Second))
		bound = w
	}

	// 2: the guard jams
	tr.setJam(true)
	tr.cut()
	t2 := time.Now()
	time.Sleep(jamFor)
	note("2 jam: streams open at the jam's end, by where: %v", tr.byKind())
	tr.setJam(false)
	tally("2a while jammed")
	t2b := time.Now()
	marks, evs := someOf(1)
	ltSeed(t, evs, r1.direct(), r2.direct())
	waitIn("2 jam over, every address", t2b, marks)
	note("2 jam: %s from the jam's start", time.Since(t2).Round(time.Second))
	time.Sleep(30 * time.Second)
	note("2 jam: streams through tor after the settle, by where: %v", tr.byKind())
	tally("2b after the jam")

	// 3: tor stalls, the redmi's spell: every stream cut, every new one
	// taken and never answered, until a bounce. the route watch decides
	// the bounce (its seam here cuts and heals the stand-in, as a bounce
	// that gets new guard connections does). LT_NOHEAL=1: without the
	// stall rule, as dev-062 decides
	if os.Getenv("LT_STALL") != "0" {
		statusMu.Lock()
		torStatus, bootstrapPct = "reachable", 100
		statusMu.Unlock()
		routeNoteOK()
		var bounceAt atomic.Int64
		t3 := time.Now()
		// LT_STICKY=1: the guard stays bad across the bounce, as on a real
		// tor (TOR-BULLETPROOF run 1 phase B): the bounce cuts what was
		// open, and tor finds the next guard by itself 2 min later
		sticky := os.Getenv("LT_STICKY") == "1"
		rescueBounce = func(why string) {
			if !bounceAt.CompareAndSwap(0, time.Now().UnixNano()) {
				return
			}
			note("3 stall: bounce (%s) %s after the stall began, sticky %t", why, time.Since(t3).Round(time.Second), sticky)
			routeBump()
			tr.cut()
			if sticky {
				time.AfterFunc(2*time.Minute, func() { tr.setHole(false) })
			} else {
				tr.setHole(false)
			}
			relayClearBenches()
			kickRelays()
		}
		defer func() { rescueBounce = func(why string) { reconnectTorFor(why) } }()
		startRouteWatch()
		tr.setHole(true)
		tr.cut()
		// the cut must take before the clock means anything: the stand-in's
		// control can lag at 2,000
		for i := 0; ; i++ {
			open := 0
			for k, n := range tr.byKind() {
				if k != "held" {
					open += n
				}
			}
			if open == 0 {
				break
			}
			if i >= 30 {
				fail("3 stall: %d streams still open after the cut", open)
				break
			}
			tr.cut()
			time.Sleep(time.Second)
		}
		t3 = time.Now()
		// the pill as the app reads it, every second
		var notOK, okBefore atomic.Int64
		var firstIn, okAgain atomic.Int64
		pctx, pstop := context.WithCancel(ctx)
		go func() {
			for pctx.Err() == nil {
				time.Sleep(time.Second)
				ok := routeOK()
				if !ok {
					notOK.Add(1)
				} else if bounceAt.Load() == 0 && time.Since(t3) > 30*time.Second {
					okBefore.Add(1)
				}
				if ok && firstIn.Load() != 0 && okAgain.Load() == 0 {
					okAgain.Store(time.Now().UnixNano())
				}
			}
		}()
		marks, evs := someOf(10)
		ltSeed(t, evs, r1.direct(), r2.direct())
		bound = 15 * time.Minute
		go func() {
			for pctx.Err() == nil && firstIn.Load() == 0 {
				if in.missing(marks) < len(marks) {
					firstIn.Store(time.Now().UnixNano())
				}
				time.Sleep(200 * time.Millisecond)
			}
		}()
		waitIn("3 stall, every tenth address", t3, marks)
		pstop()
		if f := firstIn.Load(); f != 0 {
			note("3 stall: first message in %s after the stall began", time.Duration(f-t3.UnixNano()).Round(100*time.Millisecond))
		}
		if a := okAgain.Load(); a != 0 {
			note("3 stall: pill ready %s after the first message", time.Duration(a-firstIn.Load()).Round(100*time.Millisecond))
		}
		note("3 stall: pill not ready %d s; ready while stalled (past 30 s, before the bounce) %d s", notOK.Load(), okBefore.Load())
		tally("3 stall")
	}
	cancel()

	if p := os.Getenv("LT_OUT"); p != "" {
		os.WriteFile(p, []byte(strings.Join(report, "\n")+"\n"), 0o644)
	}
}
