// SPDX-License-Identifier: GPL-3.0-or-later
package main

// a lane's client over tor keeps no stream it does not use: an idle
// keep-alive connection is a socks stream and a circuit held open for
// nothing, one per lane and relay, and on a phone with many contacts they
// pile up to the hundreds next to the streams that carry

import (
	"context"
	"net"
	"net/http"
	"net/http/httptest"
	"sync/atomic"
	"testing"
	"time"
)

func TestALaneClientClosesItsIdleStreams(t *testing.T) {
	old := laneIdleFor
	laneIdleFor = 200 * time.Millisecond
	t.Cleanup(func() { laneIdleFor = old })
	var open atomic.Int32
	srv := httptest.NewUnstartedServer(http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {}))
	srv.Config.ConnState = func(c net.Conn, s http.ConnState) {
		switch s {
		case http.StateNew:
			open.Add(1)
		case http.StateClosed, http.StateHijacked:
			open.Add(-1)
		}
	}
	srv.Start()
	defer srv.Close()
	var d net.Dialer
	c := torLaneClient(func(ctx context.Context, network, addr string) (net.Conn, error) {
		return d.DialContext(ctx, network, addr)
	})
	for i := 0; i < 3; i++ {
		r, err := c.Get(srv.URL)
		if err != nil {
			t.Fatal(err)
		}
		r.Body.Close()
	}
	if open.Load() != 1 {
		t.Fatalf("%d connections for three calls in a row", open.Load())
	}
	deadline := time.Now().Add(3 * time.Second)
	for open.Load() > 0 && time.Now().Before(deadline) {
		time.Sleep(20 * time.Millisecond)
	}
	if n := open.Load(); n != 0 {
		t.Fatalf("%d idle connections still open past laneIdleFor", n)
	}
}
