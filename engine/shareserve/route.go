// SPDX-License-Identifier: GPL-3.0-or-later
//go:build !play

package shareserve

import (
	"errors"
	"net"
	"strings"
)

// RouteIP is the address a share on "this wi-fi or network" opens on: the
// one on the interface the default route goes out of, unless that is a
// vpn or another tunnel; then the first wi-fi or wired one. a udp
// "connect" only asks the routing table; no packet leaves. public says
// whether a share may not open there
func RouteIP() (ip net.IP, public bool, err error) {
	var route net.IP
	if c, err := net.Dial("udp4", "192.0.2.1:9"); err == nil {
		if a, ok := c.LocalAddr().(*net.UDPAddr); ok && a.IP.To4() != nil && !a.IP.IsUnspecified() {
			route = a.IP.To4()
		}
		c.Close()
	}
	return pickRoute(route, systemIfaces())
}

// Private says whether a share may open on ip
func Private(ip net.IP) bool { return private(ip) }

// one interface as the route pick sees it
type iface struct {
	name  string
	flags net.Flags
	mac   bool
	addrs []net.IP
}

func systemIfaces() []iface {
	ifs, err := net.Interfaces()
	if err != nil {
		return nil
	}
	out := make([]iface, 0, len(ifs))
	for _, i := range ifs {
		f := iface{name: i.Name, flags: i.Flags, mac: len(i.HardwareAddr) > 0}
		as, _ := i.Addrs()
		for _, a := range as {
			if n, ok := a.(*net.IPNet); ok && n.IP.To4() != nil {
				f.addrs = append(f.addrs, n.IP.To4())
			}
		}
		out = append(out, f)
	}
	return out
}

// names vpns and tunnels give their interfaces; windows uses free names,
// so the flags and the missing hardware address count too
var tunnelPrefix = []string{"tun", "tap", "wg", "ppp", "utun", "ipsec", "zt", "tailscale", "gpd", "vti", "gre", "sit", "ip6tnl"}
var tunnelWord = []string{"vpn", "wireguard", "wintun", "tunnel", "zerotier", "nordlynx", "mullvad", "openvpn", "tap-windows", "tailscale", "proton", "outline", "cloudflare warp"}

func (i iface) tunnel() bool {
	if i.flags&net.FlagPointToPoint != 0 || !i.mac {
		return true
	}
	n := strings.ToLower(i.name)
	for _, p := range tunnelPrefix {
		if strings.HasPrefix(n, p) {
			return true
		}
	}
	for _, w := range tunnelWord {
		if strings.Contains(n, w) {
			return true
		}
	}
	return false
}

// bridges virtual machines and containers made: a friend's phone is never
// on them. only passed over when looking past the default route, since a
// hyper-v external switch carries the real network on windows
var virtualPrefix = []string{"docker", "br-", "virbr", "veth", "vmnet", "vboxnet", "lxc", "lxd", "cni", "podman", "flannel", "vethernet", "virtualbox", "vmware"}

func (i iface) virtual() bool {
	n := strings.ToLower(i.name)
	for _, p := range virtualPrefix {
		if strings.HasPrefix(n, p) {
			return true
		}
	}
	return false
}

func (i iface) usable() bool {
	return i.flags&net.FlagUp != 0 && i.flags&net.FlagLoopback == 0 && !i.tunnel()
}

func pickRoute(route net.IP, ifs []iface) (net.IP, bool, error) {
	if route != nil {
		for _, i := range ifs {
			for _, a := range i.addrs {
				if a.Equal(route) && i.usable() {
					return route, !private(route), nil
				}
			}
		}
	}
	// the default route goes into a tunnel, or there is none: the friend
	// is on this computer's own wi-fi or cable, never on the vpn's network.
	// real interfaces first, then virtual bridges
	for _, virt := range []bool{false, true} {
		for _, i := range ifs {
			if !i.usable() || i.virtual() != virt {
				continue
			}
			for _, a := range i.addrs {
				if private(a) && !a.IsLoopback() {
					return a, false, nil
				}
			}
		}
	}
	return nil, false, errors.New("no route")
}
