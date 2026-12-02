// SPDX-License-Identifier: GPL-3.0-or-later
package main

import (
	"crypto/rand"
	"slices"
	"testing"

	"github.com/halo/engine/devices"
)

// the phone answers an ask only from a device its signed list names, on
// the key the list names: the phone itself, an id the list does not hold,
// a listed id on another key, a device it is removing and one removed get
// nothing, and a linked device answers no ask at all
func TestThePhoneAnswersOnlyAListedDevicesAsk(t *testing.T) {
	l := devTestShim(t)
	keepLinked(t)
	me := newDevAcct(t, l)
	deskKey, lapKey := newDevSigner(t, l).pub, newDevSigner(t, l).pub
	desk := me.link(t, deskKey, false)
	lap := me.link(t, lapKey, false)
	mustOK(t, devCallJSON("load", devJSON(t, map[string]any{
		"mine": []map[string]any{{"ident": 0, "identity": hexKey(me.id.pub)}},
	})))
	asked := func(ident, dev int, key string) string {
		return devErr(t, devCallJSON("own_asked", devJSON(t, map[string]any{"ident": ident, "device": dev, "key": key})))
	}
	// nothing was ever linked: no list, no one to answer
	if e := asked(0, int(desk.ID), hexKey(deskKey)); e != "unknown" {
		t.Fatalf("an ask with no list held: %q", e)
	}
	mustOK(t, devSessionJSON("own_mine", devJSON(t, map[string]any{"ident": 0, "list": me.wire})))
	if e := asked(0, int(desk.ID), hexKey(deskKey)); e != "" {
		t.Fatalf("the desk's ask: %q", e)
	}
	if e := asked(0, int(lap.ID), hexKey(lapKey)); e != "" {
		t.Fatalf("the laptop's ask: %q", e)
	}
	// the desk's id on the laptop's key, and on a key no list names
	if e := asked(0, int(desk.ID), hexKey(lapKey)); e != "not_its_key" {
		t.Fatalf("the desk on the laptop's key: %q", e)
	}
	if e := asked(0, int(desk.ID), hexKey(newDevSigner(t, l).pub)); e != "not_its_key" {
		t.Fatalf("the desk on a stranger's key: %q", e)
	}
	unlisted := 99
	for unlisted == int(desk.ID) || unlisted == int(lap.ID) {
		unlisted++
	}
	if e := asked(0, unlisted, hexKey(deskKey)); e != "not_listed" {
		t.Fatalf("an unlisted id: %q", e)
	}
	// the phone asks itself nothing, on its id or on its key
	if e := asked(0, 1, hexKey(me.id.pub)); e != "self" {
		t.Fatalf("the phone's own ask: %q", e)
	}
	if e := asked(0, int(desk.ID), hexKey(me.id.pub)); e != "self" {
		t.Fatalf("the desk's id on the identity: %q", e)
	}
	for _, dev := range []int{0, -1, 128} {
		if e := asked(0, dev, hexKey(deskKey)); e != "malformed" {
			t.Fatalf("device %d: %q", dev, e)
		}
	}
	if e := asked(0, int(desk.ID), "zz"); e == "" {
		t.Fatal("a key that does not read was taken")
	}
	if e := asked(0, int(desk.ID), ""); e == "" {
		t.Fatal("no key was taken")
	}
	if e := asked(7, int(desk.ID), hexKey(deskKey)); e != "unknown" {
		t.Fatalf("an identity not mine: %q", e)
	}

	// the phone is removing the laptop: its last word is on its way, and
	// its ask is no device's any more, before the list without it is signed
	mustOK(t, devCallJSON("own_leaving", devJSON(t, map[string]any{
		"ident": 0, "held": []map[string]any{{"id": int(lap.ID), "key": hexKey(lapKey)}},
	})))
	if e := asked(0, int(lap.ID), hexKey(lapKey)); e != "removed" {
		t.Fatalf("a leaving laptop's ask: %q", e)
	}
	if e := asked(0, int(desk.ID), hexKey(deskKey)); e != "" {
		t.Fatalf("the desk while the laptop leaves: %q", e)
	}
	mustOK(t, devCallJSON("own_leaving", devJSON(t, map[string]any{"ident": 0})))

	// the desk removed: signed, taken, and its ask gets nothing from then on
	out := devOutOf(t, devCallJSON("own_remove", devJSON(t, map[string]any{
		"ident": 0, "held": []map[string]any{{"id": int(desk.ID)}},
	})))
	if out.Err != "" {
		t.Fatalf("the removal: %+v", out)
	}
	// not yet signed: still listed
	if e := asked(0, int(desk.ID), hexKey(deskKey)); e != "" {
		t.Fatalf("the desk before the removal was signed: %q", e)
	}
	sig, err := me.id.Sign(devices.ContextList, out.List)
	if err != nil {
		t.Fatal(err)
	}
	mustOK(t, devSessionJSON("own_mine", devJSON(t, map[string]any{"ident": 0, "list": append(slices.Clone(out.List), sig...)})))
	if e := asked(0, int(desk.ID), hexKey(deskKey)); e != "not_listed" {
		t.Fatalf("a removed desk's ask: %q", e)
	}
	if e := asked(0, int(lap.ID), hexKey(lapKey)); e != "" {
		t.Fatalf("the laptop after the desk went: %q", e)
	}
	// a new computer linked on the removed desk's old id answers on its own
	// key alone: the old key on that id stays out
	cur := devNow().own.Current(me.id.pub)
	if _, ok := cur.Find(desk.ID); ok {
		t.Fatal("the desk is still on the list")
	}

	// a linked device answers no ask: only the phone adds
	mustOK(t, devCallJSON("load", devJSON(t, map[string]any{
		"mine": []map[string]any{{"ident": 0, "identity": hexKey(me.id.pub), "key": hexKey(lapKey), "dev": int(lap.ID)}},
	})))
	mustOK(t, devSessionJSON("own_set", devJSON(t, map[string]any{
		"ident": 0, "identity": hexKey(me.id.pub), "list": me.wire, "remote": hexKey(me.id.pub),
	})))
	if e := asked(0, int(desk.ID), hexKey(deskKey)); e != "source" {
		t.Fatalf("a linked device answering an ask: %q", e)
	}
	if e := asked(0, 1, hexKey(me.id.pub)); e != "source" {
		t.Fatalf("a linked device answering its phone: %q", e)
	}
}

// a linked device asks only while its list names it and its phone and
// nothing is held: a phone asks no one, a device with no list yet, one
// held at its start check and one its phone removed ask nothing
func TestOnlyAListedLinkedDeviceAsksItsPhone(t *testing.T) {
	l := devTestShim(t)
	keepLinked(t)
	t.Cleanup(func() { sendHeld.Store(false) })
	me := newDevAcct(t, l)
	deskKey, lapKey := newDevSigner(t, l).pub, newDevSigner(t, l).pub
	me.link(t, deskKey, false)
	lap := me.link(t, lapKey, false)
	ask := func(ident int) devOut {
		return devOutOf(t, devCallJSON("own_ask", devJSON(t, map[string]any{"ident": ident})))
	}

	// the phone itself: it adds, it does not ask
	mustOK(t, devCallJSON("load", devJSON(t, map[string]any{
		"mine": []map[string]any{{"ident": 0, "identity": hexKey(me.id.pub)}},
	})))
	mustOK(t, devSessionJSON("own_mine", devJSON(t, map[string]any{"ident": 0, "list": me.wire})))
	if out := ask(0); out.Err != "source" || len(out.Devices) != 0 {
		t.Fatalf("a phone asking: %+v", out)
	}

	// the laptop, linked, before its first list
	mustOK(t, devCallJSON("load", devJSON(t, map[string]any{
		"mine": []map[string]any{{"ident": 0, "identity": hexKey(me.id.pub), "key": hexKey(lapKey), "dev": int(lap.ID)}},
	})))
	if out := ask(0); out.Err != "not_listed" || len(out.Devices) != 0 {
		t.Fatalf("an ask with no list: %+v", out)
	}
	if out := ask(3); out.Err != "unknown" {
		t.Fatalf("an identity not mine: %+v", out)
	}
	mustOK(t, devSessionJSON("own_set", devJSON(t, map[string]any{
		"ident": 0, "identity": hexKey(me.id.pub), "list": me.wire, "remote": hexKey(me.id.pub),
	})))
	out := ask(0)
	if out.Err != "" || len(out.Devices) != 1 {
		t.Fatalf("the laptop's ask: %+v", out)
	}
	// it goes to the phone and to no other device of mine
	if p := out.Devices[0]; p.ID != 1 || p.Key != hexKey(me.id.pub) || !p.Phone {
		t.Fatalf("the ask goes to %+v", p)
	}

	// held: its start check is not done, or a removal was taken
	sendHeld.Store(true)
	if out := ask(0); out.Err != "held" || len(out.Devices) != 0 {
		t.Fatalf("a held device asking: %+v", out)
	}
	sendHeld.Store(false)
	if out := ask(0); out.Err != "" {
		t.Fatalf("let go again: %+v", out)
	}

	// its phone's list without it: the device is no device of mine, and
	// asks nothing whatever its app does
	next, err := me.list.Remove(lap.ID, rand.Reader)
	me.set(t, next, err)
	if e := devErr(t, devSessionJSON("own_set", devJSON(t, map[string]any{
		"ident": 0, "identity": hexKey(me.id.pub), "list": me.wire, "remote": hexKey(me.id.pub),
	}))); e != "removed" {
		t.Fatalf("the list without the laptop: %q", e)
	}
	if out := ask(0); out.Err != "not_listed" || len(out.Devices) != 0 {
		t.Fatalf("a removed device asking: %+v", out)
	}
}
