// SPDX-License-Identifier: GPL-3.0-or-later
package main

import (
	"github.com/halo/engine/devices"
)

// a linked device asks its phone to add someone: the phone alone adds, on
// its own keys, and the contact comes back as any contact of the phone's.
// the two words here say who may ask and whose ask the phone answers; what
// is asked travels on the own-device session and is the app's

// this device may ask the phone of my identity a.Ident now: a linked
// device whose list names it and its phone, and nothing held. the phone's
// entry is the one the ask goes to. a phone asks no one
func (d *devState) ownAsk(a *devArgs, out *devOut) error {
	id, ok := d.idents[a.Ident]
	if !ok {
		return devices.ErrUnknown
	}
	if d.mine[id].key == id {
		return devices.ErrSource
	}
	// not confirmed as linked, or removed: nothing is asked either
	if sendHeld.Load() {
		return errSendHeld
	}
	phone, err := d.own.AskPhone(id)
	if err != nil {
		return err
	}
	out.Devices = []devEntry{entryOut(phone)}
	return nil
}

// an ask came on the own session of device a.Device of my identity
// a.Ident, a.Key being what the session opened on: the phone answers it
// only for a device its list names on that key. one it is removing, one
// removed and one on another key get nothing
func (d *devState) ownAsked(a *devArgs) error {
	id, ok := d.idents[a.Ident]
	if !ok {
		return devices.ErrUnknown
	}
	if d.mine[id].key != id {
		return devices.ErrSource
	}
	dev, err := a.device()
	if err != nil {
		return err
	}
	key, err := parseHexKey(a.Key)
	if err != nil {
		return err
	}
	// its last word is on its way: no device of mine any more
	if _, leaving := devLeavingKey(a.Ident, dev); leaving {
		return devices.ErrRemoved
	}
	return d.own.Asked(id, dev, key)
}
