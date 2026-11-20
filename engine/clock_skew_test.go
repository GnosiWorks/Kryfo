// SPDX-License-Identifier: GPL-3.0-or-later
package main

import (
	"crypto/ecdsa"
	"crypto/elliptic"
	"crypto/rand"
	"crypto/tls"
	"crypto/x509"
	"crypto/x509/pkix"
	"errors"
	"fmt"
	"math/big"
	"net"
	"net/http"
	"net/http/httptest"
	"testing"
	"time"
)

// the lines tor gives for GETINFO status/bootstrap-phase, in its own format
// (control_bootstrap.c): a skew seen in a relay's netinfo and in the
// consensus, another relay's reset after it, and progress after the fix
const (
	phaseNetinfoSkew   = `WARN BOOTSTRAP PROGRESS=10 TAG=conn_done SUMMARY="Connected to a relay" WARNING="Clock skew -604800 in NETINFO cell from OR" REASON=CLOCK_SKEW COUNT=1 RECOMMENDATION=ignore HOSTID="0123456789ABCDEF0123456789ABCDEF01234567" HOSTADDR="192.0.2.1:443"`
	phaseConsensusSkew = `WARN BOOTSTRAP PROGRESS=25 TAG=loading_status SUMMARY="Loading networkstatus consensus" WARNING="Clock skew -604800 in microdesc flavor consensus from CONSENSUS" REASON=CLOCK_SKEW COUNT=2 RECOMMENDATION=ignore HOSTID="?" HOSTADDR="?"`
	phaseReset         = `WARN BOOTSTRAP PROGRESS=10 TAG=conn_done SUMMARY="Connected to a relay" WARNING="Connection reset" REASON=CONNECTRESET COUNT=3 RECOMMENDATION=warn HOSTID="0123456789ABCDEF0123456789ABCDEF01234567" HOSTADDR="192.0.2.2:443"`
	phaseOn            = `NOTICE BOOTSTRAP PROGRESS=50 TAG=loading_descriptors SUMMARY="Loading relay descriptors"`
	phaseDone          = `NOTICE BOOTSTRAP PROGRESS=100 TAG=done SUMMARY="Done"`
)

func resetClockSeen() {
	clockTorClear()
	noteRelayDialOK()
}

func TestClockSkewFromTorPhase(t *testing.T) {
	resetClockSeen()
	t.Cleanup(resetClockSeen)
	now := time.Now()
	noteTorPhaseClock(phaseNetinfoSkew)
	if !clockLooksWrong(now, true) {
		t.Fatal("a netinfo skew not read")
	}
	if clockLooksWrong(now, false) {
		t.Fatal("tor's word counted on a mode without tor")
	}
	// another relay's problem overwrites the phase: the word stands
	noteTorPhaseClock(phaseReset)
	if !clockLooksWrong(now, true) {
		t.Fatal("a later reset cleared the skew")
	}
	// the clock fixed, tor gets further
	noteTorPhaseClock(phaseOn)
	if clockLooksWrong(now, true) {
		t.Fatal("progress kept the skew")
	}
	noteTorPhaseClock(phaseConsensusSkew)
	if !clockLooksWrong(now, true) {
		t.Fatal("a consensus skew not read")
	}
	noteTorPhaseClock(phaseDone)
	if clockLooksWrong(now, true) {
		t.Fatal("tor up kept the skew")
	}
	noteTorPhaseClock(phaseConsensusSkew)
	clockTorClear()
	if clockLooksWrong(now, true) {
		t.Fatal("a new watch kept the skew")
	}
}

func TestClockSkewIsNoCensor(t *testing.T) {
	now := time.Now()
	a := newSeen(now.Add(-time.Hour))
	a.phase, a.phaseOK = parseBootPhase(phaseNetinfoSkew), true
	a.tagSince, a.countUp = now.Add(-time.Hour), 5
	if why := a.blockedWhy(now); why != "" {
		t.Fatalf("a skewed clock judged blocked: %q", why)
	}
}

// the error go's tls gives for [host]'s own certificate, valid from an hour
// ago for ninety days and trusted here, when this side's clock says [at]:
// a real handshake
func certErrAt(t *testing.T, host string, at time.Time, more ...string) error {
	t.Helper()
	key, err := ecdsa.GenerateKey(elliptic.P256(), rand.Reader)
	if err != nil {
		t.Fatal(err)
	}
	now := time.Now()
	tmpl := &x509.Certificate{
		SerialNumber:          big.NewInt(1),
		Subject:               pkix.Name{CommonName: host},
		DNSNames:              append([]string{host}, more...),
		IPAddresses:           []net.IP{net.IPv4(127, 0, 0, 1)},
		NotBefore:             now.Add(-time.Hour),
		NotAfter:              now.Add(90 * 24 * time.Hour),
		KeyUsage:              x509.KeyUsageDigitalSignature | x509.KeyUsageCertSign,
		ExtKeyUsage:           []x509.ExtKeyUsage{x509.ExtKeyUsageServerAuth},
		IsCA:                  true,
		BasicConstraintsValid: true,
	}
	der, err := x509.CreateCertificate(rand.Reader, tmpl, tmpl, &key.PublicKey, key)
	if err != nil {
		t.Fatal(err)
	}
	cert, _ := x509.ParseCertificate(der)
	srv := httptest.NewUnstartedServer(http.HandlerFunc(func(http.ResponseWriter, *http.Request) {}))
	srv.TLS = &tls.Config{Certificates: []tls.Certificate{{Certificate: [][]byte{der}, PrivateKey: key}}}
	srv.StartTLS()
	defer srv.Close()
	roots := x509.NewCertPool()
	roots.AddCert(cert)
	trustForClock(t, cert)
	c := &http.Client{Transport: &http.Transport{TLSClientConfig: &tls.Config{
		RootCAs: roots,
		Time:    func() time.Time { return at },
	}}}
	_, err = c.Get(srv.URL)
	if err == nil {
		t.Fatal("the handshake went through")
	}
	return err
}

// the clock check trusts c, as the phone trusts the servers' real roots
func trustForClock(t *testing.T, c *x509.Certificate) {
	t.Helper()
	old := clockRoots
	if clockRoots == nil {
		clockRoots = x509.NewCertPool()
	}
	clockRoots.AddCert(c)
	t.Cleanup(func() { clockRoots = old })
}

func TestClockSkewFromCertificates(t *testing.T) {
	resetClockSeen()
	t.Cleanup(resetClockSeen)
	early := certErrAt(t, "relay.example.org", time.Now().Add(-7*24*time.Hour))
	late := certErrAt(t, "relay.example.org", time.Now().Add(400*24*time.Hour))
	if f, _ := certDateFault(early, "relay.example.org"); f != "early" {
		t.Fatalf("early: %q from %v", f, early)
	}
	if f, _ := certDateFault(late, "relay.example.org"); f != "late" {
		t.Fatalf("late: %q from %v", f, late)
	}
	// the server's own certificate, asked for under another name
	if f, _ := certDateFault(late, "relay2.example.net"); f != "" {
		t.Fatalf("a certificate for another name read as %q", f)
	}
	if f, _ := certDateFault(errors.New("dial tcp: connection refused"), "relay.example.org"); f != "" {
		t.Fatalf("a refused dial read as %q", f)
	}
	// the words alone, with no certificate to check
	if f, _ := certDateFault(errors.New("x509: certificate has expired or is not yet valid: current time x is after y"), "relay.example.org"); f != "" {
		t.Fatalf("bare words read as %q", f)
	}
	var tlsErr *tls.CertificateVerificationError
	if !errors.As(early, &tlsErr) {
		t.Fatalf("not a verification error: %T", early)
	}

	now := time.Now()
	// one server's certificate not valid yet: only a clock behind does that
	noteRelayDialClock("wss://relay.example.org", early)
	if !clockLooksWrong(now, false) {
		t.Fatal("not yet valid not read")
	}
	if clockLooksWrong(now.Add(clockDatedFor+time.Minute), false) {
		t.Fatal("an old word still counts")
	}
	// a relay answered: the clock is fine for it
	noteRelayDialOK()
	if clockLooksWrong(now, false) {
		t.Fatal("an answer kept the word")
	}
	// one expired certificate is that server's own lapse
	noteRelayDialClock("wss://relay.example.org/", late)
	noteRelayDialClock("wss://relay.example.org:443/x", late)
	if clockLooksWrong(now, false) {
		t.Fatal("one host's expired certificate read as the clock")
	}
	// one certificate for two names is still one server's lapse
	noteRelayDialOK()
	shared := certErrAt(t, "relay.example.org", time.Now().Add(400*24*time.Hour), "twin.example.org")
	noteRelayDialClock("wss://relay.example.org", shared)
	noteRelayDialClock("wss://twin.example.org", shared)
	if clockLooksWrong(now, false) {
		t.Fatal("one certificate on two hosts read as the clock")
	}
	late2 := certErrAt(t, "relay2.example.net", time.Now().Add(400*24*time.Hour))
	noteRelayDialClock("wss://relay2.example.net", late2)
	if !clockLooksWrong(now, false) {
		t.Fatal("two hosts' expired certificates not read")
	}
}

// on fast the route always reads usable: the servers' word still reaches
// the status, and tor's does not
func TestClockSkewInFastStatus(t *testing.T) {
	resetClockSeen()
	t.Cleanup(resetClockSeen)
	was, _ := transportMode.Load().(string)
	t.Cleanup(func() {
		if was == "" {
			was = modePrivate
		}
		transportMode.Store(was)
	})
	transportMode.Store(modeFast)
	noteTorPhaseClock(phaseNetinfoSkew)
	if st := bridgeStatus(); st.ClockWrong {
		t.Fatalf("tor's word counted on fast: %+v", st)
	}
	noteRelayDialResult("wss://relay.example.org", certErrAt(t, "relay.example.org", time.Now().Add(-7*24*time.Hour)))
	if st := bridgeStatus(); !st.ClockWrong || !st.CanSend {
		t.Fatalf("fast with a server's certificate not valid yet: %+v", st)
	}
	// wrapped as the relay library wraps it
	noteRelayDialResult("wss://relay.example.org", nil)
	noteRelayDialResult("wss://relay.example.org", fmt.Errorf("error opening websocket to 'wss://relay.example.org': %w", certErrAt(t, "relay.example.org", time.Now().Add(-7*24*time.Hour))))
	if !bridgeStatus().ClockWrong {
		t.Fatal("a wrapped error not read")
	}
	noteRelayDialResult("wss://relay.example.org", nil)
	if bridgeStatus().ClockWrong {
		t.Fatal("an answer kept the word")
	}
}
