// SPDX-License-Identifier: GPL-3.0-or-later
package main

// the handle registry and the public page it serves.
// it holds a handle, its invite, a short bio and the identity key that
// claimed it. nothing about who looked anyone up: no access log, no
// analytics, no cookie, no referrer.
// ownership is an ed25519 signature by the identity key the invite's three
// words come from, so only whoever claimed a handle can repoint or release
// it, and nobody can point a handle at someone else's invite. a claim signs
// the handle, the invite and the time; a release signs the handle and the
// time under its own prefix. neither is taken once it is old, and neither
// stands in for the other.

import (
	"bytes"
	"crypto/ed25519"
	"crypto/sha256"
	"embed"
	"encoding/base64"
	"encoding/hex"
	"encoding/json"
	"errors"
	"fmt"
	"html"
	"log"
	"maps"
	"net/http"
	"net/url"
	"os"
	"path/filepath"
	"regexp"
	"sort"
	"strings"
	"sync"
	"sync/atomic"
	"time"
	"unicode"
)

var handleOK = regexp.MustCompile(`^[a-z0-9_]{3,20}$`)

// bytes an invite may take: a v4 link carries a whole bundle, and so does
// a v3 link with its kyber prekey
const maxInvite = 4096

// how every v4 link starts; the rest is the KIN4 in base64url, unpadded
const v4Prefix = "kryfo://share?v=4&i="

// the shape every handle has. a new claim asks more of it (names.go)
// limits for everyone together: behind tor there is no caller to tell
// apart. older apps repoint their handle on every start, so writes are sized
// for that. a key costs nothing to make, so new names get a slower pace and
// a ceiling on top. reads are the check, the json lookup and the page.
var (
	readLim    = newLimiter(50, 200)
	writeLim   = newLimiter(5, 50)
	newNameLim = newLimiter(0.2, 20)
	maxHandles = 100000
)

type entry struct {
	Handle string `json:"handle"`
	Invite string `json:"invite"`
	Bio    string `json:"bio"`
	Pubkey string `json:"pubkey"`
	// the time on its last v2 claim. a handle that has one takes only v2
	// from then on, and nothing signed before it. once that time is past
	// the clock window it is settled to 1 (settle below)
	SignedAt int64 `json:"signed_at,omitempty"`
	// in search only when the owner opts in, under a name they chose.
	// ListedAt is the time on their last signed change, so an older one
	// cannot be replayed, settled to 1 the same way
	Listed   bool   `json:"listed,omitempty"`
	Name     string `json:"name,omitempty"`
	ListedAt int64  `json:"listed_at,omitempty"`
}

type store struct {
	mu   sync.RWMutex
	path string
	m    map[string]entry
	// handles released in the last while, with the time on the release, so
	// a claim signed before it cannot bring the handle back, also after a
	// restart (goneFile). past the clock window no such claim is taken
	// anyway, so a time lives about that long and goes
	gone map[string]int64
	// handles released in the last lockDays: nobody but the key that let go
	// takes one back meanwhile (lockFile)
	locks map[string]lockMark
	// one more with every change
	gen uint64
	// the change that last touched gone, and locks
	goneGen uint64
	lockGen uint64

	// one file write at a time, the last change it holds, and the last
	// change of gone its file holds
	wmu       sync.Mutex
	saved     uint64
	goneSaved uint64
	lockSaved uint64

	// the file still has the claim times older registries wrote
	legacy bool
}

// the store as the file holds it. only a file that is not there yet starts
// empty: one that cannot be read or parsed stops the registry, or the next
// write would replace every handle with what is left in memory
func loadStore(path string) (*store, error) {
	s := &store{path: path, m: map[string]entry{}, gone: map[string]int64{}, locks: map[string]lockMark{}}
	for f, v := range map[string]any{goneFile(path): &s.gone, lockFile(path): &s.locks} {
		if b, err := os.ReadFile(f); err == nil {
			if err := json.Unmarshal(b, v); err != nil {
				return nil, fmt.Errorf("%s: %w", f, err)
			}
		} else if !errors.Is(err, os.ErrNotExist) {
			return nil, err
		}
	}
	// a file of null reads as no marks: a nil map would panic on the next
	// release with the store's lock held
	if s.gone == nil {
		s.gone = map[string]int64{}
	}
	if s.locks == nil {
		s.locks = map[string]lockMark{}
	}
	b, err := os.ReadFile(path)
	if errors.Is(err, os.ErrNotExist) {
		return s, nil
	}
	if err != nil {
		return nil, err
	}
	if err := json.Unmarshal(b, &s.m); err != nil {
		return nil, fmt.Errorf("%s: %w", path, err)
	}
	s.legacy = bytes.Contains(b, []byte(`"claimed_at"`))
	return s, nil
}

// the released handles and their release times, beside the store. its own
// file, so an older registry still reads the store
func goneFile(path string) string { return path + ".gone" }

// the registry's clock, moved in tests
var clock = time.Now

// how long a released handle stays with the key that let it go
const lockDays = 30

// a released handle's lock: the hash of the old key's signature on the
// name (lockMsg), which only that key can make again, and the day it was let
// go. nothing else: no key, no invite, no time of day. an older app's release
// brings no hash, and then nobody takes the name back for the 30 days
type lockMark struct {
	Key string `json:"k"`
	Day int64  `json:"d"`
}

// the locks beside the store, like the release times
func lockFile(path string) string { return path + ".locked" }

// what the app signs for its lock (engine/handle.go, handleLockMsg). ed25519
// signs it the same every time, so the app makes it again for a reclaim
func lockMsg(h string) string { return "kryfo-handle-lock-v1:" + h }

// a release that brings a lock signs it with the rest
func releaseMsgV3(h string, ts int64, lock string) string {
	return fmt.Sprintf("kryfo-handle-release-v3:%s:%d:%s", h, ts, lock)
}

var lockHex = regexp.MustCompile(`^[0-9a-f]{64}$`)

// whether unlock, shown with a claim by pub, is the signature whose hash
// the lock on h keeps
func (m lockMark) opens(h, pub, unlock string) bool {
	if m.Key == "" || unlock == "" {
		return false
	}
	sig, err := hex.DecodeString(unlock)
	if err != nil {
		return false
	}
	sum := sha256.Sum256(sig)
	if hex.EncodeToString(sum[:]) != m.Key {
		return false
	}
	return verifyMsg(pub, unlock, lockMsg(h))
}

func dayOf(now int64) int64 { return now - now%86400 }

// whether the lock on h, if any, is still on at now. the day is the start
// of the release's utc day, so one more day keeps every lock 30 full days
func (s *store) lockedAt(h string, now int64) (lockMark, bool) {
	m, ok := s.locks[h]
	return m, ok && now < m.Day+(lockDays+1)*86400
}

// takes out the locks past their days. true when any went
func (s *store) pruneLocks(now int64) bool {
	pruned := false
	for k := range s.locks {
		if _, on := s.lockedAt(k, now); !on {
			delete(s.locks, k)
			pruned = true
		}
	}
	return pruned
}

// takes out the release times past twice the clock window. true when any
// went. under the write lock
func (s *store) pruneGone(now int64) bool {
	old := now - 2*signSkew
	pruned := false
	for k, v := range s.gone {
		if v < old {
			delete(s.gone, k)
			pruned = true
		}
	}
	return pruned
}

// what a signed time turns into once it is past the clock window. it still
// says "signed" (a v2 handle stays v2 only) and still loses to every change
// the window lets in
const settled = 1

// a signed time is kept only while a change inside the clock window could
// be compared with it. past twice the window every change that is let in
// is newer anyway, so the exact time says nothing the registry needs and
// is settled. true when anything changed
func (s *store) settle(now int64) bool {
	old := now - 2*max(signSkew, listingSkew)
	s.mu.Lock()
	defer s.mu.Unlock()
	changed := false
	for h, e := range s.m {
		c := false
		if e.SignedAt > settled && e.SignedAt < old {
			e.SignedAt, c = settled, true
		}
		if e.ListedAt > settled && e.ListedAt < old {
			e.ListedAt, c = settled, true
		}
		if c {
			s.m[h] = e
			changed = true
		}
	}
	pruned := s.pruneGone(now)
	unlocked := s.pruneLocks(now)
	if changed || pruned || unlocked || s.legacy {
		s.legacy = false
		s.gen++
		if pruned {
			s.goneGen = s.gen
		}
		if unlocked {
			s.lockGen = s.gen
		}
		return true
	}
	return false
}

// settles old times and writes the file when that or anything before it
// is not on disk yet, also when it still has claim times from before
func (s *store) tidy(now time.Time) error {
	s.settle(now.Unix())
	s.mu.RLock()
	gen := s.gen
	s.mu.RUnlock()
	return s.save(gen)
}

// whether h was let go in the last lockDays. the check cannot tell whose
// key asks, so it reads taken to everyone
func (s *store) locked(h string) bool {
	s.mu.RLock()
	defer s.mu.RUnlock()
	_, on := s.lockedAt(h, clock().Unix())
	return on
}

func (s *store) get(h string) (entry, bool) {
	s.mu.RLock()
	defer s.mu.RUnlock()
	e, ok := s.m[h]
	return e, ok
}

// one handle as a change sees it, under the store's write lock
type tx struct {
	s       *store
	h       string
	changed bool
	gone    bool
	// a lock came or went in this change
	marked bool
}

func (t *tx) get() (entry, bool) {
	e, ok := t.s.m[t.h]
	return e, ok
}

// the time on the handle's release in the last while, or 0
func (t *tx) goneAt() int64 { return t.s.gone[t.h] }

// whether the handle was let go in the last lockDays and this claim does
// not show the old key's signature on it
func (t *tx) lockedFrom(pub, unlock string) bool {
	m, on := t.s.lockedAt(t.h, clock().Unix())
	return on && !m.opens(t.h, pub, unlock)
}

// whether the handle is locked at all, for a claim that cannot show its key
func (t *tx) locked() bool {
	_, on := t.s.lockedAt(t.h, clock().Unix())
	return on
}

// held names and names locked for nobody else: claiming and releasing
// cannot keep more names from people than holding them
func (t *tx) count() int {
	n := len(t.s.m)
	for h := range t.s.locks {
		if _, held := t.s.m[h]; !held {
			n++
		}
	}
	return n
}

func (t *tx) put(e entry) {
	e.Handle = t.h
	t.s.m[t.h] = e
	t.changed = true
}

// takes the handle out, remembering the time on the release, and locks it
// to the key that held it
func (t *tx) del(ts int64, lock string) {
	delete(t.s.m, t.h)
	now := clock().Unix()
	t.s.pruneGone(now)
	if t.s.pruneLocks(now) {
		t.marked = true
	}
	t.s.gone[t.h] = ts
	// a short or reserved name goes to nobody: no lock to keep
	if newNameOK(t.h) {
		t.s.locks[t.h] = lockMark{Key: lock, Day: dayOf(now)}
		t.marked = true
	}
	t.changed = true
	t.gone = true
}

// reads, checks and changes one handle under one lock, so nothing else
// changes it in between. the file is written after, outside that lock.
func (s *store) update(h string, f func(t *tx) error) error {
	s.mu.Lock()
	t := &tx{s: s, h: h}
	err := f(t)
	if t.changed {
		s.gen++
	}
	if t.gone {
		s.goneGen = s.gen
	}
	if t.marked {
		s.lockGen = s.gen
	}
	gen := s.gen
	s.mu.Unlock()
	if err != nil && !t.changed {
		return err
	}
	// an ok waits for the file even when nothing changed here: a retry after
	// a failed write finds its change in memory, not yet on disk
	if serr := s.save(gen); err == nil {
		err = serr
	}
	return err
}

// returns once the file holds change gen. reads go on while it is written,
// and changes made meanwhile go out together in the next write.
func (s *store) save(gen uint64) error {
	s.wmu.Lock()
	defer s.wmu.Unlock()
	if s.saved >= gen {
		return nil
	}
	s.mu.RLock()
	snap := maps.Clone(s.m)
	at := s.gen
	var gone map[string]int64
	var locks map[string]lockMark
	if s.goneGen > s.goneSaved {
		gone = maps.Clone(s.gone)
	}
	// the lock file only when a lock came or went
	if s.lockGen > s.lockSaved {
		locks = maps.Clone(s.locks)
	}
	s.mu.RUnlock()
	// the release's marks first: a crash between them and the store leaves
	// the handle held and marked, never gone and unmarked
	if locks != nil {
		if err := writeJSONFile(lockFile(s.path), locks); err != nil {
			return err
		}
		s.lockSaved = at
	}
	if gone != nil {
		if err := writeJSONFile(goneFile(s.path), gone); err != nil {
			return err
		}
		s.goneSaved = at
	}
	if err := writeStore(s.path, snap); err != nil {
		return err
	}
	s.saved = at
	return nil
}

// written to a temp file, synced and renamed, so a crash mid-write cannot
// leave a half-parsed registry behind, then the folder is synced so the
// rename itself outlives a crash. no html escaping: an invite's & is one
// byte on disk, not six.
func writeStore(path string, m map[string]entry) error {
	return writeJSONFile(path, m)
}

func writeJSONFile(path string, m any) error {
	tmp := path + ".tmp"
	f, err := os.OpenFile(tmp, os.O_WRONLY|os.O_CREATE|os.O_TRUNC, 0o600)
	if err != nil {
		return err
	}
	enc := json.NewEncoder(f)
	enc.SetEscapeHTML(false)
	enc.SetIndent("", "  ")
	if err := enc.Encode(m); err != nil {
		f.Close()
		return err
	}
	if err := f.Sync(); err != nil {
		f.Close()
		return err
	}
	if err := f.Close(); err != nil {
		return err
	}
	if err := os.Rename(tmp, path); err != nil {
		return err
	}
	d, err := os.Open(filepath.Dir(path))
	if err != nil {
		return err
	}
	if err := d.Sync(); err != nil {
		d.Close()
		return err
	}
	return d.Close()
}

// an answer other than ok, with its status
type refusal struct {
	code int
	msg  string
}

func (r refusal) Error() string { return r.msg }

// answers an update that did not go through: its refusal, or could not
// save. false when it did go through
func refused(w http.ResponseWriter, err error) bool {
	var r refusal
	switch {
	case err == nil:
		return false
	case errors.As(err, &r):
		refuseCode(w, r.code, r.msg)
	default:
		refuse(w, "could not save")
	}
	return true
}

// older apps sign the handle alone, for a claim and a release alike. taken
// while those apps are about; off, and only v2 is taken
var acceptV1 = true

// seconds a signed change may be off the registry's clock, either way
const signSkew = 10 * 60

func verify(handle, pubHex, sigHex string) bool {
	return verifyMsg(pubHex, sigHex, "kryfo-handle-v1:"+handle)
}

// what the app signs to claim or repoint a handle (engine/handle.go,
// handleClaimMsg): the invite goes in as its hash
func claimMsgV2(h, invite string, ts int64) string {
	sum := sha256.Sum256([]byte(invite))
	return fmt.Sprintf("kryfo-handle-claim-v2:%s:%s:%d", h, hex.EncodeToString(sum[:]), ts)
}

// and to release one (engine/handle.go, handleReleaseMsg)
func releaseMsgV2(h string, ts int64) string {
	return fmt.Sprintf("kryfo-handle-release-v2:%s:%d", h, ts)
}

// the signature on a claim or a release. v2 carries its time, which must be
// near the registry's clock; v1 carries none and gives ts 0. a non-empty why
// is the refusal.
func checkSig(raw map[string]string, h string, msgV2 func(int64) string) (ts int64, v2 bool, why string) {
	switch raw["v"] {
	case "2":
		if _, err := fmt.Sscan(raw["ts"], &ts); err != nil {
			return 0, true, "bad request"
		}
		now := clock().Unix()
		if ts < now-signSkew || ts > now+signSkew {
			return 0, true, "check the phone's clock"
		}
		if !verifyMsg(raw["pubkey"], raw["sig"], msgV2(ts)) {
			return 0, true, "signature does not match"
		}
		return ts, true, ""
	case "", "1":
		if !acceptV1 {
			return 0, false, "update the app"
		}
		if !verify(h, raw["pubkey"], raw["sig"]) {
			return 0, false, "signature does not match"
		}
		return 0, false, ""
	}
	return 0, false, "bad request"
}

// the three words a key is known by, the way the app derives them
// (engine/bridge.go, idFromPubkey). words.txt is the bip-39 english list
//
//go:embed words.txt
var wordsTxt string

var wordList = strings.Fields(wordsTxt)

func wordsOf(pubHex string) string {
	pub, err := hex.DecodeString(pubHex)
	if err != nil || len(pub) != ed25519.PublicKeySize || len(wordList) != 2048 {
		return ""
	}
	h := sha256.Sum256(pub)
	bits := uint64(h[0])<<32 | uint64(h[1])<<24 | uint64(h[2])<<16 | uint64(h[3])<<8 | uint64(h[4])
	return wordList[(bits>>22)&0x7FF] + "-" + wordList[(bits>>11)&0x7FF] + "-" + wordList[bits&0x7FF]
}

// whether the invite names the key that signs for it: its id is the three
// words that key makes, or for v4 its face (v4, as inviteCheck read it) is
// that key and the face signs the invite's identity and id
func inviteIsKeys(invite string, v4 *kin4, pubHex string) bool {
	if strings.HasPrefix(invite, v4Prefix) {
		pub, err := hex.DecodeString(pubHex)
		return v4 != nil && err == nil && len(pub) == ed25519.PublicKeySize && bytes.Equal(v4.face, pub)
	}
	u, err := url.Parse(invite)
	if err != nil {
		return false
	}
	w := wordsOf(pubHex)
	return w != "" && u.Query().Get("id") == w
}

func writeJSON(w http.ResponseWriter, code int, v any) {
	w.Header().Set("Content-Type", "application/json")
	// nothing to cache and nothing to share
	w.Header().Set("Cache-Control", "no-store")
	w.WriteHeader(code)
	_ = json.NewEncoder(w).Encode(v)
}

// the invite goes into an href on the public page, and html escaping does
// nothing about a "javascript:" url, so only the shapes the app builds pass:
//
//	kryfo://share?id=..&onion=..&xpub=..            v1
//	kryfo://share?id=..&onion=..&v=2&bundle=..      v2
//	kryfo://share?id=..&onion=..&v=3&bundle=..&fc=..  v3
//	kryfo://share?v=4&i=<base64url of a KIN4>        v4
//
// a v3 link with the kyber prekey in its card is about 3,700 bytes, a v4
// main invite with a face, an onion and a bundle about 2,730 (3,284 with six
// devices), so each handle stays small on disk. a v4 invite on a handle is a
// main one with a face, and every rule and signature of the KIN4 holds
// (kin4.go).
func inviteOK(s string) bool {
	_, ok := inviteCheck(s)
	return ok
}

// inviteOK, with a v4 invite's KIN4 read once for the claim's face check
func inviteCheck(s string) (*kin4, bool) {
	if strings.HasPrefix(s, v4Prefix) {
		k := inviteV4(s)
		return k, k != nil
	}
	return nil, legacyInviteOK(s)
}

func legacyInviteOK(s string) bool {
	if s == "" || len(s) > maxInvite {
		return false
	}
	// a url is printable ascii, and with no quote or backslash in it the
	// file holds it at its own length
	for i := 0; i < len(s); i++ {
		if c := s[i]; c <= ' ' || c > '~' || c == '"' || c == '\\' {
			return false
		}
	}
	u, err := url.Parse(s)
	if err != nil || u.Scheme != "kryfo" || u.Host != "share" {
		return false
	}
	q := u.Query()
	if q.Get("id") == "" || q.Get("onion") == "" {
		return false
	}
	switch q.Get("v") {
	case "", "1":
		return q.Get("xpub") != ""
	case "2", "3":
		return q.Get("bundle") != ""
	}
	return false
}

// v4 invites parsed, for the tests: a parse costs about 11 ms
var v4Parses atomic.Int64

// the KIN4 of a v4 main invite with a face, in its one form, or nil. a
// one-time invite is spent by its first reader
func inviteV4(s string) *kin4 {
	if len(s) > maxInvite {
		return nil
	}
	enc := s[len(v4Prefix):]
	b, err := base64.RawURLEncoding.Strict().DecodeString(enc)
	if err != nil || base64.RawURLEncoding.EncodeToString(b) != enc {
		return nil
	}
	v4Parses.Add(1)
	k, err := parseKIN4(b)
	if err != nil || k.face == nil || k.oneTime {
		return nil
	}
	return k
}

func refuseCode(w http.ResponseWriter, code int, msg string) {
	writeJSON(w, code, map[string]any{"ok": false, "error": msg})
}

func refuse(w http.ResponseWriter, msg string) {
	writeJSON(w, http.StatusOK, map[string]any{"ok": false, "error": msg})
}

// the page's fonts, served from here so no visitor's address reaches a font
// host. the same files the app ships, under the open font license beside them.
//
//go:embed fonts/*.ttf
var fontFS embed.FS

// a pre-deploy gate: an invite rule stricter than the store locks people out
// of their own pages, so run this over the live file before a new binary:
//
//	handle -check-invites /opt/kryfo-handles/handles.json
//
// exits 0 when every invite passes, 1 when any does not, naming them. it
// checks the shape alone, not whose invite it is: a v4 one is parsed with
// every rule and signature of its KIN4, never against the clock, so an
// invite past its time stays on its page until its owner repoints it.
func checkInvites(path string) int {
	b, err := os.ReadFile(path)
	if err != nil {
		fmt.Fprintf(os.Stderr, "cannot read %s: %v\n", path, err)
		return 2
	}
	var all map[string]entry
	if err := json.Unmarshal(b, &all); err != nil {
		fmt.Fprintf(os.Stderr, "cannot parse %s: %v\n", path, err)
		return 2
	}
	bad := 0
	names := make([]string, 0, len(all))
	for h := range all {
		names = append(names, h)
	}
	sort.Strings(names)
	for _, h := range names {
		if !inviteOK(all[h].Invite) {
			bad++
			inv := all[h].Invite
			if len(inv) > 70 {
				inv = inv[:70] + "…"
			}
			fmt.Printf("  WOULD REJECT @%s  %q\n", h, inv)
		}
	}
	fmt.Printf("%d handles, %d would be rejected by the new invite rule\n",
		len(all), bad)
	if bad > 0 {
		return 1
	}
	return 0
}

func main() {
	if len(os.Args) == 3 && os.Args[1] == "-check-invites" {
		os.Exit(checkInvites(os.Args[2]))
	}
	if len(os.Args) == 4 && os.Args[1] == "-check-names" {
		os.Exit(checkNames(os.Stdout, os.Args[2], os.Args[3]))
	}
	addr := os.Getenv("HANDLE_ADDR")
	if addr == "" {
		addr = "127.0.0.1:3336"
	}
	dir := os.Getenv("HANDLE_DIR")
	if dir == "" {
		dir = "/opt/kryfo-handles"
	}
	if err := os.MkdirAll(dir, 0o700); err != nil {
		log.Fatal(err)
	}
	st, err := loadStore(filepath.Join(dir, "handles.json"))
	if err != nil {
		log.Fatalf("handles: %v", err)
	}
	// the words a new claim may not take: read now and on every SIGHUP
	names := namesPath(dir)
	watchWords(names)
	loadWords(names)

	// once no app in use signs v1 any more
	if os.Getenv("HANDLE_REFUSE_V1") == "1" {
		acceptV1 = false
	}

	// the first tidy also drops the claim times an older registry kept. one
	// that cannot write leaves it for the next change or the next tidy
	go func() {
		for {
			if err := st.tidy(time.Now()); err != nil {
				log.Printf("handles: settled times not written: %v", err)
			}
			time.Sleep(10 * time.Minute)
		}
	}()

	log.Printf("handles: listening on %s, store in %s", addr, dir)
	log.Fatal(newServer(addr, st, newLimiter(2, 20)).ListenAndServe())
}

func newServer(addr string, st *store, lim *limiter) *http.Server {
	return &http.Server{
		Addr:              addr,
		Handler:           routes(st, lim),
		ReadHeaderTimeout: 10 * time.Second,
		// deliberately no ErrorLog: a request that fails should not leave a
		// line behind with an address in it.
		ErrorLog: log.New(discard{}, "", 0),
	}
}

func routes(st *store, lim *limiter) http.Handler {
	mux := http.NewServeMux()

	mux.HandleFunc("/handle/check", func(w http.ResponseWriter, r *http.Request) {
		// plain text: an answer without "free" would read as taken
		if !readLim.allow() {
			http.Error(w, "slow down", http.StatusTooManyRequests)
			return
		}
		var raw string
		switch {
		case r.Method == http.MethodPost && r.URL.RawQuery == "":
			var body struct {
				H string `json:"h"`
			}
			if json.NewDecoder(http.MaxBytesReader(w, r.Body, 1<<10)).Decode(&body) != nil {
				refuseCode(w, http.StatusBadRequest, "bad request")
				return
			}
			raw = body.H
		case r.Method == http.MethodGet:
			// todo: older apps ask in the url, drop this once they are gone
			raw = r.URL.Query().Get("h")
		default:
			refuseCode(w, http.StatusMethodNotAllowed, "post the name in the body")
			return
		}
		h := strings.ToLower(strings.TrimSpace(raw))
		if !newNameOK(h) {
			writeJSON(w, http.StatusOK, map[string]any{"free": false})
			return
		}
		_, taken := st.get(h)
		if !taken {
			taken = st.locked(h)
		}
		writeJSON(w, http.StatusOK, map[string]any{"free": !taken})
	})

	mux.HandleFunc("/handle/claim", func(w http.ResponseWriter, r *http.Request) {
		if r.Method != http.MethodPost {
			refuse(w, "post only")
			return
		}
		var raw map[string]string
		if json.NewDecoder(http.MaxBytesReader(w, r.Body, 64<<10)).Decode(&raw) != nil {
			refuse(w, "bad request")
			return
		}
		in := entry{
			Handle: strings.ToLower(strings.TrimSpace(raw["handle"])),
			Invite: raw["invite"],
			Bio:    raw["bio"],
			Pubkey: raw["pubkey"],
		}
		if !handleOK.MatchString(in.Handle) {
			refuse(w, "that handle is not available")
			return
		}
		// before the invite: a v4 one costs a parse and its signatures
		if !writeLim.allow() {
			refuseCode(w, http.StatusTooManyRequests, "slow down")
			return
		}
		v4, ok := inviteCheck(in.Invite)
		if !ok {
			refuseCode(w, http.StatusBadRequest, "bad invite")
			return
		}
		if len(in.Bio) > 200 {
			in.Bio = in.Bio[:200]
		}
		ts, v2, why := checkSig(raw, in.Handle, func(ts int64) string {
			return claimMsgV2(in.Handle, in.Invite, ts)
		})
		if why != "" {
			refuse(w, why)
			return
		}
		// a v1 signature names the handle alone and could be replayed; no
		// app that makes a v4 invite signs v1
		if v4 != nil && !v2 {
			refuse(w, "update the app")
			return
		}
		if !inviteIsKeys(in.Invite, v4, in.Pubkey) {
			refuse(w, "the invite is not yours")
			return
		}
		// re-claiming your own handle repoints it, which is how someone
		// updates an invite after a reinstall. anyone else is refused.
		err := st.update(in.Handle, func(t *tx) error {
			old, ok := t.get()
			if ok {
				if old.Pubkey != in.Pubkey {
					return refusal{http.StatusOK, takenMsg}
				}
				if old.SignedAt > 0 && !v2 {
					return refusal{http.StatusOK, "update the app"}
				}
				if v2 && ts < old.SignedAt {
					return refusal{http.StatusOK, "an older change"}
				}
				// nothing changed, nothing written. the first v2 claim of a
				// handle is written all the same, so it takes only v2 after
				if old.Invite == in.Invite && old.Bio == in.Bio && (!v2 || old.SignedAt > 0) {
					return nil
				}
				// and that must not take someone out of search, or put them
				// back into it
				in.Listed, in.Name, in.ListedAt = old.Listed, old.Name, old.ListedAt
				in.SignedAt = old.SignedAt
			} else {
				// a name nobody holds: too short or one of the words reads
				// as taken, at the same point and in the same words
				if !newNameOK(in.Handle) {
					return refusal{http.StatusOK, takenMsg}
				}
				// released in the last 30 days: only the key that let it
				// go takes it back, signed with its time
				if (v2 && t.lockedFrom(in.Pubkey, raw["unlock"])) || (!v2 && t.locked()) {
					return refusal{http.StatusOK, takenMsg}
				}
				if gone := t.goneAt(); gone > 0 && (!v2 || ts <= gone) {
					return refusal{http.StatusOK, "an older change"}
				}
				// a locked name is counted already: its owner taking it
				// back adds nothing
				if !t.locked() && t.count() >= maxHandles {
					return refusal{http.StatusServiceUnavailable, "the registry is full"}
				}
				if !newNameLim.allow() {
					return refusal{http.StatusTooManyRequests, "slow down"}
				}
			}
			if v2 {
				in.SignedAt = ts
			}
			t.put(in)
			return nil
		})
		if refused(w, err) {
			return
		}
		writeJSON(w, http.StatusOK, map[string]any{"ok": true})
	})

	mux.HandleFunc("/handle/release", func(w http.ResponseWriter, r *http.Request) {
		if r.Method != http.MethodPost {
			refuse(w, "post only")
			return
		}
		var raw map[string]string
		if json.NewDecoder(http.MaxBytesReader(w, r.Body, 8<<10)).Decode(&raw) != nil {
			refuse(w, "bad request")
			return
		}
		if !writeLim.allow() {
			refuseCode(w, http.StatusTooManyRequests, "slow down")
			return
		}
		h := strings.ToLower(strings.TrimSpace(raw["handle"]))
		// a lock rides signed with the release, or there is none
		lock := raw["lock"]
		if lock != "" && !lockHex.MatchString(lock) {
			refuse(w, "bad request")
			return
		}
		ts, v2, why := checkSig(raw, h, func(ts int64) string {
			if lock != "" {
				return releaseMsgV3(h, ts, lock)
			}
			return releaseMsgV2(h, ts)
		})
		if !v2 {
			lock = ""
		}
		if !v2 {
			ts = clock().Unix()
		}
		err := st.update(h, func(t *tx) error {
			e, ok := t.get()
			switch {
			case !ok:
				return nil
			case why == "signature does not match" || e.Pubkey != raw["pubkey"]:
				return refusal{http.StatusOK, "not yours to release"}
			case why != "":
				return refusal{http.StatusOK, why}
			case e.SignedAt > 0 && !v2:
				return refusal{http.StatusOK, "update the app"}
			case v2 && ts < e.SignedAt:
				return refusal{http.StatusOK, "an older change"}
			}
			t.del(ts, lock)
			return nil
		})
		if refused(w, err) {
			return
		}
		writeJSON(w, http.StatusOK, map[string]any{"ok": true})
	})

	mux.HandleFunc("/handle/font/", func(w http.ResponseWriter, r *http.Request) {
		name := strings.TrimPrefix(r.URL.Path, "/handle/font/")
		b, err := fontFS.ReadFile("fonts/" + filepath.Base(name))
		if err != nil || !strings.HasSuffix(name, ".ttf") {
			http.NotFound(w, r)
			return
		}
		w.Header().Set("Content-Type", "font/ttf")
		w.Header().Set("Cache-Control", "public, max-age=31536000, immutable")
		_, _ = w.Write(b)
	})

	// nip-05 shaped, so other nostr clients can resolve a kryfo handle too
	mux.HandleFunc("/.well-known/kryfo.json", func(w http.ResponseWriter, r *http.Request) {
		if !readLim.allow() {
			refuseCode(w, http.StatusTooManyRequests, "slow down")
			return
		}
		h := strings.ToLower(strings.TrimSpace(r.URL.Query().Get("name")))
		e, ok := st.get(h)
		if !ok {
			writeJSON(w, http.StatusNotFound, map[string]any{})
			return
		}
		writeJSON(w, http.StatusOK, map[string]any{
			"names":  map[string]string{h: e.Pubkey},
			"invite": e.Invite,
		})
	})

	// the preview card's image: the same for every invite and language
	mux.HandleFunc("/handle/card.png", func(w http.ResponseWriter, r *http.Request) {
		w.Header().Set("Content-Type", "image/png")
		w.Header().Set("Cache-Control", "public, max-age=604800")
		_, _ = w.Write(cardPNG)
	})

	// the invite page. the invite is after the '#', so it never reaches
	// here: the page's one script reads it in the browser. a query, which
	// older test builds sent, is not read
	mux.HandleFunc("/i", func(w http.ResponseWriter, r *http.Request) {
		if r.Method != http.MethodGet && r.Method != http.MethodHead {
			w.Header().Set("Allow", "GET, HEAD")
			http.Error(w, "", http.StatusMethodNotAllowed)
			return
		}
		writeHTMLHeaders(w, inviteCSP)
		fmt.Fprint(w, invitePage(pageLang(r)))
	})

	// the public page. one link for a bio, opening straight into a private
	// chat. static, no analytics, nothing recorded about whoever reads it.
	// a handle nobody holds gets the page that says where to get Kryfo
	mux.HandleFunc("/", func(w http.ResponseWriter, r *http.Request) {
		lang := pageLang(r)
		writeHTMLHeaders(w, csp)
		if !strings.HasPrefix(r.URL.Path, "/@") {
			w.WriteHeader(http.StatusNotFound)
			fmt.Fprint(w, getPage(lang))
			return
		}
		if !readLim.allow() {
			w.WriteHeader(http.StatusTooManyRequests)
			fmt.Fprint(w, busyPage(lang))
			return
		}
		h := strings.ToLower(strings.TrimPrefix(r.URL.Path, "/@"))
		h = strings.Trim(h, "/")
		e, ok := st.get(h)
		if !ok {
			w.WriteHeader(http.StatusNotFound)
			fmt.Fprint(w, getPage(lang))
			return
		}
		fmt.Fprint(w, handlePage(lang, h, e.Bio, e.Invite, fingerprint(e.Pubkey)))
	})

	mux.HandleFunc("/handle/listing", listingHandler(st))
	mux.HandleFunc("/handle/search", searchHandler(st, lim))
	return mux
}

type discard struct{}

func (discard) Write(p []byte) (int, error) { return len(p), nil }

// the first eight hex characters of the identity key, spaced, so someone can
// read it out and compare against what the app shows.
func fingerprint(pub string) string {
	p := strings.ToUpper(pub)
	if len(p) < 8 {
		return ""
	}
	return p[0:4] + " " + p[4:8]
}

func busyPage(lang string) string {
	t := pageTexts[lang]
	return pageStart(lang, "Kryfo") + `
<div class=wrap><div class=card>
<div class=name>` + esc(t.Busy) + `</div>
<p class=bio>` + esc(t.BusyLine) + `</p>
</div></div>`
}

var esc = html.EscapeString

// the doctype, the language, the title and the style block
func pageStart(lang, title string) string {
	return `<!doctype html><html ` + langAttrs(lang) + `><meta charset=utf-8>
<title>` + esc(title) + `</title>
` + head
}

func foot(t pageText) string {
	return `<div class=foot>` + esc(t.Foot) + `</div>`
}

// play stays off until the listing is public: HANDLE_PLAY_URL empty means
// no play link, and only an https link to play is taken
func playURL() string {
	u := os.Getenv("HANDLE_PLAY_URL")
	if !strings.HasPrefix(u, "https://play.google.com/") {
		return ""
	}
	return u
}

// the same lines for every visitor: on an iphone or a desktop a kryfo://
// link does nothing, so the page always says where to get the app
func getKryfo(lang string) string {
	t := pageTexts[lang]
	s := `<div class=get>
  <p>` + esc(t.NewTo) + `</p>
  <a class=dl href="` + downloadPage(lang) + `">` + esc(t.Download) + `</a>
  <a class=dl href="https://f-droid.org/packages/app.kryfo/">` + esc(t.FDroid) + `</a>`
	if p := playURL(); p != "" {
		s += `
  <a class=dl href="` + esc(p) + `">` + esc(t.Play) + `</a>`
	}
	return s + `
</div>`
}

// the page for a handle nobody holds and for any other path: what Kryfo is
// and where to get it
func getPage(lang string) string {
	t := pageTexts[lang]
	return pageStart(lang, "Kryfo") + `
<div class=wrap><div class=card>
<div class=seal>K</div>
<div class=name>Kryfo</div>
<p class=bio>` + esc(t.Line) + `</p>
` + getKryfo(lang) + `
` + foot(t) + `
</div></div>`
}

func handlePage(lang, handle, bio, invite, fp string) string {
	t := pageTexts[lang]
	return pageStart(lang, "Kryfo") + `
<div class=wrap><div class=card>
  <div class=seal>` + esc(strings.ToUpper(handle[:1])) + `</div>
  <div class=name>@` + esc(handle) + `</div>
  <div class=verified>` + esc(t.Verified) + `</div>
  <p class=bio>` + esc(bio) + `</p>
  <a class=btn href="` + esc(invite) + `">` + esc(t.Open) + `</a>
  ` + getKryfo(lang) + `
  <div class=fp>` + esc(t.Fingerprint) + ` · ` + esc(fp) + `</div>
  ` + foot(t) + `
</div></div>`
}

// where the page is served, for the preview card's absolute links
const pageOrigin = "https://relay.kryfo.app"

// the preview card's image, the wax seal on the page's background
//
//go:embed card.png
var cardPNG []byte

// the invite page: https://relay.kryfo.app/i#<query of kryfo://share?..>.
// the card a messenger shows for the link is the same for everyone, in the
// visitor's language: nothing of the invite is in it, and the invite after
// the '#' is never sent to the server. the script below is the only one
// the csp lets run
func invitePage(lang string) string {
	t := pageTexts[lang]
	card := `<meta name=description content="` + esc(t.Line) + `">
<meta property=og:type content=website>
<meta property=og:site_name content=Kryfo>
<meta property=og:title content="` + esc(t.Title) + `">
<meta property=og:description content="` + esc(t.Line) + `">
<meta property=og:image content="` + pageOrigin + `/handle/card.png">
<meta property=og:image:type content=image/png>
<meta property=og:image:width content=1200>
<meta property=og:image:height content=630>
<meta property=og:image:alt content=Kryfo>
<meta name=twitter:card content=summary_large_image>
<meta name=twitter:title content="` + esc(t.Title) + `">
<meta name=twitter:description content="` + esc(t.Line) + `">
<meta name=twitter:image content="` + pageOrigin + `/handle/card.png">`
	return pageStart(lang, t.Title) + card + `
<div class=wrap><div class=card>
  <div class=seal>K</div>
  <div class=name>` + esc(t.Title) + `</div>
  <div class=words id=w hidden></div>
  <p class=bio>` + esc(t.Line) + `</p>
  <a class=btn id=go hidden>` + esc(t.Open) + `</a>
  <p class=bio id=bad hidden>` + esc(t.Missing) + `</p>
  <noscript><p class=bio>` + esc(t.NoScript) + `</p></noscript>
  ` + getKryfo(lang) + `
  ` + foot(t) + `
</div></div>
<script>` + inviteJS + `</script>`
}

// reads the invite after the '#', checks it has the shape the app builds
// and only then makes the button: always kryfo://share? and the invite,
// never another scheme. v1-v3 show the three words, each as long as
// the bip-39 list's (3 to 8 letters). no network: the csp
// has no connect-src, and nothing here asks for one
//
//	id=..&onion=..&xpub=..                v1
//	id=..&onion=..&v=2&bundle=..          v2
//	id=..&onion=..&v=3&bundle=..&fc=..    v3 (about 3,700 with the kyber key)
//	v=4&i=<base64url of a KIN4>           v4
const inviteJS = `(function(){var d=document,h=location.hash.slice(1),id="",ok=false;` +
	`try{if(h.length<=` + maxInviteLink + `&&/^[A-Za-z0-9._~%+\/=&-]+$/.test(h)){` +
	`var p=new URLSearchParams(h),v=p.get("v")||"1";id=p.get("id")||"";` +
	`ok=v=="4"?!id&&/^[A-Za-z0-9_-]+$/.test(p.get("i")||""):` +
	`/^[123]$/.test(v)&&/^[a-z]{3,8}-[a-z]{3,8}-[a-z]{3,8}$/.test(id)&&!!p.get("onion")&&!!p.get(v=="1"?"xpub":"bundle")}}catch(e){ok=false}` +
	`if(ok){var a=d.getElementById("go");a.href="kryfo://share?"+h;a.hidden=false;` +
	`if(id){var w=d.getElementById("w");w.textContent=id;w.hidden=false}}` +
	`else d.getElementById("bad").hidden=false})()`

// the longest invite the page takes after the '#': a v3 with the kyber key
// is about 3,700, a v4 with six devices about 3,300
const maxInviteLink = "8192"

// no script-src at all, so nothing on this page can execute, not even a
// javascript: url in an href. the fonts and the one <style> block below are
// the only things allowed: the block by its hash, so no other style can get
// onto a page, not even through a bio.
var csp = "default-src 'none'; style-src '" + styleHash(head) + "'; " +
	"font-src 'self'; base-uri 'none'; form-action 'none'; " +
	"frame-ancestors 'none'"

// the invite page's: the same, plus its one script by hash
var inviteCSP = csp + "; script-src '" + hashOf(inviteJS) + "'; " +
	"require-trusted-types-for 'script'"

func styleHash(h string) string {
	i := strings.Index(h, "<style>") + len("<style>")
	j := strings.Index(h, "</style>")
	return hashOf(h[i:j])
}

func hashOf(s string) string {
	sum := sha256.Sum256([]byte(s))
	return "sha256-" + base64.StdEncoding.EncodeToString(sum[:])
}

// every page: nothing to keep, in a cache or a referrer
func writeHTMLHeaders(w http.ResponseWriter, pol string) {
	w.Header().Set("Content-Type", "text/html; charset=utf-8")
	w.Header().Set("Content-Security-Policy", pol)
	w.Header().Set("X-Content-Type-Options", "nosniff")
	w.Header().Set("Referrer-Policy", "no-referrer")
	w.Header().Set("X-Frame-Options", "DENY")
	w.Header().Set("Cache-Control", "no-store")
	w.Header().Set("Vary", "Accept-Language")
}

const head = `<meta name=viewport content="width=device-width,initial-scale=1">
<meta name=referrer content=no-referrer>
<style>
@font-face{font-family:Fraunces;font-weight:100 900;font-display:swap;src:url(/handle/font/Fraunces.ttf) format('truetype')}
@font-face{font-family:'Instrument Sans';font-weight:400 700;font-display:swap;src:url(/handle/font/InstrumentSans.ttf) format('truetype')}
@font-face{font-family:'JetBrains Mono';font-weight:100 800;font-display:swap;src:url(/handle/font/JetBrainsMono.ttf) format('truetype')}
*{box-sizing:border-box}
[hidden]{display:none!important}
body{margin:0;min-height:100vh;background:#0D0B09;color:#F5F1EA;
     font-family:'Instrument Sans',system-ui,sans-serif;
     display:flex;align-items:center;justify-content:center;padding:24px}
.wrap{width:100%;max-width:400px}
.card{background:#161310;border:1px solid #2F2922;border-radius:20px;padding:32px 26px;text-align:center}
.seal{width:60px;height:60px;margin:0 auto 18px;border-radius:50%;
      background:linear-gradient(145deg,#F8BC5C,#6E2F07);
      display:flex;align-items:center;justify-content:center;
      font-family:Fraunces,serif;font-size:26px;color:#2A1400}
.name{font-family:Fraunces,serif;font-size:25px;font-weight:300}
.verified{font-family:'JetBrains Mono',monospace;font-size:10.5px;letter-spacing:.1em;
          color:#34D399;margin-top:7px}
.bio{color:#C8C0B5;font-size:14px;line-height:1.6;margin:20px 0 24px}
.btn{display:block;padding:13px;border-radius:999px;background:#F59E0B;color:#0D0B09;
     text-decoration:none;font-weight:600;font-size:14.5px}
.words{font-family:'JetBrains Mono',monospace;font-size:13px;color:#F5F1EA;margin-top:8px;overflow-wrap:anywhere}
.fp{font-family:'JetBrains Mono',monospace;font-size:10.5px;color:#A79E92;
    margin-top:22px;line-height:1.7}
.get{margin:22px 0 0}
.get p{color:#C8C0B5;font-size:13px;line-height:1.6;margin:0 0 12px}
.dl{display:block;margin-top:8px;padding:11px;border-radius:999px;border:1px solid #F59E0B;
    color:#F59E0B;text-decoration:none;font-weight:600;font-size:13.5px}
.foot{margin-top:20px;padding-top:18px;border-top:1px solid #2F2922;
      font-size:11px;color:#A79E92}
</style>`

// ---- search ----
//
// only owners who opted in can be found, by handle or given name. a query is
// never written down: no log line here, the error log is discarded and the
// answer is marked not to be stored. going through the whole list is slowed
// by a three-character minimum, no wildcards, twenty answers and a cap for
// the whole service. no caller is told apart: the only peer here is the
// proxy in front, and no address is kept.

const (
	searchMax   = 20
	nameMax     = 40
	bioInSearch = 120
	listingSkew = 10 * 60 // seconds a listing change may be off the clock
)

// the message an owner signs to go into search or out of it. the time
// makes each change once only, the name is signed with it so nobody else
// can change what the search shows.
func listingMsg(h string, listed bool, ts int64, name string) string {
	l := "0"
	if listed {
		l = "1"
	}
	return fmt.Sprintf("kryfo-handle-list-v1:%s:%s:%d:%s", h, l, ts, name)
}

func verifyMsg(pubHex, sigHex, msg string) bool {
	pub, err := hex.DecodeString(pubHex)
	if err != nil || len(pub) != ed25519.PublicKeySize {
		return false
	}
	sig, err := hex.DecodeString(sigHex)
	if err != nil || len(sig) != ed25519.SignatureSize {
		return false
	}
	return ed25519.Verify(pub, []byte(msg), sig)
}

// a name as search shows it: no control characters, single spaces, forty
// characters at most
func cleanName(s string) string {
	var b strings.Builder
	space := false
	n := 0
	for _, r := range strings.TrimSpace(s) {
		// a tab or a line break is a space; anything else invisible goes
		if unicode.IsSpace(r) {
			if !space && b.Len() > 0 {
				b.WriteRune(' ')
				n++
			}
			space = true
			continue
		}
		if unicode.IsControl(r) || r == '\u200e' || r == '\u200f' ||
			(r >= '\u202a' && r <= '\u202e') || (r >= '\u2066' && r <= '\u2069') {
			continue
		}
		space = false
		b.WriteRune(r)
		n++
		if n >= nameMax {
			break
		}
	}
	return strings.TrimSpace(b.String())
}

func listingHandler(st *store) http.HandlerFunc {
	return func(w http.ResponseWriter, r *http.Request) {
		if r.Method != http.MethodPost {
			refuse(w, "post only")
			return
		}
		var raw map[string]string
		if json.NewDecoder(http.MaxBytesReader(w, r.Body, 8<<10)).Decode(&raw) != nil {
			refuse(w, "bad request")
			return
		}
		if !writeLim.allow() {
			refuseCode(w, http.StatusTooManyRequests, "slow down")
			return
		}
		h := strings.ToLower(strings.TrimSpace(raw["handle"]))
		var ts int64
		_, tsErr := fmt.Sscan(raw["ts"], &ts)
		now := clock().Unix()
		listed := raw["listed"] == "1"
		name := raw["name"]
		signed := verifyMsg(raw["pubkey"], raw["sig"], listingMsg(h, listed, ts, name))
		// the rest of the entry as it is now, so a repoint or a release that
		// lands meanwhile is kept
		err := st.update(h, func(t *tx) error {
			e, ok := t.get()
			switch {
			case !ok:
				return refusal{http.StatusOK, "no such handle"}
			case tsErr != nil:
				return refusal{http.StatusOK, "bad request"}
			case ts < now-listingSkew || ts > now+listingSkew:
				return refusal{http.StatusOK, "check the phone's clock"}
			case ts <= e.ListedAt:
				return refusal{http.StatusOK, "an older change"}
			case raw["listed"] != "1" && raw["listed"] != "0":
				return refusal{http.StatusOK, "bad request"}
			case e.Pubkey != raw["pubkey"] || !signed:
				return refusal{http.StatusOK, "not yours to change"}
			}
			e.Listed = listed
			e.ListedAt = ts
			e.Name = ""
			if listed {
				e.Name = cleanName(name)
			}
			t.put(e)
			return nil
		})
		if refused(w, err) {
			return
		}
		writeJSON(w, http.StatusOK, map[string]any{"ok": true})
	}
}

// the query as it is matched: lowercase, no leading @, single spaces. ok
// only without wildcards and long enough not to sweep the list
func searchQuery(raw string) (string, bool) {
	q := strings.ToLower(strings.TrimSpace(raw))
	q = strings.TrimPrefix(q, "@")
	q = strings.Join(strings.Fields(q), " ")
	n, alnum := 0, 0
	for _, r := range q {
		n++
		switch {
		case unicode.IsLetter(r) || unicode.IsDigit(r):
			alnum++
		case r == ' ' || r == '_' || r == '-' || r == '.':
		default:
			return "", false
		}
	}
	return q, n >= 3 && n <= 32 && alnum >= 3
}

type hit struct {
	Handle   string `json:"handle"`
	Name     string `json:"name,omitempty"`
	Bio      string `json:"bio,omitempty"`
	Verified bool   `json:"verified"`
	FP       string `json:"fp"`
}

func (s *store) search(q string) []hit {
	type ranked struct {
		rank int
		e    entry
	}
	var found []ranked
	s.mu.RLock()
	for _, e := range s.m {
		if !e.Listed {
			continue
		}
		rank := -1
		switch {
		case e.Handle == q:
			rank = 0
		case strings.HasPrefix(e.Handle, q):
			rank = 1
		case strings.Contains(e.Handle, q):
			rank = 2
		case e.Name != "" && strings.Contains(strings.ToLower(e.Name), q):
			rank = 3
		}
		if rank >= 0 {
			found = append(found, ranked{rank, e})
		}
	}
	s.mu.RUnlock()
	sort.Slice(found, func(i, j int) bool {
		if found[i].rank != found[j].rank {
			return found[i].rank < found[j].rank
		}
		return found[i].e.Handle < found[j].e.Handle
	})
	if len(found) > searchMax {
		found = found[:searchMax]
	}
	out := make([]hit, 0, len(found))
	for _, f := range found {
		bio := []rune(f.e.Bio)
		if len(bio) > bioInSearch {
			bio = append(bio[:bioInSearch], '…')
		}
		out = append(out, hit{
			Handle: f.e.Handle,
			Name:   f.e.Name,
			Bio:    string(bio),
			// the handle is held by the key that signed it: the same
			// "verified handle" its page says
			Verified: true,
			FP:       fingerprint(f.e.Pubkey),
		})
	}
	return out
}

// the card of one handle, listed or not, or nil. an unlisted one shows only
// what its page shows without a bio: the handle and the key's print
func (s *store) exact(h string) *hit {
	e, ok := s.get(h)
	if !ok {
		return nil
	}
	c := hit{Handle: h, Verified: true, FP: fingerprint(e.Pubkey)}
	if e.Listed {
		bio := []rune(e.Bio)
		if len(bio) > bioInSearch {
			bio = append(bio[:bioInSearch], '…')
		}
		c.Name, c.Bio = e.Name, string(bio)
	}
	return &c
}

// a token bucket for the whole service: rate a second, up to burst at once
type limiter struct {
	mu     sync.Mutex
	rate   float64
	burst  float64
	tokens float64
	last   time.Time
}

func newLimiter(rate, burst float64) *limiter {
	return &limiter{rate: rate, burst: burst, tokens: burst, last: time.Now()}
}

func (l *limiter) allow() bool {
	l.mu.Lock()
	defer l.mu.Unlock()
	now := time.Now()
	l.tokens += now.Sub(l.last).Seconds() * l.rate
	if l.tokens > l.burst {
		l.tokens = l.burst
	}
	l.last = now
	if l.tokens < 1 {
		return false
	}
	l.tokens--
	return true
}

func searchHandler(st *store, lim *limiter) http.HandlerFunc {
	return func(w http.ResponseWriter, r *http.Request) {
		// the question comes in the body, never in the url: a url can end up
		// in a proxy's error log, a body does not
		if r.Method != http.MethodPost || r.URL.RawQuery != "" {
			refuseCode(w, http.StatusMethodNotAllowed, "post the question in the body")
			return
		}
		// exact: one whole handle, found listed or not. it is a lookup of a
		// name the asker already has, as the handle's page is, never a browse
		var body struct {
			Q     string  `json:"q"`
			Exact *string `json:"exact"`
		}
		if json.NewDecoder(http.MaxBytesReader(w, r.Body, 1<<10)).Decode(&body) != nil {
			refuseCode(w, http.StatusBadRequest, "bad request")
			return
		}
		q, ok := searchQuery(body.Q)
		exact := ""
		if body.Exact != nil {
			exact = strings.TrimPrefix(strings.ToLower(strings.TrimSpace(*body.Exact)), "@")
			if !handleOK.MatchString(exact) {
				refuseCode(w, http.StatusBadRequest, "exact takes one handle")
				return
			}
		}
		if !ok && (exact == "" || strings.TrimSpace(body.Q) != "") {
			refuseCode(w, http.StatusBadRequest, "at least three letters or digits, nothing else")
			return
		}
		if !lim.allow() {
			refuseCode(w, http.StatusTooManyRequests, "slow down")
			return
		}
		out := map[string]any{"results": []hit{}}
		if ok {
			out["results"] = st.search(q)
		}
		if exact != "" {
			out["exact"] = st.exact(exact)
		}
		writeJSON(w, http.StatusOK, out)
	}
}
