// SPDX-License-Identifier: GPL-3.0-or-later
package main

import (
	"context"
	"encoding/json"
	"net/http"
	"net/http/httptest"
	"strings"
	"testing"
	"time"

	"fiatjaf.com/nostr"
	ws "github.com/coder/websocket"
)

// a catch-up that comes faster than the phone checks it, on a perfect
// link: the socket stays up. the relay library used to wait for its pong in
// the loop that takes frames, so a full queue stopped the reader, the pong
// was never read and three such pings closed the socket
func TestRelayPingSurvivesAFastCatchup(t *testing.T) {
	const n = 20000
	sk := nostr.Generate()
	pk := sk.Public().Hex()
	evs := make([][]byte, 0, n)
	base := nostr.Now()
	for i := 0; i < n; i++ {
		ev := nostr.Event{Kind: 1059, CreatedAt: base - nostr.Timestamp(i), Tags: nostr.Tags{{"p", pk}}, Content: strings.Repeat("x", 400)}
		if err := ev.Sign(sk); err != nil {
			t.Fatal(err)
		}
		b, _ := json.Marshal(ev)
		evs = append(evs, b)
	}
	// a relay that reads on its own, as a real one does, so it answers
	// pings while it writes
	srv := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
		c, err := ws.Accept(w, r, nil)
		if err != nil {
			return
		}
		c.SetReadLimit(1 << 20)
		ctx := r.Context()
		reqs := make(chan string, 4)
		go func() {
			for {
				_, b, err := c.Read(ctx)
				if err != nil {
					return
				}
				var msg []json.RawMessage
				if json.Unmarshal(b, &msg) == nil && len(msg) > 1 && string(msg[0]) == `"REQ"` {
					var id string
					json.Unmarshal(msg[1], &id)
					reqs <- id
				}
			}
		}()
		var id string
		select {
		case id = <-reqs:
		case <-ctx.Done():
			return
		}
		pre := []byte(`["EVENT",` + strconvQuote(id) + `,`)
		for _, b := range evs {
			frame := append(append(append([]byte{}, pre...), b...), ']')
			if c.Write(ctx, ws.MessageText, frame) != nil {
				return
			}
		}
		c.Write(ctx, ws.MessageText, []byte(`["EOSE",`+strconvQuote(id)+`]`))
		<-ctx.Done()
	}))
	defer srv.Close()
	ctx, cancel := context.WithTimeout(context.Background(), 2*time.Minute)
	defer cancel()
	r := nostr.NewRelay(ctx, "ws"+strings.TrimPrefix(srv.URL, "http"), nostr.RelayOptions{PingInterval: 100 * time.Millisecond, PongTimeout: 800 * time.Millisecond})
	if err := r.Connect(ctx); err != nil {
		t.Fatal(err)
	}
	defer r.Close()
	sub, err := r.Subscribe(ctx, nostr.Filter{Kinds: []nostr.Kind{1059}, Tags: nostr.TagMap{"p": []string{pk}}}, nostr.SubscriptionOptions{MaxWaitForEOSE: time.Hour})
	if err != nil {
		t.Fatal(err)
	}
	got := 0
	for {
		select {
		case _, ok := <-sub.Events:
			if !ok {
				t.Fatalf("the subscription ended after %d of %d events: %v", got, n, context.Cause(r.Context()))
			}
			got++
			// the app's side takes its time with each, as unwrapping does
			if got%50 == 0 {
				time.Sleep(time.Millisecond)
			}
		case <-sub.EndOfStoredEvents:
			if got != n {
				t.Fatalf("eose after %d of %d", got, n)
			}
			if r.Context().Err() != nil {
				t.Fatalf("the socket closed: %v", context.Cause(r.Context()))
			}
			return
		case <-r.Context().Done():
			t.Fatalf("the socket closed after %d of %d events: %v", got, n, context.Cause(r.Context()))
		case <-ctx.Done():
			t.Fatalf("only %d of %d events in 2 min", got, n)
		}
	}
}

func strconvQuote(s string) string {
	b, _ := json.Marshal(s)
	return string(b)
}
