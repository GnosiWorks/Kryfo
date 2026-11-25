// SPDX-License-Identifier: GPL-3.0-or-later
//go:build !linux && !play && !ios

package main

import "errors"

// no exchange here: the caller renames twice
func pcExchangeSys(a, b string) error { return errors.New("no exchange") }

// no folder lock here: nothing swaps a folder off linux
func pcFlockSys(dir string) (func(), error) { return func() {}, nil }
