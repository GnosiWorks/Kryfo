// SPDX-License-Identifier: GPL-3.0-or-later
package main

// a phone clock far enough off that nothing connects. tor says so in its
// bootstrap phase (REASON=CLOCK_SKEW, from a directory or a relay it
// trusts); the servers' tls says so with a certificate that is not valid
// yet, or with expired ones from two hosts or more, since one server's own
// certificate can lapse. a date counts only from a certificate that would
// verify for the host at a time inside its own dates: a portal, a middlebox
// or a bad exit answering with one of its own says nothing of the clock.
// no censor looks like this and no bridge helps, so the app points at the
// date and time instead.

import (
	"crypto/sha256"
	"crypto/tls"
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
	early map[string]dateFault
	late  map[string]dateFault
}

// a certificate date fault from one host: when, and the leaf it came with
type dateFault struct {
	at   time.Time
	leaf [32]byte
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

// the roots a server's certificate is checked against, nil for the
// system's as the relay dials use. tests trust their own
var clockRoots *x509.CertPool

// how a certificate's dates failed: "early" not valid yet, "late" expired,
// "" when the error says nothing of dates, or the certificate would not be
// trusted for host at any time. with it, the leaf's fingerprint
func certDateFault(err error, host string) (string, [32]byte) {
	var none [32]byte
	if err == nil {
		return "", none
	}
	var ci x509.CertificateInvalidError
	if !errors.As(err, &ci) || ci.Reason != x509.Expired {
		return "", none
	}
	f := ""
	switch {
	case strings.Contains(ci.Detail, " is before "):
		f = "early"
	case strings.Contains(ci.Detail, " is after "):
		f = "late"
	default:
		return "", none
	}
	// go checks a leaf's dates before its name and chain, so the fault
	// alone does not say the certificate is the server's
	var ve *tls.CertificateVerificationError
	if !errors.As(err, &ve) || len(ve.UnverifiedCertificates) == 0 || !trustedInItsDates(ve.UnverifiedCertificates, host) {
		return "", none
	}
	return f, sha256.Sum256(ve.UnverifiedCertificates[0].Raw)
}

// whether the chain would verify for host at some time inside the leaf's
// validity: its start, its end, or between
func trustedInItsDates(chain []*x509.Certificate, host string) bool {
	leaf := chain[0]
	if host == "" || !leaf.NotBefore.Before(leaf.NotAfter) {
		return false
	}
	mids := x509.NewCertPool()
	for _, c := range chain[1:] {
		mids.AddCert(c)
	}
	span := leaf.NotAfter.Sub(leaf.NotBefore)
	for _, at := range []time.Time{leaf.NotBefore.Add(span / 2), leaf.NotBefore.Add(time.Second), leaf.NotAfter.Add(-time.Second)} {
		_, err := leaf.Verify(x509.VerifyOptions{
			DNSName:       host,
			Roots:         clockRoots,
			Intermediates: mids,
			CurrentTime:   at,
			KeyUsages:     []x509.ExtKeyUsage{x509.ExtKeyUsageServerAuth},
		})
		if err == nil {
			return true
		}
	}
	return false
}

// a relay dial that failed: noted when its certificate's dates were the cause
func noteRelayDialClock(u string, err error) {
	host := u
	if p, perr := url.Parse(u); perr == nil && p.Host != "" {
		host = p.Hostname()
	}
	f, leaf := certDateFault(err, host)
	if f == "" {
		return
	}
	now := time.Now()
	clockSeen.Lock()
	defer clockSeen.Unlock()
	m := &clockSeen.early
	if f == "late" {
		m = &clockSeen.late
	}
	if *m == nil {
		*m = map[string]dateFault{}
	}
	(*m)[host] = dateFault{at: now, leaf: leaf}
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
	// hosts sharing one certificate are one server's word: two expired
	// ones count only as two certificates
	fresh := func(m map[string]dateFault) int {
		leaves := map[[32]byte]bool{}
		for _, f := range m {
			if now.Sub(f.at) < clockDatedFor {
				leaves[f.leaf] = true
			}
		}
		return len(leaves)
	}
	return fresh(clockSeen.early) >= 1 || fresh(clockSeen.late) >= 2
}
