// SPDX-License-Identifier: GPL-3.0-or-later
package main

import (
	"crypto/ed25519"
	"crypto/sha256"
	"encoding/hex"
	"encoding/json"
	"fmt"
	"net/http/httptest"
	"os"
	"path/filepath"
	"strings"
	"testing"
	"time"
)

// a release as the 0.6.4 app sends it: the lock is the hash of the owner's
// signature on the name, and the release signs it in
func lockedRelease(h string, o owner, ts int64) map[string]string {
	lock := lockOf(o, h)
	return map[string]string{
		"handle": h, "ts": fmt.Sprint(ts), "v": "2", "lock": lock,
		"pubkey": o.hexPub(), "sig": o.sign(releaseMsgV3(h, ts, lock)),
	}
}

func lockOf(o owner, h string) string {
	sum := sha256.Sum256(ed25519.Sign(o.priv, []byte(lockMsg(h))))
	return hex.EncodeToString(sum[:])
}

// a reclaim: a claim carrying the same signature, shown this once
func reclaimAt(t *testing.T, srv *httptest.Server, h string, o owner, when time.Time) map[string]any {
	t.Helper()
	b := claimBody(h, "", o, when.Unix())
	b["unlock"] = hex.EncodeToString(ed25519.Sign(o.priv, []byte(lockMsg(h))))
	return post(t, srv.Client(), srv.URL, "/handle/claim", b)
}

// the registry's clock moved for one test
func at(t *testing.T, when time.Time) {
	t.Helper()
	old := clock
	clock = func() time.Time { return when }
	t.Cleanup(func() { clock = old })
}

func claimAt(t *testing.T, srv *httptest.Server, h string, o owner, when time.Time) map[string]any {
	t.Helper()
	return post(t, srv.Client(), srv.URL, "/handle/claim", claimBody(h, "", o, when.Unix()))
}

// a released name is nobody's for 30 days: every other key reads taken,
// the check says taken, and on day 30 it is free again
func TestReleasedNameLockedForThirtyDays(t *testing.T) {
	srv, st := service(t, newLimiter(100, 100))
	c := srv.Client()
	o, other := newOwner(t), newOwner(t)
	start := time.Now()
	at(t, start)
	claim(t, c, srv.URL, "heronfeather", o)
	if out := post(t, c, srv.URL, "/handle/release", releaseBody("heronfeather", o, start.Unix())); out["ok"] != true {
		t.Fatal(out)
	}
	for _, d := range []int{0, 1, 15, 29} {
		when := start.Add(time.Duration(d)*24*time.Hour + time.Hour)
		at(t, when)
		st.tidy(when)
		if free(t, c, srv.URL, "heronfeather") {
			t.Fatalf("day %d: checks free", d)
		}
		if out := claimAt(t, srv, "heronfeather", other, when); out["error"] != takenMsg {
			t.Fatalf("day %d: another key: %v", d, out)
		}
		if held(st, "heronfeather") {
			t.Fatalf("day %d: taken", d)
		}
	}
	when := start.Add(31 * 24 * time.Hour)
	at(t, when)
	st.tidy(when)
	if !free(t, c, srv.URL, "heronfeather") {
		t.Fatal("day 31: still taken")
	}
	if out := claimAt(t, srv, "heronfeather", other, when); out["ok"] != true {
		t.Fatalf("day 31: %v", out)
	}
}

// the key that released it takes it back inside the 30 days by showing its
// signature on the name, signed v2: a plain claim of its own, a v1 claim, or
// another key holding that signature are all refused
func TestOwnerTakesItBack(t *testing.T) {
	srv, st := service(t, newLimiter(100, 100))
	c := srv.Client()
	o, other := newOwner(t), newOwner(t)
	start := time.Now()
	at(t, start)
	claim(t, c, srv.URL, "heronfeather", o)
	if out := post(t, c, srv.URL, "/handle/release", lockedRelease("heronfeather", o, start.Unix())); out["ok"] != true {
		t.Fatal(out)
	}
	when := start.Add(10 * 24 * time.Hour)
	at(t, when)
	st.tidy(when)
	v1 := map[string]string{"handle": "heronfeather", "invite": o.invite(), "pubkey": o.hexPub(), "sig": o.sign("kryfo-handle-v1:heronfeather"), "unlock": hex.EncodeToString(ed25519.Sign(o.priv, []byte(lockMsg("heronfeather"))))}
	if out := post(t, c, srv.URL, "/handle/claim", v1); out["error"] != takenMsg {
		t.Fatalf("a v1 claim of a locked name: %v", out)
	}
	if out := claimAt(t, srv, "heronfeather", o, when); out["error"] != takenMsg {
		t.Fatalf("the owner without its signature: %v", out)
	}
	stolen := claimBody("heronfeather", "", other, when.Unix())
	stolen["unlock"] = hex.EncodeToString(ed25519.Sign(o.priv, []byte(lockMsg("heronfeather"))))
	if out := post(t, c, srv.URL, "/handle/claim", stolen); out["error"] != takenMsg {
		t.Fatalf("another key with the owner's signature: %v", out)
	}
	if out := reclaimAt(t, srv, "heronfeather", o, when); out["ok"] != true {
		t.Fatalf("the owner: %v", out)
	}
	if e, ok := st.get("heronfeather"); !ok || e.Pubkey != o.hexPub() {
		t.Fatal("not the owner's")
	}
	// held again: the old lock stays until it ages out, so a failed write
	// never leaves the name free
	if _, ok := st.locks["heronfeather"]; !ok {
		t.Fatal("the lock went with the reclaim")
	}
	if out := claimAt(t, srv, "heronfeather", other, when); out["error"] != takenMsg {
		t.Fatalf("another key after: %v", out)
	}
}

// a release from an older app brings no lock of its own: nobody takes the
// name back for 30 days, its old key neither
func TestOlderReleaseLocksForEveryone(t *testing.T) {
	srv, st := service(t, newLimiter(100, 100))
	c := srv.Client()
	o := newOwner(t)
	now := time.Now()
	at(t, now)
	claim(t, c, srv.URL, "heronfeather", o)
	if out := post(t, c, srv.URL, "/handle/release", releaseBody("heronfeather", o, now.Unix())); out["ok"] != true {
		t.Fatal(out)
	}
	if !st.locked("heronfeather") {
		t.Fatal("not locked")
	}
	later := now.Add(time.Hour)
	at(t, later)
	if out := reclaimAt(t, srv, "heronfeather", o, later); out["error"] != takenMsg {
		t.Fatalf("a reclaim after an older release: %v", out)
	}
}

// a lock the release did not sign is refused: nobody can swap it on the way
func TestReleaseSignsItsLock(t *testing.T) {
	srv, st := service(t, newLimiter(100, 100))
	c := srv.Client()
	o := newOwner(t)
	now := time.Now()
	at(t, now)
	claim(t, c, srv.URL, "heronfeather", o)
	b := lockedRelease("heronfeather", o, now.Unix())
	b["lock"] = strings.Repeat("ab", 32)
	if out := post(t, c, srv.URL, "/handle/release", b); out["ok"] == true || !held(st, "heronfeather") {
		t.Fatalf("a release with a swapped lock: %v", out)
	}
	b = lockedRelease("heronfeather", o, now.Unix())
	b["lock"] = "zz"
	if out := post(t, c, srv.URL, "/handle/release", b); out["ok"] == true {
		t.Fatalf("a release with a bad lock: %v", out)
	}
}

// a refusal of a locked name reads exactly as a held one
func TestLockedReadsAsTaken(t *testing.T) {
	srv, _ := service(t, newLimiter(100, 100))
	c := srv.Client()
	o, other := newOwner(t), newOwner(t)
	now := time.Now()
	at(t, now)
	claim(t, c, srv.URL, "heronfeather", o)
	claim(t, c, srv.URL, "heronquill", newOwner(t))
	wantCode, want := rawPost(t, c, srv.URL, "/handle/claim", claimBody("heronquill", "", other, now.Unix()))
	if out := post(t, c, srv.URL, "/handle/release", releaseBody("heronfeather", o, now.Unix())); out["ok"] != true {
		t.Fatal(out)
	}
	at(t, now.Add(time.Hour))
	code, got := rawPost(t, c, srv.URL, "/handle/claim", claimBody("heronfeather", "", other, now.Add(time.Hour).Unix()))
	if code != wantCode || got != want {
		t.Fatalf("locked: %d %s, held: %d %s", code, got, wantCode, want)
	}
}

// the lock outlives a restart, holds only a name, a key hash and a day,
// and leaves the file once its 30 days are over
func TestLockFileHoldsLittle(t *testing.T) {
	srv, st := service(t, newLimiter(100, 100))
	c := srv.Client()
	o, other := newOwner(t), newOwner(t)
	start := time.Now()
	at(t, start)
	claim(t, c, srv.URL, "heronfeather", o)
	if out := post(t, c, srv.URL, "/handle/release", lockedRelease("heronfeather", o, start.Unix())); out["ok"] != true {
		t.Fatal(out)
	}
	b, err := os.ReadFile(lockFile(st.path))
	if err != nil {
		t.Fatal(err)
	}
	var raw map[string]map[string]any
	if err := json.Unmarshal(b, &raw); err != nil {
		t.Fatal(err)
	}
	m := raw["heronfeather"]
	if len(raw) != 1 || len(m) != 2 || m["k"] == nil || m["d"] == nil {
		t.Fatalf("the lock file holds %s", b)
	}
	if strings.Contains(string(b), o.hexPub()) || strings.Contains(string(b), "onion") {
		t.Fatalf("the key or the invite is in the lock file: %s", b)
	}
	// k is the hash of a signature only the key can make: nothing in the
	// key alone, or any hash of it, reads to it
	pubSum := sha256.Sum256(o.pub)
	hexSum := sha256.Sum256([]byte(o.hexPub()))
	if k := m["k"].(string); k != lockOf(o, "heronfeather") || k == hex.EncodeToString(pubSum[:]) || k == hex.EncodeToString(hexSum[:]) {
		t.Fatalf("k is not the hash of the signature: %s", k)
	}
	if d := int64(m["d"].(float64)); d%86400 != 0 || d > start.Unix() || start.Unix()-d >= 86400 {
		t.Fatalf("the day is not a day: %d", d)
	}

	again := openStore(st.path)
	srv2 := httptest.NewUnstartedServer(nil)
	srv2.Config = newServer("", again, newLimiter(100, 100))
	srv2.Start()
	t.Cleanup(srv2.Close)
	later := start.Add(2 * 24 * time.Hour)
	at(t, later)
	if out := post(t, srv2.Client(), srv2.URL, "/handle/claim", claimBody("heronfeather", "", other, later.Unix())); out["error"] != takenMsg {
		t.Fatalf("after a restart: %v", out)
	}

	gone := start.Add(31 * 24 * time.Hour)
	at(t, gone)
	if err := again.tidy(gone); err != nil {
		t.Fatal(err)
	}
	b, err = os.ReadFile(lockFile(st.path))
	if err != nil {
		t.Fatal(err)
	}
	if strings.Contains(string(b), "heronfeather") {
		t.Fatalf("an old lock stayed in the file: %s", b)
	}
}

// a release of a name nobody holds locks nothing
func TestReleaseOfAFreeNameLocksNothing(t *testing.T) {
	srv, st := service(t, newLimiter(100, 100))
	c := srv.Client()
	o := newOwner(t)
	now := time.Now()
	at(t, now)
	if out := post(t, c, srv.URL, "/handle/release", releaseBody("heronfeather", o, now.Unix())); out["ok"] != true {
		t.Fatal(out)
	}
	if len(st.locks) != 0 {
		t.Fatal("a free name was locked")
	}
	if !free(t, c, srv.URL, "heronfeather") {
		t.Fatal("a free name reads taken")
	}
}

// a registry without the lock file starts with no locks; a broken one stops it
func TestLockFileMustRead(t *testing.T) {
	dir := t.TempDir()
	p := dir + "/handles.json"
	s, err := loadStore(p)
	if err != nil || len(s.locks) != 0 {
		t.Fatal(err)
	}
	if err := os.WriteFile(lockFile(p), []byte("{"), 0o600); err != nil {
		t.Fatal(err)
	}
	if _, err := loadStore(p); err == nil {
		t.Fatal("a broken lock file was read as empty")
	}
}

// a release late in a UTC day still holds for 30 full days, one early in the
// day for under 31: never less than 30
func TestLockNeverShorterThanThirtyDays(t *testing.T) {
	for _, hm := range []time.Duration{time.Second, 23*time.Hour + 59*time.Minute} {
		srv, _ := service(t, newLimiter(100, 100))
		o, other := newOwner(t), newOwner(t)
		start := time.Date(2027, 1, 10, 0, 0, 0, 0, time.UTC).Add(hm)
		at(t, start)
		if out := claimAt(t, srv, "heronfeather", o, start); out["ok"] != true {
			t.Fatal(out)
		}
		if out := post(t, srv.Client(), srv.URL, "/handle/release", releaseBody("heronfeather", o, start.Unix())); out["ok"] != true {
			t.Fatal(out)
		}
		thirty := start.Add(30*24*time.Hour - time.Minute)
		at(t, thirty)
		if out := claimAt(t, srv, "heronfeather", other, thirty); out["error"] != takenMsg {
			t.Fatalf("released at +%v, free before 30 days: %v", hm, out)
		}
		after := start.Add(31 * 24 * time.Hour)
		at(t, after)
		if out := claimAt(t, srv, "heronfeather", other, after); out["ok"] != true {
			t.Fatalf("released at +%v, still locked after 31 days: %v", hm, out)
		}
	}
}

// a lock or release file holding null starts as empty, and a release after
// it neither panics nor leaves the store locked
func TestNullMarkFilesStartEmpty(t *testing.T) {
	dir := t.TempDir()
	p := dir + "/handles.json"
	for _, f := range []string{lockFile(p), goneFile(p)} {
		if err := os.WriteFile(f, []byte("null"), 0o600); err != nil {
			t.Fatal(err)
		}
	}
	st, err := loadStore(p)
	if err != nil {
		t.Fatal(err)
	}
	o := newOwner(t)
	if err := st.update("heronfeather", func(tx *tx) error {
		tx.put(entry{Invite: o.invite(), Pubkey: o.hexPub()})
		return nil
	}); err != nil {
		t.Fatal(err)
	}
	if err := st.update("heronfeather", func(tx *tx) error {
		tx.del(clock().Unix(), o.hexPub())
		return nil
	}); err != nil {
		t.Fatal(err)
	}
	if !st.mu.TryLock() {
		t.Fatal("the store stayed locked")
	}
	st.mu.Unlock()
	if !st.locked("heronfeather") {
		t.Fatal("not locked")
	}
}

// a locked name counts toward the ceiling, so claiming and releasing cannot
// hide more names than holding them
func TestLocksCountTowardTheCeiling(t *testing.T) {
	old := maxHandles
	maxHandles = 3
	t.Cleanup(func() { maxHandles = old })
	srv, _ := service(t, newLimiter(100, 100))
	c := srv.Client()
	o := newOwner(t)
	now := time.Now()
	at(t, now)
	for _, h := range []string{"heronaaa", "heronbbb", "heronccc"} {
		claim(t, c, srv.URL, h, o)
		if out := post(t, c, srv.URL, "/handle/release", lockedRelease(h, o, now.Unix())); out["ok"] != true {
			t.Fatal(out)
		}
	}
	if out := post(t, c, srv.URL, "/handle/claim", claimBody("herondddd", "", newOwner(t), now.Unix())); out["ok"] == true {
		t.Fatal("a claim past the ceiling of held and locked names")
	}
	// the owner taking one back is not a new name
	if out := reclaimAt(t, srv, "heronaaa", o, now.Add(time.Second)); out["ok"] != true {
		t.Fatalf("the owner's reclaim at the ceiling: %v", out)
	}
}

// a reclaim whose store write fails leaves the name locked, never free
func TestReclaimFailureKeepsTheLock(t *testing.T) {
	srv, st := service(t, newLimiter(100, 100))
	c := srv.Client()
	o, other := newOwner(t), newOwner(t)
	now := time.Now()
	at(t, now)
	claim(t, c, srv.URL, "heronfeather", o)
	if out := post(t, c, srv.URL, "/handle/release", lockedRelease("heronfeather", o, now.Unix())); out["ok"] != true {
		t.Fatal(out)
	}
	// the store's file can no longer be replaced
	if err := os.Chmod(filepath.Dir(st.path), 0o500); err != nil {
		t.Fatal(err)
	}
	reclaimAt(t, srv, "heronfeather", o, now.Add(time.Second))
	if err := os.Chmod(filepath.Dir(st.path), 0o700); err != nil {
		t.Fatal(err)
	}
	again := openStore(st.path)
	if held(again, "heronfeather") {
		return
	}
	if !again.locked("heronfeather") {
		t.Fatal("neither held nor locked after a failed reclaim")
	}
	_ = other
}

// short and reserved names go to nobody anyway: their release locks nothing
func TestShortReleaseLocksNothing(t *testing.T) {
	srv, st := service(t, newLimiter(100, 100))
	c := srv.Client()
	o := newOwner(t)
	now := time.Now()
	at(t, now)
	holdOld(t, st, "wren", o)
	if out := post(t, c, srv.URL, "/handle/release", releaseBody("wren", o, now.Unix())); out["ok"] != true {
		t.Fatal(out)
	}
	if _, ok := st.locks["wren"]; ok {
		t.Fatal("a short name was locked")
	}
}

// the texts the app signs (engine/handle.go, the same vectors in its tests)
func TestLockMessagesMatchTheApp(t *testing.T) {
	if got := releaseMsgV3("wren", 1790000000, "ab"); got != "kryfo-handle-release-v3:wren:1790000000:ab" {
		t.Fatal(got)
	}
	if got := lockMsg("wren"); got != "kryfo-handle-lock-v1:wren" {
		t.Fatal(got)
	}
}
