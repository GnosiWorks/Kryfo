// SPDX-License-Identifier: GPL-3.0-or-later

package main

import (
	"context"
	"fmt"
	"log"
	"net"
	"strings"
	"sync"
	"sync/atomic"
	"time"

	"github.com/cretz/bine/control"
	"github.com/cretz/bine/tor"
	"golang.org/x/net/proxy"
)

// bine starts tor with "--SocksPort auto", so every DisableNetwork bounce
// reopens the socks listener on a new port, while t.Dialer caches the port
// once at build time. so the port is chosen here at process start and handed
// to tor, and a dialer built before a bounce keeps working. the cache resets
// in reconnectOn, torResume and startListener are the fallback if the pin
// fails.

var pinnedSocks int32

// a port nobody is using, found by letting the kernel choose one and handing
// it straight back. there is a race between closing this and tor binding it,
// which is why startListener can fall back to auto.
func choosePinnedSocks() int {
	if p := int(atomic.LoadInt32(&pinnedSocks)); p != 0 {
		return p
	}
	l, err := net.Listen("tcp", "127.0.0.1:0")
	if err != nil {
		log.Printf("halo: could not pick a socks port (%v), tor will choose", err)
		return 0
	}
	p := l.Addr().(*net.TCPAddr).Port
	l.Close()
	atomic.StoreInt32(&pinnedSocks, int32(p))
	log.Printf("halo: socks port pinned to %d for this process", p)
	return p
}

func socksPin() int { return int(atomic.LoadInt32(&pinnedSocks)) }

// give up on the pin for the rest of the process and let tor choose. the
// cache resets carry it from here.
func dropSocksPin(why string) {
	if p := socksPin(); p != 0 {
		log.Printf("halo: giving up the pinned socks port %d (%s), "+
			"falling back to auto, the client resets have to carry it", p, why)
	}
	atomic.StoreInt32(&pinnedSocks, 0)
}

// where tor's socks listener is, for dialers. bine's Dialer asks tor over the
// shared control connection and re-enables the network on the way (see
// control_events.go). the pin answers without asking tor at all. when tor
// chose the port itself it is asked over the engine's own connection and
// under its deadline, and remembered until the next client reset. the ask
// runs with no lock held: a reset (a mode switch on the ui thread) never
// waits on the control port. a reset during an ask makes its answer stale:
// it is handed out once and not kept
var (
	socksAddrMu     sync.Mutex
	socksAddrCached string
	socksAddrGen    uint64
)

// tor's word on its socks listener. a var for the tests
var socksAsk = func(t *tor.Tor) (string, error) {
	var kv []*control.KeyVal
	err := ctrlDo(t, "GETINFO net/listeners/socks", func(c *control.Conn) error {
		var e error
		kv, e = c.GetInfo("net/listeners/socks")
		return e
	})
	if err != nil {
		return "", err
	}
	if len(kv) == 0 || kv[0].Val == "" {
		return "", fmt.Errorf("tor has no socks listener")
	}
	return strings.Trim(strings.Fields(kv[0].Val)[0], "\""), nil
}

func socksAddr(t *tor.Tor) (string, error) {
	if p := socksPin(); p != 0 {
		return fmt.Sprintf("127.0.0.1:%d", p), nil
	}
	socksAddrMu.Lock()
	a, gen := socksAddrCached, socksAddrGen
	socksAddrMu.Unlock()
	if a != "" {
		return a, nil
	}
	a, err := socksAsk(t)
	if err != nil {
		return "", err
	}
	socksAddrMu.Lock()
	if gen == socksAddrGen && socksAddrCached == "" {
		socksAddrCached = a
		log.Printf("halo: socks listener at %s", a)
	}
	socksAddrMu.Unlock()
	return a, nil
}

func dropSocksAddr() {
	socksAddrMu.Lock()
	socksAddrCached = ""
	socksAddrGen++
	socksAddrMu.Unlock()
}

// a dialer through tor that never touches the control port and never
// changes tor's configuration. it is built in microseconds.
func torDialer(ctx context.Context, t *tor.Tor) (*tor.Dialer, error) {
	return torDialerAs(ctx, t, "")
}

// the same under a socks name. tor isolates by socks credentials by default,
// so streams under one name never share a circuit with streams under another
// or with none.
func torDialerAs(ctx context.Context, t *tor.Tor, name string) (*tor.Dialer, error) {
	a, err := socksAddr(t)
	if err != nil {
		return nil, err
	}
	conf := &tor.DialConf{
		SkipEnableNetwork: true,
		ProxyNetwork:      "tcp",
		ProxyAddress:      a,
	}
	if name != "" {
		conf.ProxyAuth = &proxy.Auth{User: name, Password: name}
	}
	return t.Dialer(ctx, conf)
}

// the dial of a tor dialer, over when ctx ends. bine's DialContext returns
// on ctx but leaves its dial parked on tor's socks reply, holding its fd,
// for as long as tor takes: a tor that takes the connection and never
// answers leaks one per redial, and runs every stale connect once it
// answers. x/net's socks dialer puts ctx's deadline on the connection and
// cuts it when ctx ends
func torDialCtx(d *tor.Dialer) func(ctx context.Context, network, addr string) (net.Conn, error) {
	return torDialCtxAs(d, false)
}

// a dummy's dials: a success counts for tor, a failure does not
func torDialCtxQuiet(d *tor.Dialer) func(ctx context.Context, network, addr string) (net.Conn, error) {
	return torDialCtxAs(d, true)
}

// a dial's outcome for torhealth; a quiet one's failure says nothing
func torDialNoteAs(quiet bool, addr string, err error, ctx context.Context) {
	if err == nil || !quiet {
		torDialNote(addr, err, ctx)
	}
}

func torDialCtxAs(d *tor.Dialer, quiet bool) func(ctx context.Context, network, addr string) (net.Conn, error) {
	dial := d.DialContext
	if cd, ok := d.Dialer.(proxy.ContextDialer); ok {
		dial = cd.DialContext
	}
	// the outcome of every stream to our relays goes to torhealth
	return func(ctx context.Context, network, addr string) (net.Conn, error) {
		own := ownRelayAddr(addr)
		var id int64
		if own {
			id = torDialBegin(time.Now())
		}
		c, err := dial(ctx, network, addr)
		if own {
			torDialEnd(id)
			torDialNoteAs(quiet, addr, err, ctx)
		} else if err == nil || ctx.Err() != context.Canceled {
			torOtherNoteAt(addr, err, time.Now())
		}
		if err != nil {
			return c, err
		}
		return countStream(c, addr, pubStreamOf(ctx)), nil
	}
}
