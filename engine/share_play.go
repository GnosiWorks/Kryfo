// SPDX-License-Identifier: GPL-3.0-or-later
//go:build play

package main

// the play engine has no app-file server and no app-file download: play
// installs and shares the app itself. the names stay so a lookup finds
// them, and each answers that there is nothing here

import "C"

//export HaloShareStart
func HaloShareStart(cCfg *C.char) *C.char { return C.CString("error: not in this build") }

//export HaloShareStatus
func HaloShareStatus() *C.char { return C.CString("{}") }

//export HaloShareStop
func HaloShareStop(graceMs C.int, drop C.int) {}

//export HaloShareFetch
func HaloShareFetch(cReq *C.char) *C.char { return C.CString("error: not in this build") }

//export HaloShareFetchStatus
func HaloShareFetchStatus() *C.char { return C.CString("{}") }

//export HaloShareFetchCancel
func HaloShareFetchCancel() {}

//export HaloShareCheckApk
func HaloShareCheckApk(cReq *C.char) *C.char { return C.CString(`{"ok":false,"why":"build"}`) }

//export HaloShareFileSum
func HaloShareFileSum(cPath *C.char) *C.char { return C.CString("") }

//export HaloShareRoute
func HaloShareRoute() *C.char { return C.CString("{}") }

//export HaloShareOwnSum
func HaloShareOwnSum(cReq *C.char) *C.char { return C.CString(`{"ok":false,"why":"build"}`) }

//export HaloAppFileCheck
func HaloAppFileCheck(cReq *C.char) *C.char { return C.CString(`{"ok":false,"why":"build"}`) }

//export HaloSumsCheck
func HaloSumsCheck(cReq *C.char) *C.char { return C.CString("error: not in this build") }

//export HaloPcUpdateFetch
func HaloPcUpdateFetch(cReq *C.char) *C.char { return C.CString("error: not in this build") }

//export HaloPcUpdateStatus
func HaloPcUpdateStatus() *C.char { return C.CString(`{"state":"idle"}`) }

//export HaloPcUpdateCancel
func HaloPcUpdateCancel() {}

//export HaloPcUpdateGet
func HaloPcUpdateGet(cUrl *C.char) *C.char { return C.CString("error: req: not in this build") }

//export HaloPcUpdateSwap
func HaloPcUpdateSwap(cReq *C.char) *C.char { return C.CString("error: not in this build") }
