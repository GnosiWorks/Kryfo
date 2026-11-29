// SPDX-License-Identifier: GPL-3.0-or-later
package main

import (
	"strings"
	"sync/atomic"
	"testing"
	"time"
)

func planNames(steps []autoStep) string {
	var out []string
	for _, s := range steps {
		out = append(out, s.Method+"/"+s.Source)
	}
	return strings.Join(out, " ")
}

// where tor looks blocked the public obfs4 bridges go last; elsewhere the
// order is as it was
func TestBlockedPlanPutsObfs4Last(t *testing.T) {
	useFakeAuto(t, wifi())
	today := dayOf(t0Auto)
	wt := modeOpts{Webtunnel: []string{webtunnelLine(t)}}
	cases := []struct {
		name string
		mem  autoMemory
		opts modeOpts
		want string
	}{
		{"nothing known", autoMemory{}, wt,
			"direct/ moat/ obfs4/builtin snowflake/builtin webtunnel/cached"},
		{"blocked here", autoMemory{Blocked: map[string]int64{"wifi": today}}, wt,
			"moat/ snowflake/builtin webtunnel/cached obfs4/builtin"},
		{"blocked on the other network: this one keeps its order", autoMemory{Blocked: map[string]int64{"cellular": today - 2}}, wt,
			"direct/ moat/ obfs4/builtin snowflake/builtin webtunnel/cached"},
		{"blocked long ago", autoMemory{Blocked: map[string]int64{"cellular": today - 40}}, modeOpts{},
			"direct/ moat/ obfs4/builtin snowflake/builtin"},
		{"blocked or watched, said by the person", autoMemory{}, modeOpts{SkipDirect: true},
			"moat/ snowflake/builtin obfs4/builtin"},
		{"obfs4 worked here before: still first", autoMemory{
			Last:    map[string]autoUse{"wifi": {Method: "obfs4", Source: "builtin", Day: today}},
			Blocked: map[string]int64{"wifi": today},
		}, modeOpts{}, "obfs4/builtin moat/ snowflake/builtin"},
	}
	for _, c := range cases {
		if got := planNames(planPass("wifi", c.mem, c.opts, today)); got != c.want {
			t.Errorf("%s: %s, want %s", c.name, got, c.want)
		}
	}
}

// direct blocked in the pass: snowflake and the kept webtunnel lines are
// tried before the public obfs4, which still gets its turn
func TestBlockedPassTriesObfs4Last(t *testing.T) {
	f := useFakeAuto(t, wifi())
	f.script["direct"] = resetByCensor
	f.script["snowflake"] = never
	f.script["webtunnel"] = never
	f.script["obfs4"] = worksAfter(5 * time.Second)
	if r := pass(t, modeOpts{Webtunnel: []string{webtunnelLine(t)}}); r != seenOK {
		t.Fatalf("pass %s, tried %v", r, f.applied)
	}
	if got := strings.Join(f.applied, " "); got != "direct/ snowflake/builtin webtunnel/cached obfs4/builtin" {
		t.Fatalf("tried %s", got)
	}
	// the way that got through is the one remembered
	if m := memSnapshot(); m.Last["wifi"].Method != "obfs4" {
		t.Fatalf("remembered %+v", m)
	}
}

// direct ran out on a network android could not check: not counted as
// blocked, so the order stays
func TestUncheckedNetworkKeepsTheOrder(t *testing.T) {
	f := useFakeAuto(t, netInfo{On: true, Kind: "wifi"})
	f.script["direct"] = never
	f.script["snowflake"] = never
	f.script["obfs4"] = worksAfter(5 * time.Second)
	if r := pass(t, modeOpts{}); r != seenOK {
		t.Fatalf("pass %s, tried %v", r, f.applied)
	}
	if got := strings.Join(f.applied, " "); got != "direct/ obfs4/builtin" {
		t.Fatalf("tried %s", got)
	}
}

// the tor project's advice keeps its own order, obfs4 first included
func TestMoatOrderIsKept(t *testing.T) {
	f := useFakeAuto(t, wifi())
	f.script["direct"] = resetByCensor
	f.script["obfs4"] = never
	f.script["snowflake"] = worksAfter(5 * time.Second)
	f.moatOut = []moatSetting{
		{Type: "obfs4", Source: "builtin", Lines: builtinLines("obfs4")},
		{Type: "snowflake", Source: "builtin", Lines: builtinLines("snowflake")},
	}
	if r := pass(t, modeOpts{Consent: "yes"}); r != seenOK {
		t.Fatalf("pass %s, tried %v", r, f.applied)
	}
	if got := strings.Join(f.applied, " "); got != "direct/ obfs4/builtin snowflake/builtin" {
		t.Fatalf("tried %s", got)
	}
}

// direct blocked here and moat asked first: a step of moat's that fails does
// not send moat's obfs4 behind the rest of its advice
func TestMoatOrderIsKeptWhereBlocked(t *testing.T) {
	f := useFakeAuto(t, wifi())
	memBlocked("wifi", dayOf(f.now))
	f.script["snowflake"] = never
	f.script["obfs4"] = worksAfter(5 * time.Second)
	f.script["webtunnel"] = never
	f.moatOut = []moatSetting{
		{Type: "snowflake", Source: "builtin", Lines: builtinLines("snowflake")},
		{Type: "obfs4", Source: "builtin", Lines: builtinLines("obfs4")},
		{Type: "webtunnel", Source: "moat", Lines: []string{webtunnelLine(t)}},
	}
	if r := pass(t, modeOpts{Consent: "yes"}); r != seenOK {
		t.Fatalf("pass %s, tried %v", r, f.applied)
	}
	if got := strings.Join(f.applied, " "); got != "snowflake/builtin obfs4/builtin" {
		t.Fatalf("tried %s", got)
	}
}

// tor bounced after automatic got through, as on the way back to onion:
// the line says connecting again, with its own clock, not almost there
func TestBounceAfterPassIsNotAlmostThere(t *testing.T) {
	f := useFakeAuto(t, wifi())
	memBlocked("wifi", dayOf(f.now))
	f.script["snowflake"] = worksAfter(5 * time.Second)
	if r := pass(t, modeOpts{}); r != seenOK {
		t.Fatalf("pass %s, tried %v", r, f.applied)
	}
	if st := bridgeStatus(); st.Phase != "connected" || st.CanSend {
		t.Fatalf("after the pass %+v", st)
	}
	// the bounce of a switch back to onion
	atomic.StoreInt64(&lastTorRestart, 0)
	reconnectTorFor(whyMode)
	f.now = f.now.Add(30 * time.Second)
	st := bridgeStatus()
	if st.Phase != "trying" || st.Method != "snowflake" || st.SinceMs != 30000 {
		t.Fatalf("after the bounce %+v", st)
	}
	// no "tor seems blocked, trying another way": the way is known
	if st.Blocked || st.Limited || st.Attempt != 0 || st.Attempts != 0 {
		t.Fatalf("after the bounce %+v", st)
	}
	// tor carries again: connected, as before
	noteAutoUp()
	if st := bridgeStatus(); st.Phase != "connected" {
		t.Fatalf("tor up again %+v", st)
	}
}

// fast runs no tor: adding people and handles go direct there, like the
// messages. automatic starts no pass on fast, so tor is never put on the
// network for it
func TestFastRunsNoPass(t *testing.T) {
	f := useFakeAuto(t, wifi())
	transportMode.Store(modeBalanced)
	if why := autoIdleWhy(); why != "not_tor_mode" {
		t.Fatalf("a pass may run on fast: %q", why)
	}
	// the loop idles on fast: it is stopped from outside
	stop := time.AfterFunc(300*time.Millisecond, func() {
		autoMu.Lock()
		autoGenN++
		autoMu.Unlock()
	})
	defer stop.Stop()
	calls := runLoop(t, f, func(n int, why string) string {
		stopLoop()
		return seenOK
	})
	if len(calls) != 0 {
		t.Fatalf("passes on fast %v", calls)
	}
	if len(f.applied) != 0 {
		t.Fatalf("tried on fast %v", f.applied)
	}
}

// fast still sends big files up over tor (the files service). a cold start
// on fast with automatic left tor off the network for good, so a file past
// the slices sat at connecting forever. once the app asks for tor there,
// automatic finds it a way as on private, and the status still says fast
// uses no bridge
func TestFastFindsTorAWayOnceAsked(t *testing.T) {
	f := useFakeAuto(t, wifi())
	transportMode.Store(modeBalanced)
	autoMu.Lock()
	bmMode = bmAuto
	autoMu.Unlock()
	if h := networkHold(); h != errAutoWait {
		t.Fatalf("cold fast start not held: %q", h)
	}
	wantTorOffPrivate()
	if why := autoIdleWhy(); why != "" {
		t.Fatalf("asked for tor on fast, no pass may run: %q", why)
	}
	f.script["direct"] = worksAfter(2 * time.Second)
	if r := pass(t, modeOpts{}); r != seenOK {
		t.Fatalf("a pass on fast ended %s", r)
	}
	if h := networkHold(); h != "" {
		t.Fatalf("tor still held off the network on fast: %s", h)
	}
	if st := bridgeStatus(); st.Phase != "not_tor_mode" || st.Method != "" {
		t.Fatalf("fast shows a bridge: %+v", st)
	}
	// a blocked pass there raises no ask on fast
	stSet(func() { autoSt.askConsent = true })
	if st := bridgeStatus(); st.AskConsent {
		t.Fatalf("fast asks about the tor project: %+v", st)
	}
	// and the loop starts one by itself
	calls := runLoop(t, f, func(n int, why string) string {
		stopLoop()
		return seenOK
	})
	if len(calls) != 1 {
		t.Fatalf("passes on fast %v", calls)
	}
}

// on fast our servers answer on direct sockets, and that proves nothing of
// tor: a step there is judged by tor's circuits alone, or a blocked direct
// would pass on the strength of the fast route
func TestFastRouteProvesNoTorStep(t *testing.T) {
	useFakeAuto(t, wifi())
	w := liveWorld()
	transportMode.Store(modeBalanced)
	routeNoteOK()
	if w.proven(routeGeneration()) {
		t.Fatal("a direct socket on fast proved a tor step")
	}
	transportMode.Store(modePrivate)
	routeNoteOK()
	if !w.proven(routeGeneration()) {
		t.Fatal("a relay through tor no longer proves the step on private")
	}
}

// relay and fast mode use no bridge: nothing is in use, whatever tor keeps
func TestNotTorModeHasNothingInUse(t *testing.T) {
	f := useFakeAuto(t, wifi())
	memBlocked("wifi", dayOf(f.now))
	f.script["snowflake"] = worksAfter(5 * time.Second)
	if r := pass(t, modeOpts{}); r != seenOK {
		t.Fatalf("pass %s", r)
	}
	for _, m := range []string{modeBalanced, modeFast} {
		transportMode.Store(m)
		if st := bridgeStatus(); st.Phase != "not_tor_mode" || st.Method != "" || st.Source != "" || st.Snowflake != "" {
			t.Fatalf("%s: %+v", m, st)
		}
	}
	// a picked bridge too
	autoMu.Lock()
	bmMode = bmSnowflake
	autoMu.Unlock()
	bridgeMu.Lock()
	bridgeList, bridgeOn = builtinLines("snowflake"), true
	bridgeMu.Unlock()
	if st := bridgeStatus(); st.Method != "" {
		t.Fatalf("picked snowflake in relay mode: %+v", st)
	}
	transportMode.Store(modePrivate)
	if st := bridgeStatus(); st.Method != "snowflake" {
		t.Fatalf("back on onion: %+v", st)
	}
}

// inside a tor vpn tor cannot reach its relays: automatic starts on a
// bridge at once, keeps the usual bridge order, and says why
func TestTorVPNGoesStraightToABridge(t *testing.T) {
	today := dayOf(t0Auto)
	in := modeOpts{inTorVPN: true}
	if got := planNames(planPass("vpn", autoMemory{}, in, today)); got != "moat/ obfs4/builtin snowflake/builtin" {
		t.Fatalf("plan inside a tor vpn: %s", got)
	}
	// direct remembered on this kind of network is not tried there either
	mem := autoMemory{Last: map[string]autoUse{"vpn": {Method: "direct", Day: today}}}
	if got := planNames(planPass("vpn", mem, in, today)); strings.Contains(got, "direct") {
		t.Fatalf("plan inside a tor vpn kept direct: %s", got)
	}
	if _, ok := checkInStep("vpn", mem, in, today); ok {
		t.Fatal("a check-in inside a tor vpn would go direct")
	}

	f := useFakeAuto(t, netInfo{On: true, Validated: true, VPN: true, TorVPN: true, Kind: "wifi"})
	f.script["obfs4"] = worksAfter(5 * time.Second)
	if r := pass(t, modeOpts{}); r != seenOK {
		t.Fatalf("pass %s, tried %v", r, f.applied)
	}
	if got := strings.Join(f.applied, " "); got != "obfs4/builtin" {
		t.Fatalf("tried %s", got)
	}
	if st := bridgeStatus(); !st.TorVPN || !st.VPN {
		t.Fatalf("status %+v, want tor_vpn", st)
	}
	// nothing was learned as blocked: it is the vpn, not a censor
	if m := memSnapshot(); len(m.Blocked) != 0 {
		t.Fatalf("remembered as blocked: %+v", m.Blocked)
	}
}

// a tor vpn app on the phone with no vpn up says nothing
func TestTorVPNNeedsAVPN(t *testing.T) {
	useFakeAuto(t, netInfo{On: true, Validated: true, TorVPN: true, Kind: "wifi"})
	if n := currentNet(); n.TorVPN {
		t.Fatalf("tor vpn without a vpn: %+v", n)
	}
	if st := bridgeStatus(); st.TorVPN {
		t.Fatal("status says tor vpn without a vpn")
	}
}
