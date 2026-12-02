// SPDX-License-Identifier: GPL-3.0-or-later
//go:build !play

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

// a full-tunnel vpn owns the default route: the share opens on the wi-fi
// or the cable, never on the tunnel's address
func TestRouteSkipsTunnels(t *testing.T) {
	up := net.FlagUp | net.FlagBroadcast
	wifi := iface{name: "wlan0", flags: up, mac: true, addrs: []net.IP{net.ParseIP("192.168.1.24").To4()}}
	eth := iface{name: "Ethernet", flags: up, mac: true, addrs: []net.IP{net.ParseIP("10.0.0.7").To4()}}
	lo := iface{name: "lo", flags: net.FlagUp | net.FlagLoopback, addrs: []net.IP{net.ParseIP("127.0.0.1").To4()}}
	for _, c := range []struct {
		name  string
		route string
		ifs   []iface
		want  string
	}{
		{"plain wi-fi", "192.168.1.24", []iface{lo, wifi}, "192.168.1.24"},
		{"wireguard", "10.66.0.2", []iface{lo, {name: "wg0", flags: up, addrs: []net.IP{net.ParseIP("10.66.0.2").To4()}}, wifi}, "192.168.1.24"},
		{"openvpn tun", "10.8.0.6", []iface{{name: "tun0", flags: up | net.FlagPointToPoint, addrs: []net.IP{net.ParseIP("10.8.0.6").To4()}}, eth}, "10.0.0.7"},
		{"windows tap with a mac", "10.211.1.5", []iface{{name: "OpenVPN TAP-Windows6", flags: up, mac: true, addrs: []net.IP{net.ParseIP("10.211.1.5").To4()}}, wifi}, "192.168.1.24"},
		{"windows wintun", "100.64.0.3", []iface{{name: "Proton", flags: up, addrs: []net.IP{net.ParseIP("100.64.0.3").To4()}}, eth}, "10.0.0.7"},
		{"no default route", "", []iface{lo, wifi}, "192.168.1.24"},
		{"only a tunnel", "10.8.0.6", []iface{lo, {name: "tun0", flags: up, addrs: []net.IP{net.ParseIP("10.8.0.6").To4()}}}, ""},
		{"docker before the wi-fi", "10.66.0.2", []iface{lo, {name: "docker0", flags: up, mac: true, addrs: []net.IP{net.ParseIP("172.17.0.1").To4()}}, {name: "wg0", flags: up, addrs: []net.IP{net.ParseIP("10.66.0.2").To4()}}, wifi}, "192.168.1.24"},
		{"hyper-v default switch", "", []iface{{name: "vEthernet (Default Switch)", flags: up, mac: true, addrs: []net.IP{net.ParseIP("172.29.80.1").To4()}}, eth}, "10.0.0.7"},
		{"hyper-v external switch carries the route", "192.168.1.30", []iface{{name: "vEthernet (External)", flags: up, mac: true, addrs: []net.IP{net.ParseIP("192.168.1.30").To4()}}, lo}, "192.168.1.30"},
		{"only a bridge left", "", []iface{lo, {name: "virbr0", flags: up, mac: true, addrs: []net.IP{net.ParseIP("192.168.122.1").To4()}}}, "192.168.122.1"},
		{"an interface that is down", "", []iface{{name: "wlan1", flags: net.FlagBroadcast, mac: true, addrs: []net.IP{net.ParseIP("192.168.5.5").To4()}}, eth}, "10.0.0.7"},
	} {
		var r net.IP
		if c.route != "" {
			r = net.ParseIP(c.route).To4()
		}
		ip, public, err := pickRoute(r, c.ifs)
		if c.want == "" {
			if err == nil {
				t.Errorf("%s: got %v, want none", c.name, ip)
			}
			continue
		}
		if err != nil || ip.String() != c.want || public {
			t.Errorf("%s: got %v %v %v, want %s", c.name, ip, public, err, c.want)
		}
	}
	// a public address on a real interface stays public: refused upstream
	pub := iface{name: "eth0", flags: up, mac: true, addrs: []net.IP{net.ParseIP("203.0.113.9").To4()}}
	if ip, public, err := pickRoute(pub.addrs[0], []iface{pub}); err != nil || !public || !ip.Equal(pub.addrs[0]) {
		t.Errorf("public: %v %v %v", ip, public, err)
	}
}
