// SPDX-License-Identifier: GPL-3.0-or-later
//go:build loadtest

package main

// the relay load test: the real relay-live binary, its real limits, a temp
// data dir on 127.0.0.1, and the engine's real runners on fast, one phone
// with many contacts. how to run it before a release: scripts/loadtest.sh
// (it builds the relays and runs this). by hand:
//
//	LT_RELAY_BIN=/path/to/relay-live LT_N=500 go test -tags loadtest \
//	    -run TestLoadRelay -v -timeout 60m .
//
// LT_N contacts (500), LT_OUT a file for the summary, LT_LAG_MS a delay on
// every read through the relays' fronts (0; 300 is about tor's).
//
// what it does, in phases, all while the app's poll takes the inbox:
//  1. cold start: every runner up, the backlog seeded before: a fifth of
//     the contacts with 100-300 wraps, one in twenty with 2,000, the rest
//     one; 5% hidden chats; one 50 member room (49 addresses on one
//     socket, 20 wraps each); a first-contact inbox with 1,000 openers and
//     two new ones a second for the whole run.
//  2. the reboot: relay 1 killed with -9; one wrap per tenth of the
//     contacts while it is down (to relay 2 only, as a send then goes);
//     relay 1 started again on the same data; then one wrap for every
//     address to relay 1 only, so each must listen there again.
//  3. tor failing: every tor lane (hidden chats, the room, first contact)
//     dials a socks port that hangs up, for 90 s, while direct contacts
//     get wraps; then tor back and one wrap per tor-lane address.
//
// green: no relayDown (the app's banner rule, 20 s with no row usable)
// while a direct route works; no "rate-limited:" from a relay; no
// subscription refused as too many; everything in within 120 s (500) /
// 300 s (2,000) of each phase's start; no socket closed by a relay outside
// its kill; each relay's peak rss under 512 MB.

import (
	"bufio"
	"bytes"
	"context"
	"crypto/sha256"
	"encoding/hex"
	"encoding/json"
	"errors"
	"fmt"
	"io"
	"log"
	"math/rand"
	"net"
	"os"
	"os/exec"
	"path/filepath"
	"runtime"
	"runtime/pprof"
	"strconv"
	"strings"
	"sync"
	"sync/atomic"
	"syscall"
	"testing"
	"time"

	"fiatjaf.com/nostr"
	ws "github.com/coder/websocket"
	"github.com/cretz/bine/tor"
	nostr2 "github.com/nbd-wtf/go-nostr"
	"golang.org/x/crypto/curve25519"
)

func ltEnv(k string, d int) int {
	if v, err := strconv.Atoi(os.Getenv(k)); err == nil {
		return v
	}
	return d
}

// one relay-live process behind a front of ours on a fixed port: the front
// stays while the process is killed and started again, counts what the
// relay closed first, and reads the relay's answers for refusals
type ltRelay struct {
	t     *testing.T
	name  string
	bin   string
	dir   string
	port  int
	front net.Listener
	lag   time.Duration

	mu    sync.Mutex
	cmd   *exec.Cmd
	conns map[net.Conn]bool

	down        atomic.Bool
	accepted    atomic.Int64
	cut         atomic.Int64
	rateLimited atomic.Int64
	tooMany     atomic.Int64
	peakKB      atomic.Int64
	acceptErrs  atomic.Int64
	// bytes through the front: from the phone, and to it
	upB, downB atomic.Int64
}

func freePort(t *testing.T) int {
	ln, err := net.Listen("tcp", "127.0.0.1:0")
	if err != nil {
		t.Fatal(err)
	}
	defer ln.Close()
	return ln.Addr().(*net.TCPAddr).Port
}

func newLtRelay(t *testing.T, name, bin string, lag time.Duration) *ltRelay {
	r := &ltRelay{t: t, name: name, bin: bin, dir: t.TempDir(), port: freePort(t), lag: lag, conns: map[net.Conn]bool{}}
	if err := os.MkdirAll(filepath.Join(r.dir, "data"), 0o700); err != nil {
		t.Fatal(err)
	}
	ln, err := net.Listen("tcp", "127.0.0.1:0")
	if err != nil {
		t.Fatal(err)
	}
	r.front = ln
	go ltAccept(ln, &r.acceptErrs, r.pipe)
	go r.watchRSS()
	t.Cleanup(func() {
		r.down.Store(true)
		ln.Close()
		r.stop()
	})
	return r
}

func (r *ltRelay) url() string    { return "ws://" + r.front.Addr().String() }
func (r *ltRelay) direct() string { return "ws://127.0.0.1:" + strconv.Itoa(r.port) }

func (r *ltRelay) start() {
	cmd := exec.Command(r.bin)
	cmd.Dir = r.dir
	cmd.Env = append(os.Environ(), "RELAY_ADDR=127.0.0.1:"+strconv.Itoa(r.port))
	out, _ := os.OpenFile(filepath.Join(r.dir, "relay.out"), os.O_CREATE|os.O_WRONLY|os.O_APPEND, 0o600)
	cmd.Stdout, cmd.Stderr = out, out
	if err := cmd.Start(); err != nil {
		r.t.Fatal(err)
	}
	r.mu.Lock()
	r.cmd = cmd
	r.mu.Unlock()
	for end := time.Now().Add(30 * time.Second); ; {
		c, err := net.DialTimeout("tcp", "127.0.0.1:"+strconv.Itoa(r.port), time.Second)
		if err == nil {
			c.Close()
			break
		}
		if time.Now().After(end) {
			r.t.Fatalf("%s did not start", r.name)
		}
		time.Sleep(50 * time.Millisecond)
	}
	r.down.Store(false)
}

// kill -9, as a box that loses power
func (r *ltRelay) kill() {
	r.down.Store(true)
	r.stop()
}

func (r *ltRelay) stop() {
	r.mu.Lock()
	cmd := r.cmd
	r.cmd = nil
	r.mu.Unlock()
	if cmd == nil {
		return
	}
	r.readRSS(cmd.Process.Pid)
	cmd.Process.Signal(syscall.SIGKILL)
	cmd.Wait()
}

func (r *ltRelay) readRSS(pid int) {
	b, err := os.ReadFile(fmt.Sprintf("/proc/%d/status", pid))
	if err != nil {
		return
	}
	for _, l := range strings.Split(string(b), "\n") {
		if strings.HasPrefix(l, "VmHWM:") {
			kb, _ := strconv.ParseInt(strings.Fields(l)[1], 10, 64)
			for {
				old := r.peakKB.Load()
				if kb <= old || r.peakKB.CompareAndSwap(old, kb) {
					break
				}
			}
		}
	}
}

func (r *ltRelay) watchRSS() {
	for {
		time.Sleep(time.Second)
		r.mu.Lock()
		cmd := r.cmd
		r.mu.Unlock()
		if cmd != nil {
			r.readRSS(cmd.Process.Pid)
		}
		select {
		case <-r.t.Context().Done():
			return
		default:
		}
	}
}

func (r *ltRelay) pipe(c net.Conn) {
	defer c.Close()
	up, err := net.DialTimeout("tcp", "127.0.0.1:"+strconv.Itoa(r.port), 3*time.Second)
	if err != nil {
		return
	}
	defer up.Close()
	r.accepted.Add(1)
	clientGone := make(chan struct{})
	go func() {
		r.copy(up, c, false)
		close(clientGone)
		up.Close()
	}()
	r.copy(c, up, true)
	select {
	case <-clientGone:
	default:
		// the relay closed first. a kill or the test's end is no cut
		if !r.down.Load() {
			r.cut.Add(1)
		}
	}
}

// the relay's answers are plain text frames: a refusal shows as its prefix
func (r *ltRelay) copy(dst io.Writer, src io.Reader, fromRelay bool) {
	buf := make([]byte, 32<<10)
	var tail []byte
	for {
		n, err := src.Read(buf)
		if n > 0 {
			if r.lag > 0 {
				time.Sleep(r.lag)
			}
			if fromRelay {
				scan := append(tail, buf[:n]...)
				r.rateLimited.Add(int64(bytes.Count(scan, []byte(`"rate-limited:`))))
				r.tooMany.Add(int64(bytes.Count(scan, []byte(`too many open subscriptions`))))
				k := min(len(scan), 40)
				tail = append([]byte(nil), scan[len(scan)-k:]...)
				// what the tail holds was counted: only a split one can match again
				if bytes.Contains(tail, []byte(`"rate-limited:`)) || bytes.Contains(tail, []byte(`too many open subscriptions`)) {
					tail = nil
				}
			}
			if fromRelay {
				r.downB.Add(int64(n))
			} else {
				r.upB.Add(int64(n))
			}
			if _, werr := dst.Write(buf[:n]); werr != nil {
				return
			}
		}
		if err != nil {
			return
		}
	}
}

// the front must see a relay's refusals, or a clean count proves nothing:
// a burst of limit 0 reqs on one socket, past any burst a relay allows
func (r *ltRelay) selfCheck(t *testing.T) {
	ctx, cancel := context.WithTimeout(context.Background(), 30*time.Second)
	defer cancel()
	c, _, err := ws.Dial(ctx, r.url(), nil)
	if err != nil {
		t.Fatal(err)
	}
	defer c.CloseNow()
	const k = 450
	p := strings.Repeat("ab", 32)
	for i := 0; i < k; i++ {
		req := fmt.Sprintf(`["REQ","c%d",{"kinds":[1059],"#p":["%s"],"limit":0}]`, i, p)
		if err := c.Write(ctx, ws.MessageText, []byte(req)); err != nil {
			t.Fatal(err)
		}
	}
	for got := 0; got < k; got++ {
		if _, _, err := c.Read(ctx); err != nil {
			break
		}
	}
	c.Close(ws.StatusNormalClosure, "")
	time.Sleep(300 * time.Millisecond)
	rl, tm := r.rateLimited.Swap(0), r.tooMany.Swap(0)
	if rl == 0 {
		t.Fatalf("%s: the front saw no refusal in %d reqs on one socket", r.name, k)
	}
	t.Logf("%s self-check: %d rate-limited, %d too many subs in a burst of %d", r.name, rl, tm, k)
	r.accepted.Store(0)
	r.cut.Store(0)
}

// tor for the tor lanes: a socks5 server of its own that takes any name,
// as tor does, and dials the target straight. while failing it hangs up at
// once. not the shared socks stand-in behind a second port: that cost two
// more descriptors per tor socket, and at 2,000 contacts the test process
// ran out of them (ulimit 4096), its listeners stopped and every tor lane
// with them
type ltTor struct {
	ln         net.Listener
	failing    atomic.Bool
	acceptErrs atomic.Int64

	mu      sync.Mutex
	clients map[net.Conn]bool
}

func newLtTor(t *testing.T) *ltTor {
	ln, err := net.Listen("tcp", "127.0.0.1:0")
	if err != nil {
		t.Fatal(err)
	}
	s := &ltTor{ln: ln, clients: map[net.Conn]bool{}}
	t.Cleanup(func() { ln.Close() })
	go ltAccept(ln, &s.acceptErrs, s.serve)
	return s
}

// an accept loop that waits out a full descriptor table instead of ending
func ltAccept(ln net.Listener, errs *atomic.Int64, serve func(net.Conn)) {
	for {
		c, err := ln.Accept()
		if err != nil {
			if errors.Is(err, net.ErrClosed) {
				return
			}
			errs.Add(1)
			time.Sleep(20 * time.Millisecond)
			continue
		}
		go serve(c)
	}
}

func (s *ltTor) serve(c net.Conn) {
	defer c.Close()
	if s.failing.Load() {
		return
	}
	s.mu.Lock()
	s.clients[c] = true
	s.mu.Unlock()
	defer func() {
		s.mu.Lock()
		delete(s.clients, c)
		s.mu.Unlock()
	}()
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
	if bytes.IndexByte(methods, 2) >= 0 {
		c.Write([]byte{5, 2})
		v := read(2)
		if v == nil || read(int(v[1])) == nil {
			return
		}
		pl := read(1)
		if pl == nil {
			return
		}
		read(int(pl[0]))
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
	up, err := net.DialTimeout("tcp", net.JoinHostPort(host, strconv.Itoa(int(p[0])<<8|int(p[1]))), 5*time.Second)
	if err != nil {
		c.Write([]byte{5, 5, 0, 1, 0, 0, 0, 0, 0, 0})
		return
	}
	defer up.Close()
	c.Write([]byte{5, 0, 0, 1, 0, 0, 0, 0, 0, 0})
	done := make(chan struct{}, 2)
	go func() { io.Copy(up, br); done <- struct{}{} }()
	go func() { io.Copy(c, up); done <- struct{}{} }()
	<-done
}

// every stream through it drops, as tor does when its guard goes
func (s *ltTor) cut() {
	s.mu.Lock()
	defer s.mu.Unlock()
	for c := range s.clients {
		c.Close()
	}
}

func (s *ltTor) port() int { return s.ln.Addr().(*net.TCPAddr).Port }

// the engine pointed at the two relays' fronts on fast, tor at port
func ltUse(t *testing.T, torPort int, own, second string) {
	quietValidBack(t)
	dir := t.TempDir()
	mu.Lock()
	oldNode, oldPriv, oldPub := torNode, myXPriv, myXPub
	torNode = &tor.Tor{}
	mu.Unlock()
	oldMode := currentMode()
	oldPin := atomic.LoadInt32(&pinnedSocks)
	oldDir := savedDataDir()
	oldHost, oldSecond := ownRelayHost.get(), secondRelayHost.get()
	t.Cleanup(func() {
		runnersGone(t)
		mu.Lock()
		torNode = oldNode
		setMainForTest(oldPriv, oldPub)
		mu.Unlock()
		transportMode.Store(oldMode)
		atomic.StoreInt32(&pinnedSocks, oldPin)
		setSavedDataDir(oldDir)
		ownRelayHost.put(oldHost)
		secondRelayHost.put(oldSecond)
		otherFirstHosts.Clear()
		clearTestHosts.Clear()
		setBackups(nil)
		nostrResetClient()
		relayClearBenches()
	})
	liveReset()
	wakeReset()
	setBackups(nil)
	topupForget()
	relayMsClear()
	otherFirstHosts.Clear()
	clearTestHosts.Clear()
	transportMode.Store(modeBalanced)
	atomic.StoreInt32(&pinnedSocks, int32(torPort))
	nostrResetClient()
	relayClearBenches()
	relayEverOK.Clear()
	setSavedDataDir(dir)
	ownRelayHost.put(strings.TrimPrefix(own, "ws://"))
	secondRelayHost.put(strings.TrimPrefix(second, "ws://"))
	setRelays([]string{own, second})
	me := ltXid("me")
	mu.Lock()
	setMainForTest(me.priv, me.pub)
	mu.Unlock()
}

// wraps put on a relay straight, past its front, many sockets side by side,
// each under the relay's burst of events. one more try for what was turned
// away; what is turned away again fails the test with the relay's words
func ltSeed(t *testing.T, evs []nostr.Event, urls ...string) {
	for _, u := range urls {
		left := ltSeedOnce(evs, u)
		if len(left) > 0 {
			time.Sleep(2 * time.Second)
			left2 := ltSeedOnce(left, u)
			if len(left2) > 0 {
				t.Fatalf("seeding %s: %d of %d wraps not taken (first: %v)", u, len(left2), len(evs), ltFirstErr.Load())
			}
		}
	}
}

var ltFirstErr atomic.Value

func ltSeedOnce(evs []nostr.Event, u string) []nostr.Event {
	const perSocket = 400
	var mu sync.Mutex
	var left []nostr.Event
	var wg sync.WaitGroup
	jobs := make(chan []nostr.Event)
	for w := 0; w < 16; w++ {
		wg.Add(1)
		go func() {
			defer wg.Done()
			for part := range jobs {
				ctx, cancel := context.WithTimeout(context.Background(), 5*time.Minute)
				r, err := nostr.RelayConnect(ctx, u, nostr.RelayOptions{})
				if err != nil {
					ltFirstErr.CompareAndSwap(nil, err.Error())
					mu.Lock()
					left = append(left, part...)
					mu.Unlock()
					cancel()
					continue
				}
				for _, ev := range part {
					if err := r.Publish(ctx, ev); err != nil {
						ltFirstErr.CompareAndSwap(nil, err.Error())
						mu.Lock()
						left = append(left, ev)
						mu.Unlock()
					}
				}
				r.Close()
				cancel()
			}
		}()
	}
	for i := 0; i < len(evs); i += perSocket {
		jobs <- evs[i:min(i+perSocket, len(evs))]
	}
	close(jobs)
	wg.Wait()
	return left
}

// keys from a name: the same phone, contacts and room in every run, so a
// seeded store can be used again
func ltXid(name string) xid {
	var id xid
	id.priv = sha256.Sum256([]byte("kryfo loadtest " + name))
	curve25519.ScalarBaseMult(&id.pub, &id.priv)
	return id
}

// what the app took from the inbox, by the marker in each body
type ltInbox struct {
	mu   sync.Mutex
	seen map[string]time.Time
}

func (in *ltInbox) poll(ctx context.Context) {
	for {
		select {
		case <-ctx.Done():
			return
		case <-time.After(250 * time.Millisecond):
		}
		for {
			raw := nostrPoll()
			if raw == "" {
				break
			}
			var b struct {
				K string `json:"k"`
				M []struct {
					C string `json:"c"`
				} `json:"m"`
			}
			if err := json.Unmarshal([]byte(raw), &b); err != nil {
				break
			}
			now := time.Now()
			in.mu.Lock()
			for _, e := range b.M {
				if i := strings.Index(e.C, "LT:"); i >= 0 {
					m := e.C[i:]
					if j := strings.IndexAny(m, " \"|"); j > 0 {
						m = m[:j]
					}
					if _, ok := in.seen[m]; !ok {
						in.seen[m] = now
					}
				}
			}
			in.mu.Unlock()
			nostrAck(b.K, "")
		}
	}
}

func (in *ltInbox) missing(want []string) int {
	in.mu.Lock()
	defer in.mu.Unlock()
	n := 0
	for _, m := range want {
		if _, ok := in.seen[m]; !ok {
			n++
		}
	}
	return n
}

// the engine's log, counted
type ltLog struct {
	mu   sync.Mutex
	w    io.Writer
	hits map[string]int
}

var ltLogWatch = []string{"keeps the old req budget", "refused the subscription", "too many open files", "database is locked", "is gone, publishing on a new one"}

func (l *ltLog) Write(p []byte) (int, error) {
	l.mu.Lock()
	defer l.mu.Unlock()
	for _, k := range ltLogWatch {
		l.hits[k] += bytes.Count(p, []byte(k))
	}
	return l.w.Write(p)
}

// the app's banner rule (state_route.dart _noteRelayHealth): on fast, down
// once no row of ours has no fails and no bench, shown after 20 s
type ltBanner struct {
	mu       sync.Mutex
	since    time.Time
	longest  time.Duration
	episodes int
	shown    int
}

func (b *ltBanner) watch(ctx context.Context) {
	for {
		select {
		case <-ctx.Done():
			return
		case <-time.After(time.Second):
		}
		usable := false
		for _, r := range transportSnapshot().Relays {
			if !r.Backup && r.Fails == 0 && !r.Benched {
				usable = true
			}
		}
		now := time.Now()
		b.mu.Lock()
		if usable {
			if !b.since.IsZero() {
				d := now.Sub(b.since)
				b.longest = max(b.longest, d)
				if d >= 20*time.Second {
					b.shown++
				}
			}
			b.since = time.Time{}
		} else if b.since.IsZero() {
			b.since = now
			b.episodes++
		}
		b.mu.Unlock()
	}
}

func (b *ltBanner) take() (episodes, shown int, longest time.Duration) {
	b.mu.Lock()
	defer b.mu.Unlock()
	if !b.since.IsZero() {
		d := time.Since(b.since)
		b.longest = max(b.longest, d)
		if d >= 20*time.Second {
			b.shown++
		}
		b.since = time.Now()
	}
	episodes, shown, longest = b.episodes, b.shown, b.longest
	b.episodes, b.shown, b.longest = 0, 0, 0
	return
}

// one address the phone listens on, and how a wrap to it is made
type ltAddr struct {
	kind string // contact, hidden, room, fc
	tor  bool
	make func(t *testing.T, body string, at time.Time) nostr.Event
}

// wraps made side by side: the crypto is most of the seeding time
func ltWraps(t *testing.T, jobs []func() nostr.Event) []nostr.Event {
	out := make([]nostr.Event, len(jobs))
	var next atomic.Int64
	var wg sync.WaitGroup
	for w := 0; w < runtime.NumCPU(); w++ {
		wg.Add(1)
		go func() {
			defer wg.Done()
			for {
				i := int(next.Add(1)) - 1
				if i >= len(jobs) {
					return
				}
				out[i] = jobs[i]()
			}
		}()
	}
	wg.Wait()
	return out
}

func TestLoadRelay(t *testing.T) {
	bin := os.Getenv("LT_RELAY_BIN")
	if bin == "" {
		t.Skip("LT_RELAY_BIN not set")
	}
	n := ltEnv("LT_N", 500)
	lag := time.Duration(ltEnv("LT_LAG_MS", 0)) * time.Millisecond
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

	r1 := newLtRelay(t, "relay1", bin, lag)
	r2 := newLtRelay(t, "relay2", bin, lag)
	tr := newLtTor(t)
	ltUse(t, tr.port(), r1.url(), r2.url())
	// the package's TestMain turns the start's turns and the dial pace off
	// for the unit tests: a phone has them, so this test does too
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
	note("n=%d relay=%s lag=%s within=%s", n, bin, lag, within)

	// the phone's addresses
	me := testMain()
	var addrs []ltAddr
	type start struct {
		key string
		run func(ctx context.Context)
	}
	var starts []start
	var hiddenPeers []string
	hiddenOf := map[string]bool{}
	var contactPeers []xid
	for i := 0; i < n; i++ {
		p := ltXid("contact " + strconv.Itoa(i))
		hidden := i%20 == 7
		ph := hex.EncodeToString(p.pub[:])
		contactPeers = append(contactPeers, p)
		hiddenOf[ph] = hidden
		if hidden {
			hiddenPeers = append(hiddenPeers, ph)
		}
		kind := "contact"
		if hidden {
			kind = "hidden"
		}
		addrs = append(addrs, ltAddr{kind: kind, tor: hidden, make: func(t *testing.T, body string, at time.Time) nostr.Event {
			return wrapToAt(t, p, me.pub, body, at)
		}})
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
	fcAddr := ltAddr{kind: "fc", tor: true, make: func(t *testing.T, body string, at time.Time) nostr.Event {
		return openerTo(t, newXid(t), fcPk, body)
	}}
	addrs = append(addrs, fcAddr)
	starts = append(starts, start{"firstcontact", func(ctx context.Context) {
		nostrSubscribeRunnerFc(ctx, "firstcontact", fcSk, fcPk)
	}})

	// the backlog
	now := time.Now()
	var seqN atomic.Int64
	mark := func() string { return "LT:" + strconv.FormatInt(seqN.Add(1), 10) }
	var kindMu sync.Mutex
	kindOf := map[string]string{}
	markAs := func(kind string) string {
		m := mark()
		kindMu.Lock()
		kindOf[m] = kind
		kindMu.Unlock()
		return m
	}
	var want []string
	var jobs []func() nostr.Event
	add := func(a ltAddr, at time.Time) string {
		m := markAs(a.kind)
		jobs = append(jobs, func() nostr.Event { return a.make(t, m, at) })
		return m
	}
	rng := rand.New(rand.NewSource(1))
	back := func() time.Time { return now.Add(-time.Duration(rng.Int63n(int64(36 * time.Hour)))) }
	for i, a := range addrs {
		k := 1
		switch {
		case a.kind == "room":
			k = 20
		case a.kind == "fc":
			k = 1000
		case i%20 == 3:
			k = 2000
		case i%5 == 1:
			k = 100 + rng.Intn(201)
		}
		for j := 0; j < k; j++ {
			want = append(want, add(a, back()))
		}
	}
	// a store seeded for this size within a day is used again: the keys and
	// the markers are the same in every run. sqlite with sync=full takes a
	// few hundred wraps a second here, so 2,000 contacts seed for a while
	cache := filepath.Join(os.Getenv("LT_CACHE"), "lt-"+strconv.Itoa(n)+"-v1")
	if os.Getenv("LT_CACHE") == "" {
		cache = ""
	}
	if st, err := os.Stat(filepath.Join(cache, "data")); cache != "" && err == nil && time.Since(st.ModTime()) < 24*time.Hour {
		note("seed: %d wraps from %s", len(jobs), cache)
	} else {
		t0 := time.Now()
		evs := ltWraps(t, jobs)
		note("seed: %d wraps made in %s", len(evs), time.Since(t0).Round(time.Second))
		t0 = time.Now()
		r1.start()
		ltSeed(t, evs, r1.direct())
		r1.kill()
		note("seed: stored in %s", time.Since(t0).Round(time.Second))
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

	// the app: its poll, the banner, a busy first-contact inbox
	ctx, cancel := context.WithCancel(context.Background())
	defer cancel()
	in := &ltInbox{seen: map[string]time.Time{}}
	go in.poll(ctx)
	banner := &ltBanner{}
	go banner.watch(ctx)
	var fcMu sync.Mutex
	var fcWant []string
	go func() {
		for {
			select {
			case <-ctx.Done():
				return
			case <-time.After(500 * time.Millisecond):
			}
			m := markAs("fc")
			fcMu.Lock()
			fcWant = append(fcWant, m)
			fcMu.Unlock()
			ev := openerTo(t, newXid(t), fcPk, m)
			// a sender's phone, as it does: both relays, one may be down
			for _, u := range []string{r1.direct(), r2.direct()} {
				c, cancel := context.WithTimeout(ctx, 5*time.Second)
				if r, err := nostr.RelayConnect(c, u, nostr.RelayOptions{}); err == nil {
					r.Publish(c, ev)
					r.Close()
				}
				cancel()
			}
		}
	}()
	fcSent := func() []string {
		fcMu.Lock()
		defer fcMu.Unlock()
		return append([]string(nil), fcWant...)
	}

	// waits for every marker, fails past the bound
	waitIn := func(phase string, from time.Time, marks []string) {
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
				kindMu.Lock()
				for _, m := range marks {
					if _, ok := in.seen[m]; !ok {
						by[kindOf[m]]++
					}
				}
				kindMu.Unlock()
				in.mu.Unlock()
				fail("%s: %d of %d not in after %s %v", phase, left, len(marks), within, by)
				// where the runners wait, for the miss
				if p := os.Getenv("LT_OUT"); p != "" {
					if f, err := os.Create(strings.TrimSuffix(p, ".txt") + ".stacks-" + strings.Fields(phase)[0] + ".txt"); err == nil {
						pprof.Lookup("goroutine").WriteTo(f, 1)
						f.Close()
					}
				}
				return
			}
			time.Sleep(200 * time.Millisecond)
		}
	}
	tally := func(phase string) {
		ep, shown, longest := banner.take()
		if shown > 0 {
			fail("%s: relayDown shown %d times, longest %s (%d spells with no row usable)", phase, shown, longest.Round(time.Second), ep)
		} else {
			note("%s: no relayDown (%d short spells with no row usable, longest %s)", phase, ep, longest.Round(time.Second))
		}
		for _, r := range []*ltRelay{r1, r2} {
			rl, tm, cut := r.rateLimited.Swap(0), r.tooMany.Swap(0), r.cut.Swap(0)
			s := fmt.Sprintf("%s: %s %d sockets, %d rate-limited, %d too many subs, %d cut by the relay, peak rss %d MB, front accept errors %d",
				phase, r.name, r.accepted.Swap(0), rl, tm, cut, r.peakKB.Load()>>10, r.acceptErrs.Swap(0))
			if rl > 0 || tm > 0 || cut > 0 {
				fail("%s", s)
			} else {
				note("%s", s)
			}
		}
		note("%s: tor stand-in accept errors %d", phase, tr.acceptErrs.Swap(0))
		elog.mu.Lock()
		note("%s: engine log: %v", phase, elog.hits)
		clear(elog.hits)
		elog.mu.Unlock()
	}
	publish := func(evs []nostr.Event, rs ...*ltRelay) {
		var urls []string
		for _, r := range rs {
			urls = append(urls, r.direct())
		}
		ltSeed(t, evs, urls...)
	}
	someOf := func(kind func(ltAddr) bool, every int) (marks []string, evs []nostr.Event) {
		var js []func() nostr.Event
		for i, a := range addrs {
			if kind(a) && i%every == 0 {
				m := markAs(a.kind)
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
	tally("1 cold start")

	// LT_IDLE_S: the phone at rest with every socket up (the redmi on fast:
	// 159 sockets to our stores), what it sends and gets a second, then a
	// photo in slices from one contact and how fast it comes
	if idle := ltEnv("LT_IDLE_S", 0); idle > 0 {
		time.Sleep(30 * time.Second)
		for _, r := range []*ltRelay{r1, r2} {
			r.upB.Store(0)
			r.downB.Store(0)
		}
		elog.mu.Lock()
		clear(elog.hits)
		elog.mu.Unlock()
		socks := liveSockets()
		time.Sleep(time.Duration(idle) * time.Second)
		up := r1.upB.Load() + r2.upB.Load()
		down := r1.downB.Load() + r2.downB.Load()
		note("idle %d s, %d sockets: up %.0f B/s, down %.0f B/s (%.1f up a socket a second)",
			idle, socks, float64(up)/float64(idle), float64(down)/float64(idle), float64(up)/float64(idle)/float64(max(socks, 1)))
		// a 4.6 MB photo: 375 slices of 12288 bytes, base64 in a wrap each,
		// on the sender's two stores at once
		slices := ltEnv("LT_SLICES", 375)
		pad := strings.Repeat("A", 16384)
		var js []func() nostr.Event
		var marks []string
		a := addrs[0]
		for i := 0; i < slices; i++ {
			m := mark()
			marks = append(marks, m)
			js = append(js, func() nostr.Event { return a.make(t, m+" "+pad, time.Now()) })
		}
		evs := ltWraps(t, js)
		for _, r := range []*ltRelay{r1, r2} {
			r.upB.Store(0)
			r.downB.Store(0)
		}
		p0 := time.Now()
		ltSeed(t, evs, r1.direct(), r2.direct())
		within = 10 * time.Minute
		waitIn("photo in slices", p0, marks)
		took := time.Since(p0)
		down = r1.downB.Load() + r2.downB.Load()
		note("photo: %d slices (%.1f MB) in %s, %.0f KB/s, %.1f MB to the phone",
			slices, float64(slices*12288)/1e6, took.Round(100*time.Millisecond),
			float64(slices*12288)/1024/took.Seconds(), float64(down)/1e6)
		cancel()
		if p := os.Getenv("LT_OUT"); p != "" {
			os.WriteFile(p, []byte(strings.Join(report, "\n")+"\n"), 0o644)
		}
		return
	}

	// 2: relay 1 killed and started again
	r1.kill()
	killed := time.Now()
	downMarks, downEvs := someOf(func(a ltAddr) bool { return a.kind == "contact" }, 10)
	publish(downEvs, r2)
	time.Sleep(10*time.Second - time.Since(killed))
	r1.start()
	t2 := time.Now()
	note("2 reboot: relay 1 down %s", t2.Sub(killed).Round(time.Second))
	backMarks, backEvs := someOf(func(ltAddr) bool { return true }, 1)
	publish(backEvs, r1)
	waitIn("2 reboot, sent while down", t2, downMarks)
	waitIn("2 reboot, every address on relay 1 again", t2, backMarks)
	tally("2 reboot")

	// 3: tor fails for 90 s
	tr.failing.Store(true)
	tr.cut()
	t3 := time.Now()
	directMarks, directEvs := someOf(func(a ltAddr) bool { return !a.tor }, 10)
	publish(directEvs, r1, r2)
	waitIn("3 tor down, direct contacts", t3, directMarks)
	time.Sleep(90*time.Second - time.Since(t3))
	tr.failing.Store(false)
	t3 = time.Now()
	torMarks, torEvs := someOf(func(a ltAddr) bool { return a.tor }, 1)
	publish(torEvs, r1, r2)
	waitIn("3 tor back, every tor lane", t3, torMarks)
	tally("3 tor")

	// the busy first-contact inbox, all along
	waitIn("first contact, all sent during the run", time.Now(), fcSent())
	cancel()

	if p := os.Getenv("LT_OUT"); p != "" {
		os.WriteFile(p, []byte(strings.Join(report, "\n")+"\n"), 0o644)
	}
}
