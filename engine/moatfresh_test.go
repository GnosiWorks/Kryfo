// SPDX-License-Identifier: GPL-3.0-or-later
package main

import (
	"errors"
	"strconv"
	"strings"
	"testing"
	"time"
)

// a webtunnel line of its own for each n
func webtunnelLineN(t *testing.T, n int) string {
	t.Helper()
	ln := "webtunnel [2001:db8::" + strconv.Itoa(n+10) + "]:443 " + strings.Repeat("AB", 20) +
		" url=https://example.com/w" + strconv.Itoa(n) + " ver=0.0.1"
	if _, err := checkBridgeLine(ln); err != nil {
		t.Fatalf("webtunnel line: %v", err)
	}
	return ln
}

// the ask runs at once in the tests, and its clock starts fresh
func syncMoatFresh(t *testing.T) {
	t.Helper()
	old := moatFreshGo
	moatFreshGo = func(f func()) { f() }
	moatFresh.Lock()
	moatFresh.at, moatFresh.running = time.Time{}, false
	moatFresh.Unlock()
	dropMoatSettings()
	t.Cleanup(func() {
		moatFreshGo = old
		moatFresh.Lock()
		moatFresh.at, moatFresh.running = time.Time{}, false
		moatFresh.Unlock()
		dropMoatSettings()
	})
}

// meek did not reach moat; snowflake got in. the pass then asks moat again
// through tor, with the picked country, webtunnel first, and keeps its
// webtunnel line first in the cache. a second miss inside the gap asks
// nothing
func TestMoatMissedIsAskedAgainThroughTor(t *testing.T) {
	f := useFakeAuto(t, wifi())
	syncMoatFresh(t)
	f.script["direct"] = resetByCensor
	f.script["obfs4"] = never
	f.script["snowflake"] = worksAfter(5 * time.Second)
	wt := webtunnelLineN(t, 1)
	var calls []moatOpts
	autoW.moat = func(o moatOpts) ([]moatSetting, error) {
		calls = append(calls, o)
		if o.Via == viaMeek {
			return nil, errMoatUnreachable
		}
		return []moatSetting{{Type: "webtunnel", Source: "bridgedb", Lines: []string{wt}}}, nil
	}
	// tor's status is not ready while meek is asked; snowflake brings it
	autoW.moat = func(next func(moatOpts) ([]moatSetting, error)) func(moatOpts) ([]moatSetting, error) {
		return func(o moatOpts) ([]moatSetting, error) {
			if o.Via == viaMeek {
				setTestStatus("starting", 50)
			}
			return next(o)
		}
	}(autoW.moat)
	f.script["snowflake"] = func(a *attemptSeen, el time.Duration) {
		worksAfter(5*time.Second)(a, el)
		if el >= 5*time.Second {
			setTestStatus("bootstrapped", 100)
		}
	}
	if r := pass(t, modeOpts{Consent: "yes", Country: "ir"}); r != seenOK {
		t.Fatalf("pass %s, tried %v", r, f.applied)
	}
	if len(calls) != 2 {
		t.Fatalf("moat calls %+v", calls)
	}
	o := calls[1]
	if o.Via != viaTor || o.Country != "ir" || !o.Consent || !o.Automatic || len(o.Transports) == 0 || o.Transports[0] != "webtunnel" {
		t.Fatalf("the fresh ask %+v", o)
	}
	s := moatSettingsCached()
	if len(s) == 0 || s[0].Type != "webtunnel" || len(s[0].Lines) != 1 || s[0].Lines[0] != wt {
		t.Fatalf("cache %+v", s)
	}
	if bridgeStatus().Refreshing {
		t.Fatal("still says it is asking")
	}
	// moat cached now: a new pass uses it; a miss inside the gap asks nothing
	dropMoatSettings()
	resetAuto(t)
	setNetInfo(wifi())
	n := len(calls)
	pass(t, modeOpts{Consent: "yes", Country: "ir"})
	if len(calls) != n+1 {
		t.Fatalf("asked again inside the gap: %d calls", len(calls)-n)
	}
}

// no yes, no ask, whatever was missed
func TestMoatFreshNeedsTheYes(t *testing.T) {
	useFakeAuto(t, wifi())
	syncMoatFresh(t)
	calls := 0
	autoW.moat = func(moatOpts) ([]moatSetting, error) { calls++; return nil, nil }
	autoMu.Lock()
	bmMode, bmOpts = bmAuto, modeOpts{Consent: "no"}
	autoMu.Unlock()
	if moatRefreshAfter(modeOpts{Consent: "no"}, true) || calls != 0 {
		t.Fatalf("asked without a yes: %d", calls)
	}
}

// moat's webtunnel line that did not get through leaves the cache, and
// fresh ones are asked for
func TestDeadMoatWebtunnelIsForgottenAndRefreshed(t *testing.T) {
	f := useFakeAuto(t, wifi())
	syncMoatFresh(t)
	dead, fresh := webtunnelLineN(t, 2), webtunnelLineN(t, 3)
	cacheMoatSettings([]moatSetting{{Type: "webtunnel", Source: "bridgedb", Lines: []string{dead}}})
	f.script["direct"] = resetByCensor
	f.script["webtunnel"] = never
	f.script["obfs4"] = never
	f.script["snowflake"] = worksAfter(5 * time.Second)
	var calls []moatOpts
	autoW.moat = func(o moatOpts) ([]moatSetting, error) {
		calls = append(calls, o)
		return []moatSetting{{Type: "webtunnel", Source: "bridgedb", Lines: []string{fresh}}}, nil
	}
	if r := pass(t, modeOpts{Consent: "yes"}); r != seenOK {
		t.Fatalf("pass %s, tried %v", r, f.applied)
	}
	if !strings.Contains(strings.Join(f.applied, " "), "webtunnel/moat") {
		t.Fatalf("the cached line was not tried: %v", f.applied)
	}
	if len(calls) == 0 {
		t.Fatal("no fresh ask after the line died")
	}
	for _, s := range moatSettingsCached() {
		for _, ln := range s.Lines {
			if ln == dead {
				t.Fatal("the dead line is still cached")
			}
		}
	}
}

// at most moatKeepWebtunnel, fresh first, the dead old ones out
func TestMoatMergeKeepsAFewLiveLines(t *testing.T) {
	syncMoatFresh(t)
	var old, fresh []string
	for i := 0; i < 2; i++ {
		old = append(old, webtunnelLineN(t, 20+i))
	}
	for i := 0; i < 2; i++ {
		fresh = append(fresh, webtunnelLineN(t, 30+i))
	}
	cacheMoatSettings([]moatSetting{{Type: "webtunnel", Source: "bridgedb", Lines: old}})
	// the first old one is dead
	b, _ := parseBridgeLine(old[0])
	key := b.transport + " " + bridgeAddrKey(b.addr)
	for i := 0; i < bridgeDeadAfter; i++ {
		noteBridgeFail(key, errors.New("refused"))
	}
	t.Cleanup(func() {
		bridgeMu.Lock()
		delete(bridgeFails, key)
		bridgeMu.Unlock()
	})
	n := moatMergeFresh([]moatSetting{
		{Type: "webtunnel", Source: "bridgedb", Lines: fresh},
		{Type: "snowflake", Source: "builtin", Lines: []string{"x"}},
	})
	s := moatSettingsCached()
	if n != 3 || s[0].Type != "webtunnel" {
		t.Fatalf("kept %d, cache %+v", n, s)
	}
	want := []string{fresh[0], fresh[1], old[1]}
	if strings.Join(s[0].Lines, "|") != strings.Join(want, "|") {
		t.Fatalf("lines %v, want %v", s[0].Lines, want)
	}
	if len(s) != 2 || s[1].Type != "snowflake" {
		t.Fatalf("the rest of moat's reply: %+v", s)
	}
}
