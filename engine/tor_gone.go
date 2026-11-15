// SPDX-License-Identifier: GPL-3.0-or-later
package main

// tor's own process ending under the app: on windows tor.exe is a process
// of its own, and an antivirus, a crash or a task manager can end it. before
// this nothing noticed: every control call and every stream failed, the
// route watch bounced a tor that was not there, and only a restart of the
// app helped. the embedded tor of android and linux lives in this process
// and cannot end apart from it, so nothing calls this there.

import (
	"log"
	"sync/atomic"

	"github.com/cretz/bine/tor"
)

// counts tor processes started, so the end of an old one is not taken for
// the end of the one running now
var torProcGen atomic.Int64

// the new tor's start, a var for the tests
var torGoneRestart = func() { reconnectTorFor(whyTorOff) }

// the tor process of generation gen ended. if it is the one running, what
// pointed at it goes and a new one starts, unless tor is asleep on purpose
func torProcessGone(gen int64) {
	if gen != torProcGen.Load() {
		return
	}
	startMu.Lock()
	mu.Lock()
	if torNode == nil {
		mu.Unlock()
		startMu.Unlock()
		return
	}
	torNode = nil
	l := listener
	listener = nil
	myAddr = ""
	close(torGone)
	torGone = make(chan struct{})
	mu.Unlock()
	if o, ok := l.(*tor.OnionService); ok && o != nil && o.LocalListener != nil {
		_ = o.LocalListener.Close()
	}
	forgetPublished()
	ctrlReset()
	eventReset()
	onionReset()
	startMu.Unlock()
	log.Println("halo: tor's process ended, starting a new one")
	setStatus("off")
	routeBump()
	go nostrResetClient()
	if torIsPaused() {
		return
	}
	go torGoneRestart()
}
