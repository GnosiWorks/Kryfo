// SPDX-License-Identifier: GPL-3.0-or-later
package main

// one place to ask what the transport is doing, so no part has to guess the
// rest of the state.

import "C"

import (
	"encoding/json"
	"slices"
	"sync"
	"time"
)

var (
	txMu      sync.RWMutex
	lastSend  time.Time
	lastRecv  time.Time
	lastBoot  time.Time
	lastBootP int
	pubSince  time.Time
)

// called when tor starts trying to publish the onion descriptor. an onion
// stuck here for minutes is a different problem from one that just started.
func notePublishing() {
	txMu.Lock()
	if pubSince.IsZero() {
		pubSince = time.Now()
	}
	txMu.Unlock()
}

func notePublished() {
	txMu.Lock()
	pubSince = time.Time{}
	txMu.Unlock()
}

// a mode change makes the traffic clock meaningless: relay sends say nothing
// about whether tor still works, and leaving them there blocks the watchdog
// from restarting a route that died.
func resetTrafficClock() {
	txMu.Lock()
	lastSend = time.Time{}
	lastRecv = time.Time{}
	lastBoot = time.Time{}
	txMu.Unlock()
}

// the last time any relay connection succeeded. this is the only signal that
// cannot lie: tor can report itself bootstrapped, the bootstrap clock can look
// healthy, and the dialer can still be dead underneath all of it.
var lastRelayOK time.Time

func noteRelayConnected() {
	txMu.Lock()
	lastRelayOK = time.Now()
	txMu.Unlock()
	routeNoteOK()
}

// called when the dead man switch fires. it restarts the three minute clock
// so the next attempt is three minutes out rather than twenty seconds, and
// so the other relay goroutines do not each fire their own.
func armRelayWatch() {
	txMu.Lock()
	lastRelayOK = time.Now()
	txMu.Unlock()
}

// nothing has connected in three minutes. whatever else is true, this route
// is not carrying anything.
func relaysAllDead() bool {
	txMu.RLock()
	defer txMu.RUnlock()
	if lastRelayOK.IsZero() {
		// nothing has ever connected this session; fall back to how long
		// tor has been up, so a fresh start is not called dead.
		return !lastBoot.IsZero() && time.Since(lastBoot) > 3*time.Minute
	}
	return time.Since(lastRelayOK) > 3*time.Minute
}

func noteSend() {
	txMu.Lock()
	lastSend = time.Now()
	txMu.Unlock()
}

func noteRecv() {
	txMu.Lock()
	lastRecv = time.Now()
	txMu.Unlock()
}

// called every time tor reports a new bootstrap percentage. the watchdog
// checks it before killing anything: a bootstrap that is still climbing is
// slow, not wedged, and restarting it throws away the progress.
func noteBootstrapProgress(pct int) {
	txMu.Lock()
	if pct != lastBootP {
		lastBootP = pct
		lastBoot = time.Now()
	}
	txMu.Unlock()
}

// nothing has been sent or received for a long while. any guard that says
// "leave tor alone" has to yield to this, or a wedged dialer never recovers.
func trafficStalled() bool {
	txMu.RLock()
	defer txMu.RUnlock()
	last := lastSend
	if lastRecv.After(last) {
		last = lastRecv
	}
	if last.IsZero() {
		// nothing has ever moved this session; fall back to the bootstrap
		// clock so a fresh start is not called stalled.
		return !lastBoot.IsZero() && time.Since(lastBoot) > 3*time.Minute
	}
	return time.Since(last) > 3*time.Minute
}

func bootstrapMovingRecently() bool {
	txMu.RLock()
	defer txMu.RUnlock()
	return !lastBoot.IsZero() && time.Since(lastBoot) < 45*time.Second
}

// tor can carry traffic. the one test every caller shares.
func torReadyNow() bool {
	// outside private mode nothing is waiting on tor, so "ready" is about
	// whether we can send at all, and we can.
	if !modeNeedsTor() {
		return true
	}
	statusMu.RLock()
	defer statusMu.RUnlock()
	return torStatus == "bootstrapped" ||
		torStatus == "publishing" ||
		torStatus == "reachable"
}

type relayView struct {
	URL      string `json:"url"`
	Fails    int    `json:"fails"`
	Benched  bool   `json:"benched"`
	BenchFor int    `json:"bench_for_s"`
	// the last time this relay caught up: how long it took, whether it was
	// given up on at catchupCap, and whether it has ever done one. this is
	// how a slow relay is identified without a debug build.
	CatchupMs   int  `json:"catchup_ms"`
	CatchupDrop bool `json:"catchup_dropped"`
	CatchupLong bool `json:"catchup_long"`
	CatchupSeen bool `json:"catchup_seen"`
	// what the slowest catch-up on this relay covered, so a slow one can be
	// read, and how many subscriptions it had and how many were dropped
	ConnectMs      int `json:"connect_ms"`
	CatchupPages   int `json:"catchup_pages"`
	CatchupEvents  int `json:"catchup_events"`
	CatchupSubs    int `json:"catchup_subs"`
	CatchupDropped int `json:"catchup_subs_dropped"`
	// which of our stores it reaches, "" for a public relay. backup: read
	// only while none of ours answers, through tor, and in use now
	Store  string `json:"store,omitempty"`
	Backup bool   `json:"backup,omitempty"`
	InUse  bool   `json:"in_use,omitempty"`
	// the last round trip it showed, and whether it answers lately
	Ms int  `json:"ms"`
	Up bool `json:"up"`
	// its store is the quicker of two that answer
	Quicker bool `json:"quicker,omitempty"`
	// on fast: failures of the lanes that reach it through tor, kept off
	// fails. tor's trouble, never our relay's
	TorFails int `json:"tor_fails,omitempty"`
}

type transportView struct {
	TorStatus    string      `json:"tor_status"`
	BootstrapPct int         `json:"bootstrap_pct"`
	TorReady     bool        `json:"tor_ready"`
	HsdirUploads int         `json:"hsdir_uploads"`
	OnionAddr    string      `json:"onion_addr"`
	Relays       []relayView `json:"relays"`
	Subs         []string    `json:"subs"`
	SubCount     int         `json:"sub_count"`
	SecsSinceTx  int         `json:"secs_since_send"`
	SecsSinceRx  int         `json:"secs_since_recv"`
	InboxDepth   int         `json:"inbox_depth"`
	Mode         string      `json:"mode"`
	PublishingS  int         `json:"publishing_secs"`
	// this tor published its onion; a bounce zeroes the uploads, not this
	PublishedOnce bool `json:"published_once"`
	// the control port. dials climbs when a socket had to be replaced,
	// timeouts when tor stopped answering one. both flat is a healthy tor.
	CtrlDials    int64 `json:"ctrl_dials"`
	CtrlTimeouts int64 `json:"ctrl_timeouts"`
	// calls in a row nothing answered: two or more is a control port gone
	CtrlSilent int64 `json:"ctrl_silent"`
	// tor says ready and nothing answered past every bounce: a new process
	// would help (an embedded tor cannot be made again in this one)
	RestartWanted bool `json:"restart_wanted"`
	// how the check after the last network change ended
	NetCheck string `json:"net_check"`
	// the latest bounces newest first, and the count of each kind
	Bounces      []bounceNote   `json:"bounces"`
	BounceCounts map[string]int `json:"bounce_counts"`
	// tor's counts, in a debug build only (torcounts.go)
	TorCounts *torCountsView `json:"tor_counts,omitempty"`
}

func transportSnapshot() transportView {
	statusMu.RLock()
	v := transportView{
		TorStatus:    torStatus,
		BootstrapPct: bootstrapPct,
		HsdirUploads: hsdirUploads,
	}
	statusMu.RUnlock()
	v.TorReady = torReadyNow()
	v.PublishedOnce = publishedOnce.Load()
	v.Mode = currentMode()
	v.CtrlDials = ctrlDialCount()
	v.CtrlTimeouts = ctrlTimeoutCount()
	v.CtrlSilent = ctrlSilentCount()
	v.RestartWanted = restartWanted()
	v.NetCheck = lastNetCheck()
	v.Bounces, v.BounceCounts = bounceSnapshot()
	v.TorCounts = torCountsNow()

	mu.Lock()
	v.OnionAddr = myAddr
	mu.Unlock()

	nostrMu.Lock()
	urls := append([]string(nil), nostrRelays...)
	backups := append([]string(nil), nostrBackups...)
	for tag := range nostrSubs {
		v.Subs = append(v.Subs, tag)
	}
	v.InboxDepth = len(nostrInbox)
	nostrMu.Unlock()
	v.SubCount = len(v.Subs)

	v.Relays = relayRows(urls, backups, true)
	now := time.Now()

	txMu.RLock()
	v.PublishingS = -1
	if !pubSince.IsZero() {
		v.PublishingS = int(now.Sub(pubSince).Seconds())
	}
	v.SecsSinceTx = -1
	v.SecsSinceRx = -1
	if !lastSend.IsZero() {
		v.SecsSinceTx = int(now.Sub(lastSend).Seconds())
	}
	if !lastRecv.IsZero() {
		v.SecsSinceRx = int(now.Sub(lastRecv).Seconds())
	}
	txMu.RUnlock()

	return v
}

// the relay rows: what the banner and the outbox read every few seconds.
// withCatchup adds each relay's last catch-up, one walk of every address's
// record for all rows at once
func relayRows(urls, backups []string, withCatchup bool) []relayView {
	var ups map[string]catchupAgg
	if withCatchup {
		ups = catchupByRelay()
	}
	now := time.Now()
	quick := quickerStore(urls)
	inUse := len(backups) > 0 && backupsOn()
	var out []relayView
	relayHealthMu.Lock()
	defer relayHealthMu.Unlock()
	for _, u := range append(slices.Clone(urls), backups...) {
		rv := relayView{URL: u, Fails: relayFails[u]}
		rv.Store = storeOf(urls, u)
		rv.Backup = containsStr(backups, u) && !containsStr(urls, u)
		rv.InUse = rv.Backup && inUse
		rv.Quicker = rv.Store != "" && rv.Store == quick
		rv.Ms = relayMsOf(u)
		// up: it answered lately either way in, and the direct way has not
		// failed since. fails is the direct way's alone
		rv.TorFails = relayFails[torRowPrefix+u]
		if relayFails[u] == 0 {
			for _, k := range []string{u, torRowPrefix + u} {
				if at, ok := relayUpAt[k]; ok && now.Sub(at) < ownUpRecent {
					rv.Up = true
				}
			}
		}
		if a, ok := ups[u]; ok {
			r := a.slow
			rv.CatchupMs, rv.CatchupDrop, rv.CatchupLong, rv.CatchupSeen = r.Ms, r.Dropped, r.Long, true
			rv.ConnectMs, rv.CatchupPages, rv.CatchupEvents, rv.CatchupSubs, rv.CatchupDropped = r.ConnectMs, r.Pages, r.Events, a.subs, a.dropped
		}
		if till, ok := relayCoolTill[u]; ok && now.Before(till) {
			rv.Benched = true
			rv.BenchFor = int(time.Until(till).Seconds())
		}
		out = append(out, rv)
	}
	return out
}

// the rows alone, without the catch-ups or the addresses: the app's
// sampler reads these every 5 s, and the full state is a walk of every
// address and ~130 KB at 2,000 contacts
//
//export HaloRelayRows
func HaloRelayRows() *C.char {
	nostrMu.Lock()
	urls := append([]string(nil), nostrRelays...)
	backups := append([]string(nil), nostrBackups...)
	nostrMu.Unlock()
	b, err := json.Marshal(relayRows(urls, backups, false))
	if err != nil || string(b) == "null" {
		return C.CString("[]")
	}
	return C.CString(string(b))
}

//export HaloTransportState
func HaloTransportState() *C.char {
	b, err := json.Marshal(transportSnapshot())
	if err != nil {
		return C.CString("{}")
	}
	return C.CString(string(b))
}
