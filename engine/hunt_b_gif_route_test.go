// SPDX-License-Identifier: GPL-3.0-or-later
package main

import (
	"io"
	"net/http"
	"net/http/httptest"
	"strings"
	"sync"
	"testing"
	"time"
)

// a gif search or picture still on its way on fast when the person switches
// to private: like the registry's, its straight socket shuts with the route
func TestGifCallEndsWithTheRoute(t *testing.T) {
	useStandIns(t, modeFast, newSocksStandIn(t), newRelayStandIn(t, 0))
	var mu sync.Mutex
	asked, cut := 0, 0
	release := make(chan struct{})
	srv := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
		io.Copy(io.Discard, r.Body)
		mu.Lock()
		asked++
		mu.Unlock()
		select {
		case <-release:
			w.Write([]byte(`{"results":[]}`))
		case <-r.Context().Done():
			mu.Lock()
			cut++
			mu.Unlock()
		}
	}))
	t.Cleanup(srv.Close)
	t.Cleanup(func() { close(release) })
	oldHost := gifHost
	gifHost = strings.TrimPrefix(srv.URL, "http://")
	t.Cleanup(func() { gifHost = oldHost })
	torDown(t)
	switchMode(modeFast)
	done := make(chan string, 1)
	go func() { done <- gifAsk(http.MethodPost, srv.URL+"/gif/search", `{"q":"cat"}`) }()
	waitFor(t, "the gif call asking straight", 5*time.Second, func() bool {
		mu.Lock()
		defer mu.Unlock()
		return asked == 1
	})
	switchMode(modePrivate)
	waitFor(t, "the straight gif call cut with the route", 2*time.Second, func() bool {
		mu.Lock()
		defer mu.Unlock()
		return cut == 1
	})
	select {
	case r := <-done:
		if !strings.HasPrefix(r, "error") {
			t.Fatalf("answered on clearnet after the switch: %s", r)
		}
	case <-time.After(8 * time.Second):
		t.Fatal("the gif call outlived the route")
	}
}
