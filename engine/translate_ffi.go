// SPDX-License-Identifier: GPL-3.0-or-later
package main

// offline translation's side of the engine: the pinned models and their
// download. on private the download goes over tor and nothing else, each
// one under a socks name of its own so two languages fetched on different
// days do not share a circuit. on fast it comes straight from our relay's
// clearnet copy of the same files, and over tor to the onion when that is
// blocked. the pins are the same either way. the models run in a separate
// library (translate/native), not here.

import "C"

import (
	"context"
	"crypto/rand"
	"crypto/tls"
	"encoding/hex"
	"encoding/json"
	"errors"
	"fmt"
	"io"
	"log"
	"net"
	"net/http"
	"sync"
	"sync/atomic"
	"time"

	"github.com/halo/engine/translate"
)

// how a model download dials; tests stand their own in. never a plain
// connection: no tor, no download
var translateDial = func(name string) (dialFn, error) { return updateDial(name) }

// nil, the system's roots; tests trust their own server
var translateTLS *tls.Config

// fast's way to the packs: the onion mirror's files, served on clearnet by
// the same relay. never asked on private
var translateClearBase = "https://relay.kryfo.app/models/"

// how a direct download dials; tests count it and stand their own in
var translateDirectDial dialFn = (&net.Dialer{Timeout: 15 * time.Second, KeepAlive: 30 * time.Second}).DialContext

// on fast, a direct route that brought no chunk for this long hands the
// download to tor: clearnet is blocked, or our relay is down
var translateDirectGiveUp = time.Minute

// how a download gets past a slow or cut circuit. a request ends when no
// byte came for translateStall (a whole-request cap cut every chunk slower
// than 17 kB/s), or after translateChunkMax for its 1 MiB; then it is asked
// again with a backoff, from the byte the part holds, on a fresh circuit
// after two misses. it ends once no chunk came for translateGiveUp.
// translateLanes chunks at a time, each lane on a circuit of its own: one
// onion circuit carries about 0.06-0.55 MiB/s
const (
	translateStall    = 45 * time.Second
	translateChunkMax = 5 * time.Minute
	translateLanes    = 3
)

// tests make the waits short
var (
	translateWait   = translate.Backoff
	translateGiveUp = 10 * time.Minute
)

// whether tor can carry a download now
var translateNetReady = func() bool {
	mu.Lock()
	up := torNode != nil
	mu.Unlock()
	s := torStatusNow()
	return up && (s == "bootstrapped" || s == "publishing" || s == "reachable")
}

var translateJobs translate.Jobs

// a fresh client per download, on a circuit nothing else uses
func translateClient() (*http.Client, error) {
	b := make([]byte, 16)
	rand.Read(b)
	dial, err := translateDial("translate:" + hex.EncodeToString(b))
	if err != nil {
		return nil, err
	}
	return &http.Client{
		Transport: &http.Transport{
			DialContext:           dial,
			TLSClientConfig:       translateTLS,
			TLSHandshakeTimeout:   20 * time.Second,
			ResponseHeaderTimeout: 30 * time.Second,
		},
		// the files are where the manifest says: a redirect is not followed
		CheckRedirect: func(*http.Request, []*http.Request) error {
			return http.ErrUseLastResponse
		},
	}, nil
}

func jsonStr(v any) string {
	b, err := json.Marshal(v)
	if err != nil {
		return fmt.Sprintf("error: %v", err)
	}
	return string(b)
}

type bundleInfo struct {
	Lang  string   `json:"lang"`
	Gz    int64    `json:"gz"`
	Disk  int64    `json:"disk"`
	Pairs []string `json:"pairs"`
	Dirs  []string `json:"dirs"`
}

// what can be downloaded: the manifest's host, and each language's bundle
// with its size on the wire, padding included, and on disk
//
//export HaloTranslateCatalog
func HaloTranslateCatalog() *C.char { return C.CString(translateCatalog()) }

func translateCatalog() string {
	m, err := translate.Pinned()
	if err != nil {
		return fmt.Sprintf("error: %v", err)
	}
	out := struct {
		Base  string       `json:"base"`
		Langs []bundleInfo `json:"langs"`
	}{Base: m.Base}
	for _, l := range m.Packs() {
		_, disk := m.BundleBytes(l)
		b := bundleInfo{Lang: l, Gz: m.WireBytes(l), Disk: disk}
		for _, p := range m.Bundle(l) {
			b.Pairs = append(b.Pairs, p.From+"-"+p.To)
			b.Dirs = append(b.Dirs, p.Dir())
		}
		out.Langs = append(out.Langs, b)
	}
	return jsonStr(out)
}

// start fetching lang's bundle into dir from the pinned mirror: its onion,
// or on fast its clearnet copy first. "ok" when it runs (or already ran),
// "error: ..." when it could not start. progress is polled with
// HaloTranslateProgress.
//
//export HaloTranslateFetch
func HaloTranslateFetch(cLang, cDir *C.char) *C.char {
	return C.CString(translateFetch(goStr(cLang), goStr(cDir)))
}

// the manifest downloads use; tests stand a local host in
var translateManifest = translate.Pinned

func translateFetch(lang, dir string) string {
	if dir == "" {
		return "error: no dir"
	}
	m, err := translateManifest()
	if err != nil {
		return fmt.Sprintf("error: %v", err)
	}
	if len(m.Bundle(lang)) == 0 {
		return "error: no models for " + lang
	}
	if currentMode() != modePrivate {
		p := newTranslatePulse("direct")
		if translateJobs.Start(lang, func(ctx context.Context, prog translate.Progress) error {
			return translateFast(ctx, m, lang, dir, prog, p)
		}) {
			translatePulses.Store(lang, p)
		}
		return "ok"
	}
	// no tor up yet: the lanes wait for it and the app says so, as fast's
	// fallback does; it fails as "tor" once none came for translateGiveUp
	c, _ := translateClient()
	p := newTranslatePulse("tor")
	if translateJobs.Start(lang, func(ctx context.Context, prog translate.Progress) error {
		return translate.FetchBundleWith(ctx, translateFetcher(c, p), m, lang, dir, prog)
	}) {
		translatePulses.Store(lang, p)
	}
	return "ok"
}

// fast: straight from the clearnet copy, then over tor to the onion when
// that brought nothing for translateDirectGiveUp. both serve the same
// bundle, so tor goes on from the chunks direct brought. wrong bytes are
// refused, not fetched again the other way. tor is asked for only then.
// the direct download is bound to the route it began on: a switch to
// private cuts the chunks under way at once, and tor takes over from them
func translateFast(ctx context.Context, m *translate.Manifest, lang, dir string, prog translate.Progress, p *translatePulse) error {
	for {
		// the route before the mode, as every direct lane takes it
		routeC := routeEnded()
		if currentMode() == modePrivate {
			break
		}
		direct := *m
		direct.Base = translateClearBase
		dctx, stop := onRoute(ctx, routeC)
		c := translateDirectClient()
		p.route.Store("direct")
		err := translate.FetchBundleWith(dctx, translateDirectFetcher(c, stop, p), &direct, lang, dir, prog)
		stop()
		c.CloseIdleConnections()
		switch {
		case err == nil:
			return nil
		case ctx.Err() != nil:
			return ctx.Err()
		case errors.Is(err, translate.ErrHash), errors.Is(err, translate.ErrSize):
			return err
		}
		// the route moved but stayed off tor: direct again, from the chunks in
		if routeGone(routeC) && currentMode() != modePrivate {
			continue
		}
		if currentMode() != modePrivate {
			log.Printf("translate: direct route ended (%s), the download goes over tor", translate.Why(err))
		}
		break
	}
	if currentMode() == modePrivate {
		log.Printf("translate: back on private, the download goes over tor")
	}
	// no tor up yet: the lanes wait for it, as a private download does
	first, _ := translateClient()
	p.route.Store("tor")
	return translate.FetchBundleWith(ctx, translateFetcher(first, p), m, lang, dir, prog)
}

// a plain client for fast's downloads: no proxy, no redirect, no whole
// request cap (a slow chunk is cut by the fetcher's own stall timer). it
// dials only on a live route, and its sockets shut when that ends
func translateDirectClient() *http.Client {
	return &http.Client{
		Transport: &http.Transport{
			DialContext: func(ctx context.Context, network, addr string) (net.Conn, error) {
				return routeDial(ctx, network, addr, translateDirectDial)
			},
			TLSClientConfig:       translateTLS,
			TLSHandshakeTimeout:   15 * time.Second,
			ResponseHeaderTimeout: 30 * time.Second,
			MaxIdleConnsPerHost:   translateLanes,
		},
		CheckRedirect: noRedirect,
	}
}

// fast's lanes all on c. each request looks at the mode first: a switch to
// private ends the direct route at once, nothing more leaves on clearnet
func translateDirectFetcher(c *http.Client, stop context.CancelFunc, p *translatePulse) translate.Fetcher {
	get := p.watch(translate.HTTPGetter(c))
	guarded := func(ctx context.Context, url string, off, n int64) (io.ReadCloser, int64, error) {
		if currentMode() == modePrivate {
			stop()
			return nil, 0, context.Canceled
		}
		return get(ctx, url, off, n)
	}
	return translate.Fetcher{
		Lanes:    translateLanes,
		Retry:    true,
		Wait:     translateWait,
		GiveUp:   translateDirectGiveUp,
		Stall:    translateStall,
		ChunkMax: translateChunkMax,
		Lane: func() (translate.Getter, func()) {
			return guarded, nil
		},
		Log: func(s translate.Stop) {
			if s.Wait == 0 {
				log.Printf("translate: direct download stopped (%s) at %d MiB, lane %d, try %d, ended", s.Why, s.At>>20, s.Lane, s.Try)
				return
			}
			log.Printf("translate: direct download stopped (%s) at %d MiB, lane %d, try %d, again in %v", s.Why, s.At>>20, s.Lane, s.Try, s.Wait.Round(time.Second))
		},
	}
}

// the first lane takes first, already dialled (nil: none yet); every other
// lane and every fresh circuit gets a client of its own. with tor not up,
// a lane's requests fail as no tor and wait for it
func translateFetcher(first *http.Client, p *translatePulse) translate.Fetcher {
	var lmu sync.Mutex
	return translate.Fetcher{
		Lanes:    translateLanes,
		Retry:    true,
		Wait:     translateWait,
		Ready:    translateNetReady,
		GiveUp:   translateGiveUp,
		Stall:    translateStall,
		ChunkMax: translateChunkMax,
		Lane: func() (translate.Getter, func()) {
			lmu.Lock()
			c := first
			first = nil
			lmu.Unlock()
			if c == nil {
				var err error
				if c, err = translateClient(); err != nil {
					return func(context.Context, string, int64, int64) (io.ReadCloser, int64, error) {
						return nil, 0, fmt.Errorf("%w: %v", translate.ErrNoTor, err)
					}, nil
				}
			}
			return p.watch(translate.HTTPGetter(c)), c.CloseIdleConnections
		},
		// the class of each stop, never the host or the language
		Log: func(s translate.Stop) {
			if s.Wait == 0 {
				log.Printf("translate: download stopped (%s) at %d MiB, lane %d, try %d, ended", s.Why, s.At>>20, s.Lane, s.Try)
				return
			}
			log.Printf("translate: download stopped (%s) at %d MiB, lane %d, try %d, again in %v", s.Why, s.At>>20, s.Lane, s.Try, s.Wait.Round(time.Second))
		},
	}
}

//export HaloTranslateProgress
func HaloTranslateProgress(cLang *C.char) *C.char {
	return C.CString(jsonStr(translateProgress(goStr(cLang))))
}

// a download that brought no byte for this long says so
var translateStallLine = time.Minute

// what a running download is doing beyond its count, for an honest line:
// which way it goes now and when its last byte came
type translatePulse struct {
	route atomic.Value // "direct" or "tor"
	last  atomic.Int64 // unix nanoseconds
}

func newTranslatePulse(route string) *translatePulse {
	p := &translatePulse{}
	p.route.Store(route)
	p.last.Store(time.Now().UnixNano())
	return p
}

// a getter whose bodies tell p each time bytes come
func (p *translatePulse) watch(get translate.Getter) translate.Getter {
	return func(ctx context.Context, url string, off, n int64) (io.ReadCloser, int64, error) {
		body, start, err := get(ctx, url, off, n)
		if err != nil {
			return body, start, err
		}
		return pulseBody{body, p}, start, nil
	}
}

type pulseBody struct {
	io.ReadCloser
	p *translatePulse
}

func (b pulseBody) Read(buf []byte) (int, error) {
	n, err := b.ReadCloser.Read(buf)
	if n > 0 {
		b.p.last.Store(time.Now().UnixNano())
	}
	return n, err
}

// each language's pulse, the last download's
var translatePulses sync.Map

// the status, with Route ("direct" or "tor"), Wait "tor" while a download
// on tor waits for tor to connect, and Stalled once no byte came for
// translateStallLine. the three only while it runs
type translateProgressOut struct {
	translate.Status
	Route   string `json:"route,omitempty"`
	Wait    string `json:"wait,omitempty"`
	Stalled bool   `json:"stalled,omitempty"`
}

func translateProgress(lang string) translateProgressOut {
	out := translateProgressOut{Status: translateJobs.Status(lang)}
	v, ok := translatePulses.Load(lang)
	if !ok || out.State != translate.StateRunning {
		return out
	}
	p := v.(*translatePulse)
	out.Route, _ = p.route.Load().(string)
	if out.Route == "tor" && !translateNetReady() {
		out.Wait = "tor"
		return out
	}
	out.Stalled = time.Since(time.Unix(0, p.last.Load())) >= translateStallLine
	return out
}

// stop lang's download; what it fetched stays for the next start
//
//export HaloTranslateCancel
func HaloTranslateCancel(cLang *C.char) *C.char {
	translateJobs.Cancel(goStr(cLang))
	return C.CString("ok")
}

// whether lang's bundle is in dir and every file matches its pin. reads
// every byte, so the app asks off the ui thread
//
//export HaloTranslateInstalled
func HaloTranslateInstalled(cLang, cDir *C.char) *C.char {
	m, err := translate.Pinned()
	if err != nil {
		return C.CString(fmt.Sprintf("error: %v", err))
	}
	if translate.BundleInstalled(m, goStr(cLang), goStr(cDir)) {
		return C.CString("yes")
	}
	return C.CString("no")
}

// lang's bundle off the phone, part files too
//
//export HaloTranslateRemove
func HaloTranslateRemove(cLang, cDir *C.char) *C.char {
	lang := goStr(cLang)
	m, err := translate.Pinned()
	if err != nil {
		return C.CString(fmt.Sprintf("error: %v", err))
	}
	if translateJobs.Status(lang).State == translate.StateRunning {
		return C.CString("error: downloading")
	}
	if err := translate.RemoveBundle(m, lang, goStr(cDir)); err != nil {
		return C.CString(fmt.Sprintf("error: %v", err))
	}
	translateJobs.Forget(lang)
	return C.CString("ok")
}

// the bergamot config for one direction whose files are in dir, for the
// translation library to open
//
//export HaloTranslateConfig
func HaloTranslateConfig(cFrom, cTo, cDir *C.char) *C.char {
	m, err := translate.Pinned()
	if err != nil {
		return C.CString(fmt.Sprintf("error: %v", err))
	}
	p, ok := m.Pair(goStr(cFrom), goStr(cTo))
	if !ok {
		return C.CString("error: no such pair")
	}
	return C.CString(p.Config(goStr(cDir) + "/" + p.Dir()))
}
