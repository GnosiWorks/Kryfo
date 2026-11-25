// SPDX-License-Identifier: GPL-3.0-or-later
//go:build linux && !play && !android

package main

import "golang.org/x/sys/unix"

// a and b trade places in one step, so kryfo's folder is never missing
func pcExchangeSys(a, b string) error {
	return unix.Renameat2(unix.AT_FDCWD, a, unix.AT_FDCWD, b, unix.RENAME_EXCHANGE)
}
