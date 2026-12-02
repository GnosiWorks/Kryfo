// SPDX-License-Identifier: GPL-3.0-or-later
package main

// the badge service goes over tor on every route. the handle registry and
// people search follow the route: over tor on private, never another way
// there, and straight on fast, which runs no tor, as the messages go.
// the gif lane follows the route too.

import (
	"context"
	"errors"
	"fmt"
	"io"
	"net"
	"net/http"
	"net/url"
	"strings"
	"sync"
	"time"
)

import "C"

// how often a call waiting for tor looks again
var servicesPoll = 250 * time.Millisecond

// people search and the badge calls: the wait for tor and the request
// together. the app waits 80 s (app/engine.dart, torPost)
var servicesWait = 45 * time.Second

// the services lane's client, through tor whatever the route. a tor not
// started yet is waited for until ctx ends
func servicesClient(ctx context.Context) (*http.Client, error) {
	return servicesClientOf(ctx, servicesTorClient)
}

func servicesClientOf(ctx context.Context, of func() (*http.Client, error)) (*http.Client, error) {
	for {
		c, err := of()
		if err == nil {
			return c, nil
		}
		t := time.NewTimer(servicesPoll)
		select {
		case <-ctx.Done():
			t.Stop()
			return nil, err
		case <-t.C:
		}
	}
}

// built from tor's socks port in every mode, never from the route's client,
// so a mode switch under the call cannot hand it a direct one
func servicesTorClient() (*http.Client, error) {
	return servicesTorClientAs(laneServices, laneName(laneServices))
}

// the client of [lane] whose circuits go under the socks name [name]
func servicesTorClientAs(lane, name string) (*http.Client, error) {
	// kept beside the route's clients, so a mode switch or a new tor drops
	// it with them. as every lane's over tor: no redirect is followed
	return cachedTorClient("tor:"+lane, "", func() string { return name })
}

// the registry's client on the route: [of]'s tor client on private, and
// never a direct one there. fast runs no tor: a direct client, as the
// messages take, bound to the route it was handed out on. asked again at
// every fetch, so a call begun on private stays on tor. the route is taken
// before the mode is read: a switch in between ends it
func registryClientOf(of func(context.Context) (*http.Client, error)) func(context.Context) (*http.Client, error) {
	return func(ctx context.Context) (*http.Client, error) {
		routeC := routeEnded()
		if !modeNeedsTor() {
			return &http.Client{
				Transport:     routeBound{registryDirect(), routeC},
				Timeout:       registryDirect().Timeout,
				CheckRedirect: noRedirect,
			}, nil
		}
		return of(ctx)
	}
}

// the registry's direct transport on fast, apart from the relays'. no kept
// connection, and it dials only for a request on a live route (routeBound)
var registryDirect = sync.OnceValue(func() *http.Client {
	c := directNostrClient()
	t := c.Transport.(*http.Transport)
	t.DisableKeepAlives = true
	dial := t.DialContext
	t.DialContext = func(ctx context.Context, network, addr string) (net.Conn, error) {
		return routeDial(ctx, network, addr, dial)
	}
	return c
})

var errRouteEnded = errors.New("the route ended")

// a request on the route routeC belongs to: cut when it ends, the answer
// still being read included
type routeBound struct {
	c      *http.Client
	routeC <-chan struct{}
}

func (b routeBound) RoundTrip(req *http.Request) (*http.Response, error) {
	if routeGone(b.routeC) {
		if req.Body != nil {
			req.Body.Close()
		}
		return nil, errRouteEnded
	}
	ctx, cancel := onRoute(req.Context(), b.routeC)
	resp, err := b.c.Transport.RoundTrip(req.WithContext(ctx))
	if err != nil {
		cancel()
		return nil, err
	}
	resp.Body = &cancelOnClose{ReadCloser: resp.Body, cancel: cancel}
	return resp, nil
}

type cancelOnClose struct {
	io.ReadCloser
	cancel context.CancelFunc
}

func (c *cancelOnClose) Close() error {
	err := c.ReadCloser.Close()
	c.cancel()
	return err
}

// a dial for a request on a route (routeOf): none once it ended, and the
// socket shut when it does, tls handshake included. the transport dials
// apart from the request, so its cancel alone does not reach here
func routeDial(ctx context.Context, network, addr string,
	dial func(context.Context, string, string) (net.Conn, error)) (net.Conn, error) {
	routeC := routeOf(ctx)
	if routeC == nil || routeGone(routeC) {
		return nil, errRouteEnded
	}
	dctx, cancel := onRoute(ctx, routeC)
	defer cancel()
	conn, err := dial(dctx, network, addr)
	if err != nil {
		return nil, err
	}
	rc := &routeConn{Conn: conn, done: make(chan struct{})}
	go func() {
		select {
		case <-routeC:
			rc.Conn.Close()
		case <-rc.done:
		}
	}()
	if routeGone(routeC) {
		rc.Close()
		return nil, errRouteEnded
	}
	return rc, nil
}

// a socket shut when its route ends
type routeConn struct {
	net.Conn
	once sync.Once
	done chan struct{}
}

func (c *routeConn) Close() error {
	c.once.Do(func() { close(c.done) })
	return c.Conn.Close()
}

// whether u is the registry's: its lookups follow the route, a badge call
// on the same entry does not
func registryURL(u string) bool {
	p, err := url.Parse(u)
	b, err2 := url.Parse(handleBase)
	return err == nil && err2 == nil && p.Host != "" && strings.EqualFold(p.Host, b.Host)
}

// the own handle's lane: over tor on private, straight on fast
func ownHandleClient(ctx context.Context) (*http.Client, error) {
	return registryClientOf(func(ctx context.Context) (*http.Client, error) {
		return servicesClientOf(ctx, func() (*http.Client, error) {
			return servicesTorClientAs(laneOwnHandle, laneName(laneOwnHandle))
		})
	})(ctx)
}

// a client for one people search: on private a socks name made for it
// alone and no kept connection, so two searches never share a circuit or a
// socket. straight on fast
func searchClient(ctx context.Context) (*http.Client, error) {
	return registryClientOf(searchTorClient)(ctx)
}

func searchTorClient(ctx context.Context) (*http.Client, error) {
	name := freshSocksName()
	return servicesClientOf(ctx, func() (*http.Client, error) {
		mu.Lock()
		t := torNode
		mu.Unlock()
		if t == nil {
			return nil, fmt.Errorf("tor not started")
		}
		d, err := torDialerAs(context.Background(), t, name)
		if err != nil {
			return nil, fmt.Errorf("tor dialer: %v", err)
		}
		c := torLaneClient(torDialCtx(d))
		c.Transport.(*http.Transport).DisableKeepAlives = true
		return c, nil
	})
}

// people search: over tor on private, a new circuit for each search
//
//export HaloSearchPost
func HaloSearchPost(cUrl *C.char, cBody *C.char) *C.char {
	return C.CString(searchPost(goStr(cUrl), goStr(cBody)))
}

func searchPost(url, body string) string { return torPostOn(url, body, searchClient) }

// someone's @name, read by url on a socks name made for this read alone and
// with no kept connection, over tor on every route: at the registry's onion
// on fast, at its host on private. no two reads, and nothing else, share a
// circuit
//
//export HaloFreshTorGetJSON
func HaloFreshTorGetJSON(cUrl *C.char) *C.char {
	return C.CString(freshTorGetJSON(goStr(cUrl)))
}

func freshTorGetJSON(url string) string { return torGetJSONOn(url, searchTorClient) }

// a lookup of this phone's own handle (the repoint check), on its lane
//
//export HaloOwnHandleGetJSON
func HaloOwnHandleGetJSON(cUrl *C.char) *C.char {
	return C.CString(ownHandleGetJSON(goStr(cUrl)))
}

func ownHandleGetJSON(url string) string { return torGetJSONOn(url, ownHandleClient) }
