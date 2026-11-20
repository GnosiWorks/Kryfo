// SPDX-License-Identifier: GPL-3.0-or-later
package main

// a phone clock far enough off that nothing connects. tor says so in its
// bootstrap phase (REASON=CLOCK_SKEW, from a directory or a relay it
// trusts); the servers' tls says so with a certificate that is not valid
// yet, or with expired ones from two hosts or more, since one server's own
// certificate can lapse. no censor looks like this and no bridge helps, so
// the app points at the date and time instead.

import (
	"crypto/x509"
	"errors"
	"net/url"
	"strings"
	"sync"
	"time"
)

// how long a certificate's word on the clock counts with no newer one
const clockDatedFor = 10 * time.Minute

var clockSeen struct {
	sync.Mutex
	// tor said CLOCK_SKEW while coming up, at this percent. a later problem
	// with another relay overwrites the phase, so the word stands until tor
	// gets further or the watch starts over
	tor    bool
	torPct int
	// host -> when its certificate was not valid yet, or had expired
	early map[string]time.Time
	late  map[string]time.Time
}

// the phase tor gave last, as GETINFO status/bootstrap-phase says it
func noteTorPhaseClock(v string) {
	p := parseBootPhase(v)
	clockSeen.Lock()
	defer clockSeen.Unlock()
	switch {
	case p.Progress >= 100:
		clockSeen.tor = false
	case p.Reason == "CLOCK_SKEW":
		clockSeen.tor, clockSeen.torPct = true, p.Progress
	case clockSeen.tor && p.Progress > clockSeen.torPct:
		clockSeen.tor = false
	}
}

// tor up or gone: its last word on the clock no longer stands
func clockTorClear() {
	clockSeen.Lock()
	clockSeen.tor = false
	clockSeen.Unlock()
}

// how a certificate's dates failed: "early" not valid yet, "late" expired,
// "" when the error says nothing of dates
func certDateFault(err error) string {
	if err == nil {
		return ""
	}
	var ci x509.CertificateInvalidError
	detail := ""
	if errors.As(err, &ci) && ci.Reason == x509.Expired {
		detail = ci.Detail
	} else if s := err.Error(); strings.Contains(s, "certificate has expired or is not yet valid") {
		detail = s
	} else {
		return ""
	}
	switch {
	case strings.Contains(detail, " is before "):
		return "early"
	case strings.Contains(detail, " is after "):
		return "late"
	}
	return ""
}

// a relay dial that failed: noted when its certificate's dates were the cause
func noteRelayDialClock(u string, err error) {
	f := certDateFault(err)
	if f == "" {
		return
	}
	host := u
	if p, perr := url.Parse(u); perr == nil && p.Host != "" {
		host = p.Hostname()
	}
	now := time.Now()
	clockSeen.Lock()
	defer clockSeen.Unlock()
	m := &clockSeen.early
	if f == "late" {
		m = &clockSeen.late
	}
	if *m == nil {
		*m = map[string]time.Time{}
	}
	(*m)[host] = now
}

// a relay answered: the clock is good enough for it
func noteRelayDialOK() {
	clockSeen.Lock()
	clockSeen.early, clockSeen.late = nil, nil
	clockSeen.Unlock()
}

// a relay dial's outcome, from every place that dials one
func noteRelayDialResult(u string, err error) {
	if err == nil {
		noteRelayDialOK()
	} else {
		noteRelayDialClock(u, err)
	}
}

// whether the clock looks wrong now. tor's word counts only while tor is
// what the mode uses and nothing gets through it
func clockLooksWrong(now time.Time, torStuck bool) bool {
	clockSeen.Lock()
	defer clockSeen.Unlock()
	if torStuck && clockSeen.tor {
		return true
	}
	fresh := func(m map[string]time.Time) int {
		n := 0
		for _, at := range m {
			if now.Sub(at) < clockDatedFor {
				n++
			}
		}
		return n
	}
	return fresh(clockSeen.early) >= 1 || fresh(clockSeen.late) >= 2
}
