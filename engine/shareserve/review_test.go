// SPDX-License-Identifier: GPL-3.0-or-later
//go:build !play

package shareserve

import (
	"go/build"
	"net"
	"net/http"
	"os"
	"runtime"
	"strconv"
	"testing"
	"time"
)

// a host without the token must not keep a share alive past its idle stop:
// the favicon path is free of the wrong-link count, so anyone on the network
// can ping it forever
func TestIdleStopNotHeldWithoutToken(t *testing.T) {
	f := newFixture(t, 10)
	c := cfg(f)
	c.IdleStop = 400 * time.Millisecond
	s := start(t, c)
	base := "http://127.0.0.1:" + strconv.Itoa(s.Port)
	stop := time.After(2 * time.Second)
	for {
		select {
		case <-s.Done():
			return
		case <-stop:
			t.Fatalf("still up after 5x the idle time, held by token-less requests (stopped %q)", s.Status().Stopped)
		case <-time.After(100 * time.Millisecond):
			if r, err := http.Get(base + "/favicon.ico"); err == nil {
				r.Body.Close()
			}
		}
	}
}

// many idle connections from one host must not each cost the app a file
// descriptor: the engine shares the process with tor and the databases
func TestConnectionsBounded(t *testing.T) {
	if runtime.GOOS != "linux" {
		t.Skip("counts /proc/self/fd")
	}
	f := newFixture(t, 10)
	s := start(t, cfg(f))
	fds := func() int {
		e, err := os.ReadDir("/proc/self/fd")
		if err != nil {
			t.Skip(err)
		}
		return len(e)
	}
	const n = 300
	before := fds()
	var conns []net.Conn
	defer func() {
		for _, c := range conns {
			c.Close()
		}
	}()
	for i := 0; i < n; i++ {
		c, err := net.DialTimeout("tcp4", "127.0.0.1:"+strconv.Itoa(s.Port), time.Second)
		if err != nil {
			break
		}
		conns = append(conns, c)
	}
	time.Sleep(300 * time.Millisecond)
	// the client ends are ours; whatever is above them the server took
	server := fds() - before - len(conns)
	if server > 64 {
		t.Fatalf("server holds %d connections from one host that sent nothing", server)
	}
}

// the play build must not carry the app-file server or the apk downloader
// (plan section 8: dropped at build time, not hidden). the engine is one
// library for both flavours, so the files need a build tag play leaves out
func TestPlayBuildLeavesShareOut(t *testing.T) {
	ctx := build.Default
	ctx.BuildTags = append(ctx.BuildTags, "play")
	ctx.CgoEnabled = true
	for _, f := range []struct{ dir, name string }{
		{"..", "share_ffi.go"},
		{"..", "share_fetch.go"},
		{".", "serve.go"},
		{"../apkcheck", "apkcheck.go"},
	} {
		ok, err := ctx.MatchFile(f.dir, f.name)
		if err != nil {
			t.Fatal(err)
		}
		if ok {
			t.Errorf("%s/%s is built into the play engine", f.dir, f.name)
		}
	}
}
