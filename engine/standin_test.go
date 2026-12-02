// SPDX-License-Identifier: GPL-3.0-or-later
package main

// stand-ins for a relay and for tor's socks port, so the relay runners can be
// driven on the host: what each connection asked for, the ids it used, its
// pings, and which socks name it came in under.

import (
	"bufio"
	"bytes"
	"context"
	"crypto/rand"
	"encoding/binary"
	"encoding/hex"
	"encoding/json"
	"io"
	"maps"
	"net"
	"net/http"
	"net/http/httptest"
	"net/url"
	"slices"
	"sort"
	"strconv"
	"strings"
	"sync"
	"sync/atomic"
	"testing"
	"time"

	"fiatjaf.com/nostr"
	ws "github.com/coder/websocket"
	"github.com/cretz/bine/tor"
	"github.com/mailru/easyjson"
	nostr2 "github.com/nbd-wtf/go-nostr"
	"golang.org/x/crypto/curve25519"
)

// one websocket as the relay saw it
type siConn struct {
	remote string
	opened time.Time
	closed time.Time
	subIDs []string
	reqs   []siReq
	// sub ids the client closed
	closedIDs map[string]bool
	addrs     map[string]bool // p tags asked for
	published map[string]bool // p tags of events it published
	got       []nostr.Event   // every event it published
	pings     []time.Time
	kill      context.CancelFunc
	mute      bool // takes events and never answers, like a dead circuit
	ws        *ws.Conn
	// the req budget, when the relay keeps one, and the reqs it turned away
	budget  *fsBucket
	refused int
}

// one req, when it came and what it asked for
type siReq struct {
	at     time.Time
	id     string
	filter nostr.Filter
	// when its eose went out, zero before
	eosed time.Time
}

type relayStandIn struct {
	srv *httptest.Server

	mu        sync.Mutex
	pongDelay time.Duration
	reqDelay  time.Duration // before stored events are sent
	idsDelay  time.Duration // instead, before a req by ids is answered
	conns     []*siConn
	events    []nostr.Event
	resent    int // stored events sent in answer to a req
	resentB   int
	keep      bool // keeps what is published, as a real relay does
	// hands what is published to the subscriptions open on it, as a real
	// relay does
	relayOut bool
	// before the websocket upgrade is answered: the tls round trip a ws://
	// stand-in does not have
	upgradeDelay time.Duration
	accepted     int // events taken
	// the stallAt-th request for stored events, counted over every
	// connection, gets no answer while its socket stays up, and with
	// stallAll every one after it too
	stallAt  int
	stallAll bool
	asked    int
	// the most stored events one req brings, as a relay may cap a filter
	capAt int
	// an OK false with this reason for every publish, as a relay that
	// turns a wrap away answers
	refuse string
	// a probe (limit 0) gets no answer, as over a dead circuit
	probesQuiet bool
	// every dial is turned away, as by a relay that is down
	down bool
	// a req is taken and the socket closed with no answer, as a listener
	// with nothing behind it does
	hangUp bool
	// before a publish's ok goes back, as from a relay far away
	okDelay time.Duration
	// the tags its relay info lists (nip-11), answered to a plain get
	info []string
	// info asks answered
	infoAsked int
	// relay-live's req budget per connection, none when 0: a req past it
	// is answered CLOSED rate-limited
	reqPerSec, reqBurst float64
}

func newRelayStandIn(t *testing.T, pongDelay time.Duration) *relayStandIn {
	s := &relayStandIn{pongDelay: pongDelay}
	s.srv = httptest.NewServer(http.HandlerFunc(s.handle))
	t.Cleanup(s.srv.Close)
	return s
}

func (s *relayStandIn) url() string { return "ws" + strings.TrimPrefix(s.srv.URL, "http") }

func (s *relayStandIn) store(evs ...nostr.Event) {
	s.mu.Lock()
	s.events = append(s.events, evs...)
	s.mu.Unlock()
}

func (s *relayStandIn) handle(w http.ResponseWriter, r *http.Request) {
	if r.Header.Get("Accept") == "application/nostr+json" && r.Header.Get("Upgrade") == "" {
		s.mu.Lock()
		if s.down {
			s.mu.Unlock()
			http.Error(w, "down", http.StatusBadGateway)
			return
		}
		tags := slices.Clone(s.info)
		s.infoAsked++
		s.mu.Unlock()
		if tags == nil {
			tags = []string{}
		}
		w.Header().Set("Content-Type", "application/nostr+json")
		json.NewEncoder(w).Encode(map[string]any{"name": "stand-in", "tags": tags})
		return
	}
	ctx, cancel := context.WithCancel(r.Context())
	defer cancel()
	c := &siConn{remote: r.RemoteAddr, opened: time.Now(), addrs: map[string]bool{},
		published: map[string]bool{}, closedIDs: map[string]bool{}, kill: cancel}
	s.mu.Lock()
	if s.down {
		s.mu.Unlock()
		http.Error(w, "down", http.StatusBadGateway)
		return
	}
	s.conns = append(s.conns, c)
	up := s.upgradeDelay
	s.mu.Unlock()
	defer func() {
		s.mu.Lock()
		c.closed = time.Now()
		s.mu.Unlock()
	}()
	// a dial given up during the upgrade is closed when the client goes
	if up > 0 {
		select {
		case <-time.After(up):
		case <-r.Context().Done():
			return
		}
	}
	conn, err := ws.Accept(w, r, &ws.AcceptOptions{
		OnPingReceived: func(context.Context, []byte) bool {
			s.mu.Lock()
			c.pings = append(c.pings, time.Now())
			d := s.pongDelay
			s.mu.Unlock()
			time.Sleep(d)
			return true
		},
	})
	if err != nil {
		return
	}
	defer conn.CloseNow()
	s.mu.Lock()
	c.ws = conn
	s.mu.Unlock()
	// a media wrap is past the library's 32 KB default, as it is on real relays
	conn.SetReadLimit(1 << 20)
	for {
		_, data, err := conn.Read(ctx)
		if err != nil {
			return
		}
		env, err := nostr.ParseMessage(string(data))
		if err != nil {
			continue
		}
		switch e := env.(type) {
		case *nostr.ReqEnvelope:
			f := e.Filters[0]
			s.mu.Lock()
			c.subIDs = append(c.subIDs, e.SubscriptionID)
			c.reqs = append(c.reqs, siReq{at: time.Now(), id: e.SubscriptionID, filter: f})
			reqAt := len(c.reqs) - 1
			for _, p := range f.Tags["p"] {
				c.addrs[p] = true
			}
			if s.reqPerSec > 0 {
				if c.budget == nil {
					c.budget = &fsBucket{tokens: s.reqBurst, max: s.reqBurst, perSec: s.reqPerSec, last: time.Now()}
				}
				if !c.budget.take(time.Now()) {
					c.refused++
					c.closedIDs[e.SubscriptionID] = true
					s.mu.Unlock()
					b, _ := nostr.ClosedEnvelope{SubscriptionID: e.SubscriptionID, Reason: "rate-limited: slow down"}.MarshalJSON()
					if conn.Write(ctx, ws.MessageText, b) != nil {
						return
					}
					continue
				}
			}
			var match []nostr.Event
			for _, ev := range s.events {
				if f.Matches(ev) && !f.LimitZero {
					match = append(match, ev)
				}
			}
			if s.hangUp {
				s.mu.Unlock()
				return
			}
			delay := s.reqDelay
			if len(f.IDs) > 0 && s.idsDelay > 0 {
				delay = s.idsDelay
			}
			stall := false
			if !f.LimitZero {
				s.asked++
				stall = s.asked == s.stallAt || (s.stallAll && s.stallAt > 0 && s.asked > s.stallAt)
			} else if s.probesQuiet {
				stall = true
			}
			s.mu.Unlock()
			if stall {
				continue
			}
			if delay > 0 {
				time.Sleep(delay)
			}
			sort.Slice(match, func(i, j int) bool { return match[i].CreatedAt > match[j].CreatedAt })
			if f.Limit > 0 && len(match) > f.Limit {
				match = match[:f.Limit]
			}
			s.mu.Lock()
			if s.capAt > 0 && len(match) > s.capAt {
				match = match[:s.capAt]
			}
			s.mu.Unlock()
			id := e.SubscriptionID
			for _, ev := range match {
				b, _ := nostr.EventEnvelope{SubscriptionID: &id, Event: ev}.MarshalJSON()
				if conn.Write(ctx, ws.MessageText, b) != nil {
					return
				}
				s.mu.Lock()
				s.resent++
				s.resentB += len(b)
				s.mu.Unlock()
			}
			b, _ := nostr.EOSEEnvelope(id).MarshalJSON()
			if conn.Write(ctx, ws.MessageText, b) != nil {
				return
			}
			s.mu.Lock()
			c.reqs[reqAt].eosed = time.Now()
			s.mu.Unlock()
		case *nostr.CloseEnvelope:
			s.mu.Lock()
			c.closedIDs[string(*e)] = true
			s.mu.Unlock()
		case *nostr.EventEnvelope:
			s.mu.Lock()
			if c.mute {
				s.mu.Unlock()
				continue
			}
			for p := range e.Event.Tags.FindAll("p") {
				c.published[p[1]] = true
			}
			c.got = append(c.got, e.Event)
			if s.keep {
				s.events = append(s.events, e.Event)
			}
			refuse := s.refuse
			if refuse == "" {
				s.accepted++
			}
			okDelay := s.okDelay
			out := s.relayOut && refuse == ""
			s.mu.Unlock()
			if out {
				s.fanOut(e.Event)
			}
			if okDelay > 0 {
				time.Sleep(okDelay)
			}
			b, _ := nostr.OKEnvelope{EventID: e.Event.ID, OK: refuse == "", Reason: refuse}.MarshalJSON()
			if conn.Write(ctx, ws.MessageText, b) != nil {
				return
			}
		}
	}
}

// ev goes out live on every subscription still open that it matches, as a
// relay passes on what is published to it
func (s *relayStandIn) pushLive(ev nostr.Event) {
	s.mu.Lock()
	s.events = append(s.events, ev)
	s.mu.Unlock()
	s.fanOut(ev)
}

// ev to every open subscription it matches
func (s *relayStandIn) fanOut(ev nostr.Event) {
	s.mu.Lock()
	type target struct {
		conn *ws.Conn
		sid  string
	}
	var to []target
	for _, c := range s.conns {
		if c.ws == nil || !c.closed.IsZero() {
			continue
		}
		for _, q := range c.reqs {
			if c.closedIDs[q.id] {
				continue
			}
			f := q.filter
			f.Limit, f.LimitZero = 0, false
			if f.Matches(ev) {
				to = append(to, target{c.ws, q.id})
			}
		}
	}
	s.mu.Unlock()
	for _, t := range to {
		sid := t.sid
		b, _ := nostr.EventEnvelope{SubscriptionID: &sid, Event: ev}.MarshalJSON()
		t.conn.Write(context.Background(), ws.MessageText, b)
	}
}

// for each address, the open connections where a subscription still open
// listens on it live: none that asks by id or up to a stamp, and no probe
func (s *relayStandIn) listening() map[string]int {
	s.mu.Lock()
	defer s.mu.Unlock()
	out := map[string]int{}
	for _, c := range s.conns {
		if !c.closed.IsZero() {
			continue
		}
		on := map[string]bool{}
		for _, q := range c.reqs {
			f := q.filter
			if c.closedIDs[q.id] || len(f.IDs) > 0 || f.Until != 0 || (f.LimitZero && f.Since != 0) {
				continue
			}
			for _, p := range f.Tags["p"] {
				on[p] = true
			}
		}
		for p := range on {
			out[p]++
		}
	}
	return out
}

// the reqs for an address's own window it ever sent r, one per read
func (s *relayStandIn) windows(addr string) int {
	s.mu.Lock()
	defer s.mu.Unlock()
	n := 0
	for _, c := range s.conns {
		for _, q := range c.reqs {
			f := q.filter
			if f.LimitZero || len(f.IDs) > 0 || f.Until != 0 {
				continue
			}
			for _, p := range f.Tags["p"] {
				if p == addr {
					n++
				}
			}
		}
	}
	return n
}

// the reqs for an address's own window r answered in full, eose and all
func (s *relayStandIn) windowsRead(addr string) int {
	s.mu.Lock()
	defer s.mu.Unlock()
	n := 0
	for _, c := range s.conns {
		for _, q := range c.reqs {
			f := q.filter
			if q.eosed.IsZero() || f.LimitZero || len(f.IDs) > 0 || f.Until != 0 {
				continue
			}
			if slices.Contains(f.Tags["p"], addr) {
				n++
			}
		}
	}
	return n
}

// the relay closes the first live req it finds open, with reason, as one
// over its budget would. false for none
func (s *relayStandIn) closeLive(reason string) bool {
	s.mu.Lock()
	var conn *ws.Conn
	var sid string
	for _, c := range s.conns {
		if c.ws == nil || !c.closed.IsZero() {
			continue
		}
		for _, q := range c.reqs {
			if !c.closedIDs[q.id] && q.filter.LimitZero && q.filter.Since == 0 && len(q.filter.Tags["p"]) > 0 {
				c.closedIDs[q.id] = true
				conn, sid = c.ws, q.id
				break
			}
		}
		if conn != nil {
			break
		}
	}
	s.mu.Unlock()
	if conn == nil {
		return false
	}
	b, _ := nostr.ClosedEnvelope{SubscriptionID: sid, Reason: reason}.MarshalJSON()
	return conn.Write(context.Background(), ws.MessageText, b) == nil
}

// every connection the relay has seen so far, copied
func (s *relayStandIn) snapshot() []siConn {
	s.mu.Lock()
	defer s.mu.Unlock()
	out := make([]siConn, 0, len(s.conns))
	for _, c := range s.conns {
		cp := *c
		cp.subIDs = append([]string(nil), c.subIDs...)
		cp.reqs = append([]siReq(nil), c.reqs...)
		cp.closedIDs = maps.Clone(c.closedIDs)
		cp.pings = append([]time.Time(nil), c.pings...)
		cp.got = append([]nostr.Event(nil), c.got...)
		// the handler keeps writing to the live maps
		cp.addrs = maps.Clone(c.addrs)
		cp.published = maps.Clone(c.published)
		out = append(out, cp)
	}
	return out
}

// drop every open connection from the relay's side
func (s *relayStandIn) dropAll() {
	s.mu.Lock()
	defer s.mu.Unlock()
	for _, c := range s.conns {
		if c.closed.IsZero() {
			c.kill()
		}
	}
}

// every open connection goes silent: the socket stays, nothing comes back
func (s *relayStandIn) muteAll() {
	s.mu.Lock()
	defer s.mu.Unlock()
	for _, c := range s.conns {
		c.mute = true
	}
}

// waits for cond, polling, and fails the test when it does not come
func waitFor(t *testing.T, what string, limit time.Duration, cond func() bool) {
	t.Helper()
	end := time.Now().Add(limit)
	for time.Now().Before(end) {
		if cond() {
			return
		}
		time.Sleep(50 * time.Millisecond)
	}
	t.Fatalf("%s: not within %s", what, limit)
}

// a socks5 server that takes any name, the way tor does, and remembers which
// name each stream came in under
type socksStandIn struct {
	ln net.Listener

	mu      sync.Mutex
	byLocal map[string]string // the stream's own address towards the target -> name
	streams int
	byName  map[string]int // streams opened under each name

	// tor's costs, off unless a test sets them before dialling: the wait for
	// the exit's connected cell, a one-way delay on every byte, and a
	// circuit's bandwidth, shared by every stream under one name
	connectDelay time.Duration
	lag          time.Duration
	rate         int // bytes per second each way, 0 for none
	gates        map[string]*rateGate
	// hosts that are not dialled as named: an onion, pointed at a local port
	route map[string]string
	// the client side of every stream, so a test can cut them all
	clients map[net.Conn]bool
	// every new stream is dropped before the handshake, as by a tor that
	// cannot build a circuit: the dial fails, tor's own trouble
	refuse atomic.Bool
	// the streams it dropped so
	refused atomic.Int32
	// streams asked for and not yet answered, now and at most: what waits
	// on tor's circuits
	waiting, waitingMost atomic.Int32
}

// one direction of a circuit: bytes queue behind each other at its rate
type rateGate struct {
	mu   sync.Mutex
	bps  int
	next time.Time
}

// when n bytes that reached the gate at t are through it
func (g *rateGate) take(n int, t time.Time) time.Time {
	g.mu.Lock()
	defer g.mu.Unlock()
	if g.next.Before(t) {
		g.next = t
	}
	g.next = g.next.Add(time.Duration(int64(n) * int64(time.Second) / int64(g.bps)))
	return g.next
}

func newSocksStandIn(t *testing.T) *socksStandIn {
	ln, err := net.Listen("tcp", "127.0.0.1:0")
	if err != nil {
		t.Fatal(err)
	}
	s := &socksStandIn{ln: ln, byLocal: map[string]string{}, byName: map[string]int{},
		gates: map[string]*rateGate{}, route: map[string]string{}, clients: map[net.Conn]bool{}}
	t.Cleanup(func() { ln.Close() })
	go func() {
		for {
			c, err := ln.Accept()
			if err != nil {
				return
			}
			go s.serve(c)
		}
	}()
	return s
}

func (s *socksStandIn) port() int { return s.ln.Addr().(*net.TCPAddr).Port }

func (s *socksStandIn) serve(c net.Conn) {
	if s.refuse.Load() {
		s.refused.Add(1)
		c.Close()
		return
	}
	s.mu.Lock()
	s.clients[c] = true
	s.mu.Unlock()
	defer func() {
		s.mu.Lock()
		delete(s.clients, c)
		s.mu.Unlock()
		c.Close()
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
	name := ""
	// like tor with its default IsolateSOCKSAuth: a name when one is offered
	if bytes.IndexByte(methods, 2) >= 0 {
		c.Write([]byte{5, 2})
		v := read(2)
		if v == nil {
			return
		}
		name = string(read(int(v[1])))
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
		host = string(read(int(l[0])))
	case 4:
		host = net.IP(read(16)).String()
	}
	p := read(2)
	if p == nil {
		return
	}
	target := net.JoinHostPort(host, strconv.Itoa(int(binary.BigEndian.Uint16(p))))
	for w := s.waiting.Add(1); ; {
		if m := s.waitingMost.Load(); w <= m || s.waitingMost.CompareAndSwap(m, w) {
			break
		}
	}
	answered := false
	answer := func() {
		if !answered {
			answered = true
			s.waiting.Add(-1)
		}
	}
	defer answer()
	s.mu.Lock()
	if to, ok := s.route[host]; ok {
		target = to
	}
	delay, lag, rate := s.connectDelay, s.lag, s.rate
	var up, down *rateGate
	if rate > 0 {
		up, down = s.gates[name+" up"], s.gates[name+" down"]
		if up == nil {
			up, down = &rateGate{bps: rate}, &rateGate{bps: rate}
			s.gates[name+" up"], s.gates[name+" down"] = up, down
		}
	}
	s.mu.Unlock()
	out, err := net.Dial("tcp", target)
	if err != nil {
		c.Write([]byte{5, 5, 0, 1, 0, 0, 0, 0, 0, 0})
		return
	}
	defer out.Close()
	s.mu.Lock()
	s.byLocal[out.LocalAddr().String()] = name
	s.streams++
	s.byName[name]++
	s.mu.Unlock()
	if delay > 0 {
		time.Sleep(delay)
	}
	answer()
	c.Write([]byte{5, 0, 0, 1, 0, 0, 0, 0, 0, 0})
	done := make(chan struct{}, 2)
	if lag == 0 && rate == 0 {
		go func() { io.Copy(out, br); done <- struct{}{} }()
		go func() { io.Copy(c, out); done <- struct{}{} }()
	} else {
		go func() { lagCopy(out, br, lag, up); done <- struct{}{} }()
		go func() { lagCopy(c, out, lag, down); done <- struct{}{} }()
	}
	<-done
}

// copies src to dst with every byte held back by lag, after queueing at the
// gate when there is one
func lagCopy(dst io.Writer, src io.Reader, lag time.Duration, gate *rateGate) {
	type chunk struct {
		b  []byte
		at time.Time
	}
	ch := make(chan chunk, 1<<14)
	go func() {
		defer close(ch)
		for {
			b := make([]byte, 16<<10)
			n, err := src.Read(b)
			if n > 0 {
				t := time.Now()
				if gate != nil {
					t = gate.take(n, t)
				}
				ch <- chunk{b[:n], t.Add(lag)}
			}
			if err != nil {
				return
			}
		}
	}()
	for c := range ch {
		if d := time.Until(c.at); d > 0 {
			time.Sleep(d)
		}
		if _, err := dst.Write(c.b); err != nil {
			for range ch {
			}
			return
		}
	}
}

// the socks name a relay connection came in under, and whether it came
// through socks at all
func (s *socksStandIn) nameOf(remote string) (string, bool) {
	s.mu.Lock()
	defer s.mu.Unlock()
	n, ok := s.byLocal[remote]
	return n, ok
}

func (s *socksStandIn) count() int {
	s.mu.Lock()
	defer s.mu.Unlock()
	return s.streams
}

// tor leaves the network: every stream ends at once, and whatever was still
// queued on a circuit is gone with it
func (s *socksStandIn) cut() {
	s.mu.Lock()
	defer s.mu.Unlock()
	for c := range s.clients {
		c.Close()
	}
	s.gates = map[string]*rateGate{}
}

// streams opened under one socks name
func (s *socksStandIn) countAs(name string) int {
	s.mu.Lock()
	defer s.mu.Unlock()
	return s.byName[name]
}

// the engine no longer has a mode by this name: the tests set it directly
// for a route with no tor that is not the app's fast
const modeFast = "fast"

// the tests' lists name our relay first, as the app's do, under names of
// their own: the first entry is taken as ours unless it is ours by name.
// with no tor stand-in pinned, the others are reached in the clear as public
// relays, as there is nothing to go through
func init() {
	relaysSetHook = func(urls []string) {
		if len(urls) == 0 {
			return
		}
		if storeOf(urls, urls[0]) == "" {
			if p, err := url.Parse(urls[0]); err == nil && p.Host != "" {
				otherFirstHosts.Store(strings.ToLower(p.Host), true)
			}
		}
		if atomic.LoadInt32(&pinnedSocks) != 0 {
			return
		}
		for _, u := range urls {
			if p, err := url.Parse(u); err == nil && p.Host != "" {
				clearTestHosts.Store(strings.ToLower(p.Host), true)
			}
		}
	}
}

// the engine's relay state pointed at the stand-ins, put back afterwards.
// in private mode tor is the socks stand-in: a pinned port answers without
// asking tor anything.
func useStandIns(t *testing.T, mode string, socks *socksStandIn, relays ...*relayStandIn) {
	t.Helper()
	quietValidBack(t)
	// made first, so it is removed only after the cleanup below saw the
	// runners out: they write into it until then
	dir := t.TempDir()
	mu.Lock()
	oldNode, oldPriv, oldPub := torNode, myXPriv, myXPub
	torNode = &tor.Tor{}
	mu.Unlock()
	oldMode := currentMode()
	oldPin := atomic.LoadInt32(&pinnedSocks)
	oldDir := savedDataDir()
	oldHost := ownRelayHost.get()
	// every test starts from the app's names
	ownRelayHost.put("relay.kryfo.app")
	otherFirstHosts.Clear()
	clearTestHosts.Clear()
	nostrMu.Lock()
	oldRelays := nostrRelays
	nostrMu.Unlock()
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
		setRelays(oldRelays)
		otherFirstHosts.Clear()
		clearTestHosts.Clear()
		setBackups(nil)
		topupForget()
		relayMsClear()
		nostrResetClient()
		relayClearBenches()
		relayEverOK.Clear()
		wakeReset()
	})

	// places in the tor line a test before this one left held
	torLineReset()
	torFlowAt.Store(0)
	// addresses a test before this one left registered would crowd the cap
	liveReset()
	wakeReset()
	setBackups(nil)
	topupForget()
	relayMsClear()
	transportMode.Store(mode)
	if socks != nil {
		atomic.StoreInt32(&pinnedSocks, int32(socks.port()))
	}
	nostrResetClient()
	relayClearBenches()
	// which relays answered is the process's, not a test's
	relayEverOK.Clear()
	setSavedDataDir(dir)
	var urls []string
	for _, r := range relays {
		urls = append(urls, r.url())
	}
	setRelays(urls)
	// the first stand-in is our relay, by its name as the app's is
	if len(relays) > 0 {
		ownRelayHost.put(strings.TrimPrefix(relays[0].url(), "ws://"))
	}
	me := newXid(t)
	mu.Lock()
	setMainForTest(me.priv, me.pub)
	mu.Unlock()
}

// the pages of a walk a connection asked: reqs up to a stamp
func pagesOf(c siConn) int {
	n := 0
	for _, q := range c.reqs {
		if q.filter.Until != 0 {
			n++
		}
	}
	return n
}

// a socket of each address's own, as a hidden chat's: for the tests of what
// one socket does on its own
func alone(ctx context.Context) context.Context { return asHidden(ctx) }

// a log sink a test reads while goroutines it did not start may still log
type logSink struct {
	mu sync.Mutex
	b  bytes.Buffer
}

func (s *logSink) Write(p []byte) (int, error) {
	s.mu.Lock()
	defer s.mu.Unlock()
	return s.b.Write(p)
}

func (s *logSink) String() string {
	s.mu.Lock()
	defer s.mu.Unlock()
	return s.b.String()
}

func (s *logSink) Len() int {
	s.mu.Lock()
	defer s.mu.Unlock()
	return s.b.Len()
}

// the runners a test started are over, so what they read is the next
// test's to change. a test cancels its own contexts first
// points a relay name at a stand-in
func (h *hostSeam) put(s string) { h.test.Store(&s) }

func runnersGone(t *testing.T) {
	t.Helper()
	nostrMu.Lock()
	for k, cancel := range nostrSubs {
		cancel()
		delete(nostrSubs, k)
	}
	nostrMu.Unlock()
	for end := time.Now().Add(15 * time.Second); runnersLive.Load() > 0; {
		if time.Now().After(end) {
			t.Errorf("%d runners still going", runnersLive.Load())
			return
		}
		time.Sleep(10 * time.Millisecond)
	}
}

func newXid(t *testing.T) xid {
	t.Helper()
	var id xid
	if _, err := rand.Read(id.priv[:]); err != nil {
		t.Fatal(err)
	}
	curve25519.ScalarBaseMult(&id.pub, &id.priv)
	return id
}

// the app's lanes as the app starts them: contacts and the first-contact
// address for the main identity, and per room its members and drop box.
// returns the addresses they listen on.
type lanesUp struct {
	contacts []string
	fc       string
	peers    []xid
	rooms    [][]string
	roomKeys []xid
}

// subscriptions started, one per address
func (l lanesUp) subs() int {
	n := len(l.contacts) + 1
	for _, r := range l.rooms {
		n += len(r)
	}
	return n
}

// sockets per relay: one per batch of contacts, one per other address
func (l lanesUp) sockets() int {
	batches := map[string]bool{}
	for _, c := range l.contacts {
		batches[receiveLane(mainIdent, c)] = true
	}
	return l.subs() - len(l.contacts) + len(batches)
}

func startLanes(t *testing.T, ctx context.Context, contacts, rooms int) lanesUp {
	t.Helper()
	var l lanesUp
	for i := 0; i < contacts; i++ {
		p := newXid(t)
		_, rcv, err := nip17RcvAddressAs(testMain(), p.pub)
		if err != nil {
			t.Fatal(err)
		}
		l.contacts = append(l.contacts, rcv)
		l.peers = append(l.peers, p)
		go nostrSubscribeRunner(ctx, hex.EncodeToString(p.pub[:]), mainPair(p.pub), rcv)
	}
	fcSk, fcPk, err := nip17FirstContactKeysAs(testMain(), 0)
	if err != nil {
		t.Fatal(err)
	}
	l.fc = fcPk
	go nostrSubscribeRunnerFc(ctx, "firstcontact", fcSk, fcPk)
	for i := 0; i < rooms; i++ {
		rk := newXid(t)
		rp := newXid(t)
		lane := roomLane(hex.EncodeToString(rk.pub[:]))
		_, rcv, err := nip17RcvAddressAs(rk, rp.pub)
		if err != nil {
			t.Fatal(err)
		}
		key := roomSubKey(rk, hex.EncodeToString(rp.pub[:]))
		go nostrSubscribeRunnerFn(ctx, lane, key, rcv, func(gw nostr2.Event) (string, error) {
			return nip17UnwrapAs(rk, rp.pub, gw)
		})
		fcSk, rfc, err := fcKeysFrom(rk.priv, 0)
		if err != nil {
			t.Fatal(err)
		}
		go nostrSubscribeRunnerFn(ctx, lane, "roomfc:"+hex.EncodeToString(rk.pub[:]), rfc, func(gw nostr2.Event) (string, error) {
			c, _, err := nip17UnwrapFirstContactWith(fcSk, gw)
			return c, err
		})
		l.rooms = append(l.rooms, []string{rcv, rfc})
		l.roomKeys = append(l.roomKeys, rk)
	}
	return l
}

// a wrap from peer to me, the way the peer's phone builds it
func wrapTo(t *testing.T, peer xid, me [32]byte, body string) nostr.Event {
	t.Helper()
	gw, err := nip17WrapAs(peer, me, body)
	if err != nil {
		t.Fatal(err)
	}
	var ev nostr.Event
	if err := easyjson.Unmarshal([]byte(gw.String()), &ev); err != nil {
		t.Fatal(err)
	}
	return ev
}

// the connections that listened on any of addrs
func connsOn(conns []siConn, addrs []string) []siConn {
	var out []siConn
	for _, c := range conns {
		for _, a := range addrs {
			if c.addrs[a] || c.published[a] {
				out = append(out, c)
				break
			}
		}
	}
	return out
}
