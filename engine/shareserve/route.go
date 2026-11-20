// SPDX-License-Identifier: GPL-3.0-or-later
package shareserve

import (
	"errors"
	"net"
)

// RouteIP is the address this computer reaches other networks from: the
// one on the interface its default route goes out of. a udp "connect"
// only asks the routing table; no packet leaves. public says whether a
// share may not open there
func RouteIP() (ip net.IP, public bool, err error) {
	c, err := net.Dial("udp4", "192.0.2.1:9")
	if err != nil {
		return nil, false, err
	}
	defer c.Close()
	a, ok := c.LocalAddr().(*net.UDPAddr)
	if !ok || a.IP.To4() == nil || a.IP.IsUnspecified() {
		return nil, false, errors.New("no route")
	}
	return a.IP.To4(), !private(a.IP), nil
}

// Private says whether a share may open on ip
func Private(ip net.IP) bool { return private(ip) }
