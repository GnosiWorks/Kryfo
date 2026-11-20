// SPDX-License-Identifier: GPL-3.0-or-later
package shareserve

import (
	"fmt"
	"net"
	"strings"
	"testing"
	"time"
)

// a computer's page: one per system, the phone's variants left as they were
func TestPageForEachSystem(t *testing.T) {
	f := newFixture(t, 10)
	c := cfg(f)
	c.Pages["android:en"] = "android en"
	c.Pages["android:de"] = "android de"
	c.Pages["windows:en"] = "windows en"
	c.Pages["linux:en"] = "linux en"
	s := start(t, c)
	for _, k := range []struct{ al, ua, want string }{
		{"de", "Mozilla/5.0 (Linux; Android 14; SM-S911B) AppleWebKit/537.36 Chrome/131.0 Mobile Safari/537.36", "android de"},
		{"fr", "Mozilla/5.0 (Android 14; Mobile; rv:132.0) Gecko/132.0 Firefox/132.0", "android en"},
		{"en", "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 Chrome/131.0 Safari/537.36", "windows en"},
		{"de", "Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:132.0) Gecko/20100101 Firefox/132.0", "windows en"},
		{"en", "Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 Chrome/131.0 Safari/537.36", "linux en"},
		{"en", "Mozilla/5.0 (X11; Ubuntu; Linux x86_64; rv:132.0) Gecko/20100101 Firefox/132.0", "linux en"},
		{"de", "Mozilla/5.0 (Macintosh; Intel Mac OS X 14_1) AppleWebKit/605.1.15 Safari/605.1.15", "de"},
		{"en", "Mozilla/5.0 (X11; CrOS x86_64 14541.0.0) AppleWebKit/537.36 Chrome/131.0 Safari/537.36", "en"},
		{"de", "Mozilla/5.0 (iPhone; CPU iPhone OS 17_0 like Mac OS X)", "ios de"},
		{"de", "", "de"},
	} {
		_, body := get(t, url(s, s.Short, "/"), map[string]string{"Accept-Language": k.al, "User-Agent": k.ua})
		got := string(body)
		if strings.Contains(got, "<a") {
			got = strings.TrimSuffix(got[strings.Index(got, ">")+1:], "</a>")
		}
		if got != k.want {
			t.Fatalf("%q: got %q want %q", k.ua, got, k.want)
		}
	}
}

// the computer's own addresses: a share on one is not on any other, and
// never on the loopback
func TestBindsOnlyTheChosenInterface(t *testing.T) {
	ifs, err := net.Interfaces()
	if err != nil {
		t.Fatal(err)
	}
	var mine []net.IP
	for _, i := range ifs {
		if i.Flags&net.FlagUp == 0 {
			continue
		}
		as, _ := i.Addrs()
		for _, a := range as {
			if n, ok := a.(*net.IPNet); ok && n.IP.To4() != nil && !n.IP.IsLoopback() && private(n.IP) {
				mine = append(mine, n.IP.To4())
			}
		}
	}
	if len(mine) == 0 {
		t.Skip("no private interface address on this machine")
	}
	f := newFixture(t, 10)
	c := cfg(f)
	c.BindIP = mine[0].String()
	s := start(t, c)
	addr := func(ip string) string { return net.JoinHostPort(ip, fmt.Sprint(s.Port)) }
	conn, err := net.DialTimeout("tcp", addr(c.BindIP), time.Second)
	if err != nil {
		t.Fatal(err)
	}
	conn.Close()
	others := []string{"127.0.0.1"}
	for _, ip := range mine[1:] {
		others = append(others, ip.String())
	}
	for _, o := range others {
		if conn, err := net.DialTimeout("tcp", addr(o), time.Second); err == nil {
			conn.Close()
			t.Fatalf("bound to %s, reachable on %s", c.BindIP, o)
		}
	}
}

func TestRouteAddress(t *testing.T) {
	ip, public, err := RouteIP()
	if err != nil {
		t.Skipf("no default route here: %v", err)
	}
	if ip.To4() == nil {
		t.Fatalf("not ipv4: %v", ip)
	}
	if public == private(ip) {
		t.Fatalf("%v: public %v but private %v", ip, public, private(ip))
	}
}
