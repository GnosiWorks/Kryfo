// SPDX-License-Identifier: GPL-3.0-or-later
package main

// fresh webtunnel lines from the tor project. the tor project publishes no
// built-in webtunnel line: moat hands them out per request, and on a
// network that blocks obfs4 and snowflake by pattern a webtunnel line is
// often the only way in. automatic asks moat over meek inside a pass; when
// meek did not get through, or the webtunnel lines moat gave are dead, the
// pass that got in some other way asks moat again through tor, which now
// carries over whatever got through (a bridge, a line the person pasted,
// direct). at most once in moatFreshGap, only with the person's yes, never
// from a decoy, the country with it when the person picked one. the lines
// go into moat's cache, at most moatKeepWebtunnel of them, the dead ones
// out first, so the next pass tries them before snowflake's long wait.

import (
	"log"
	"sync"
	"time"
)

var (
	moatFresh struct {
		sync.Mutex
		at      time.Time
		running bool
	}
	// the least time between two asks, and how many webtunnel lines are kept
	moatFreshGap      = 6 * time.Hour
	moatKeepWebtunnel = 3
	// how long the ask waits for tor's status to say ready before meek
	moatFreshTorWait = time.Minute
	// a var for the tests: the ask runs in the background in the app
	moatFreshGo = func(f func()) { go f() }
)

// a pass got through. need: moat was not reached in it, or the webtunnel
// lines it gave died in it. then fresh ones are asked for, through the way
// that got in
func moatRefreshAfter(opts modeOpts, need bool) bool {
	if !need || consentNow() != "yes" || !decoyClosed() {
		return false
	}
	moatFresh.Lock()
	if moatFresh.running || (!moatFresh.at.IsZero() && autoNow().Sub(moatFresh.at) < moatFreshGap) {
		moatFresh.Unlock()
		return false
	}
	moatFresh.running, moatFresh.at = true, autoNow()
	moatFresh.Unlock()
	moatFreshGo(func() {
		defer func() {
			moatFresh.Lock()
			moatFresh.running = false
			moatFresh.Unlock()
			stSet(func() { autoSt.refreshing = false })
		}()
		stSet(func() { autoSt.refreshing = true })
		s, err := moatFreshAsk(opts)
		if err != nil {
			log.Printf("auto: fresh webtunnel lines: %v", err)
			return
		}
		n := moatMergeFresh(s)
		log.Printf("auto: %d fresh webtunnel lines from the tor project", n)
	})
	return true
}

// the ask: through tor where it carries, over meek where it does not
func moatFreshAsk(opts modeOpts) ([]moatSetting, error) {
	o := moatOpts{Consent: true, Automatic: true, Country: opts.Country,
		Transports: []string{"webtunnel", "obfs4", "snowflake"}}
	// the pass saw tor through; its status may still be on its way to 100 %
	for end := autoNow().Add(moatFreshTorWait); !torReadyNow() && autoNow().Before(end); {
		autoSleep(time.Second)
	}
	if torReadyNow() && autoW.started() {
		o.Via = viaTor
		s, err := autoW.moat(o)
		if err == nil {
			return s, nil
		}
		log.Printf("auto: moat through tor: %v, over meek", err)
	}
	o.Via = viaMeek
	return autoW.moat(o)
}

// moat's new settings into the cache: its webtunnel lines first, then the
// old ones tor has not found dead, moatKeepWebtunnel at most; everything
// else as moat sent it now. how many webtunnel lines are kept
func moatMergeFresh(fresh []moatSetting) int {
	old := moatSettingsCached()
	seen := map[string]bool{}
	var wt []string
	add := func(ln string) {
		if len(wt) >= moatKeepWebtunnel || seen[ln] {
			return
		}
		if b, err := parseBridgeLine(ln); err != nil || bridgeIsDead(b.transport+" "+bridgeAddrKey(b.addr)) {
			return
		}
		seen[ln] = true
		wt = append(wt, ln)
	}
	var out []moatSetting
	for _, s := range fresh {
		if s.Type == "webtunnel" {
			for _, ln := range s.Lines {
				add(ln)
			}
			continue
		}
		out = append(out, s)
	}
	for _, s := range old {
		if s.Type == "webtunnel" {
			for _, ln := range s.Lines {
				add(ln)
			}
		}
	}
	if len(wt) > 0 {
		// first: the next pass tries it before snowflake's 150 s
		out = append([]moatSetting{{Type: "webtunnel", Source: "bridgedb", Lines: wt}}, out...)
	}
	if len(out) > 0 {
		cacheMoatSettings(out)
	}
	return len(wt)
}

// a step of moat's lines that did not get through: those lines go from the
// cache, so the next pass does not spend their time again
func moatForgetLines(method string, lines []string) {
	gone := map[string]bool{}
	for _, ln := range lines {
		gone[ln] = true
	}
	old := moatSettingsCached()
	if len(old) == 0 {
		return
	}
	var out []moatSetting
	for _, s := range old {
		if s.Type != method {
			out = append(out, s)
			continue
		}
		var keep []string
		for _, ln := range s.Lines {
			if !gone[ln] {
				keep = append(keep, ln)
			}
		}
		if len(keep) > 0 {
			out = append(out, moatSetting{Type: s.Type, Source: s.Source, Lines: keep})
		}
	}
	if len(out) == 0 {
		dropMoatSettings()
		return
	}
	cacheMoatSettings(out)
}
