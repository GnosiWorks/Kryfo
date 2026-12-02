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
// out once fresh ones came.

import (
	"log"
	"sync"
	"time"
)

var (
	moatFresh struct {
		sync.Mutex
		at, failAt time.Time
		running    bool
	}
	// the least time between two asks, and how many webtunnel lines are kept
	moatFreshGap      = 6 * time.Hour
	moatFreshRetry    = 30 * time.Minute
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
	now := autoNow()
	if moatFresh.running || (!moatFresh.at.IsZero() && now.Sub(moatFresh.at) < moatFreshGap) ||
		(!moatFresh.failAt.IsZero() && now.Sub(moatFresh.failAt) < moatFreshRetry) {
		moatFresh.Unlock()
		return false
	}
	moatFresh.running = true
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
		moatFresh.Lock()
		if err != nil {
			// a failed ask waits the shorter gap, not the 6 h
			moatFresh.failAt = autoNow()
		} else {
			moatFresh.at = autoNow()
		}
		moatFresh.Unlock()
		if err != nil {
			log.Printf("auto: fresh webtunnel lines: %v", err)
			return
		}
		// a decoy opened meanwhile keeps nothing
		if !decoyClosed() {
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
	freshWT := false
	for _, s := range fresh {
		freshWT = freshWT || (s.Type == "webtunnel" && len(s.Lines) > 0)
	}
	// no fresh webtunnel line: the old ones stay as they are, dead or not,
	// since a line that failed once may be the only one that gets in
	if !freshWT {
		var out []moatSetting
		for _, s := range old {
			if s.Type == "webtunnel" {
				out = append(out, s)
			}
		}
		for _, s := range fresh {
			out = append(out, s)
		}
		if len(out) > 0 {
			cacheMoatSettings(out)
		}
		n := 0
		for _, s := range old {
			if s.Type == "webtunnel" {
				n += len(s.Lines)
			}
		}
		return n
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
