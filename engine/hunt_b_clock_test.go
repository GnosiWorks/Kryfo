// SPDX-License-Identifier: GPL-3.0-or-later
package main

import (
	"context"
	"crypto/ecdsa"
	"crypto/elliptic"
	"crypto/rand"
	"crypto/tls"
	"crypto/x509"
	"crypto/x509/pkix"
	"math/big"
	"net"
	"net/http"
	"net/http/httptest"
	"testing"
	"time"
)

// the error a dial to [host] gets from a box that answers with a
// certificate of its own (a captive portal, a middlebox, a bad exit):
// self-signed for another name, valid from nb to na, and not trusted
func strangerCertErr(t *testing.T, host string, nb, na time.Time) error {
	t.Helper()
	key, err := ecdsa.GenerateKey(elliptic.P256(), rand.Reader)
	if err != nil {
		t.Fatal(err)
	}
	tmpl := &x509.Certificate{
		SerialNumber: big.NewInt(7),
		Subject:      pkix.Name{CommonName: "portal.hotel.example"},
		DNSNames:     []string{"portal.hotel.example"},
		NotBefore:    nb,
		NotAfter:     na,
		KeyUsage:     x509.KeyUsageDigitalSignature,
		ExtKeyUsage:  []x509.ExtKeyUsage{x509.ExtKeyUsageServerAuth},
	}
	der, err := x509.CreateCertificate(rand.Reader, tmpl, tmpl, &key.PublicKey, key)
	if err != nil {
		t.Fatal(err)
	}
	srv := httptest.NewUnstartedServer(http.HandlerFunc(func(http.ResponseWriter, *http.Request) {}))
	srv.TLS = &tls.Config{Certificates: []tls.Certificate{{Certificate: [][]byte{der}, PrivateKey: key}}}
	srv.StartTLS()
	defer srv.Close()
	addr := srv.Listener.Addr().String()
	// the phone's own roots, which hold nothing of the box's; the right time
	c := &http.Client{Transport: &http.Transport{
		TLSClientConfig: &tls.Config{RootCAs: x509.NewCertPool(), ServerName: host},
		DialContext: func(ctx context.Context, network, _ string) (net.Conn, error) {
			var d net.Dialer
			return d.DialContext(ctx, network, addr)
		},
	}}
	_, err = c.Get("https://" + host + "/")
	if err == nil {
		t.Fatal("the handshake went through")
	}
	return err
}

// a box in the way with an expired certificate of its own, as hotel and
// train portals often have, answers for both our relays: nothing says the
// phone's clock is off, it is the network. the date of a certificate that
// is not trusted anyway says nothing of the clock
func TestClockNotBlamedForAPortalsOwnCertificate(t *testing.T) {
	resetClockSeen()
	t.Cleanup(resetClockSeen)
	now := time.Now()
	old := strangerCertErr(t, "relay.kryfo.app", now.Add(-800*24*time.Hour), now.Add(-400*24*time.Hour))
	noteRelayDialResult("wss://relay.kryfo.app", old)
	old2 := strangerCertErr(t, "relay2.kryfo.app", now.Add(-800*24*time.Hour), now.Add(-400*24*time.Hour))
	noteRelayDialResult("wss://relay2.kryfo.app", old2)
	if clockLooksWrong(time.Now(), false) {
		t.Errorf("an untrusted expired certificate read as a wrong clock: %v", old)
	}
	// one box whose own certificate starts tomorrow: still not the clock
	resetClockSeen()
	soon := strangerCertErr(t, "nos.lol", now.Add(24*time.Hour), now.Add(90*24*time.Hour))
	noteRelayDialResult("wss://nos.lol", soon)
	if clockLooksWrong(time.Now(), false) {
		t.Fatalf("an untrusted not-yet-valid certificate read as a wrong clock: %v", soon)
	}
}
