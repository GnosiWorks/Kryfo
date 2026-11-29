// SPDX-License-Identifier: GPL-3.0-or-later
package main

import (
	"crypto/ed25519"
	"net/http"
	"net/http/httptest"
	"reflect"
	"strings"
	"sync"
	"testing"
	"time"
)

func useEdKey(t *testing.T) {
	t.Helper()
	_, priv, _ := ed25519.GenerateKey(nil)
	mu.Lock()
	old := myEdPriv
	myEdPriv = priv
	mu.Unlock()
	t.Cleanup(func() {
		mu.Lock()
		myEdPriv = old
		mu.Unlock()
	})
}

// the registry calls, people search and the badge calls as the app makes
// them, in order, each with what it answered and the lane it should take
// ("" for a search: a name of its own). the badge service is on a host of
// its own, as its onion is
type serviceCall struct {
	what, lane string
	do         func() string
}

func serviceCalls(base, badge string) []serviceCall {
	return []serviceCall{
		{"check", laneOwnHandle, func() string { return handleCheck("wren") }},
		{"claim", laneOwnHandle, func() string { return handleClaim("wren", "kryfo://share?id=a-b-c", "") }},
		{"release", laneOwnHandle, func() string { return handleRelease("wren") }},
		{"listing", laneOwnHandle, func() string { return handlePost("/handle/listing", []byte(`{}`)) }},
		{"own lookup", laneOwnHandle, func() string { return ownHandleGetJSON(base + "/.well-known/kryfo.json?name=wren") }},
		{"search", "", func() string { return searchPost(base+"/handle/search", `{"q":"wren"}`) }},
		{"second search", "", func() string { return searchPost(base+"/handle/search", `{"q":"wren"}`) }},
		{"lookup", laneServices, func() string { return torGetJSON(base + "/.well-known/kryfo.json?name=bob") }},
		{"badge", laneServices, func() string { return torGetJSON(badge + "/receipt?id=1") }},
	}
}

// on private the registry, search and badge calls go through tor, so the
// registry's box never sees the ip. the own handle's calls go under their
// lane's name, each search under a name nothing else has, and the rest
// under the services lane's. fast runs no tor: the registry and search go
// straight there, as the messages do, and the badge calls keep tor. gifs
// follow the route: direct on relay and fast
func TestServicesFollowTheRoute(t *testing.T) {
	for _, m := range []string{modePrivate, modeBalanced, modeFast} {
		t.Run(m, func(t *testing.T) {
			socks := newSocksStandIn(t)
			useStandIns(t, m, socks, newRelayStandIn(t, 0))
			useEdKey(t)
			svc := newServiceStandIn(t)
			badge := newServiceStandIn(t)
			oldBase := handleBase
			handleBase = svc.srv.URL
			defer func() { handleBase = oldBase }()
			searchNames := map[string]bool{}
			for _, c := range serviceCalls(svc.srv.URL, badge.srv.URL) {
				on := svc
				if c.what == "badge" {
					on = badge
				}
				before := len(on.remotes())
				if r := c.do(); strings.HasPrefix(r, "error") {
					t.Fatalf("%s: %s", c.what, r)
				}
				calls := on.remotes()
				if len(calls) != before+1 {
					t.Fatalf("%s: %d calls reached the service, want 1", c.what, len(calls)-before)
				}
				n, ok := socks.nameOf(calls[before])
				if m != modePrivate && c.what != "badge" {
					if ok {
						t.Fatalf("%s went through tor in %s mode", c.what, m)
					}
					continue
				}
				if !ok {
					t.Fatalf("%s went out directly in %s mode", c.what, m)
				}
				if c.lane != "" {
					if n != laneName(c.lane) {
						t.Fatalf("%s went under another lane's name, not %s's", c.what, c.lane)
					}
					continue
				}
				if n == laneName(laneServices) || n == laneName(laneOwnHandle) || searchNames[n] || len(n) != 32 {
					t.Fatalf("%s shared a socks name with another call", c.what)
				}
				searchNames[n] = true
			}

			gifs := newServiceStandIn(t)
			useGifHost(t, gifs.srv.URL)
			if r := gifAsk(http.MethodGet, gifs.srv.URL+"/search?q=cat", ""); strings.HasPrefix(r, "error") {
				t.Fatalf("gif: %s", r)
			}
			rem := gifs.remotes()
			if len(rem) != 1 {
				t.Fatalf("%d gif calls", len(rem))
			}
			n, viaTor := socks.nameOf(rem[0])
			if viaTor != (m == modePrivate) {
				t.Fatalf("in %s mode the gif call went through tor: %v", m, viaTor)
			}
			if viaTor && n == laneName(laneServices) {
				t.Fatal("the gif call shares the services lane's name")
			}
		})
	}
}

// a call made before tor is up waits for it, inside the call's own bound,
// and gets through once it is: every one on private, the badge on fast
func TestServicesWaitForTor(t *testing.T) {
	for _, m := range []string{modePrivate, modeFast} {
		t.Run(m, func(t *testing.T) {
			socks := newSocksStandIn(t)
			useStandIns(t, m, socks, newRelayStandIn(t, 0))
			useEdKey(t)
			svc := newServiceStandIn(t)
			badge := newServiceStandIn(t)
			oldBase := handleBase
			handleBase = svc.srv.URL
			defer func() { handleBase = oldBase }()
			mu.Lock()
			node := torNode
			torNode = nil
			mu.Unlock()
			nostrResetClient()
			go func() {
				time.Sleep(time.Second)
				mu.Lock()
				torNode = node
				mu.Unlock()
			}()
			start := time.Now()
			var wg sync.WaitGroup
			got := map[string]string{}
			var gotMu sync.Mutex
			calls := map[string]func() string{
				"badge": func() string { return torGetJSON(badge.srv.URL + "/receipt?id=1") },
			}
			if m == modePrivate {
				calls["check"] = func() string { return handleCheck("wren") }
				calls["search"] = func() string { return searchPost(svc.srv.URL+"/handle/search", `{"q":"wren"}`) }
			}
			for what, call := range calls {
				wg.Add(1)
				go func() {
					defer wg.Done()
					r := call()
					gotMu.Lock()
					got[what] = r
					gotMu.Unlock()
				}()
			}
			wg.Wait()
			for what, r := range got {
				if strings.HasPrefix(r, "error") {
					t.Fatalf("%s: %s", what, r)
				}
			}
			if took := time.Since(start); took < time.Second {
				t.Fatalf("the calls answered in %s, before tor was there", took)
			}
			for _, rem := range append(svc.remotes(), badge.remotes()...) {
				if _, ok := socks.nameOf(rem); !ok {
					t.Fatal("a call went out directly while tor was starting")
				}
			}
		})
	}
}

// a tor that never comes on private: the calls give up inside their
// bounds, saying it was tor, which the app shows as tor not ready yet.
// never a direct call
func TestServicesNeverGoDirect(t *testing.T) {
	socks := newSocksStandIn(t)
	useStandIns(t, modePrivate, socks, newRelayStandIn(t, 0))
	useEdKey(t)
	svc := newServiceStandIn(t)
	oldBase, oldWait, oldSvc := handleBase, handleWait, servicesWait
	handleBase = svc.srv.URL
	handleWait = 600 * time.Millisecond
	servicesWait = 600 * time.Millisecond
	defer func() { handleBase, handleWait, servicesWait = oldBase, oldWait, oldSvc }()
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
	start := time.Now()
	if r := handleCheck("wren"); !strings.HasPrefix(r, "error") {
		t.Fatalf("check: %s", r)
	}
	if took := time.Since(start); took > 2*time.Second {
		t.Fatalf("the check took %s past its bound", took)
	}
	for what, r := range map[string]string{
		"search": searchPost(svc.srv.URL+"/handle/search", `{"q":"wren"}`),
		"own":    ownHandleGetJSON(svc.srv.URL + "/.well-known/kryfo.json?name=wren"),
		"lookup": torGetJSON(svc.srv.URL + "/.well-known/kryfo.json?name=bob"),
		"badge":  torGetJSON(svc.srv.URL + "/receipt?id=1"),
	} {
		if !strings.HasPrefix(r, "error: tor client") {
			t.Fatalf("%s: %s", what, r)
		}
	}
	if took := time.Since(start); took > 4*time.Second {
		t.Fatalf("the calls took %s past their bounds", took)
	}
	if n := len(svc.remotes()); n != 0 {
		t.Fatalf("%d calls reached the service with no tor", n)
	}
}

// fast runs no tor: with tor down every registry call and people search
// goes straight and is answered, the decoy's too. the badge call keeps tor
// and waits for it, never straight
func TestRegistryGoesStraightOnFast(t *testing.T) {
	socks := newSocksStandIn(t)
	useStandIns(t, modeBalanced, socks, newRelayStandIn(t, 0))
	useEdKey(t)
	svc := newServiceStandIn(t)
	badge := newServiceStandIn(t)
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
	calls := serviceCalls(svc.srv.URL, badge.srv.URL)
	calls = append(calls,
		serviceCall{"decoy check", "", func() string { return handleCheckOn("wren", decoyClient, decoyLaneNew) }},
		serviceCall{"decoy lookup", "", func() string {
			return torGetJSONOn(svc.srv.URL+"/.well-known/kryfo.json?name=bob", decoyClient)
		}},
		serviceCall{"decoy search", "", func() string {
			return torPostOn(svc.srv.URL+"/handle/search", `{"q":"wren"}`, decoyClient)
		}})
	for _, c := range calls {
		r := c.do()
		if c.what == "badge" {
			if !strings.HasPrefix(r, "error: tor client") {
				t.Fatalf("badge on fast with tor down: %s", r)
			}
			continue
		}
		if strings.HasPrefix(r, "error") {
			t.Fatalf("%s on fast with tor down: %s", c.what, r)
		}
	}
	if n := len(badge.remotes()); n != 0 {
		t.Fatalf("%d badge calls reached the service with no tor", n)
	}
	rem := svc.remotes()
	if len(rem) != len(calls)-1 {
		t.Fatalf("%d calls reached the registry, want %d", len(rem), len(calls)-1)
	}
	for _, r := range rem {
		if _, ok := socks.nameOf(r); ok {
			t.Fatal("a registry call went through socks on fast")
		}
	}
}

// the services lane never takes a route's client, even one cached for its
// own lane name: a mode switch under a call must not hand it a direct one
func TestServicesNeverTakeTheRouteClient(t *testing.T) {
	socks := newSocksStandIn(t)
	useStandIns(t, modePrivate, socks, newRelayStandIn(t, 0))
	svc := newServiceStandIn(t)
	nostrResetClient()
	var took int
	cachedNostrClientMu.Lock()
	cachedNostrClients[laneServices] = &http.Client{Transport: roundTripFunc(func(r *http.Request) (*http.Response, error) {
		took++
		return http.DefaultTransport.RoundTrip(r)
	})}
	cachedNostrClientMu.Unlock()
	if r := torGetJSON(svc.srv.URL + "/receipt?id=1"); strings.HasPrefix(r, "error") {
		t.Fatal(r)
	}
	if took != 0 {
		t.Fatal("a services call went out on the route's client")
	}
	for _, rem := range svc.remotes() {
		if n, ok := socks.nameOf(rem); !ok || n != laneName(laneServices) {
			t.Fatal("a services call did not go through tor under its lane's name")
		}
	}
}

type roundTripFunc func(*http.Request) (*http.Response, error)

func (f roundTripFunc) RoundTrip(r *http.Request) (*http.Response, error) { return f(r) }

// a registry answer that points elsewhere is not followed
func TestServicesFollowNoRedirect(t *testing.T) {
	for _, m := range []string{modePrivate, modeFast} {
		t.Run(m, func(t *testing.T) {
			socks := newSocksStandIn(t)
			useStandIns(t, m, socks, newRelayStandIn(t, 0))
			useEdKey(t)
			other := newServiceStandIn(t)
			reg := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
				http.Redirect(w, r, other.srv.URL+r.URL.Path, http.StatusFound)
			}))
			defer reg.Close()
			oldBase := handleBase
			handleBase = reg.URL
			defer func() { handleBase = oldBase }()
			for _, c := range serviceCalls(reg.URL, reg.URL) {
				if r := c.do(); !strings.HasPrefix(r, "error") {
					t.Fatalf("%s took a redirect as an answer: %s", c.what, r)
				}
			}
			if n := len(other.remotes()); n != 0 {
				t.Fatalf("%d calls followed the redirect", n)
			}
		})
	}
}

// the services client is a lane client like any other over tor, built by
// torLaneClient: the same timeouts and the same refusal to follow a
// redirect, on every route, and never the route's own client
func TestServicesClientIsATorLaneClient(t *testing.T) {
	want := torLaneClient(nil)
	wantT := want.Transport.(*http.Transport)
	for _, m := range []string{modePrivate, modeBalanced, modeFast} {
		t.Run(m, func(t *testing.T) {
			socks := newSocksStandIn(t)
			useStandIns(t, m, socks, newRelayStandIn(t, 0))
			c, err := servicesTorClient()
			if err != nil {
				t.Fatal(err)
			}
			if reflect.ValueOf(c.CheckRedirect).Pointer() != reflect.ValueOf(noRedirect).Pointer() {
				t.Fatal("the services client has a redirect rule of its own")
			}
			got, ok := c.Transport.(*http.Transport)
			if !ok {
				t.Fatalf("transport %T", c.Transport)
			}
			if c.Timeout != want.Timeout ||
				got.TLSHandshakeTimeout != wantT.TLSHandshakeTimeout ||
				got.ResponseHeaderTimeout != wantT.ResponseHeaderTimeout {
				t.Fatal("the services client's timeouts are not a lane client's")
			}
			route, err := torNostrClientFor(laneEveryday)
			if err != nil {
				t.Fatal(err)
			}
			if route == c {
				t.Fatalf("the services client is the route's own in %s mode", m)
			}
		})
	}
}

// someone's @name: over tor on every route, each read under a socks name of
// its own that no lane and no other read has
func TestFreshReadsTorOnEveryRoute(t *testing.T) {
	for _, m := range []string{modePrivate, modeBalanced, modeFast} {
		t.Run(m, func(t *testing.T) {
			socks := newSocksStandIn(t)
			useStandIns(t, m, socks, newRelayStandIn(t, 0))
			svc := newServiceStandIn(t)
			seen := map[string]bool{}
			for i := 0; i < 3; i++ {
				if r := freshTorGetJSON(svc.srv.URL + "/.well-known/kryfo.json?name=wren_k"); strings.HasPrefix(r, "error") {
					t.Fatalf("read %d: %s", i, r)
				}
				calls := svc.remotes()
				if len(calls) != i+1 {
					t.Fatalf("%d calls reached the service, want %d", len(calls), i+1)
				}
				n, ok := socks.nameOf(calls[i])
				if !ok {
					t.Fatalf("a read went out directly in %s mode", m)
				}
				if n == laneName(laneServices) || n == laneName(laneOwnHandle) || seen[n] || len(n) != 32 {
					t.Fatalf("read %d shared a socks name", i)
				}
				seen[n] = true
			}
		})
	}
}
