// SPDX-License-Identifier: GPL-3.0-or-later
//go:build !play

package main

// share kryfo offline: the app hands its own app files to someone nearby
// through shareserve. one share at a time; its counts live in memory only

import "C"

import (
	"encoding/json"
	"sync"
	"time"

	"github.com/halo/engine/shareserve"
)

var (
	shareMu  sync.Mutex
	shareNow *shareserve.Server
)

// starts a share from a json shareserve.Config. answers {"port","short",
// "long"} or "error: ...". a share still running is stopped first
//
//export HaloShareStart
func HaloShareStart(cCfg *C.char) *C.char {
	var cfg shareserve.Config
	if err := json.Unmarshal([]byte(goStr(cCfg)), &cfg); err != nil {
		return C.CString("error: bad config")
	}
	shareMu.Lock()
	defer shareMu.Unlock()
	if shareNow != nil {
		shareNow.Stop(0)
		shareNow = nil
	}
	s, err := shareserve.Start(cfg)
	if err != nil {
		return C.CString("error: " + err.Error())
	}
	shareNow = s
	out, _ := json.Marshal(map[string]any{"port": s.Port, "short": s.Short, "long": s.Long})
	return C.CString(string(out))
}

// the running share's counts as json, or "{}" when there is none
//
//export HaloShareStatus
func HaloShareStatus() *C.char {
	shareMu.Lock()
	s := shareNow
	shareMu.Unlock()
	if s == nil {
		return C.CString("{}")
	}
	st := s.Status()
	down := false
	select {
	case <-s.Done():
		down = true
	default:
	}
	out, _ := json.Marshal(map[string]any{
		"served": st.Served, "visits": st.Visits, "active": st.Active,
		"stopped": st.Stopped, "down": down,
	})
	return C.CString(string(out))
}

// stops the share: no new requests, running downloads get graceMs. with
// drop the counts go too
//
//export HaloShareStop
func HaloShareStop(graceMs C.int, drop C.int) {
	shareMu.Lock()
	defer shareMu.Unlock()
	if shareNow == nil {
		return
	}
	g := time.Duration(graceMs) * time.Millisecond
	if g < 0 {
		g = 0
	}
	shareNow.Stop(g)
	if drop != 0 {
		shareNow = nil
	}
}
