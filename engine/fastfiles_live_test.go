//go:build torconf

// SPDX-License-Identifier: GPL-3.0-or-later
package main

// a cold start on fast with automatic, over the real tor: tor stays off the
// network until a feature that needs it asks, and then bootstraps

import (
	"os"
	"strings"
	"testing"
	"time"
)

func TestFastFilesReachTorLive(t *testing.T) {
	dir, err := os.MkdirTemp("", "halo-fastfiles")
	if err != nil {
		t.Fatal(err)
	}
	defer os.RemoveAll(dir)
	setTransportMode(modeBalanced)
	modeMu.Lock()
	r := applyBridgeMode(bmAuto, `{"consent":"no"}`)
	modeMu.Unlock()
	if r != "ok" {
		t.Fatalf("bridge mode: %s", r)
	}
	if out := startListener(dir); out == "" || strings.HasPrefix(out, "error") {
		t.Fatalf("tor would not start: %s", out)
	}
	pct := func() string { return strings.Split(statusLine(), "|")[1] }
	// held off the network while nothing asks
	time.Sleep(45 * time.Second)
	if pct() == "100" || networkHold() != errAutoWait {
		t.Fatalf("fast with nothing asking: %s, hold %q", statusLine(), networkHold())
	}
	started := time.Now()
	wantTorOffPrivate()
	for i := 0; i < 240 && pct() != "100"; i++ {
		time.Sleep(time.Second)
	}
	t.Logf("asked: %s after %s, hold %q", statusLine(), time.Since(started).Round(time.Second), networkHold())
	if pct() != "100" {
		t.Fatalf("tor never bootstrapped on fast once asked: %s, hold %q", statusLine(), networkHold())
	}
}
