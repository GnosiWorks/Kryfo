// SPDX-License-Identifier: GPL-3.0-or-later
package main

import (
	"crypto/ed25519"
	"encoding/hex"
	"encoding/json"
	"fmt"
	"net/http"
	"net/http/httptest"
	"testing"
)

// a registry from before the lock checks the v2 text and refuses the v3 one
// as not the owner's: the release goes again once, plain, and says the name
// went without a lock. one that takes v3 is asked once; one that refuses
// both is asked twice and the answer stays "not yours"
func TestReleaseFallsBackToAnOlderRegistry(t *testing.T) {
	useStandIns(t, modeBalanced, newSocksStandIn(t))
	var takes func(body map[string]string, pub ed25519.PublicKey) bool
	var bodies []map[string]string
	srv := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
		var b map[string]string
		json.NewDecoder(r.Body).Decode(&b)
		bodies = append(bodies, b)
		pub, _ := hex.DecodeString(b["pubkey"])
		w.Header().Set("Content-Type", "application/json")
		if takes(b, pub) {
			w.Write([]byte(`{"ok":true}`))
			return
		}
		w.Write([]byte(`{"ok":false,"error":"not yours to release"}`))
	}))
	defer srv.Close()
	oldBase := handleBase
	handleBase = srv.URL
	defer func() { handleBase = oldBase }()
	_, priv, _ := ed25519.GenerateKey(nil)
	mu.Lock()
	oldEd := myEdPriv
	myEdPriv = priv
	mu.Unlock()
	defer func() {
		mu.Lock()
		myEdPriv = oldEd
		mu.Unlock()
	}()
	signed := func(b map[string]string, pub ed25519.PublicKey, msg string) bool {
		sig, _ := hex.DecodeString(b["sig"])
		return ed25519.Verify(pub, []byte(msg), sig)
	}
	ts := func(b map[string]string) int64 {
		var n int64
		fmt.Sscan(b["ts"], &n)
		return n
	}
	old := func(b map[string]string, pub ed25519.PublicKey) bool {
		return signed(b, pub, handleReleaseMsg(b["handle"], ts(b)))
	}
	locked := func(b map[string]string, pub ed25519.PublicKey) bool {
		return b["lock"] != "" && signed(b, pub, handleReleaseMsgV3(b["handle"], ts(b), b["lock"]))
	}
	never := func(map[string]string, ed25519.PublicKey) bool { return false }

	for _, c := range []struct {
		name  string
		takes func(map[string]string, ed25519.PublicKey) bool
		want  string
		posts int
	}{
		{"a registry with the lock", locked, "ok", 1},
		{"a registry from before the lock", old, "ok nolock", 2},
		{"not the owner's anywhere", never, "error: not yours", 2},
	} {
		takes, bodies = c.takes, nil
		if got := handleRelease("wren"); got != c.want {
			t.Errorf("%s: got %q, want %q", c.name, got, c.want)
		}
		if len(bodies) != c.posts {
			t.Fatalf("%s: %d posts, want %d", c.name, len(bodies), c.posts)
		}
		if bodies[0]["lock"] == "" {
			t.Errorf("%s: the first release brings no lock", c.name)
		}
		if c.posts == 2 {
			if _, ok := bodies[1]["lock"]; ok {
				t.Errorf("%s: the plain release brings a lock", c.name)
			}
			if bodies[1]["ts"] != bodies[0]["ts"] {
				t.Errorf("%s: the plain release has another time", c.name)
			}
		}
	}
}
