// SPDX-License-Identifier: GPL-3.0-or-later
package main

// light cover traffic, while kryfo is in use. while the phone is already
// connected, now and then a dummy wrap goes to one of its own receive
// addresses: an existing contact's mailbox, on a one-off tor path of its
// own, to our stores, as a message from that contact would land there. the phone's own runner fetches it, sees its
// seal is the cover key's, and keeps it as seen like any message. the relay
// keeps it its two weeks, as any wrap. dart never sees one.
//
// what it is built against and why each rule is there, in short:
//   - private only, and only with our stores alone in the list: on fast the
//     relay sees one ip read and write the address, and public relays in
//     the list would have to take the dummy too and read it back each sweep
//   - always-on only, and the app says so (HaloCoverSet): a dummy to an
//     address still registered for knocks would wake the phone
//   - a memoryless draw, its own random source, no look at traffic. a draw
//     that comes due across a sleep is dropped, so no dummy rides the burst
//     of a wake with the pings
//   - only from free room: no waiter in the publish line, places and tor
//     streams to spare, never two at once. a closed gate drops the dummy
//   - the three text sizes, weighted by what this phone's mailboxes got
//   - live units only: a rotated one reads twelve hours again each visit
//   - never a blocked contact's mailbox, never one gone hidden
//   - only while every store's relay info lists cover/1, and not within a
//     month of a knock registration this phone signed
// it does not hide when real 1:1 messages arrive: their receipts mark them

import "C"

import (
	"context"
	"crypto/rand"
	"encoding/hex"
	"encoding/json"
	"errors"
	"log"
	"maps"
	"math"
	mrand "math/rand/v2"
	"path/filepath"
	"slices"
	"strconv"
	"strings"
	"sync"
	"time"

	"fiatjaf.com/nostr"
	"github.com/mailru/easyjson"
	nostr2 "github.com/nbd-wtf/go-nostr"
	"github.com/nbd-wtf/go-nostr/nip44"
)

// what the unwrap says of a wrap sealed by this identity's cover key
var errCoverWrap = errors.New("cover")

const coverInfo = "kryfo-cover-v1"

// the mean gap between dummies while every gate is open. the one place to
// change the rate: at scale this becomes time.Hour and every cost halves
const coverMeanDefault = 30 * time.Minute

// how long a knock registration lives on our relay after it is signed
// (relay-live knockTTL): no dummy inside it, or the relay knocks for it
const coverKnockQuiet = 30 * 24 * time.Hour

// what our stores' relay info lists while they take cover. one that drops
// it stops cover without a release
const coverTag = "cover/1"

// the relay info check's own lane: it ties to nothing else
const laneCoverInfo = "coverinfo"

// the kind of a dummy's one-off lane (coverLane)
const laneCover = "cover"

// vars for the tests
var (
	// the mean gap, coverMeanDefault but in the tests
	coverMean = coverMeanDefault
	// how often the stores' info is asked again, about, and how long a yes
	// holds when they stop answering
	coverInfoEvery = 6 * time.Hour
	coverInfoHolds = 24 * time.Hour
	coverInfoRetry = 15 * time.Minute
	coverInfoFirst = 2 * time.Minute
	// a draw this late by the wall clock came across a sleep: dropped
	coverLate = 3 * time.Second
	// bytes on the wire in any 24 hours, by coverCost
	coverDayMost = int64(2 << 20)
	coverDay     = 24 * time.Hour
	// publish places left free for real sends
	coverPubRoom = 8
	// how long a dummy's lane outlives the call: its slowest entry may
	// still dial for publishWait, its sockets close on their own pubIdle
	// after, the name goes a little after that
	coverLaneKeep = func() time.Duration { return publishWait + pubIdle + 5*time.Second }
	// the clock, a seam for the tests
	coverNow = time.Now
)

// the plain message lengths of the three text sizes (wire_pad.dart: seal
// sizes 847, 2767 and 10447 as signal's wire), which wrap to 3949, 8729
// and 27841 bytes. the slice sizes are never drawn
var coverLens = [3]int{1200, 3760, 14000}

var cover struct {
	sync.Mutex
	// the app's word: always-on, nothing registered for knocks
	on bool
	// the app's own gates open, its switch aside: the stores are asked
	// then too, so a row with a switch of its own reads what they said
	gates bool
	// the main identity's addresses listened on, by runners on each
	addrs map[string]int
	// whose each address is: the subscription key and the peer
	who map[string]coverWho
	// the peers the app has blocked, and whether it said so this run: no
	// dummy before it did
	blocked     map[string]bool
	blockedTold bool
	// when this phone last signed a knock registration, as in the data
	// dir's file, and that dir
	knockAt  time.Time
	knockDir *string
	// a stamp, or an old install's, asked for before the dir was known
	knockLater time.Time
	oldLater   bool
	// our stores' word on cover: yes and when it was heard
	infoYes     bool
	infoAt      time.Time
	infoLooping bool
	// text-size wraps that reached those addresses this run, per size
	sizes [3]float64
	// the wrap content length of each size, measured once
	contentLen [3]int
	// what went out in the last coverDay: when and its cost
	spent []coverSpend
	// a dummy on its way
	busy bool
	// counters, for the log line and the tests
	sent, dropped, fetched int
	drops                  map[string]int
	looping                bool
	wake                   chan struct{}
	rnd                    *mrand.Rand
	// when the counters were last logged
	loggedAt time.Time
}

type coverWho struct {
	tag, peer string
}

type coverSpend struct {
	at   time.Time
	cost int64
}

// the gates that dropped dummies, for the tests
var coverDropHook func(why string)

// the cover key of an identity's address: from its private key and the
// address alone, so only this phone (and a restore of it) knows it, and a
// contact who reads our pair's mailbox cannot tie its dummies to another
// mailbox's. cached
type coverKeyAt struct {
	me  [32]byte
	rcv string
}

var (
	coverKeysMu sync.Mutex
	coverKeys   = map[coverKeyAt][2]string{}
)

func coverKeyOf(me xid, rcvPk string) (sk, pk string, err error) {
	coverKeysMu.Lock()
	defer coverKeysMu.Unlock()
	at := coverKeyAt{me.pub, rcvPk}
	if k, ok := coverKeys[at]; ok {
		return k[0], k[1], nil
	}
	if len(coverKeys) > 4096 {
		clear(coverKeys)
	}
	for ctr := 0; ctr < 4; ctr++ {
		seed := nostrHkdf(me.priv[:], me.pub[:], []byte(coverInfo+":"+rcvPk+":"+string(rune('0'+ctr))), 32)
		sk = hex.EncodeToString(seed)
		if pk, err = nostr2.GetPublicKey(sk); err == nil {
			coverKeys[at] = [2]string{sk, pk}
			return sk, pk, nil
		}
	}
	return "", "", errors.New("cover key derive failed")
}

// a rumor on rcvPk whose seal is not the peer's: errCoverWrap when it is
// this identity's cover key for the address, else the usual refusal
func coverOrRefuse(me xid, rcvPk, sealPk string) error {
	if _, pk, err := coverKeyOf(me, rcvPk); err == nil && sealPk == pk && !coverSeeOff {
		return errCoverWrap
	}
	return errors.New("seal not from expected peer")
}

// the tests' switch: dummies not recognised (COVERSEE_OFF)
var coverSeeOff = false

// a dummy for rcvPk, sealed with me's cover key, as long as a real message
// of size [size] (0-2). no id goes in nostrSentIDs: the runner must fetch it
func coverWrap(me xid, rcvPk string, size int) (nostr2.Event, error) {
	sk, pk, err := coverKeyOf(me, rcvPk)
	if err != nil {
		return nostr2.Event{}, err
	}
	rumor := nostr2.Event{
		Kind:      14,
		CreatedAt: nostr2.Now(),
		PubKey:    pk,
		Content:   coverFill(coverLens[size]),
		Tags:      nostr2.Tags{{"p", rcvPk}},
	}
	ck, err := nip44.GenerateConversationKey(rcvPk, sk)
	if err != nil {
		return nostr2.Event{}, err
	}
	exp := wrapExpiry(time.Now())
	gw, err := giftWrapKept(rumor, rcvPk,
		func(pt string) (string, error) { return nip44.Encrypt(pt, ck) },
		func(e *nostr2.Event) error { return e.Sign(sk) },
		func(e *nostr2.Event) { e.Tags = append(e.Tags, nostr2.Tag{"expiration", exp}) },
	)
	// nothing tops a dummy up: its seal is not kept
	forgetSeal(gw.ID)
	return gw, err
}

// n characters of base64's alphabet, random: json keeps them as they are,
// as it does signal's wire
func coverFill(n int) string {
	const abc = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
	b := make([]byte, n)
	rand.Read(b)
	for i := range b {
		b[i] = abc[int(b[i])&63]
	}
	return string(b)
}

// the app's word. on: always-on delivery and no knock registration left.
// the engine checks the route itself at every draw
//
//export HaloCoverSet
func HaloCoverSet(on C.int) *C.char {
	coverSet(on != 0)
	return C.CString("ok")
}

func coverSet(on bool) {
	cover.Lock()
	defer cover.Unlock()
	coverInitLocked()
	cover.on = on
	if on && !cover.looping {
		cover.looping = true
		go coverLoop()
	}
	coverInfoStartLocked()
}

// the app's own gates, the switch aside: mode, linked, forgets, data saver
//
//export HaloCoverGates
func HaloCoverGates(ok C.int) *C.char {
	coverGatesSet(ok != 0)
	return C.CString("ok")
}

func coverGatesSet(ok bool) {
	cover.Lock()
	defer cover.Unlock()
	coverInitLocked()
	cover.gates = ok
	coverInfoStartLocked()
}

// the info loop runs while cover is on or the app's gates are open
func coverInfoStartLocked() {
	if (cover.on || cover.gates) && !cover.infoLooping {
		cover.infoLooping = true
		go coverInfoLoop()
	}
	close(cover.wake)
	cover.wake = make(chan struct{})
}

func coverInitLocked() {
	if cover.addrs == nil {
		cover.addrs = map[string]int{}
		cover.who = map[string]coverWho{}
		cover.blocked = map[string]bool{}
		cover.drops = map[string]int{}
		cover.wake = make(chan struct{})
		var seed [32]byte
		rand.Read(seed[:])
		cover.rnd = mrand.New(mrand.NewChaCha8(seed))
	}
}

// a runner of the main identity's contact address rcvPk began, or ended.
// tag is its subscription key, peer the contact's key
func coverJoin(rcvPk, tag, peer string) {
	cover.Lock()
	defer cover.Unlock()
	coverInitLocked()
	cover.addrs[rcvPk]++
	cover.who[rcvPk] = coverWho{tag, strings.ToLower(peer)}
}

func coverLeave(rcvPk string) {
	cover.Lock()
	defer cover.Unlock()
	if cover.addrs[rcvPk]--; cover.addrs[rcvPk] <= 0 {
		delete(cover.addrs, rcvPk)
		delete(cover.who, rcvPk)
	}
}

// the peers blocked on the everyday side, as a json list of their keys.
// the whole list each time
//
//export HaloCoverBlocked
func HaloCoverBlocked(cPeers *C.char) *C.char {
	if err := coverBlockedSet(goStr(cPeers)); err != nil {
		return C.CString("error: " + err.Error())
	}
	return C.CString("ok")
}

func coverBlockedSet(peersJSON string) error {
	var peers []string
	if err := json.Unmarshal([]byte(peersJSON), &peers); err != nil {
		return errors.New("bad list")
	}
	cover.Lock()
	defer cover.Unlock()
	coverInitLocked()
	clear(cover.blocked)
	for _, p := range peers {
		cover.blocked[strings.ToLower(p)] = true
	}
	cover.blockedTold = true
	return nil
}

// the file that keeps when a knock registration was last signed here
func coverKnockFile(dir string) string { return filepath.Join(dir, "cover_knock") }

// when this phone last signed a knock registration, from the data dir's
// file once per dir. a stamp asked for while no dir was known goes into
// the file once one is
func coverKnockAtLocked() time.Time {
	dir := savedDataDir()
	if cover.knockDir != nil && *cover.knockDir == dir {
		return cover.knockAt
	}
	cover.knockDir, cover.knockAt = &dir, time.Time{}
	if dir == "" {
		cover.knockAt = cover.knockLater
		return cover.knockAt
	}
	b, err := vRead(coverKnockFile(dir))
	kept := err == nil
	if kept {
		if n, err := strconv.ParseInt(strings.TrimSpace(string(b)), 10, 64); err == nil {
			cover.knockAt = time.Unix(n, 0)
		} else {
			// a file that cannot be read: as if signed now
			cover.knockAt = coverNow()
		}
	}
	at := cover.knockLater
	if cover.oldLater && !kept {
		at = coverNow()
	}
	cover.knockLater, cover.oldLater = time.Time{}, false
	if at.After(cover.knockAt) {
		cover.knockAt = at
		coverKnockKeepLocked(dir, at)
	}
	return cover.knockAt
}

func coverKnockKeepLocked(dir string, at time.Time) {
	p := coverKnockFile(dir)
	err := vWrite(p+".tmp", []byte(strconv.FormatInt(at.Unix(), 10)))
	if err == nil {
		err = vRename(p+".tmp", p)
	}
	if err != nil {
		log.Printf("nostr: cover knock stamp not kept: %v", err)
	}
}

// a knock registration is signed now, or may have been (a restore: the
// old install's are not known). no dummy for coverKnockQuiet, and none
// still on its way once this returns, up to [wait]
func coverKnockSigned(wait time.Duration) {
	cover.Lock()
	coverInitLocked()
	coverKnockAtLocked()
	now := coverNow()
	cover.knockAt = now
	if dir := *cover.knockDir; dir != "" {
		coverKnockKeepLocked(dir, now)
	} else {
		cover.knockLater = now
	}
	cover.Unlock()
	end := time.Now().Add(wait)
	for coverBusyNow() && time.Now().Before(end) {
		time.Sleep(50 * time.Millisecond)
	}
}

// an install that used a knock mode before 0.6.4 kept no stamp, and its
// registrations may outlive their forgets: one now, when none is kept.
// once: the file stays after its month
//
//export HaloCoverOldKnocks
func HaloCoverOldKnocks() *C.char {
	coverOldKnocks()
	return C.CString("ok")
}

func coverOldKnocks() {
	cover.Lock()
	defer cover.Unlock()
	coverInitLocked()
	coverKnockAtLocked()
	dir := *cover.knockDir
	if dir == "" {
		cover.oldLater = true
		return
	}
	if _, err := vRead(coverKnockFile(dir)); err == nil {
		return
	}
	cover.knockAt = coverNow()
	coverKnockKeepLocked(dir, cover.knockAt)
}

// the app restored a backup: whatever the old install registered is not
// known here, so as if one was signed now
//
//export HaloCoverRestored
func HaloCoverRestored() *C.char {
	coverRestored()
	return C.CString("ok")
}

func coverRestored() { coverKnockSigned(0) }

// whether a knock registration of this phone may still live on the relay
func coverKnockLiveLocked() bool {
	at := coverKnockAtLocked()
	return !at.IsZero() && coverNow().Sub(at) < coverKnockQuiet
}

// a real wrap reached rcvPk: counted by its size when it is one of the
// text sizes on a contact's address
func coverHeard(rcvPk string, content int) {
	cover.Lock()
	defer cover.Unlock()
	if cover.addrs[rcvPk] == 0 {
		return
	}
	for i, n := range coverContentLensLocked() {
		if n == content {
			cover.sizes[i]++
			if cover.sizes[0]+cover.sizes[1]+cover.sizes[2] > 512 {
				for j := range cover.sizes {
					cover.sizes[j] /= 2
				}
			}
			return
		}
	}
}

// a dummy came back and was kept
func coverFetched() {
	cover.Lock()
	cover.fetched++
	cover.Unlock()
}

// the wrap content length of each text size: what a real one has
func coverContentLensLocked() [3]int {
	if cover.contentLen[0] != 0 {
		return cover.contentLen
	}
	var me xid
	rand.Read(me.priv[:])
	me, _ = xidFromPrivHex(hex.EncodeToString(me.priv[:]))
	pk, err := nostr2.GetPublicKey(hex.EncodeToString(me.priv[:]))
	if err != nil {
		return cover.contentLen
	}
	for i := range coverLens {
		gw, err := coverWrap(me, pk, i)
		if err != nil {
			return [3]int{}
		}
		cover.contentLen[i] = len(gw.Content)
	}
	coverKeysMu.Lock()
	delete(coverKeys, coverKeyAt{me.pub, pk})
	coverKeysMu.Unlock()
	return cover.contentLen
}

// the size of the next dummy, by the weights heard. none heard: the smallest
func coverSizeLocked() int {
	w := cover.sizes
	total := w[0] + w[1] + w[2]
	if total <= 0 {
		return 0
	}
	x := cover.rnd.Float64() * total
	for i := range w {
		if x < w[i] {
			return i
		}
		x -= w[i]
	}
	return 0
}

// the next gap: exponential, mean coverMean
func coverGapLocked() time.Duration {
	u := cover.rnd.Float64()
	if u >= 1 {
		u = math.Nextafter(1, 0)
	}
	return time.Duration(-math.Log(1-u) * float64(coverMean))
}

func coverLoop() {
	for {
		cover.Lock()
		if !cover.on {
			cover.looping = false
			cover.Unlock()
			return
		}
		gap := coverGapLocked()
		wake := cover.wake
		cover.Unlock()
		// due by the wall clock: go's own stops while the phone sleeps
		due := coverNow().Round(0).Add(gap)
		t := time.NewTimer(gap)
		select {
		case <-t.C:
		case <-wake:
			// switched: a fresh draw from now (memoryless, nothing lost)
			t.Stop()
			continue
		}
		if coverNow().Round(0).Sub(due) > coverLate {
			coverDrop("late")
		} else {
			coverFire()
		}
		coverLogHourly()
	}
}

// the counters once an hour at most, no address in them
func coverLogHourly() {
	cover.Lock()
	defer cover.Unlock()
	now := coverNow()
	if now.Sub(cover.loggedAt) < time.Hour {
		return
	}
	cover.loggedAt = now
	log.Printf("nostr: cover sent %d, fetched back %d, dropped %d %v, %d bytes in the day",
		cover.sent, cover.fetched, cover.dropped, cover.drops, coverSpentLocked(now))
}

func coverDrop(why string) {
	cover.Lock()
	cover.dropped++
	cover.drops[why]++
	cover.Unlock()
	if h := coverDropHook; h != nil {
		h(why)
	}
}

// why a dummy may not go now, "" when it may
func coverGate() string {
	cover.Lock()
	on, busy := cover.on, cover.busy
	cover.Unlock()
	if !on {
		return "off"
	}
	if why := coverHeld(); why != "" {
		return why
	}
	switch {
	case busy:
		return "busy"
	case !torCarriesNow() || torIsPaused() || !routeOK():
		return "offline"
	case firstStoreDown() || backupsOn():
		return "backups"
	case sendHeld.Load() || engineHeld.Load():
		return "held"
	case !torStreamsSpare():
		return "streams"
	case !coverPubSpare():
		return "line"
	}
	return ""
}

// the gates that hold cover back for a while, the app's word aside: what
// the settings row reads as paused. "" when none holds. the moments
// between dummies (busy, offline, streams, the publish line) are not one
func coverHeld() string {
	cover.Lock()
	coverInitLocked()
	knock, told := coverKnockLiveLocked(), cover.blockedTold
	info := coverInfoYesLocked()
	cover.Unlock()
	switch {
	case knock:
		return "knock"
	case !told:
		return "blocks"
	case !modeNeedsTor():
		return "route"
	case isLinked(mainIdent):
		return "linked"
	case !coverOwnList():
		return "public"
	case !info:
		return "relay"
	}
	return ""
}

// for the settings row, no draw and no count
//
//export HaloCoverHeld
func HaloCoverHeld() *C.char { return C.CString(coverHeld()) }

// every relay in the list is one of our stores' entries
func coverOwnList() bool {
	nostrMu.Lock()
	urls := nostrRelays
	nostrMu.Unlock()
	return len(urls) > 0 && len(ownRelays(urls)) == len(urls)
}

// tor streams past the share kept for our relays and sends
func torStreamsSpare() bool { return streamRoomForOthers() }

// no waiter in the publish line and coverPubRoom places free
func coverPubSpare() bool {
	pubMu.Lock()
	defer pubMu.Unlock()
	return len(pubWaiters) == 0 && len(pubSocks)+pubReserved+coverPubRoom <= pubCap
}

// a lane of a dummy's own: a fresh socks name, so a circuit of its own on
// the tor connection there is, as a foreign sender's would be. it shares
// nothing with sends, receipts or other dummies
func coverLane() string {
	b := make([]byte, 8)
	rand.Read(b)
	return laneCover + ":" + hex.EncodeToString(b)
}

// our stores said yes to cover, and not too long ago
func coverInfoYesLocked() bool {
	return cover.infoYes && coverNow().Sub(cover.infoAt) < coverInfoHolds
}

// whether asking the stores could matter now: cover on or the app's gates
// open, private, our stores alone, not linked. a dormant build never asks
func coverInfoWanted() bool {
	cover.Lock()
	on := cover.on || cover.gates
	cover.Unlock()
	return on && modeNeedsTor() && !isLinked(mainIdent) && coverOwnList() && torCarriesNow()
}

// asks every store in the list, over a lane of its own, whether its info
// lists coverTag: "yes", "no", or why it could not be told. a store that
// does not answer keeps the last word, up to coverInfoHolds
func coverInfoRefresh() string {
	ctx, cancel := context.WithTimeout(context.Background(), knockWait)
	defer cancel()
	urls := relaysWhenSet(ctx)
	stores := storesIn(urls)
	if len(stores) == 0 {
		return "error: no relay"
	}
	client, err := knockTorClient(laneCoverInfo)
	if err != nil {
		return "error: " + err.Error()
	}
	for _, st := range stores {
		tags, why := relayInfoTags(ctx, client, storeEntries(urls, st))
		if why != "" {
			return why
		}
		if !slices.Contains(tags, coverTag) {
			cover.Lock()
			cover.infoYes = false
			cover.Unlock()
			return "no"
		}
	}
	cover.Lock()
	cover.infoYes, cover.infoAt = true, coverNow()
	cover.Unlock()
	return "yes"
}

// the stores' word, asked at a random time apart from any dummy: a fetch
// right before a write would mark it. first a minute or two after on, then
// about every coverInfoEvery
func coverInfoLoop() {
	jitter := func(d time.Duration) time.Duration {
		cover.Lock()
		defer cover.Unlock()
		return d/2 + time.Duration(cover.rnd.Int64N(int64(d)))
	}
	wait := jitter(coverInfoFirst)
	for {
		cover.Lock()
		if !cover.on && !cover.gates {
			cover.infoLooping = false
			cover.Unlock()
			return
		}
		wake := cover.wake
		cover.Unlock()
		t := time.NewTimer(wait)
		select {
		case <-t.C:
		case <-wake:
			t.Stop()
			continue
		}
		if !coverInfoWanted() {
			wait = jitter(coverInfoRetry)
			continue
		}
		if got := coverInfoRefresh(); got == "yes" || got == "no" {
			wait = jitter(coverInfoEvery)
		} else {
			wait = jitter(coverInfoRetry)
		}
	}
}

// what a dummy of wrap length n costs on the wire, about: each entry's
// publish and its websocket's upgrade, and one push back per store
func coverCost(n, entries, stores int) int64 {
	return int64((n+90)*(entries+stores)*104/100 + 600*entries)
}

// the bytes spent in the window ending now
func coverSpentLocked(now time.Time) int64 {
	keep := cover.spent[:0]
	var sum int64
	for _, s := range cover.spent {
		if now.Sub(s.at) < coverDay {
			keep = append(keep, s)
			sum += s.cost
		}
	}
	cover.spent = keep
	return sum
}

// a live unit's address of the main identity, at random, "" for none.
// never a blocked contact's, nor one gone hidden (its runner's end may not
// have reached coverLeave yet): hidden is nostrHiddenSubs as it is now
func coverTargetLocked(hidden map[string]bool) string {
	var live []string
	for a := range cover.addrs {
		w := cover.who[a]
		if cover.blocked[w.peer] || hidden[w.tag] {
			continue
		}
		if rotAddrLive(a) {
			live = append(live, a)
		}
	}
	if len(live) == 0 {
		return ""
	}
	// the map's order is not random enough to stand for a draw
	return live[cover.rnd.IntN(len(live))]
}

// one draw came due: a dummy, if every gate is open
func coverFire() {
	// the route the gate sees: one that ends after it takes the dummy along
	routeC := routeEnded()
	if why := coverGate(); why != "" {
		coverDrop(why)
		return
	}
	me, err := identityOf(mainIdent)
	if err != nil {
		coverDrop("ident")
		return
	}
	nostrMu.Lock()
	urls := nostrRelays
	hidden := maps.Clone(nostrHiddenSubs)
	nostrMu.Unlock()
	entries, stores := len(ownRelays(urls)), len(storesIn(urls))
	if h := coverPastGateHook; h != nil {
		h()
	}
	cover.Lock()
	// the off word or a knock registration may have come since the gate:
	// looked at again where busy is set, which a registration waits on
	if !cover.on || coverKnockLiveLocked() {
		cover.Unlock()
		coverDrop("off")
		return
	}
	target := coverTargetLocked(hidden)
	size := coverSizeLocked()
	now := coverNow()
	spent := coverSpentLocked(now)
	if target == "" {
		cover.Unlock()
		coverDrop("target")
		return
	}
	cover.busy = true
	cover.Unlock()
	var once sync.Once
	done := func() {
		once.Do(func() {
			cover.Lock()
			cover.busy = false
			cover.Unlock()
		})
	}
	gw, err := coverWrap(me, target, size)
	if err != nil {
		done()
		coverDrop("wrap")
		return
	}
	cost := coverCost(len(gw.String()), entries, stores)
	if spent+cost > coverDayMost {
		done()
		coverDrop("budget")
		return
	}
	var ev nostr.Event
	if err := easyjson.Unmarshal([]byte(gw.String()), &ev); err != nil {
		done()
		coverDrop("wrap")
		return
	}
	cover.Lock()
	cover.spent = append(cover.spent, coverSpend{now, cost})
	cover.sent++
	cover.Unlock()
	lane := coverLane()
	go func() {
		// busy until its last copy is in or given up (nostrPublishOn), and
		// never past what a registration waits for
		t := time.AfterFunc(publishWait+coverBusyMore, done)
		ctx, cancel := context.WithTimeout(asCover(context.Background(), func() { t.Stop(); done() }), publishWait)
		defer cancel()
		if nostrPublishOn(ctx, lane, ev, routeC) == 0 {
			log.Printf("nostr: a cover wrap went nowhere")
		}
		// its sockets idle out as a real send's do, then the name goes
		time.AfterFunc(coverLaneKeep(), func() { dropLane(lane) })
	}()
}

// between the gate and the busy lock, for the tests
var coverPastGateHook func()

// a dummy's publish: our stores' entries only, never a backup, a top-up or
// the public relays
type coverKey struct{}

// [landed] runs once its last copy is in or given up
func asCover(ctx context.Context, landed func()) context.Context {
	if landed == nil {
		landed = func() {}
	}
	return context.WithValue(ctx, coverKey{}, landed)
}

func coverOf(ctx context.Context) bool {
	_, c := ctx.Value(coverKey{}).(func())
	return c
}

// what runs once a dummy's last copy is in, nil off a dummy
func coverLandedOf(ctx context.Context) func() {
	f, _ := ctx.Value(coverKey{}).(func())
	return f
}

// past publishWait, the most a dummy stays on its way: a registration
// waits this long for it (knock.go)
const coverBusyMore = 5 * time.Second

// the counters, for the tests and the hourly line
func coverCounts() (sent, dropped, fetched int, drops map[string]int) {
	cover.Lock()
	defer cover.Unlock()
	d := map[string]int{}
	for k, v := range cover.drops {
		d[k] = v
	}
	return cover.sent, cover.dropped, cover.fetched, d
}

// for the tests: everything as at a start
func coverReset() {
	cover.Lock()
	if cover.wake != nil {
		close(cover.wake)
	}
	cover.on, cover.gates = false, false
	cover.addrs, cover.drops, cover.wake = nil, nil, nil
	cover.who, cover.blocked, cover.blockedTold = nil, nil, false
	cover.knockAt, cover.knockDir = time.Time{}, nil
	cover.knockLater, cover.oldLater = time.Time{}, false
	cover.infoYes, cover.infoAt = false, time.Time{}
	cover.sizes = [3]float64{}
	cover.spent = nil
	cover.busy = false
	cover.sent, cover.dropped, cover.fetched = 0, 0, 0
	coverInitLocked()
	cover.Unlock()
}

// whether one stays on its way, for the tests
var coverBusyNow = func() bool {
	cover.Lock()
	defer cover.Unlock()
	return cover.busy
}
