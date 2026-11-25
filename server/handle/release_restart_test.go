// SPDX-License-Identifier: GPL-3.0-or-later
package main

import (
	"net/http/httptest"
	"os"
	"strings"
	"testing"
	"time"
)

// a claim from before a release stays refused after the registry starts
// again
func TestReleaseOutlivesARestart(t *testing.T) {
	srv, st := service(t, newLimiter(100, 100))
	c := srv.Client()
	o := newOwner(t)
	now := time.Now().Unix()
	first := claimBody("wrenx", "first", o, now-60)
	if out := post(t, c, srv.URL, "/handle/claim", first); out["ok"] != true {
		t.Fatal(out)
	}
	if out := post(t, c, srv.URL, "/handle/release", releaseBody("wrenx", o, now)); out["ok"] != true {
		t.Fatal(out)
	}
	// the registry starts again from its file
	again := openStore(st.path)
	srv2 := httptest.NewUnstartedServer(nil)
	srv2.Config = newServer("", again, newLimiter(100, 100))
	srv2.Start()
	t.Cleanup(srv2.Close)
	if out := post(t, srv2.Client(), srv2.URL, "/handle/claim", first); out["ok"] == true {
		t.Fatal("a claim from before the release was taken after a restart")
	}
	if held(again, "wrenx") {
		t.Fatal("the handle came back")
	}
}

// a release's time lives only as long as the clock window needs it: the
// tidy after takes it out of the file
func TestReleaseTimeLeavesTheFile(t *testing.T) {
	srv, st := service(t, newLimiter(100, 100))
	c := srv.Client()
	o := newOwner(t)
	now := time.Now().Unix()
	if out := post(t, c, srv.URL, "/handle/claim", claimBody("wrenx", "first", o, now-60)); out["ok"] != true {
		t.Fatal(out)
	}
	if out := post(t, c, srv.URL, "/handle/release", releaseBody("wrenx", o, now)); out["ok"] != true {
		t.Fatal(out)
	}
	if openStore(st.path).gone["wrenx"] != now {
		t.Fatal("the release is not in the file")
	}
	if err := st.tidy(time.Unix(now+2*signSkew+1, 0)); err != nil {
		t.Fatal(err)
	}
	b, err := os.ReadFile(goneFile(st.path))
	if err != nil {
		t.Fatal(err)
	}
	if strings.Contains(string(b), "wrenx") || len(openStore(st.path).gone) != 0 {
		t.Fatalf("a release time outlived the window: %s", b)
	}
}
