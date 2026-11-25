// SPDX-License-Identifier: GPL-3.0-or-later
package main

import (
	"bytes"
	"fmt"
	"os"
	"path/filepath"
	"testing"
	"time"
)

// a file an older registry wrote: claim times on every handle, one change
// long past the clock window and one inside it
func TestTidyDropsClaimTimesAndSettlesOldOnes(t *testing.T) {
	now := time.Now().Unix()
	recent, long := now-60, now-3*3600
	path := filepath.Join(t.TempDir(), "handles.json")
	file := fmt.Sprintf(`{
  "kitex": {"handle": "kitex", "invite": "a", "bio": "", "pubkey": "p1", "claimed_at": %d, "signed_at": %d, "listed": true, "name": "Kite", "listed_at": %d},
  "wrenx": {"handle": "wrenx", "invite": "b", "bio": "", "pubkey": "p2", "claimed_at": %d, "signed_at": %d, "listed_at": %d}
}`, long, long, long, recent, recent, recent)
	if err := os.WriteFile(path, []byte(file), 0o600); err != nil {
		t.Fatal(err)
	}
	st := openStore(path)
	if err := st.tidy(time.Unix(now, 0)); err != nil {
		t.Fatal(err)
	}
	b, err := os.ReadFile(path)
	if err != nil {
		t.Fatal(err)
	}
	if bytes.Contains(b, []byte("claimed_at")) {
		t.Fatalf("claim times still on disk:\n%s", b)
	}
	kitex, wrenx := openStore(path).m["kitex"], openStore(path).m["wrenx"]
	if kitex.SignedAt != settled || kitex.ListedAt != settled || !kitex.Listed || kitex.Name != "Kite" {
		t.Fatalf("kitex not settled: %+v", kitex)
	}
	if wrenx.SignedAt != recent || wrenx.ListedAt != recent {
		t.Fatalf("a time inside the window was settled: %+v", wrenx)
	}

	// nothing left to settle: no write
	before, _ := os.Stat(path)
	time.Sleep(10 * time.Millisecond)
	if err := st.tidy(time.Unix(now, 0)); err != nil {
		t.Fatal(err)
	}
	if after, _ := os.Stat(path); !after.ModTime().Equal(before.ModTime()) {
		t.Fatal("a tidy with nothing to do wrote the file")
	}
}

// a settled handle takes its owner's next change, still refuses v1, and a
// claim signed before the settled time is past the window anyway
func TestSettledHandleKeepsTheRules(t *testing.T) {
	srv, st := service(t, newLimiter(100, 100))
	c := srv.Client()
	o, other := newOwner(t), newOwner(t)
	now := time.Now().Unix()
	if out := post(t, c, srv.URL, "/handle/claim", claimBody("wrenx", "first", o, now)); out["ok"] != true {
		t.Fatal(out)
	}
	if out := list(t, c, srv.URL, "wrenx", o, true, "Wren", now); out["ok"] != true {
		t.Fatal(out)
	}
	// an hour on, as the registry's clock sees it
	st.settle(now + 3600)
	if e, _ := st.get("wrenx"); e.SignedAt != settled || e.ListedAt != settled {
		t.Fatalf("not settled: %+v", e)
	}
	if out := post(t, c, srv.URL, "/handle/claim", claimBody("wrenx", "second", o, now+1)); out["ok"] != true {
		t.Fatalf("the owner's next change: %v", out)
	}
	if e, _ := st.get("wrenx"); e.Bio != "second" || e.SignedAt != now+1 {
		t.Fatalf("change not taken: %+v", e)
	}
	st.settle(now + 3600)
	if out := list(t, c, srv.URL, "wrenx", o, false, "", now+2); out["ok"] != true {
		t.Fatalf("listing change after settle: %v", out)
	}
	v1 := map[string]string{"handle": "wrenx", "invite": o.invite(), "pubkey": o.hexPub(), "sig": o.sign("kryfo-handle-v1:wrenx")}
	if out := post(t, c, srv.URL, "/handle/claim", v1); out["ok"] == true {
		t.Fatalf("a v1 claim was taken on a v2 handle: %v", out)
	}
	if out := post(t, c, srv.URL, "/handle/claim", claimBody("wrenx", "x", other, now)); out["ok"] == true {
		t.Fatalf("someone else took it: %v", out)
	}
	old := now - 2*signSkew
	if out := post(t, c, srv.URL, "/handle/claim", claimBody("wrenx", "replay", o, old)); out["ok"] == true {
		t.Fatalf("a claim from before the window was taken: %v", out)
	}
}
