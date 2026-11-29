// SPDX-License-Identifier: GPL-3.0-or-later
//go:build loadtest

package main

// the hour (TestLoadTor with LT_SOAK minutes): after the cold start, every
// minute wraps to quiet contacts (rotated batches), to live ones and to
// group members, a send to a contact, and every fifth minute a post to the
// group as today's app makes it (a send to every member at once) with the
// open chat writing meanwhile. the stand-in charges a new circuit's build to
// every new socks name to an onion. counted: streams open, circuits built,
// how long each wrap took to come, how long each send took, and the pill.
//
//	LT_N=1000 LT_GROUP=500 LT_SOAK=60 scripts/loadtest-tor.sh -n 1000

import (
	"context"
	"encoding/hex"
	"math/rand"
	"os"
	"path/filepath"
	"sort"
	"strconv"
	"strings"
	"sync"
	"sync/atomic"
	"testing"
	"time"

	"fiatjaf.com/nostr"
)

type ltSoakWho struct {
	peer xid
	rcv  string
	kind string
	make func(t *testing.T, body string, at time.Time) nostr.Event
}

type ltSoakIn struct {
	tr         *ltJamChild
	in         *ltInbox
	note, fail func(string, ...any)
	mark       func() string
	r1, r2     *ltRelay
	// a relay not ours is in the list, r3
	pub bool
	r3  *ltRelay
	mins int
	whos       []ltSoakWho
	// the 1:1 sends' p95 at 500 contacts, 0 for none known
	sendP95 time.Duration
}

func ltRotRound() time.Duration {
	rot.Lock()
	defer rot.Unlock()
	return rotRoundLocked()
}

// whether addr's unit holds a live socket now
func ltAddrLive(addr string) (live, known bool) {
	rot.Lock()
	defer rot.Unlock()
	lane, ok := rot.byAddr[addr]
	if !ok {
		return false, false
	}
	u := rot.units[lane]
	if u == nil {
		return false, false
	}
	return u.run == rot.run && u.placed > 0, true
}

func ltQuant(ds []time.Duration, q float64) time.Duration {
	if len(ds) == 0 {
		return 0
	}
	s := append([]time.Duration(nil), ds...)
	sort.Slice(s, func(i, j int) bool { return s[i] < s[j] })
	return s[int(q*float64(len(s)-1))]
}

func ltSoak(t *testing.T, s ltSoakIn) {
	s.tr.setCirc(true)
	defer s.tr.setCirc(false)
	s.tr.take()
	streamPeakTake()
	cpu0, wall0 := ltCPU(), time.Now()
	peaks := &ltPeaks{}
	pkctx, pkstop := context.WithCancel(context.Background())
	defer pkstop()
	go peaks.watch(pkctx)
	_, _, begun0 := rotCounts()
	prctx, prstop := context.WithCancel(context.Background())
	defer prstop()
	probe := ltStartProbe(prctx, t, s.mins, s.tr, []*ltRelay{s.r1, s.r2})
	if p := os.Getenv("LT_OUT"); p != "" {
		defer func() {
			base := strings.TrimSuffix(p, ".txt")
			probe.dump(base + ".secs.tsv")
			for i, r := range []*ltRelay{s.r1, s.r2} {
				if b, err := os.ReadFile(filepath.Join(r.dir, "relay.out")); err == nil {
					os.WriteFile(base+".relay"+strconv.Itoa(i+1)+".out", b, 0o644)
				}
			}
		}()
	}
	t0 := time.Now()
	end := t0.Add(time.Duration(s.mins) * time.Minute)
	s.note("4 soak: %d min, %d addresses, units live/rotated %s, round %s, stream cap %d, publish cap %d",
		s.mins, len(s.whos), func() string { l, r, _ := rotCounts(); return strconv.Itoa(l) + "/" + strconv.Itoa(r) }(),
		ltRotRound().Round(time.Second), torStreamCap, pubCap)

	type seeded struct {
		at    time.Time
		class string
		// a group post was going out as it was seeded
		post bool
		// how long the seeding took: the sender's publish, before any
		// read of ours could have it
		seed time.Duration
	}
	var posting atomic.Bool
	var pmu sync.Mutex
	pending := map[string]seeded{}
	var smu sync.Mutex
	var sends, opens, groups []time.Duration
	var sendFails atomic.Int64
	var fanouts []time.Duration
	var seedWorst time.Duration
	type post struct {
		at time.Time
		d  time.Duration
	}
	var posts []post
	// the pill as the app reads it, every second
	var notOK, looks atomic.Int64
	pctx, pstop := context.WithCancel(context.Background())
	defer pstop()
	go func() {
		for pctx.Err() == nil {
			time.Sleep(time.Second)
			looks.Add(1)
			if !routeOK() {
				notOK.Add(1)
			}
		}
	}()
	rng := rand.New(rand.NewSource(7))
	send := func(w ltSoakWho, into *[]time.Duration) {
		ph := hex.EncodeToString(w.peer.pub[:])
		t1 := time.Now()
		r := nostrSend(mainIdent, ph, "soak "+strconv.FormatInt(t1.UnixNano(), 10))
		d := time.Since(t1)
		if r != "ok" {
			sendFails.Add(1)
			return
		}
		smu.Lock()
		*into = append(*into, d)
		smu.Unlock()
	}
	pick := func(from []ltSoakWho, k int) []ltSoakWho {
		if len(from) <= k {
			return from
		}
		var out []ltSoakWho
		for _, i := range rng.Perm(len(from))[:k] {
			out = append(out, from[i])
		}
		return out
	}
	var members, contacts []ltSoakWho
	for _, w := range s.whos {
		if w.kind == "group" {
			members = append(members, w)
		} else {
			contacts = append(contacts, w)
		}
	}
	var worstStreams, worstEngine int64
	// the worst minute's new circuits by where
	var worstCircBy map[string]int
	// new circuits to our relays and to the relay not ours (its live set,
	// publishes and its sweep's reads, an address a circuit each), apart:
	// the most in a minute and the hour's
	worstOurs, worstPubC, oursAll, pubAll := 0, 0, 0, 0
	// the engine's count at its most in a look, and the others' in it
	var engLook, engLookOthers int64
	// streams open to the relay not ours: the most at a look, looks with any
	var pubMost, pubLooks, allLooks int
	worstCirc, circAll, minute := 0, 0, 0
	var fanWG sync.WaitGroup
	// LT_POST_EVERY: a post every so many minutes, 5 as the hour's
	postEvery := max(ltEnv("LT_POST_EVERY", 5), 1)
	for time.Now().Before(end) {
		minute++
		mStart := time.Now()
		var quiet, live, gq, gl, hq, pl []ltSoakWho
		for _, w := range s.whos {
			l, ok := ltAddrLive(w.rcv)
			if !ok {
				continue
			}
			// live on the public relay: a wrap that reached it alone
			if s.pub && w.kind == "contact" && publicLive(w.rcv) {
				pl = append(pl, w)
			}
			switch {
			case w.kind == "group" && l:
				gl = append(gl, w)
			case w.kind == "group":
				gq = append(gq, w)
			case l:
				live = append(live, w)
			case w.kind == "hidden":
				// past the side's places: its own round
				hq = append(hq, w)
			default:
				quiet = append(quiet, w)
			}
		}
		var js []func() nostr.Event
		var marks, classes []string
		add := func(ws []ltSoakWho, class string) {
			for _, w := range ws {
				m := s.mark()
				mk := w.make
				js = append(js, func() nostr.Event { return mk(t, m, time.Now()) })
				marks = append(marks, m)
				classes = append(classes, class)
			}
		}
		add(pick(quiet, 4), "quiet")
		add(pick(live, 2), "live")
		add(pick(gq, 2), "group quiet")
		add(pick(gl, 1), "group live")
		add(pick(hq, 1), "hidden quiet")
		evs := ltWraps(t, js)
		// the public relay's alone, on it only
		var pubEvs []nostr.Event
		if s.pub {
			var pj []func() nostr.Event
			for _, w := range pick(pl, 1) {
				m := s.mark()
				mk := w.make
				pj = append(pj, func() nostr.Event { return mk(t, m, time.Now()) })
				marks = append(marks, m)
				classes = append(classes, "public live")
			}
			pubEvs = ltWraps(t, pj)
		}
		at := time.Now()
		ltSeed(t, evs, s.r1.direct(), s.r2.direct())
		if len(pubEvs) > 0 {
			ltSeed(t, pubEvs, s.r3.direct())
		}
		sd := time.Since(at)
		seedWorst = max(seedWorst, sd)
		pmu.Lock()
		for i, m := range marks {
			pending[m] = seeded{at, classes[i], posting.Load(), sd}
		}
		pmu.Unlock()
		if len(contacts) > 0 {
			to := contacts[rng.Intn(len(contacts))]
			if minute%postEvery == 0 && len(members) > 0 {
				// written while the post goes out: a person writes seconds
				// after a post, never in the same millisecond, which the
				// line would take as one burst with it
				go func() {
					time.Sleep(2 * time.Second)
					send(to, &sends)
				}()
			} else {
				go send(to, &sends)
			}
		}
		if minute%postEvery == 0 && len(members) > 0 {
			// the group post: a send to every member at once, as the app's
			fanWG.Add(1)
			posting.Store(true)
			go func() {
				defer fanWG.Done()
				defer posting.Store(false)
				g0 := time.Now()
				var wg sync.WaitGroup
				for _, w := range members {
					wg.Add(1)
					go func(w ltSoakWho) {
						defer wg.Done()
						send(w, &groups)
					}(w)
				}
				wg.Wait()
				smu.Lock()
				fanouts = append(fanouts, time.Since(g0))
				posts = append(posts, post{g0, time.Since(g0)})
				smu.Unlock()
			}()
			// the open chat writes to its contact meanwhile
			if len(contacts) > 0 {
				oc := contacts[rng.Intn(len(contacts))]
				firstTag.Store(subKey(mainIdent, hex.EncodeToString(oc.peer.pub[:])))
				rotOpenChat()
				time.Sleep(300 * time.Millisecond)
				go send(oc, &opens)
			}
		}
		for time.Since(mStart) < time.Minute {
			time.Sleep(5 * time.Second)
			open := 0
			kinds := s.tr.byKind()
			for k, n := range kinds {
				if k != "held" && !strings.HasPrefix(k, "circuits ") {
					open += n
				}
			}
			worstStreams = max(worstStreams, int64(open))
			if et, eo := torStreams.Load(), torStreamsOthers.Load(); et > engLook {
				engLook, engLookOthers = et, eo
			}
			pubMost = max(pubMost, kinds["public"])
			allLooks++
			if kinds["public"] > 0 {
				pubLooks++
			}
		}
		v := s.tr.take()
		pe, _ := streamPeakTake()
		worstStreams = max(worstStreams, int64(v.Peak))
		worstEngine = max(worstEngine, pe)
		if v.Circ > worstCirc {
			worstCircBy = v.CircBy
		}
		worstCirc = max(worstCirc, v.Circ)
		circAll += v.Circ
		pubC := v.CircBy["public"]
		worstOurs, worstPubC = max(worstOurs, v.Circ-pubC), max(worstPubC, pubC)
		oursAll += v.Circ - pubC
		pubAll += pubC
		if minute%10 == 0 || minute == 1 {
			l, r, b := rotCounts()
			fds, gor := peaks.take()
			s.note("4 soak min %d: streams open at most %d (engine %d), new onion circuits %d (ours %d, the relay not ours %d), units %d/%d, visits %d, pill not ready %d s, fds %d, goroutines %d",
				minute, v.Peak, pe, v.Circ, v.Circ-v.CircBy["public"], v.CircBy["public"], l, r, b-begun0, notOK.Load(), fds, gor)
		}
	}
	fanWG.Wait()
	// what was seeded last comes within the bound
	// a hidden chat past the side's places waits out the side's round
	bound := max(ltRotRound(), rotSideRound)*115/100 + time.Minute
	for wait := time.Now().Add(bound); time.Now().Before(wait); time.Sleep(time.Second) {
		pmu.Lock()
		left := 0
		for m := range pending {
			if s.in.missing([]string{m}) > 0 {
				left++
			}
		}
		pmu.Unlock()
		if left == 0 {
			break
		}
	}
	pstop()
	by := map[string][]time.Duration{}
	lost := map[string]int{}
	s.in.mu.Lock()
	for m, p := range pending {
		if got, ok := s.in.seen[m]; ok {
			d := got.Sub(p.at)
			if strings.HasSuffix(p.class, "live") && d > 5*time.Second {
				s.note("4 soak: slow %s wrap %s: %s, seeded %s into the soak, during a group post %v, the seeding took %s; meanwhile %s",
					p.class, m, d.Round(100*time.Millisecond), p.at.Sub(t0).Round(time.Second), p.post,
					p.seed.Round(100*time.Millisecond), probe.worst(p.at, got))
			}
			by[p.class] = append(by[p.class], d)
		} else {
			lost[p.class]++
		}
	}
	s.in.mu.Unlock()
	round := ltRotRound()
	cpu, wall := ltCPU()-cpu0, time.Since(wall0)
	_, _, b := rotCounts()
	s.note("4 soak: %d min over, round %s, visits %d (%.2f a second), cpu %.0f%% of a core", minute, round.Round(time.Second), b-begun0,
		float64(b-begun0)/wall.Seconds(), 100*cpu.Seconds()/wall.Seconds())
	for _, c := range []string{"quiet", "live", "group quiet", "group live", "hidden quiet", "public live"} {
		ds := by[c]
		s.note("4 soak: %s wraps %d in, %d not: p50 %s p95 %s max %s", c, len(ds), lost[c],
			ltQuant(ds, 0.5).Round(100*time.Millisecond), ltQuant(ds, 0.95).Round(100*time.Millisecond), ltQuant(ds, 1).Round(100*time.Millisecond))
	}
	smu.Lock()
	s.note("4 soak: sends to a contact %d: p50 %s p95 %s max %s; from the open chat during a group post %d: p50 %s p95 %s max %s; failed %d",
		len(sends), ltQuant(sends, 0.5).Round(10*time.Millisecond), ltQuant(sends, 0.95).Round(10*time.Millisecond), ltQuant(sends, 1).Round(10*time.Millisecond),
		len(opens), ltQuant(opens, 0.5).Round(10*time.Millisecond), ltQuant(opens, 0.95).Round(10*time.Millisecond), ltQuant(opens, 1).Round(10*time.Millisecond), sendFails.Load())
	s.note("4 soak: group posts %d to %d members: fan-out p50 %s max %s, a member's send p95 %s",
		len(fanouts), len(members), ltQuant(fanouts, 0.5).Round(100*time.Millisecond), ltQuant(fanouts, 1).Round(100*time.Millisecond), ltQuant(groups, 0.95).Round(10*time.Millisecond))
	for _, p := range posts {
		if p.d > 10*time.Second {
			s.note("4 soak: slow post %s into the soak, fan-out %s; meanwhile %s", p.at.Sub(t0).Round(time.Second),
				p.d.Round(100*time.Millisecond), probe.worst(p.at, p.at.Add(p.d)))
		}
	}
	{
		n1, of, worst := probe.slowOKs(time.Second)
		n5, _, _ := probe.slowOKs(5 * time.Second)
		all := probe.worst(t0, time.Now())
		s.note("4 soak: relay probe (a socket of its own, dial and ok) past 1 s %d and past 5 s %d of %d, worst %s; fsync worst %s, this process's sleep overshoot worst %s; a seeding's worst %s",
			n1, n5, of, worst.Round(10*time.Millisecond), all.fsync.Round(10*time.Millisecond), all.gauge.Round(10*time.Millisecond), seedWorst.Round(10*time.Millisecond))
	}
	builds := float64(circAll*2) / wall.Seconds()
	s.note("4 soak: streams open at most %d (engine's count %d, cap %d); onion circuits built %.2f a second (2 a new circuit), the most in a minute %d (%.2f a second); pill not ready %d of %d s",
		worstStreams, worstEngine, torStreamCap, builds, worstCirc*2, float64(worstCirc*2)/60, notOK.Load(), looks.Load())
	smu.Unlock()

	if s.pub {
		s.note("4 soak: the relay not ours: streams open at most %d, open in %d of %d looks", pubMost, pubLooks, allLooks)
	}
	s.note("4 soak: the worst minute's new circuits by where: %v", worstCircBy)
	s.note("4 soak: circuit builds to our relays %.2f a second, the most in a minute %d; to the relay not ours (its sweep mostly) %.2f a second, the most in a minute %d",
		float64(oursAll*2)/wall.Seconds(), worstOurs*2, float64(pubAll*2)/wall.Seconds(), worstPubC*2)
	s.note("4 soak: the engine's count at its most in a look %d, relays not ours %d of them (their floor %d)", engLook, engLookOthers, torStreamOthersFloor)
	// pass, as written in TORBP-064.md before the run
	if s.pub && pubLooks*2 < allLooks {
		s.fail("4 soak: the relay not ours had a stream in %d of %d looks: the budget kept it out", pubLooks, allLooks)
	}
	if worstStreams > torStreamCap || worstEngine > torStreamCap {
		s.fail("4 soak: %d streams open at once (engine %d), the cap is %d", worstStreams, worstEngine, torStreamCap)
	}
	// the minute's line is ours: the public sweep reads each address on
	// each public relay once a round at the rate 0.6.3 set, counted apart
	if worstOurs*2 > 210 || builds > 3 {
		s.fail("4 soak: circuit builds to our relays %d in a minute, all %.2f a second over the hour (at most 210 and 3)", worstOurs*2, builds)
	}
	for c, n := range lost {
		if n > 0 {
			s.fail("4 soak: %d %s wraps never came", n, c)
		}
	}
	quietMax := round*115/100 + 30*time.Second
	for _, c := range []string{"quiet", "group quiet"} {
		if m := ltQuant(by[c], 1); m > quietMax {
			s.fail("4 soak: a %s wrap took %s, the bound is %s", c, m.Round(time.Second), quietMax.Round(time.Second))
		}
	}
	if m := ltQuant(by["hidden quiet"], 1); m > rotSideRound*115/100+30*time.Second {
		s.fail("4 soak: a hidden quiet wrap took %s, the side's bound is %s", m.Round(time.Second), (rotSideRound*115/100 + 30*time.Second).Round(time.Second))
	}
	if s.pub && len(by["public live"])+lost["public live"] == 0 {
		s.fail("4 soak: no wrap seeded on the relay not ours alone")
	}
	if m := ltQuant(by["public live"], 1); m > 10*time.Second {
		s.fail("4 soak: a wrap on the relay not ours alone took %s, the bound is 10 s", m.Round(100*time.Millisecond))
	}
	for _, c := range []string{"live", "group live"} {
		if m := ltQuant(by[c], 1); m > 5*time.Second {
			s.fail("4 soak: a %s wrap took %s, the bound is 5 s", c, m.Round(100*time.Millisecond))
		}
	}
	if sendFails.Load() > 0 {
		s.fail("4 soak: %d sends failed", sendFails.Load())
	}
	if s.sendP95 > 0 {
		// the stand-in answers in milliseconds: a floor for timer noise
		lim := max(2*s.sendP95, 250*time.Millisecond)
		smu.Lock()
		p, o := ltQuant(sends, 0.95), ltQuant(opens, 0.95)
		smu.Unlock()
		if p > lim || o > lim {
			s.fail("4 soak: send p95 %s, open chat's %s, at most %s (2x the 500 run's, 250 ms at least)", p, o, lim)
		}
	}
	if notOK.Load() > 0 {
		s.fail("4 soak: the pill read not ready for %d s with our relays up", notOK.Load())
	}
}
