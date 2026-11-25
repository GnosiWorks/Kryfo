// SPDX-License-Identifier: GPL-3.0-or-later
package main

import (
	"sync/atomic"
	"testing"
	"time"

	"github.com/cretz/bine/tor"
)

// with no socks pin, a client build asks tor's control port where its
// socks listener is. that ask holds neither the clients' lock nor the
// listener's: a reset (a mode switch on the ui thread) returns at once,
// and what was built across it is built again, not kept
func TestClientBuildAskHoldsNoResetLock(t *testing.T) {
	oldPin := atomic.LoadInt32(&pinnedSocks)
	oldAsk := socksAsk
	mu.Lock()
	oldNode := torNode
	torNode = &tor.Tor{}
	mu.Unlock()
	atomic.StoreInt32(&pinnedSocks, 0)
	var asks atomic.Int32
	asked := make(chan struct{}, 8)
	release := make(chan struct{})
	socksAsk = func(*tor.Tor) (string, error) {
		asks.Add(1)
		asked <- struct{}{}
		<-release
		return "127.0.0.1:9", nil
	}
	dropSocksAddr()
	nostrDropClients()
	released := false
	t.Cleanup(func() {
		if !released {
			close(release)
		}
		socksAsk = oldAsk
		atomic.StoreInt32(&pinnedSocks, oldPin)
		mu.Lock()
		torNode = oldNode
		mu.Unlock()
		dropSocksAddr()
		nostrDropClients()
	})

	built := make(chan error, 1)
	go func() {
		_, err := servicesTorClientAs("c4-lane", "c4-name")
		built <- err
	}()
	<-asked
	// the ask is under way: a reset and a listener drop do not wait on it
	reset := make(chan struct{})
	go func() {
		nostrResetClient()
		dropSocksAddr()
		close(reset)
	}()
	select {
	case <-reset:
	case <-time.After(3 * time.Second):
		t.Fatal("a reset waited on the control port")
	}
	close(release)
	released = true
	select {
	case err := <-built:
		if err != nil {
			t.Fatal(err)
		}
	case <-time.After(5 * time.Second):
		t.Fatal("the build never ended")
	}
	// the ask that ran across the reset was stale: asked again after it
	if n := asks.Load(); n != 2 {
		t.Fatalf("asks: %d, want 2", n)
	}
	cachedNostrClientMu.Lock()
	c := cachedNostrClients["tor:c4-lane"]
	cachedNostrClientMu.Unlock()
	if c == nil {
		t.Fatal("the client built after the reset was not kept")
	}
	socksAddrMu.Lock()
	a := socksAddrCached
	socksAddrMu.Unlock()
	if a != "127.0.0.1:9" {
		t.Fatalf("listener kept: %q", a)
	}
}
