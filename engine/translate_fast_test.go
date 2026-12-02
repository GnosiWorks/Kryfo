// SPDX-License-Identifier: GPL-3.0-or-later
package main

import (
	"bytes"
	"compress/gzip"
	"context"
	"crypto/sha256"
	"crypto/tls"
	"crypto/x509"
	"encoding/hex"
	"encoding/json"
	"fmt"
	"io"
	"net"
	"net/http"
	"net/http/httptest"
	"os"
	"path/filepath"
	"strings"
	"sync"
	"sync/atomic"
	"testing"
	"time"

	"github.com/halo/engine/translate"
)

// one small pack, filled into a mirror dir and served twice: on clearnet
// (tls, the direct route) and as the onion (plain http, reached only
// through the tor dial stand-in). each side counts what it was asked
type fastFix struct {
	m       *translate.Manifest
	lang    string
	mirror  string
	clear   *httptest.Server
	onion   *httptest.Server
	clearN  atomic.Int64
	onionN  atomic.Int64
	directN atomic.Int64 // direct dials
	torN    atomic.Int64 // tor dials
	// serve bytes other than the pinned ones
	clearBad, onionBad atomic.Bool
	// called on each clearnet request before it is answered
	onClear    func()
	onClearReq func(*http.Request)
}

const fastOnion = "http://abcdefghijklmnopqrstuvwxyz234567abcdefghijklmnopqrstuvwx.onion/models/"

func newFastFix(t *testing.T) *fastFix {
	t.Helper()
	oldClasses := translate.PadClasses
	translate.PadClasses = []int64{4 << 20, 8 << 20}
	t.Cleanup(func() { translate.PadClasses = oldClasses })
	f := &fastFix{lang: "zh-en", mirror: t.TempDir()}
	src := map[string][]byte{}
	mk := func(kind, name string, n int) translate.File {
		raw := make([]byte, n)
		for i := range raw {
			raw[i] = byte(i*7 + i/13)
		}
		var b bytes.Buffer
		zw := gzip.NewWriter(&b)
		zw.Write(raw)
		zw.Close()
		p := "zh-en/" + name + ".gz"
		src[p] = b.Bytes()
		s1, s2 := sha256.Sum256(raw), sha256.Sum256(b.Bytes())
		return translate.File{Kind: kind, Name: name, Path: p, Size: int64(n), SHA256: hex.EncodeToString(s1[:]),
			GzSize: int64(b.Len()), GzSHA256: hex.EncodeToString(s2[:])}
	}
	f.m = &translate.Manifest{Version: 1, Base: fastOnion, Source: "https://example.com/src/", Pairs: []translate.Pair{
		{From: "zh", To: "en", Arch: "tiny", Files: []translate.File{
			mk(translate.KindModel, "model.zhen.bin", 300000),
			mk(translate.KindVocab, "vocab.zhen.spm", 900),
		}},
	}}
	get := func(_ context.Context, url string, off, n int64) (io.ReadCloser, int64, error) {
		b := src[strings.TrimPrefix(url, f.m.Source)]
		end := min(off+n, int64(len(b)))
		return io.NopCloser(bytes.NewReader(b[off:end])), off, nil
	}
	if err := translate.FillMirror(context.Background(), get, f.m, f.mirror, nil); err != nil {
		t.Fatal(err)
	}
	serve := func(n *atomic.Int64, bad *atomic.Bool, before func(*http.Request)) http.HandlerFunc {
		return func(w http.ResponseWriter, r *http.Request) {
			n.Add(1)
			if before != nil {
				before(r)
			}
			name, ok := strings.CutPrefix(r.URL.Path, "/models/")
			if !ok || strings.Contains(name, "/") {
				http.NotFound(w, r)
				return
			}
			b, err := os.ReadFile(filepath.Join(f.mirror, name))
			if err != nil {
				http.NotFound(w, r)
				return
			}
			if bad.Load() {
				b[100] ^= 0xff
			}
			http.ServeContent(w, r, "", time.Time{}, bytes.NewReader(b))
		}
	}
	f.clear = httptest.NewTLSServer(serve(&f.clearN, &f.clearBad, func(r *http.Request) {
		if f.onClear != nil {
			f.onClear()
		}
		if f.onClearReq != nil {
			f.onClearReq(r)
		}
	}))
	t.Cleanup(f.clear.Close)
	f.onion = httptest.NewServer(serve(&f.onionN, &f.onionBad, nil))
	t.Cleanup(f.onion.Close)

	pool := x509.NewCertPool()
	pool.AddCert(f.clear.Certificate())
	oldTLS, oldBase, oldDirect, oldDial := translateTLS, translateClearBase, translateDirectDial, translateDial
	oldManifest, oldGive, oldReady := translateManifest, translateDirectGiveUp, translateNetReady
	translateTLS = &tls.Config{RootCAs: pool}
	translateClearBase = "https://example.com/models/"
	clearAddr, onionAddr := f.clear.Listener.Addr().String(), f.onion.Listener.Addr().String()
	translateDirectDial = func(ctx context.Context, network, _ string) (net.Conn, error) {
		f.directN.Add(1)
		var d net.Dialer
		return d.DialContext(ctx, network, clearAddr)
	}
	translateDial = func(string) (dialFn, error) {
		return func(ctx context.Context, network, _ string) (net.Conn, error) {
			f.torN.Add(1)
			var d net.Dialer
			return d.DialContext(ctx, network, onionAddr)
		}, nil
	}
	translateManifest = func() (*translate.Manifest, error) { return f.m, nil }
	translateDirectGiveUp = 300 * time.Millisecond
	translateNetReady = func() bool { return true }
	t.Cleanup(func() {
		translateTLS, translateClearBase, translateDirectDial, translateDial = oldTLS, oldBase, oldDirect, oldDial
		translateManifest, translateDirectGiveUp, translateNetReady = oldManifest, oldGive, oldReady
	})
	shortTranslateWaits(t)
	return f
}

func onMode(t *testing.T, m string) {
	was := currentMode()
	transportMode.Store(m)
	t.Cleanup(func() { transportMode.Store(was) })
}

// one download to its end: the last word on it, and whether the pack is in
func (f *fastFix) run(t *testing.T) (translate.Status, bool) {
	t.Helper()
	dir := t.TempDir()
	if out := translateFetch(f.lang, dir); out != "ok" {
		t.Fatalf("got %q", out)
	}
	deadline := time.Now().Add(20 * time.Second)
	for translateJobs.Status(f.lang).State == translate.StateRunning {
		if time.Now().After(deadline) {
			t.Fatal("still running")
		}
		time.Sleep(5 * time.Millisecond)
	}
	st := translateJobs.Status(f.lang)
	translateJobs.Forget(f.lang)
	return st, translate.BundleInstalled(f.m, f.lang, dir)
}

// fast: the pack comes straight from the clearnet copy, and tor is not
// touched
func TestTranslateFastComesDirect(t *testing.T) {
	f := newFastFix(t)
	onMode(t, modeBalanced)
	st, in := f.run(t)
	if st.State != translate.StateDone || !in {
		t.Fatalf("%+v installed %v", st, in)
	}
	if f.directN.Load() == 0 || f.clearN.Load() == 0 || f.torN.Load() != 0 || f.onionN.Load() != 0 {
		t.Fatalf("direct %d/%d tor %d/%d", f.directN.Load(), f.clearN.Load(), f.torN.Load(), f.onionN.Load())
	}
}

// fast with clearnet blocked: after the direct give-up the same download
// goes on over tor to the onion, and ends with the pack in
func TestTranslateFastBlockedGoesOverTor(t *testing.T) {
	f := newFastFix(t)
	onMode(t, modeBalanced)
	translateDirectDial = func(context.Context, string, string) (net.Conn, error) {
		f.directN.Add(1)
		return nil, fmt.Errorf("refused")
	}
	var st translate.Status
	var in bool
	logs := translateLogs(t, func() { st, in = f.run(t) })
	if st.State != translate.StateDone || !in {
		t.Fatalf("%+v installed %v", st, in)
	}
	if f.directN.Load() == 0 || f.clearN.Load() != 0 || f.torN.Load() == 0 || f.onionN.Load() == 0 {
		t.Fatalf("direct %d/%d tor %d/%d", f.directN.Load(), f.clearN.Load(), f.torN.Load(), f.onionN.Load())
	}
	// the hand-over is logged by its class, never with a host or the pack
	if !strings.Contains(logs, "translate: direct route ended (") || strings.Contains(logs, "example.com") ||
		strings.Contains(logs, "onion") || strings.Contains(logs, "zh") {
		t.Fatalf("logs %q", logs)
	}
}

// fast, our clearnet copy answers 404 (not set up, or taken down): tor at
// once, no waiting out the give-up
func TestTranslateFastNotThereGoesOverTor(t *testing.T) {
	f := newFastFix(t)
	onMode(t, modeBalanced)
	translateDirectGiveUp = time.Hour
	translateClearBase = "https://example.com/gone/"
	st, in := f.run(t)
	if st.State != translate.StateDone || !in || f.clearN.Load() == 0 || f.onionN.Load() == 0 {
		t.Fatalf("%+v installed %v clear %d onion %d", st, in, f.clearN.Load(), f.onionN.Load())
	}
}

// private never dials anything but tor, whether the onion answers or not
func TestTranslatePrivateNeverClearnet(t *testing.T) {
	f := newFastFix(t)
	onMode(t, modePrivate)
	st, in := f.run(t)
	if st.State != translate.StateDone || !in {
		t.Fatalf("%+v installed %v", st, in)
	}
	translateDial = func(string) (dialFn, error) {
		return func(context.Context, string, string) (net.Conn, error) {
			f.torN.Add(1)
			return nil, fmt.Errorf("refused")
		}, nil
	}
	if st, _ := f.run(t); st.State != translate.StateFailed || st.Kind != "net" {
		t.Fatalf("%+v", st)
	}
	if f.directN.Load() != 0 || f.clearN.Load() != 0 || f.torN.Load() == 0 {
		t.Fatalf("direct %d/%d tor %d", f.directN.Load(), f.clearN.Load(), f.torN.Load())
	}
}

// a switch to private while fast fetches: clearnet stops at once, the rest
// comes over tor
func TestTranslateFastToPrivateMidway(t *testing.T) {
	f := newFastFix(t)
	onMode(t, modeBalanced)
	translateDirectGiveUp = time.Hour
	var once sync.Once
	var after atomic.Int64
	switched := atomic.Bool{}
	f.onClear = func() {
		if switched.Load() {
			after.Add(1)
		}
		once.Do(func() {
			transportMode.Store(modePrivate)
			switched.Store(true)
		})
	}
	st, in := f.run(t)
	if st.State != translate.StateDone || !in || f.onionN.Load() == 0 {
		t.Fatalf("%+v installed %v onion %d", st, in, f.onionN.Load())
	}
	// at most the lanes already under way when it switched
	if after.Load() >= translateLanes {
		t.Fatalf("%d clearnet requests after the switch", after.Load())
	}
}

// a switch to private through the app's own switch: the clearnet chunks
// under way are cut at once, not left to finish, and the pack comes over
// tor from what direct brought
func TestTranslateSwitchCutsClearnetChunks(t *testing.T) {
	f := newFastFix(t)
	onMode(t, modeBalanced)
	t.Cleanup(func() { switchMode(modeBalanced) })
	translateDirectGiveUp = time.Hour
	var switched atomic.Bool
	var after, cut atomic.Int64
	var once sync.Once
	f.onClearReq = func(r *http.Request) {
		if switched.Load() {
			after.Add(1)
			return
		}
		// the first chunk asked: the person switches while it is coming
		once.Do(func() {
			go func() {
				time.Sleep(50 * time.Millisecond)
				switchMode(modePrivate)
				switched.Store(true)
			}()
		})
		select {
		case <-r.Context().Done():
			cut.Add(1)
		case <-time.After(10 * time.Second):
		}
	}
	began := time.Now()
	st, in := f.run(t)
	if st.State != translate.StateDone || !in || f.onionN.Load() == 0 {
		t.Fatalf("%+v installed %v onion %d", st, in, f.onionN.Load())
	}
	if cut.Load() == 0 {
		t.Fatal("no clearnet chunk was cut at the switch")
	}
	if after.Load() != 0 {
		t.Fatalf("%d clearnet requests after the switch", after.Load())
	}
	if d := time.Since(began); d > 5*time.Second {
		t.Fatalf("the chunks under way held the download %v", d)
	}
}

// wrong bytes are refused on either route, and a refused direct download
// does not go on fetching from the onion
func TestTranslatePinMismatchRefusedBothRoutes(t *testing.T) {
	f := newFastFix(t)
	onMode(t, modeBalanced)
	f.clearBad.Store(true)
	st, in := f.run(t)
	if st.State != translate.StateFailed || st.Kind != "hash" || in || f.torN.Load() != 0 {
		t.Fatalf("direct: %+v installed %v tor %d", st, in, f.torN.Load())
	}

	transportMode.Store(modePrivate)
	f.clearBad.Store(false)
	f.onionBad.Store(true)
	st, in = f.run(t)
	if st.State != translate.StateFailed || st.Kind != "hash" || in {
		t.Fatalf("onion: %+v installed %v", st, in)
	}

	// fast, clearnet blocked, the onion's bytes wrong: refused as well
	transportMode.Store(modeBalanced)
	translateDirectDial = func(context.Context, string, string) (net.Conn, error) { return nil, fmt.Errorf("refused") }
	st, in = f.run(t)
	if st.State != translate.StateFailed || st.Kind != "hash" || in {
		t.Fatalf("fallback: %+v installed %v", st, in)
	}
}

// fast, clearnet blocked and tor never up: the download says so, as "tor"
func TestTranslateFastNoTorSaysSo(t *testing.T) {
	f := newFastFix(t)
	onMode(t, modeBalanced)
	translateDirectDial = func(context.Context, string, string) (net.Conn, error) { return nil, fmt.Errorf("refused") }
	translateDial = func(string) (dialFn, error) { return nil, fmt.Errorf("not started") }
	translateNetReady = func() bool { return false }
	if st, in := f.run(t); st.State != translate.StateFailed || st.Kind != "tor" || in {
		t.Fatalf("%+v installed %v", st, in)
	}
	// private without tor up starts too, waits, and ends the same way
	transportMode.Store(modePrivate)
	if st, in := f.run(t); st.State != translate.StateFailed || st.Kind != "tor" || in {
		t.Fatalf("private: %+v installed %v", st, in)
	}
}

// poll the app's view of lang until ok says so, or fail
func progressUntil(t *testing.T, lang string, what string, ok func(translateProgressOut) bool) translateProgressOut {
	t.Helper()
	deadline := time.Now().Add(10 * time.Second)
	for {
		p := translateProgress(lang)
		if ok(p) {
			return p
		}
		if time.Now().After(deadline) {
			t.Fatalf("never %s: %+v", what, p)
		}
		time.Sleep(5 * time.Millisecond)
	}
}

// fast on the direct route says so, never waiting for tor though tor is
// down; a minute with no byte says stalled; the end says neither
func TestTranslateProgressDirectAndStalled(t *testing.T) {
	f := newFastFix(t)
	onMode(t, modeBalanced)
	translateNetReady = func() bool { return false }
	oldLine := translateStallLine
	translateStallLine = 150 * time.Millisecond
	t.Cleanup(func() { translateStallLine = oldLine })
	hold := make(chan struct{})
	var once sync.Once
	f.onClear = func() { <-hold }
	free := func() { once.Do(func() { close(hold) }) }
	t.Cleanup(free)
	dir := t.TempDir()
	if out := translateFetch(f.lang, dir); out != "ok" {
		t.Fatalf("got %q", out)
	}
	p := progressUntil(t, f.lang, "direct", func(p translateProgressOut) bool { return p.Route == "direct" })
	if p.Wait != "" {
		t.Fatalf("direct waits: %+v", p)
	}
	p = progressUntil(t, f.lang, "stalled", func(p translateProgressOut) bool { return p.Stalled })
	if p.Route != "direct" || p.Wait != "" || p.State != translate.StateRunning {
		t.Fatalf("%+v", p)
	}
	free()
	p = progressUntil(t, f.lang, "done", func(p translateProgressOut) bool { return p.State != translate.StateRunning })
	if p.State != translate.StateDone || p.Route != "" || p.Stalled || !translate.BundleInstalled(f.m, f.lang, dir) {
		t.Fatalf("end: %+v", p)
	}
	if b, _ := json.Marshal(p); strings.Contains(string(b), "route") || strings.Contains(string(b), "stalled") {
		t.Fatalf("json: %s", b)
	}
	translateJobs.Forget(f.lang)
}

// fast with clearnet blocked hands over to tor; while tor is not up the
// app is told it waits for tor, not that it stalled
func TestTranslateProgressWaitsForTor(t *testing.T) {
	f := newFastFix(t)
	onMode(t, modeBalanced)
	translateDirectDial = func(context.Context, string, string) (net.Conn, error) { return nil, fmt.Errorf("refused") }
	translateDial = func(string) (dialFn, error) { return nil, fmt.Errorf("not started") }
	translateNetReady = func() bool { return false }
	translateGiveUp = 3 * time.Second
	oldLine := translateStallLine
	translateStallLine = time.Millisecond
	t.Cleanup(func() { translateStallLine = oldLine })
	if out := translateFetch(f.lang, t.TempDir()); out != "ok" {
		t.Fatalf("got %q", out)
	}
	p := progressUntil(t, f.lang, "waiting for tor", func(p translateProgressOut) bool { return p.Wait == "tor" })
	if p.Route != "tor" || p.Stalled || p.State != translate.StateRunning {
		t.Fatalf("%+v", p)
	}
	b, _ := json.Marshal(p)
	if !strings.Contains(string(b), `"wait":"tor"`) || !strings.Contains(string(b), `"route":"tor"`) {
		t.Fatalf("json: %s", b)
	}
	translateJobs.Cancel(f.lang)
	progressUntil(t, f.lang, "stopped", func(p translateProgressOut) bool { return p.State != translate.StateRunning })
	translateJobs.Forget(f.lang)
}
