// SPDX-License-Identifier: GPL-3.0-or-later
package main

import (
	"encoding/hex"
	"log"
	"os"
	"strings"
	"testing"
	"time"

	"fiatjaf.com/nostr"
	"github.com/mailru/easyjson"
	nostr2 "github.com/nbd-wtf/go-nostr"
)

// a wrap to pk that never opens, stamped at, from a throwaway key as
// anyone can make one
func junkWrap(t *testing.T, pk string, at nostr.Timestamp) nostr.Event {
	t.Helper()
	sk := nostr2.GeneratePrivateKey()
	b := make([]byte, 96)
	for i := range b {
		b[i] = byte(i * 7)
	}
	e2 := nostr2.Event{Kind: 1059, CreatedAt: nostr2.Timestamp(at), Content: hex.EncodeToString(b), Tags: nostr2.Tags{{"p", pk}}}
	if err := e2.Sign(sk); err != nil {
		t.Fatal(err)
	}
	var ev nostr.Event
	if err := easyjson.Unmarshal([]byte(e2.String()), &ev); err != nil {
		t.Fatal(err)
	}
	return ev
}

func (s *relayStandIn) sentCount() int {
	s.mu.Lock()
	defer s.mu.Unlock()
	return s.resent
}

// the relay sent nothing more for a while: the walk under way is over
func settle(t *testing.T, r *relayStandIn) {
	t.Helper()
	n, still := r.sentCount(), time.Now()
	for end := time.Now().Add(30 * time.Second); time.Now().Before(end); time.Sleep(50 * time.Millisecond) {
		if m := r.sentCount(); m != n {
			n, still = m, time.Now()
		} else if time.Since(still) > 1500*time.Millisecond {
			return
		}
	}
	t.Fatal("the relay never went quiet")
}

// what a process keeps in memory of an address's walks, gone, the files
// kept: the runner stopped as at a cold start
func coldStop(t *testing.T, key, pk string, relays ...*relayStandIn) {
	t.Helper()
	nostrMu.Lock()
	if cancel, ok := nostrSubs[key]; ok {
		cancel()
		delete(nostrSubs, key)
	}
	nostrMu.Unlock()
	for end := time.Now().Add(15 * time.Second); runnersLive.Load() > 0; {
		if time.Now().After(end) {
			t.Fatalf("%d runners still going", runnersLive.Load())
		}
		time.Sleep(10 * time.Millisecond)
	}
	var keys []string
	for _, r := range relays {
		keys = append(keys, catchupKey(r.url(), pk))
	}
	forgetCatchup(keys...)
	dropJunk(pk)
	heardMu.Lock()
	for _, k := range keys {
		delete(heardAt, k)
	}
	heardMu.Unlock()
}

// a stranger fills a first-contact address with wraps that never open,
// most of them old, some newer than a real hello there. the hello comes
// in, on a walk that pauses in the junk; the next start steps over the old
// junk; and a hello that reaches the relay after that start, among the
// newer junk, comes in too
func TestJunkOnAFirstContactAddressIsNotFetchedEveryStart(t *testing.T) {
	socks := newSocksStandIn(t)
	a := newRelayStandIn(t, 0)
	useStandIns(t, modePrivate, socks, a)
	freshInbox(t)
	oldCap, oldPause := junkWalkCap, junkPause
	junkWalkCap, junkPause = 40, 200*time.Millisecond
	t.Cleanup(func() { junkWalkCap, junkPause = oldCap, oldPause })
	me, err := identityOf(mainIdent)
	if err != nil {
		t.Fatal(err)
	}
	sk := nostr2.GeneratePrivateKey()
	pk, err := fcKeyPk(sk)
	if err != nil {
		t.Fatal(err)
	}
	invite := hex.EncodeToString(make([]byte, 16))
	t.Cleanup(func() { unsubscribeFcKey(mainIdent, invite) })
	tag := fcSubKey(mainIdent, invite)
	// a last start two days ago: the window reaches back past all of it
	_, last := addressFiles(pk)
	if err := os.WriteFile(last, []byte("1"), 0600); err != nil {
		t.Fatal(err)
	}

	now := nostr.Now()
	real1 := helloStored(t, newXid(t), me.pub, pk, "KHL1 first")
	// old junk, below where a late wrap can land
	old := 0
	for i := 0; i < 400; i++ {
		a.store(junkWrap(t, pk, now-26*3600-nostr.Timestamp(i*180)))
		old++
	}
	// newer junk, pages of it above the real hello, and some below it
	const newer = 300
	for i := 0; i < newer; i++ {
		at := real1.CreatedAt + 1 + nostr.Timestamp(i)*(now-real1.CreatedAt)/newer
		a.store(junkWrap(t, pk, min(at, now)))
	}
	for i := 0; i < 20; i++ {
		a.store(junkWrap(t, pk, real1.CreatedAt-1-nostr.Timestamp(i*60)))
	}
	a.store(real1)

	logs := &logSink{}
	oldOut := log.Writer()
	log.SetOutput(logs)
	t.Cleanup(func() { log.SetOutput(oldOut) })
	if err := subscribeFcKey(mainIdent, invite, sk); err != nil {
		t.Fatal(err)
	}
	key := catchupKey(a.url(), pk)
	pausedBefore := 0
	waitFor(t, "the hello under the junk", 30*time.Second, func() bool {
		pausedBefore = strings.Count(logs.String(), "walk paused after")
		return inboxHasAt(tag, "KHL1 first")
	})
	// it lay under pages of junk: the walk paused on its way to it
	if pausedBefore < 2 {
		t.Fatalf("the walk paused %d times before the hello", pausedBefore)
	}
	waitFor(t, "the walk to its end, the old junk kept as walked", 30*time.Second, func() bool {
		j := junkOf(key)
		return j.Started() && j.Cursor == 0
	})
	first := a.sentCount()
	j := junkOf(key)
	if int64(j.Top) > time.Now().Add(-junkClip).Unix() {
		t.Fatalf("a stretch a late wrap can reach is stepped over: top %d", j.Top)
	}
	b, err := os.ReadFile(junkFile(pk))
	if err != nil || !strings.Contains(string(b), a.url()+" ") {
		t.Fatalf("the stretch is not on disk: %q %v", b, err)
	}

	// a cold start, and a hello that reached the relay after the first
	// walk, stamped in among the newer junk
	coldStop(t, tag, pk, a)
	real2 := helloStored(t, newXid(t), me.pub, pk, "KHL1 second")
	// more junk above it than a first answer holds: a page brings it
	for i := 0; i < 150; i++ {
		a.store(junkWrap(t, pk, min(real2.CreatedAt+1+nostr.Timestamp(i), now)))
	}
	a.store(real2)
	if err := subscribeFcKey(mainIdent, invite, sk); err != nil {
		t.Fatal(err)
	}
	waitFor(t, "the late hello after the start", 30*time.Second, func() bool {
		return inboxHasAt(tag, "KHL1 second")
	})
	settle(t, a)
	second := a.sentCount() - first
	t.Logf("sent on the first start %d, on the second %d", first, second)
	if first <= old {
		t.Fatalf("the first start fetched %d, fewer than the old junk", first)
	}
	if second > first-old/2 {
		t.Fatalf("the second start fetched %d of the first's %d: the old junk again", second, first)
	}
}
