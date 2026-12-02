// SPDX-License-Identifier: GPL-3.0-or-later
package main

// the fast route's second round: the public relays while our first store is
// down, a send it missed reaching private readers, late top-ups as fresh
// wraps, nothing of it on the private route, the sealed queue file, and no
// public relay ever dialled in the clear.

import (
	"context"
	"encoding/base64"
	"encoding/hex"
	"encoding/json"
	"os"
	"strconv"
	"strings"
	"sync"
	"testing"
	"time"

	"fiatjaf.com/nostr"
	"github.com/mailru/easyjson"
	nostr2 "github.com/nbd-wtf/go-nostr"
	"github.com/nbd-wtf/go-nostr/nip44"
)

// a wrap from one identity to another, stamped at, its seal kept as the
// send path keeps it
func wrapKeptAt(t *testing.T, from xid, to [32]byte, body string, at time.Time) nostr.Event {
	t.Helper()
	sndSk, sndPk, err := nip17DeriveRoleAs(from, to, nip17SndInfo, hex.EncodeToString(from.pub[:]))
	if err != nil {
		t.Fatal(err)
	}
	_, rcvPk, err := nip17DeriveRoleAs(from, to, nip17RcvInfo, hex.EncodeToString(to[:]))
	if err != nil {
		t.Fatal(err)
	}
	ck, err := nip44.GenerateConversationKey(rcvPk, sndSk)
	if err != nil {
		t.Fatal(err)
	}
	rumor := nostr2.Event{Kind: 14, CreatedAt: nostr2.Now(), PubKey: sndPk, Content: body,
		Tags: nostr2.Tags{{"p", rcvPk}}}
	exp := wrapExpiry(time.Now())
	gw, err := giftWrapKept(rumor, rcvPk,
		func(pt string) (string, error) { return nip44.Encrypt(pt, ck) },
		func(e *nostr2.Event) error { return e.Sign(sndSk) },
		func(e *nostr2.Event) {
			e.CreatedAt = nostr2.Timestamp(at.Unix())
			e.Tags = append(e.Tags, nostr2.Tag{"expiration", exp})
		})
	if err != nil {
		t.Fatal(err)
	}
	var ev nostr.Event
	if err := easyjson.Unmarshal([]byte(gw.String()), &ev); err != nil {
		t.Fatal(err)
	}
	return ev
}

// tor carries for the test, and the fast route's times are short
func fastTorUp(t *testing.T) {
	t.Helper()
	statusMu.RLock()
	oldStatus := torStatus
	statusMu.RUnlock()
	setStatus("bootstrapped")
	liveMu.Lock()
	oldAfter, oldSpan := fastDownAfter, fastFailSpan
	fastDownAfter, fastFailSpan = 2*time.Second, time.Second
	liveMu.Unlock()
	t.Cleanup(func() {
		setStatus(oldStatus)
		liveMu.Lock()
		fastDownAfter, fastFailSpan = oldAfter, oldSpan
		liveMu.Unlock()
	})
}

// two stores and a public backup reached through the socks stand-in
func useTwoStoresAndBackup(t *testing.T) (a, b, p *relayStandIn, socks *socksStandIn) {
	t.Helper()
	a, b, p = newRelayStandIn(t, 0), newRelayStandIn(t, 0), newRelayStandIn(t, 0)
	socks = newSocksStandIn(t)
	useStandIns(t, modeBalanced, socks, a, b)
	old, oldSpread := secondRelayHost.get(), secondFirstSpread
	secondRelayHost.put(strings.TrimPrefix(b.url(), "ws://"))
	secondFirstSpread = 0
	t.Cleanup(func() {
		// runners read the spread until they are out
		runnersGone(t)
		secondRelayHost.put(old)
		secondFirstSpread = oldSpread
	})
	freshInbox(t)
	setBackups([]string{p.url()})
	p.mu.Lock()
	p.keep = true
	p.mu.Unlock()
	return a, b, p, socks
}

// every connection the relay saw came through tor's socks port
func allThroughSocks(t *testing.T, r *relayStandIn, socks *socksStandIn) {
	t.Helper()
	for _, c := range r.snapshot() {
		if _, ok := socks.nameOf(c.remote); !ok {
			t.Fatalf("a public relay was reached in the clear from %s", c.remote)
		}
	}
}

func acceptedOf(r *relayStandIn) int {
	r.mu.Lock()
	defer r.mu.Unlock()
	return r.accepted
}

func gotID(r *relayStandIn, id nostr.ID) bool {
	for _, c := range r.snapshot() {
		for _, e := range c.got {
			if e.ID == id {
				return true
			}
		}
	}
	return false
}

// while the first store is down the backups are read and written through
// tor, the second store answering or not, and let go once the first is back
func TestPublicRelaysWhileOurFirstIsDown(t *testing.T) {
	a, b, p, socks := useTwoStoresAndBackup(t)
	fastTorUp(t)
	peer := newXid(t)
	tag := hex.EncodeToString(peer.pub[:])
	rcv := mustRcv(t, peer)
	ctx, cancel := context.WithCancel(context.Background())
	t.Cleanup(cancel)
	go nostrSubscribeRunner(ctx, tag, mainPair(peer.pub), rcv)
	waitFor(t, "both of ours listen", 10*time.Second, func() bool {
		return len(a.snapshot()) > 0 && len(b.snapshot()) > 0
	})
	if ok := nostrPublishMulti(context.Background(), laneEveryday, wrapToAt(t, peer, myXPub, "one", time.Now())); ok < 1 {
		t.Fatal("not sent")
	}
	time.Sleep(3 * time.Second)
	if n := len(p.snapshot()); n != 0 {
		t.Fatalf("with both of ours up the public relay saw %d sockets", n)
	}

	// the first goes, the second carries on and keeps answering
	standInDown(a, true)
	busy, stopBusy := context.WithCancel(context.Background())
	defer stopBusy()
	go func() {
		for i := 0; busy.Err() == nil; i++ {
			b.pushLive(wrapToAt(t, peer, myXPub, "b "+strconv.Itoa(i), time.Now()))
			time.Sleep(300 * time.Millisecond)
		}
	}()
	p.store(wrapToAt(t, peer, myXPub, "a private contact wrote", time.Now().Add(-time.Minute)))
	waitFor(t, "the backup read", 30*time.Second, func() bool { return inboxHas(tag + "|a private contact wrote") })
	if ownRelayDown() {
		t.Fatal("ours counted as down while the second store answered")
	}
	if ok := nostrPublishMulti(context.Background(), laneEveryday, wrapToAt(t, peer, myXPub, "two", time.Now())); ok < 1 {
		t.Fatal("not sent while the first is down")
	}
	waitFor(t, "the public relay took the send", 10*time.Second, func() bool { return acceptedOf(p) >= 1 })
	allThroughSocks(t, p, socks)
	stopBusy()

	// the first is back: every socket on the backup goes, the kept publish
	// socket too, long before its idle time
	standInDown(a, false)
	kickRelays()
	waitFor(t, "the backup let go", 20*time.Second, func() bool {
		for _, c := range p.snapshot() {
			if c.closed.IsZero() {
				return false
			}
		}
		return !firstStoreDown()
	})
}

// a send the first store missed, with tor up, also reaches the public
// relays through tor at once: private readers and versions before the
// second store read only the first store and those
func TestASendOurFirstMissedGoesToThePublicRelays(t *testing.T) {
	a, _, p, socks := useTwoStoresAndBackup(t)
	fastTorUp(t)
	standInDown(a, true)
	peer := newXid(t)
	ev := wrapToAt(t, peer, myXPub, "missed by the first", time.Now())
	if ok := nostrPublishMulti(context.Background(), laneEveryday, ev); ok < 1 {
		t.Fatal("not sent")
	}
	waitFor(t, "the public copy", 15*time.Second, func() bool { return gotID(p, ev.ID) })
	allThroughSocks(t, p, socks)
	// a send the first store took goes nowhere else
	standInDown(a, false)
	ev2 := wrapToAt(t, peer, myXPub, "taken by the first", time.Now())
	if ok := nostrPublishMulti(context.Background(), laneEveryday, ev2); ok < 1 {
		t.Fatal("not sent")
	}
	waitFor(t, "the first took it", 10*time.Second, func() bool { return gotID(a, ev2.ID) })
	time.Sleep(time.Second)
	if gotID(p, ev2.ID) {
		t.Fatal("a send the first store took went to a public relay")
	}
}

// the first store is down six hours. a send it missed, stamped back as
// every wrap is, waits; when the store is back the queue sends a fresh wrap
// around the same seal, and a reader of that store alone whose window moved
// on with the hours reads it there
func TestALateTopUpIsAFreshWrap(t *testing.T) {
	a, b := newRelayStandIn(t, 0), newRelayStandIn(t, 0)
	useTwoStores(t, a, b)
	a.mu.Lock()
	a.keep = true
	a.mu.Unlock()
	standInDown(a, true)
	sender, reader := newXid(t), newXid(t)
	mu.Lock()
	setMainForTest(sender.priv, sender.pub)
	mu.Unlock()
	now := time.Now()
	// sent six hours ago, stamped up to ten hours before that
	ev := wrapKeptAt(t, sender, reader.pub, "sent while the first was down", now.Add(-15*time.Hour))
	if ok := nostrPublishMulti(context.Background(), laneEveryday, ev); ok < 1 {
		t.Fatal("not sent")
	}
	waitFor(t, "it waits for the first store", 10*time.Second, func() bool { return len(topupFor(storeFirst)) == 1 })
	topupMu.Lock()
	topupQueue[0].At = now.Add(-6 * time.Hour).Unix()
	topupMu.Unlock()

	standInDown(a, false)
	relayOK(a.url())
	var fresh nostr.Event
	waitFor(t, "the first store took a wrap", 10*time.Second, func() bool {
		for _, c := range a.snapshot() {
			if len(c.got) > 0 {
				fresh = c.got[0]
				return true
			}
		}
		return false
	})
	if fresh.ID == ev.ID {
		t.Fatal("six hours late, the old wrap went as it was")
	}
	if fresh.CreatedAt < nostr.Timestamp(now.Add(-10*time.Hour-time.Minute).Unix()) {
		t.Fatalf("the fresh wrap is stamped %s back", now.Sub(time.Unix(int64(fresh.CreatedAt), 0)))
	}

	// the reader: a version that reads the first store alone, its anchor
	// moved up to now by the hours of traffic since
	cancelReader := readFirstStoreAs(t, reader, sender, a, now.Add(-time.Minute))
	defer cancelReader()
	tag := hex.EncodeToString(sender.pub[:])
	waitFor(t, "the reader has it", 10*time.Second, func() bool { return inboxHas(tag + "|sent while the first was down") })
}

// runs a reader of store a alone as identity me, listening for from, its
// anchor at anchor
func readFirstStoreAs(t *testing.T, me, from xid, a *relayStandIn, anchor time.Time) func() {
	t.Helper()
	transportMode.Store(modeFast)
	setBackups(nil)
	// the sender's own ids, which a reader in the same process would skip
	nostrMu.Lock()
	nostrSentIDs = map[string]bool{}
	nostrMu.Unlock()
	setRelays([]string{a.url()})
	mu.Lock()
	setMainForTest(me.priv, me.pub)
	mu.Unlock()
	rcv := mustRcv(t, from)
	if err := os.WriteFile(anchorFile(rcv, storeFirst), []byte(strconv.FormatInt(anchor.Unix(), 10)), 0600); err != nil {
		t.Fatal(err)
	}
	ctx, cancel := context.WithCancel(context.Background())
	go nostrSubscribeRunner(ctx, hex.EncodeToString(from.pub[:]), mainPair(from.pub), rcv)
	return cancel
}

// private stays as it was: a send our relay missed queues nothing, and a
// switch to fast afterwards sends it nowhere
func TestPrivateQueuesNothingForASwitchToFast(t *testing.T) {
	a, p := newRelayStandIn(t, 0), newRelayStandIn(t, 0)
	b := newRelayStandIn(t, 0)
	socks := newSocksStandIn(t)
	useStandIns(t, modePrivate, socks, a, p)
	statusMu.RLock()
	oldStatus := torStatus
	statusMu.RUnlock()
	setStatus("bootstrapped")
	t.Cleanup(func() { setStatus(oldStatus) })
	standInDown(a, true)
	peer := newXid(t)
	evs := []nostr.Event{
		wrapToAt(t, peer, myXPub, "one", time.Now()),
		wrapToAt(t, peer, myXPub, "two", time.Now()),
	}
	for _, ev := range evs {
		if ok := nostrPublishMulti(context.Background(), laneEveryday, ev); ok < 1 {
			t.Fatal("not sent on private")
		}
	}
	time.Sleep(time.Second)
	if n := len(topupFor(storeFirst)); n != 0 {
		t.Fatalf("private queued %d wraps", n)
	}
	// to fast, the first store back
	old := secondRelayHost.get()
	secondRelayHost.put(strings.TrimPrefix(b.url(), "ws://"))
	t.Cleanup(func() { secondRelayHost.put(old) })
	switchMode(modeBalanced)
	setRelays([]string{a.url(), b.url()})
	standInDown(a, false)
	relayOK(a.url())
	time.Sleep(2 * time.Second)
	for _, ev := range evs {
		if gotID(a, ev.ID) {
			t.Fatal("a send made on private was flushed after the switch")
		}
	}
}

// the queue's file holds nothing readable, comes back after a restart, and
// keeps to the wrap's own expiration, the caps, and what is still wanted
func TestTheTopUpFileIsSealed(t *testing.T) {
	a, b := newRelayStandIn(t, 0), newRelayStandIn(t, 0)
	useTwoStores(t, a, b)
	old := topupMaxItems
	topupMaxItems = 3
	t.Cleanup(func() { topupMaxItems = old })
	peer, other := newXid(t), newXid(t)
	var evs []nostr.Event
	for i := 0; i < 5; i++ {
		ev := wrapKeptAt(t, testMain(), peer.pub, "w"+strconv.Itoa(i), time.Now())
		evs = append(evs, ev)
		topupAdd(storeFirst, laneEveryday, ev)
	}
	// a pair code's never waits
	topupAdd(storeFirst, pairLane("abc"), wrapToAt(t, peer, myXPub, "code", time.Now()))
	// one that expires before fourteen days is out when it does
	short := wrapToAt(t, peer, myXPub, "short", time.Now())
	short.Tags = append(short.Tags, nostr.Tag{"expiration", strconv.FormatInt(time.Now().Add(-time.Second).Unix(), 10)})
	topupAdd(storeFirst, laneEveryday, short)
	got := topupFor(storeFirst)
	if len(got) != 3 || got[0].Ev.ID != evs[2].ID {
		t.Fatalf("%d waiting, want the newest 3", len(got))
	}
	topupSync()
	raw, err := os.ReadFile(topupFile())
	if err != nil {
		t.Fatal(err)
	}
	for _, ev := range evs {
		if strings.Contains(string(raw), ev.ID.Hex()) || strings.Contains(string(raw), ev.Content[:20]) {
			t.Fatal("the file holds a wrap in the clear")
		}
	}
	if strings.Contains(string(raw), `"kind"`) || strings.Contains(string(raw), wrapAddr(evs[0])) {
		t.Fatal("the file holds a wrap's fields in the clear")
	}
	// nor once a line's encoding is undone
	for _, line := range strings.Split(strings.TrimSpace(string(raw)), "\n") {
		plain, _ := base64.RawStdEncoding.DecodeString(line)
		if strings.Contains(string(plain), wrapAddr(evs[0])) || strings.Contains(string(plain), evs[0].ID.Hex()) {
			t.Fatal("a line of the file is only encoded, not sealed")
		}
	}
	topupForget()
	if again := topupFor(storeFirst); len(again) != 3 || again[0].Ev.ID != evs[2].ID || again[0].Kept == nil {
		t.Fatalf("after a restart %d waiting", len(again))
	}
	// a contact deleted takes what waits for them, a room ended its lane's
	room := roomLane("feed")
	topupAdd(storeFirst, room, wrapKeptAt(t, testMain(), other.pub, "room", time.Now()))
	topupPurgeAddr(wrapAddr(evs[2]))
	topupPurgeLane(room)
	if n := len(topupFor(storeFirst)); n != 0 {
		t.Fatalf("%d left after the contact and the room went", n)
	}
	topupSync()
	topupForget()
	if n := len(topupFor(storeFirst)); n != 0 {
		t.Fatalf("%d came back after a restart", n)
	}
	// the wrong key opens nothing
	topupAdd(storeFirst, laneEveryday, wrapKeptAt(t, testMain(), peer.pub, "x", time.Now()))
	topupSync()
	topupForget()
	mu.Lock()
	setMainForTest(other.priv, other.pub)
	mu.Unlock()
	if n := len(topupFor(storeFirst)); n != 0 {
		t.Fatal("another identity read the queue")
	}
}

// a contact deleted on one identity takes only that identity's waiting
// wraps to them, on a v3 pair and on a v4 one
func TestUnsubscribePurgesOnlyThatIdentity(t *testing.T) {
	a, b := newRelayStandIn(t, 0), newRelayStandIn(t, 0)
	useTwoStores(t, a, b)
	putIdentity(5, newXid(t))
	t.Cleanup(func() { identDrop(5) })
	peer, peer4 := newXid(t), newXid(t)
	var s0, s5 [32]byte
	copy(s0[:], fixedSeed(3))
	copy(s5[:], fixedSeed(4))
	if err := putPairSeed(mainIdent, peer4.pub, s0); err != nil {
		t.Fatal(err)
	}
	if err := putPairSeed(5, peer4.pub, s5); err != nil {
		t.Fatal(err)
	}
	t.Cleanup(func() {
		identsMu.Lock()
		delete(pairSeeds, pairKey{mainIdent, hex.EncodeToString(peer4.pub[:])})
		identsMu.Unlock()
	})
	// a seeded pair is named with its seed, as the app names it
	queue := func(ident int, to [32]byte, seed *[32]byte) nostr.ID {
		t.Helper()
		c, err := pairOf(ident, to)
		if seed != nil {
			c, err = seededPairOf(ident, to, *seed)
		}
		if err != nil {
			t.Fatal(err)
		}
		gw, err := c.wrap("x")
		if err != nil {
			t.Fatal(err)
		}
		var ev nostr.Event
		if err := easyjson.Unmarshal([]byte(gw.String()), &ev); err != nil {
			t.Fatal(err)
		}
		topupAdd(storeFirst, laneEveryday, ev)
		return ev.ID
	}
	main3, five3 := queue(mainIdent, peer.pub, nil), queue(5, peer.pub, nil)
	main4, five4 := queue(mainIdent, peer4.pub, &s0), queue(5, peer4.pub, &s5)
	waiting := func() map[nostr.ID]bool {
		got := map[nostr.ID]bool{}
		for _, it := range topupFor(storeFirst) {
			got[it.Ev.ID] = true
		}
		return got
	}
	if n := len(waiting()); n != 4 {
		t.Fatalf("%d waiting, want 4", n)
	}
	if err := nostrUnsubscribe(5, hex.EncodeToString(peer.pub[:])); err != nil {
		t.Fatal(err)
	}
	if got := waiting(); got[five3] || !got[main3] || !got[main4] || !got[five4] {
		t.Fatalf("v3: %v left", got)
	}
	seeded := hex.EncodeToString(peer4.pub[:]) + "." + hex.EncodeToString(s5[:])
	if err := nostrUnsubscribe(5, seeded); err != nil {
		t.Fatal(err)
	}
	if got := waiting(); len(got) != 2 || !got[main3] || !got[main4] {
		t.Fatalf("v4: %v left", got)
	}
}

// a hidden chat's send that waits for a store waits in memory alone: the
// file opens with the everyday side's key, and no record there, added or
// done, says a hidden chat sent anything
func TestAHiddenChatsWaitStaysOutOfTheFile(t *testing.T) {
	a, b := newRelayStandIn(t, 0), newRelayStandIn(t, 0)
	useTwoStores(t, a, b)
	peer, hiddenPeer := newXid(t), newXid(t)
	every := wrapKeptAt(t, testMain(), peer.pub, "every", time.Now())
	hid := wrapKeptAt(t, testMain(), hiddenPeer.pub, "hidden", time.Now())
	lane := hiddenLane(hex.EncodeToString(hiddenPeer.pub[:]))
	topupAdd(storeFirst, laneEveryday, every)
	topupAdd(storeFirst, lane, hid)
	if got := topupFor(storeFirst); len(got) != 2 || got[1].Lane != lane {
		t.Fatalf("%d waiting, want both, the hidden one on its own lane", len(got))
	}
	inFile := func() (adds, dones int) {
		t.Helper()
		topupSync()
		raw, err := os.ReadFile(topupFile())
		if err != nil {
			t.Fatal(err)
		}
		for _, line := range strings.Split(strings.TrimSpace(string(raw)), "\n") {
			plain, ok := topupOpen(topupKey(), line)
			if !ok {
				continue
			}
			if strings.Contains(string(plain), hid.ID.Hex()) || strings.Contains(string(plain), laneHidden) {
				t.Fatal("the file names the hidden chat's wait")
			}
			var r topupRec
			if json.Unmarshal(plain, &r) == nil {
				if r.Add != nil {
					adds++
				} else if r.Done != "" {
					dones++
				}
			}
		}
		return
	}
	if adds, _ := inFile(); adds != 1 {
		t.Fatalf("%d added in the file, want the everyday one", adds)
	}
	topupDone(storeFirst, hid.ID)
	if _, dones := inFile(); dones != 0 {
		t.Fatal("a done for the hidden wait in the file")
	}
	topupAdd(storeFirst, lane, hid)
	topupForget()
	if got := topupFor(storeFirst); len(got) != 1 || got[0].Ev.ID != every.ID {
		t.Fatalf("after a restart %d waiting, want the everyday one alone", len(got))
	}
}

// a store's no ends a wrap, a slow down keeps it, and a wrap that keeps
// failing is given up on
func TestATopUpGivesUpOnANo(t *testing.T) {
	a, b := newRelayStandIn(t, 0), newRelayStandIn(t, 0)
	useTwoStores(t, a, b)
	oldRetry := topupRetry
	topupRetry = 0
	t.Cleanup(func() { topupRetry = oldRetry })
	peer := newXid(t)
	ev := wrapKeptAt(t, testMain(), peer.pub, "x", time.Now())
	for _, c := range []struct {
		refuse string
		kept   bool
	}{
		{"rate-limited: slow down", true},
		{"error: the relay is full, try later", true},
		{"blocked: no", false},
	} {
		topupAdd(storeFirst, laneEveryday, ev)
		a.mu.Lock()
		a.refuse = c.refuse
		a.mu.Unlock()
		topupFlush(storeFirst, a.url())
		if kept := len(topupFor(storeFirst)) == 1; kept != c.kept {
			t.Fatalf("%q: kept %v, want %v", c.refuse, kept, c.kept)
		}
	}
	// a slow down is waited out as long as the wrap lives, however often
	topupAdd(storeFirst, laneEveryday, ev)
	a.mu.Lock()
	a.refuse = "rate-limited: slow down"
	a.mu.Unlock()
	for i := 0; i < 3*topupMaxTries; i++ {
		topupFlush(storeFirst, a.url())
	}
	if n := len(topupFor(storeFirst)); n != 1 {
		t.Fatal("a wrap was given up on for being asked to slow down")
	}
	// the relay's own errors are tries, and a wrap that keeps meeting them
	// is let go after them
	a.mu.Lock()
	a.refuse = "error: the relay is full, try later"
	a.mu.Unlock()
	for i := 0; i < topupMaxTries+1 && len(topupFor(storeFirst)) > 0; i++ {
		topupFlush(storeFirst, a.url())
	}
	if n := len(topupFor(storeFirst)); n != 0 {
		t.Fatalf("still waiting after %d tries", topupMaxTries)
	}
}

// an answer from a relay is never held up by the queue's file
func TestAnAnswerNeverWaitsOnTheQueue(t *testing.T) {
	a, b := newRelayStandIn(t, 0), newRelayStandIn(t, 0)
	useTwoStores(t, a, b)
	topupAdd(storeFirst, laneEveryday, wrapKeptAt(t, testMain(), newXid(t).pub, "x", time.Now()))
	topupForget()
	topupFileMu.Lock()
	done := make(chan struct{})
	go func() {
		relayOK(a.url())
		close(done)
	}()
	select {
	case <-done:
	case <-time.After(time.Second):
		topupFileMu.Unlock()
		t.Fatal("an answer waited on the queue's file")
	}
	topupFileMu.Unlock()
}

// on fast a relay in the list that is not ours is reached through tor only
func TestAPublicRelayInTheListIsNeverDialledDirectly(t *testing.T) {
	a, b, p := newRelayStandIn(t, 0), newRelayStandIn(t, 0), newRelayStandIn(t, 0)
	socks := newSocksStandIn(t)
	useStandIns(t, modeBalanced, socks, a, b, p)
	old := secondRelayHost.get()
	secondRelayHost.put(strings.TrimPrefix(b.url(), "ws://"))
	t.Cleanup(func() { secondRelayHost.put(old) })
	freshInbox(t)
	statusMu.RLock()
	oldStatus := torStatus
	statusMu.RUnlock()
	setStatus("bootstrapped")
	t.Cleanup(func() { setStatus(oldStatus) })
	peer := newXid(t)
	ctx, cancel := context.WithCancel(context.Background())
	t.Cleanup(cancel)
	go nostrSubscribeRunner(ctx, hex.EncodeToString(peer.pub[:]), mainPair(peer.pub), mustRcv(t, peer))
	if ok := nostrPublishMulti(context.Background(), laneEveryday, wrapToAt(t, peer, myXPub, "x", time.Now())); ok < 1 {
		t.Fatal("not sent")
	}
	waitFor(t, "the public relay was reached", 15*time.Second, func() bool { return len(p.snapshot()) > 0 })
	allThroughSocks(t, p, socks)
	for _, r := range []*relayStandIn{a, b} {
		for _, c := range r.snapshot() {
			if _, ok := socks.nameOf(c.remote); ok {
				t.Fatal("one of ours went through tor on fast")
			}
		}
	}
}

// a backup waiting for tor dials as soon as tor carries, not at its next
// look minutes later
func TestABackupDialsWhenTorComesUp(t *testing.T) {
	a, _, p, socks := useTwoStoresAndBackup(t)
	standInDown(a, true)
	statusMu.RLock()
	oldStatus := torStatus
	statusMu.RUnlock()
	setStatus("starting")
	t.Cleanup(func() { setStatus(oldStatus) })
	liveMu.Lock()
	firstDown = true
	liveMu.Unlock()
	peer := newXid(t)
	ctx, cancel := context.WithCancel(context.Background())
	t.Cleanup(cancel)
	go nostrSubscribeRunner(ctx, hex.EncodeToString(peer.pub[:]), mainPair(peer.pub), mustRcv(t, peer))
	time.Sleep(time.Second)
	if len(p.snapshot()) != 0 {
		t.Fatal("a backup dialled before tor carried")
	}
	setStatus("bootstrapped")
	waitFor(t, "the backup dialled", 5*time.Second, func() bool { return len(p.snapshot()) > 0 })
	allThroughSocks(t, p, socks)
}

// woken because none of ours answers, our runners redial spread out, not in
// one instant
func TestOursGoneSpreadsTheRedials(t *testing.T) {
	old := goneSpread
	goneSpread = time.Second
	t.Cleanup(func() { goneSpread = old })
	var mu sync.Mutex
	var at []time.Duration
	start := time.Now()
	var wg sync.WaitGroup
	for i := 0; i < 20; i++ {
		wg.Add(1)
		go func() {
			defer wg.Done()
			napFor(context.Background(), time.Minute, true)
			mu.Lock()
			at = append(at, time.Since(start))
			mu.Unlock()
		}()
	}
	time.Sleep(100 * time.Millisecond)
	oursGoneWake()
	wg.Wait()
	lo, hi := at[0], at[0]
	for _, d := range at {
		lo, hi = min(lo, d), max(hi, d)
	}
	if hi > 2*time.Second {
		t.Fatalf("a runner woke %s after the wake", hi)
	}
	if hi-lo < 300*time.Millisecond {
		t.Fatalf("twenty runners redialled within %s of each other", hi-lo)
	}
}

// private with both onions: store 1, store 2, the public relays, all through
// tor, each lane on its own circuits. a reader keeps receiving while store
// 1's onion is down, a send reaches both onions and the public relays, and
// nothing is dialled in the clear
func TestPrivateReadsAndWritesBothOnions(t *testing.T) {
	a, b, p := newRelayStandIn(t, 0), newRelayStandIn(t, 0), newRelayStandIn(t, 0)
	socks := newSocksStandIn(t)
	useStandIns(t, modePrivate, socks, a, b, p)
	old, oldSpread := secondRelayHost.get(), secondFirstSpread
	secondRelayHost.put(strings.TrimPrefix(b.url(), "ws://"))
	secondFirstSpread = 0
	t.Cleanup(func() {
		// runners read the spread until they are out
		runnersGone(t)
		secondRelayHost.put(old)
		secondFirstSpread = oldSpread
	})
	freshInbox(t)
	statusMu.RLock()
	oldStatus := torStatus
	statusMu.RUnlock()
	setStatus("bootstrapped")
	t.Cleanup(func() { setStatus(oldStatus) })
	urls := []string{a.url(), b.url(), p.url()}
	if storeOf(urls, a.url()) != storeFirst || storeOf(urls, b.url()) != storeSecond || !storeLead(urls, b.url()) {
		t.Fatal("the two onions are not two stores")
	}

	peer := newXid(t)
	tag := hex.EncodeToString(peer.pub[:])
	rcv := mustRcv(t, peer)
	ctx, cancel := context.WithCancel(context.Background())
	t.Cleanup(cancel)
	go nostrSubscribeRunner(ctx, tag, mainPair(peer.pub), rcv)
	waitFor(t, "all three listen", 15*time.Second, func() bool {
		return len(a.snapshot()) > 0 && len(b.snapshot()) > 0 && len(p.snapshot()) > 0
	})
	// the second store's first walk starts at the day it went live
	if s := b.snapshot()[0].reqs[0].filter.Since; int64(s) != secondLiveAt-12*3600 {
		t.Fatalf("the second onion's first walk asked from %d", s)
	}

	// a send reaches both onions and the public relay, and queues nothing
	ev := wrapToAt(t, peer, myXPub, "to everyone", time.Now())
	if ok := nostrPublishMulti(context.Background(), laneEveryday, ev); ok < 1 {
		t.Fatal("not sent")
	}
	waitFor(t, "every relay took it", 15*time.Second, func() bool {
		return gotID(a, ev.ID) && gotID(b, ev.ID) && gotID(p, ev.ID)
	})

	// store 1's onion goes: the reader keeps receiving through the second
	standInDown(a, true)
	b.pushLive(wrapToAt(t, peer, myXPub, "through the second onion", time.Now()))
	waitFor(t, "the second onion carried", 15*time.Second, func() bool {
		return inboxHas(tag + "|through the second onion")
	})
	// a send while it is down still goes out, and nothing waits for later
	ev2 := wrapToAt(t, peer, myXPub, "while the first is down", time.Now())
	if ok := nostrPublishMulti(context.Background(), laneEveryday, ev2); ok < 1 {
		t.Fatal("not sent while the first onion is down")
	}
	waitFor(t, "the second onion took it", 15*time.Second, func() bool { return gotID(b, ev2.ID) })
	time.Sleep(time.Second)
	if n := len(topupFor(storeFirst)); n != 0 {
		t.Fatalf("private queued %d wraps", n)
	}
	for _, r := range []*relayStandIn{a, b, p} {
		allThroughSocks(t, r, socks)
	}
}

// a seal is kept only while it may be needed: gone once every store took the
// wrap or the queue has its own copy, and never more than keptMaxBytes, the
// oldest out first
func TestKeptSealsGoWhenDoneAndStaySmall(t *testing.T) {
	a, b := newRelayStandIn(t, 0), newRelayStandIn(t, 0)
	useTwoStores(t, a, b)
	peer := newXid(t)
	both := wrapKeptAt(t, testMain(), peer.pub, "both took it", time.Now())
	if _, ok := keptSealOf(both.ID.Hex()); !ok {
		t.Fatal("no seal kept for a wrap just made")
	}
	if ok := nostrPublishMulti(context.Background(), laneEveryday, both); ok < 1 {
		t.Fatal("not sent")
	}
	waitFor(t, "the seal let go", 10*time.Second, func() bool {
		_, ok := keptSealOf(both.ID.Hex())
		return !ok
	})
	// queued: the queue holds the seal, the memory does not
	standInDown(a, true)
	missed := wrapKeptAt(t, testMain(), peer.pub, "the first missed it", time.Now())
	if ok := nostrPublishMulti(context.Background(), laneEveryday, missed); ok < 1 {
		t.Fatal("not sent")
	}
	waitFor(t, "it waits", 10*time.Second, func() bool { return len(topupFor(storeFirst)) == 1 })
	if topupFor(storeFirst)[0].Kept == nil {
		t.Fatal("the queue has no seal to wrap it again")
	}
	if _, ok := keptSealOf(missed.ID.Hex()); ok {
		t.Fatal("the seal stayed in memory with the queue holding it")
	}

	// past the cap the oldest go, the newest stay
	keptMu.Lock()
	keptSeals, keptAt, keptOrder, keptBytes = map[string]keptSeal{}, map[string]time.Time{}, nil, 0
	keptMu.Unlock()
	one := keptSeal{Seal: strings.Repeat("x", 1000), To: "p"}
	old := keptMaxBytes
	keptMaxBytes = 3*one.size() + 10
	t.Cleanup(func() { keptMaxBytes = old })
	for i := 0; i < 5; i++ {
		keepSeal(strconv.Itoa(i), one)
		// past the young span, so room may be made
		ageSeal(strconv.Itoa(i))
	}
	for i, want := range []bool{false, false, true, true, true} {
		if _, ok := keptSealOf(strconv.Itoa(i)); ok != want {
			t.Fatalf("seal %d kept %v, want %v", i, ok, want)
		}
	}
	keptMu.Lock()
	bytes := keptBytes
	keptMu.Unlock()
	if bytes > keptMaxBytes {
		t.Fatalf("%d bytes kept past the cap of %d", bytes, keptMaxBytes)
	}
}

// the queue's byte cap counts the seals it holds
func TestTheQueueCapCountsTheSeals(t *testing.T) {
	a, b := newRelayStandIn(t, 0), newRelayStandIn(t, 0)
	useTwoStores(t, a, b)
	peer := newXid(t)
	evs := []nostr.Event{
		wrapKeptAt(t, testMain(), peer.pub, "one", time.Now()),
		wrapKeptAt(t, testMain(), peer.pub, "two", time.Now()),
	}
	k, _ := keptSealOf(evs[0].ID.Hex())
	// room for both wraps alone, not with their seals
	old := topupMaxBytes
	topupMaxBytes = 2*(len(evs[0].Content)+512) + k.size()/2
	t.Cleanup(func() { topupMaxBytes = old })
	for _, ev := range evs {
		topupAdd(storeFirst, laneEveryday, ev)
	}
	got := topupFor(storeFirst)
	if len(got) != 1 || got[0].Ev.ID != evs[1].ID {
		t.Fatalf("%d waiting, want the newer one alone", len(got))
	}
}

// a switch away from fast while our first store was down leaves the next
// route's rounds as they are: nothing of the old route's outage carries over
func TestASwitchForgetsTheFirstStoreDown(t *testing.T) {
	a, b := newRelayStandIn(t, 0), newRelayStandIn(t, 0)
	useTwoStores(t, a, b)
	liveMu.Lock()
	firstDown, firstKnown, firstFailedAt = true, true, ownClock()
	liveMu.Unlock()
	if sweepRound() != sweepEveryDown {
		t.Fatal("the first store down did not shorten the round")
	}
	switchMode(modePrivate)
	if firstStoreDown() {
		t.Fatal("private took over fast's first store down")
	}
	if r := sweepRound(); r != sweepEvery {
		t.Fatalf("private's round is %s after the switch, want %s", r, sweepEvery)
	}
	liveMu.Lock()
	known, failed := firstKnown, firstFailedAt
	liveMu.Unlock()
	if known || failed != 0 {
		t.Fatal("fast's failing span carried over")
	}
}

// off the private route an onion is never dialled by the direct client
func TestAnOnionGoesThroughTorOnFast(t *testing.T) {
	socks := newSocksStandIn(t)
	useStandIns(t, modeBalanced, socks)
	setRelays([]string{"wss://relay.kryfo.app", "ws://" + secondOnionHost})
	direct, err := torNostrClientFor(laneEveryday)
	if err != nil {
		t.Fatal(err)
	}
	for _, u := range []string{"ws://" + secondOnionHost, "ws://someone.onion"} {
		c, err := relayClientFor(laneEveryday, u)
		if err != nil {
			t.Fatal(err)
		}
		if c == direct {
			t.Fatalf("%s would be dialled directly", u)
		}
	}
	if c, _ := relayClientFor(laneEveryday, "wss://relay.kryfo.app"); c != direct {
		t.Fatal("our clearnet name went through tor on fast")
	}
}

// on fast a burner room's lane, a pair code's, a hidden chat's and the
// decoy's still go through tor to our own stores: the relay never sees this
// phone's ip on them. the first-contact lanes go straight there, as the
// messages do
func TestRoomAndPairLanesKeepTorOnFast(t *testing.T) {
	socks := newSocksStandIn(t)
	useStandIns(t, modeBalanced, socks)
	setRelays([]string{"wss://relay.kryfo.app", "wss://relay2.kryfo.app"})
	direct, err := torNostrClientFor(laneEveryday)
	if err != nil {
		t.Fatal(err)
	}
	decoy, _ := decoyLane()
	for _, lane := range []string{roomLane("ab12"), pairLane("cd34"), hiddenLane("ef56"), decoy} {
		for _, u := range []string{"wss://relay.kryfo.app", "wss://relay2.kryfo.app"} {
			c, err := relayClientFor(lane, u)
			if err != nil {
				t.Fatal(err)
			}
			if c == direct {
				t.Fatalf("%s went to %s from this phone's ip", laneKind(lane), u)
			}
			tor, err := torClientFor(lane)
			if err != nil {
				t.Fatal(err)
			}
			if c != tor {
				t.Fatalf("%s to %s is not its own tor client", laneKind(lane), u)
			}
		}
	}
	for _, lane := range []string{laneEveryday, batchLane(contactSet(mainIdent), 1), laneFirstContact, laneHello} {
		if c, _ := relayClientFor(lane, "wss://relay.kryfo.app"); c != direct {
			t.Fatalf("%s left the fast route", lane)
		}
	}
}

// a seal past its young span, as if made long ago
func ageSeal(id string) {
	keptMu.Lock()
	keptAt[id] = time.Now().Add(-keptYoung - time.Second)
	keptMu.Unlock()
}

// a seal whose send may still be on its way is never let go of for room:
// the cap gives way until it is older
func TestAYoungSealIsNeverEvicted(t *testing.T) {
	keptMu.Lock()
	keptSeals, keptAt, keptOrder, keptBytes = map[string]keptSeal{}, map[string]time.Time{}, nil, 0
	keptMu.Unlock()
	one := keptSeal{Seal: strings.Repeat("y", 1000), To: "p"}
	old := keptMaxBytes
	keptMaxBytes = 2*one.size() + 10
	t.Cleanup(func() { keptMaxBytes = old })
	for i := 0; i < 4; i++ {
		keepSeal("young"+strconv.Itoa(i), one)
	}
	for i := 0; i < 4; i++ {
		if _, ok := keptSealOf("young" + strconv.Itoa(i)); !ok {
			t.Fatalf("young seal %d let go of for room", i)
		}
	}
	// once they are old, the next one makes room from the oldest
	for i := 0; i < 4; i++ {
		ageSeal("young" + strconv.Itoa(i))
	}
	keepSeal("new", one)
	if _, ok := keptSealOf("young0"); ok {
		t.Fatal("an old seal stayed past the cap")
	}
	if _, ok := keptSealOf("new"); !ok {
		t.Fatal("the newest seal went")
	}
}

// a route that ended before any relay took the wrap keeps its seal: the
// send goes out again on the new route, and may need it
func TestASealOutlivesARouteThatEndedFirst(t *testing.T) {
	a, b := newRelayStandIn(t, 0), newRelayStandIn(t, 0)
	useTwoStores(t, a, b)
	ev := wrapKeptAt(t, testMain(), newXid(t).pub, "x", time.Now())
	ended := make(chan struct{})
	close(ended)
	if n := nostrPublishOn(context.Background(), laneEveryday, ev, ended); n != 0 {
		t.Fatalf("%d relays took it on a route that had ended", n)
	}
	time.Sleep(200 * time.Millisecond)
	if _, ok := keptSealOf(ev.ID.Hex()); !ok {
		t.Fatal("the seal went with a route nobody sent on")
	}
	// on a live route that every store took it on, it goes
	if ok := nostrPublishMulti(context.Background(), laneEveryday, ev); ok < 1 {
		t.Fatal("not sent")
	}
	waitFor(t, "the seal let go", 10*time.Second, func() bool {
		_, ok := keptSealOf(ev.ID.Hex())
		return !ok
	})
}

// fast runs no tor: with tor down the first-contact address is read, and a
// first contact and a hello sent, straight to our relay, as the messages
// go. a switch to private moves the address back to tor under its lane's
// name, and on private with tor down a first contact waits: never straight
func TestFirstContactFollowsTheRoute(t *testing.T) {
	socks := newSocksStandIn(t)
	r := newRelayStandIn(t, 0)
	useStandIns(t, modeBalanced, socks, r)
	mu.Lock()
	node := torNode
	torNode = nil
	mu.Unlock()
	nostrResetClient()
	fcSk, fcPk, err := nip17FirstContactKeysAs(testMain(), 0)
	if err != nil {
		t.Fatal(err)
	}
	ctx, cancel := context.WithCancel(context.Background())
	defer cancel()
	go nostrSubscribeRunnerFc(ctx, "firstcontact", fcSk, fcPk)
	waitFor(t, "the first-contact address on the relay", 15*time.Second, func() bool {
		return len(connsOn(r.snapshot(), []string{fcPk})) > 0
	})
	stranger := newXid(t)
	_, strangerFc, err := fcKeysFrom(stranger.priv, 0)
	if err != nil {
		t.Fatal(err)
	}
	if res := nostrSendFirstContact(mainIdent, hex.EncodeToString(stranger.pub[:]), strangerFc, "hi"); res != "ok" {
		t.Fatalf("first-contact send on fast with tor down: %s", res)
	}
	other := newXid(t)
	_, otherFc, err := fcKeysFrom(other.priv, 0)
	if err != nil {
		t.Fatal(err)
	}
	if res := nostrSendHello(mainIdent, hex.EncodeToString(other.pub[:]), otherFc, "hi"); res != "ok" {
		t.Fatalf("hello on fast with tor down: %s", res)
	}
	waitFor(t, "the first contacts on the relay", 15*time.Second, func() bool {
		c := r.snapshot()
		return len(connsOn(c, []string{strangerFc})) > 0 && len(connsOn(c, []string{otherFc})) > 0
	})
	for _, c := range connsOn(r.snapshot(), []string{fcPk, strangerFc, otherFc}) {
		if _, ok := socks.nameOf(c.remote); ok {
			t.Fatal("a first contact went through tor on fast")
		}
	}
	if n := socks.count(); n != 0 {
		t.Fatalf("%d streams through socks on fast", n)
	}

	// to private: the switch itself closes the straight socket. the app
	// then sets the list again and starts the runners anew
	switchMode(modePrivate)
	mu.Lock()
	torNode = node
	mu.Unlock()
	setRelays([]string{r.url()})
	waitFor(t, "the straight first-contact socket closed by the switch", 15*time.Second, func() bool {
		for _, c := range connsOn(r.snapshot(), []string{fcPk}) {
			if _, ok := socks.nameOf(c.remote); !ok && c.closed.IsZero() {
				return false
			}
		}
		return true
	})
	cancel()
	ctx2, cancel2 := context.WithCancel(context.Background())
	defer cancel2()
	go nostrSubscribeRunnerFc(ctx2, "firstcontact", fcSk, fcPk)
	waitFor(t, "the first-contact address through tor", 15*time.Second, func() bool {
		for _, c := range connsOn(r.snapshot(), []string{fcPk}) {
			if n, ok := socks.nameOf(c.remote); ok && n == laneName(laneFirstContact) {
				return true
			}
		}
		return false
	})
	for _, c := range connsOn(r.snapshot(), []string{fcPk}) {
		if _, ok := socks.nameOf(c.remote); !ok && c.closed.IsZero() {
			t.Fatal("a straight first-contact socket outlived the switch to private")
		}
	}

	// private with tor down: the first contact does not go, least of all
	// straight
	mu.Lock()
	torNode = nil
	mu.Unlock()
	nostrResetClient()
	late := newXid(t)
	_, lateFc, err := fcKeysFrom(late.priv, 0)
	if err != nil {
		t.Fatal(err)
	}
	if res := nostrSendFirstContact(mainIdent, hex.EncodeToString(late.pub[:]), lateFc, "hi"); res == "ok" {
		t.Fatal("a first contact went on private with tor down")
	}
	if n := len(connsOn(r.snapshot(), []string{lateFc})); n != 0 {
		t.Fatalf("a first contact reached the relay on private with tor down: %d", n)
	}
	mu.Lock()
	torNode = node
	mu.Unlock()
}

// private with tor down: a hello, an opener and a handle lookup are
// refused, and none of them reaches our relay or the registry straight
func TestPrivateAddsNeverGoStraight(t *testing.T) {
	socks := newSocksStandIn(t)
	r := newRelayStandIn(t, 0)
	useStandIns(t, modePrivate, socks, r)
	svc := newServiceStandIn(t)
	oldBase, oldSvc := handleBase, servicesWait
	handleBase = svc.srv.URL
	servicesWait = 600 * time.Millisecond
	defer func() { handleBase, servicesWait = oldBase, oldSvc }()
	mu.Lock()
	node := torNode
	torNode = nil
	mu.Unlock()
	defer func() {
		mu.Lock()
		torNode = node
		mu.Unlock()
	}()
	nostrResetClient()
	a, b := newXid(t), newXid(t)
	_, aFc, err := fcKeysFrom(a.priv, 0)
	if err != nil {
		t.Fatal(err)
	}
	_, bFc, err := fcKeysFrom(b.priv, 0)
	if err != nil {
		t.Fatal(err)
	}
	if res := nostrSendHello(mainIdent, hex.EncodeToString(a.pub[:]), aFc, "hi"); res == "ok" {
		t.Fatal("a hello went on private with tor down")
	}
	if res := nostrSendFirstContact(mainIdent, hex.EncodeToString(b.pub[:]), bFc, "hi"); res == "ok" {
		t.Fatal("an opener went on private with tor down")
	}
	if res := torGetJSON(svc.srv.URL + "/.well-known/kryfo.json?name=bob"); !strings.HasPrefix(res, "error") {
		t.Fatalf("a handle lookup on private with tor down: %s", res)
	}
	if n := len(connsOn(r.snapshot(), []string{aFc, bFc})); n != 0 {
		t.Fatalf("%d first contacts reached the relay with tor down", n)
	}
	if n := len(svc.remotes()); n != 0 {
		t.Fatalf("%d lookups reached the registry with tor down", n)
	}
}
