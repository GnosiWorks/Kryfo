// SPDX-License-Identifier: GPL-3.0-or-later
//go:build linux && !play && !android && !ios

package main

import (
	"os"

	"golang.org/x/sys/unix"
)

// a and b trade places in one step, so kryfo's folder is never missing
func pcExchangeSys(a, b string) error {
	return unix.Renameat2(unix.AT_FDCWD, a, unix.AT_FDCWD, b, unix.RENAME_EXCHANGE)
}

// an exclusive lock on the folder dir itself, never waited for
func pcFlockSys(dir string) (func(), error) {
	f, err := os.Open(dir)
	if err != nil {
		return nil, err
	}
	if err := unix.Flock(int(f.Fd()), unix.LOCK_EX|unix.LOCK_NB); err != nil {
		f.Close()
		return nil, err
	}
	return func() { f.Close() }, nil
}
