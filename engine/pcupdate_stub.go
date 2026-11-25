// SPDX-License-Identifier: GPL-3.0-or-later
//go:build play || android || ios

package main

// a phone has no self-update: play and the store install it, and a phone
// engine carries none of the computer's download or folder swap. the names
// stay so a lookup finds them

import "C"

//export HaloPcUpdateFetch
func HaloPcUpdateFetch(cReq *C.char) *C.char { return C.CString("error: not in this build") }

//export HaloPcUpdateStatus
func HaloPcUpdateStatus() *C.char { return C.CString(`{"state":"idle"}`) }

//export HaloPcUpdateCancel
func HaloPcUpdateCancel() {}

// the version file the phone's way, over tor
//
//export HaloPcUpdateGet
func HaloPcUpdateGet(cUrl *C.char) *C.char { return C.CString(updateGet(goStr(cUrl))) }

//export HaloPcUpdateSwap
func HaloPcUpdateSwap(cReq *C.char) *C.char { return C.CString("error: not in this build") }

//export HaloPcUpdateBack
func HaloPcUpdateBack(cReq *C.char) *C.char { return C.CString("error: not in this build") }

//export HaloPcUpdateSettle
func HaloPcUpdateSettle(cReq *C.char) *C.char { return C.CString("error: not in this build") }
