// SPDX-License-Identifier: GPL-3.0-or-later
package main

import (
	"encoding/json"
	"net/http/httptest"
	"os"
	"strings"
	"testing"
	"time"
)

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

// the key that released it takes it back inside the 30 days, signed v2 only
func TestOwnerTakesItBack(t *testing.T) {
	srv, st := service(t, newLimiter(100, 100))
	c := srv.Client()
	o, other := newOwner(t), newOwner(t)
	start := time.Now()
	at(t, start)
	claim(t, c, srv.URL, "heronfeather", o)
	if out := post(t, c, srv.URL, "/handle/release", releaseBody("heronfeather", o, start.Unix())); out["ok"] != true {
		t.Fatal(out)
	}
	when := start.Add(10 * 24 * time.Hour)
	at(t, when)
	st.tidy(when)
	v1 := map[string]string{"handle": "heronfeather", "invite": o.invite(), "pubkey": o.hexPub(), "sig": o.sign("kryfo-handle-v1:heronfeather")}
	if out := post(t, c, srv.URL, "/handle/claim", v1); out["error"] != takenMsg {
		t.Fatalf("a v1 claim of a locked name: %v", out)
	}
	if out := claimAt(t, srv, "heronfeather", o, when); out["ok"] != true {
		t.Fatalf("the owner: %v", out)
	}
	if e, ok := st.get("heronfeather"); !ok || e.Pubkey != o.hexPub() {
		t.Fatal("not the owner's")
	}
	// held again, the lock is gone with it
	if _, ok := st.locks["heronfeather"]; ok {
		t.Fatal("the lock stayed after the owner took it back")
	}
	if out := claimAt(t, srv, "heronfeather", other, when); out["error"] != takenMsg {
		t.Fatalf("another key after: %v", out)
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
	if out := post(t, c, srv.URL, "/handle/release", releaseBody("heronfeather", o, start.Unix())); out["ok"] != true {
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
