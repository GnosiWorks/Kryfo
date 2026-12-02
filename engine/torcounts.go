// SPDX-License-Identifier: GPL-3.0-or-later
package main

// tor's own counts, in debug builds only: circuits and streams open and
// pending, what was built, failed and closed in the last minute, guard
// connections, and our tor line. the next measurement of a guard jam needs
// them, and a release build keeps nothing: the watch runs only while the
// debug switch is on, keeps counts and ids, never a path, a target or a
// name, and says them in the debug log and the debug transport state.

import (
	"log"
	"sync"
	"sync/atomic"
	"time"

	"github.com/cretz/bine/control"
)

type torCountsView struct {
	CircOpen    int `json:"circ_open"`
	CircPending int `json:"circ_pending"`
	CircBuilt   int `json:"circ_built_min"`
	CircFailed  int `json:"circ_failed_min"`
	CircClosed  int `json:"circ_closed_min"`
	StreamOpen  int `json:"stream_open"`
	StreamNew   int `json:"stream_new_min"`
	StreamFail  int `json:"stream_failed_min"`
	ORConnOpen  int `json:"orconn_open"`
	ORConnFail  int `json:"orconn_failed_min"`
	// the tor line: dials out now and waiting
	LineOut     int `json:"line_out"`
	LineWaiting int `json:"line_waiting"`
}

var torCounts struct {
	sync.Mutex
	circ   map[string]string // id -> status
	stream map[string]bool   // id open
	orOpen int
	// this minute's
	built, failed, closed, newStreams, streamFails, orFails int
	last                                                    torCountsView
	gen                                                     int
	on                                                      bool
}

var (
	torCountsCh    = make(chan control.Event, 256)
	torCountsStart sync.Once
	// how often the counts are said. a var for the tests
	torCountsEvery = time.Minute
)

// the debug switch turned on: the watch starts, and ends with the switch
func torCountsWatch() {
	torCountsStart.Do(func() {
		go torCountsReader()
		go torCountsLoop()
	})
}

func torCountsLoop() {
	for {
		time.Sleep(torCountsEvery)
		if atomic.LoadInt32(&debugOn) == 0 {
			torCountsUnsubscribe()
			continue
		}
		torCountsSubscribe()
		v := torCountsRoll()
		log.Printf("tor counts: circuits %d open %d pending, last minute %d built %d failed %d closed; streams %d open, %d new %d failed; guard conns %d open %d failed; tor line %d out %d waiting; stalled %s, onion spell %q",
			v.CircOpen, v.CircPending, v.CircBuilt, v.CircFailed, v.CircClosed, v.StreamOpen, v.StreamNew, v.StreamFail, v.ORConnOpen, v.ORConnFail, v.LineOut, v.LineWaiting,
			torStalledAt(time.Now()).Round(time.Second), onionSpellAt(time.Now()))
	}
}

func torCountsSubscribe() {
	mu.Lock()
	t := torNode
	mu.Unlock()
	if t == nil || t.ControlPort == 0 {
		return
	}
	gen := eventConnGen()
	torCounts.Lock()
	if torCounts.on && torCounts.gen == gen {
		torCounts.Unlock()
		return
	}
	torCounts.Unlock()
	c, err := eventConn(t)
	if err != nil {
		return
	}
	gen = eventConnGen()
	if err := evDo(c, "SETEVENTS CIRC STREAM ORCONN", func() error {
		return c.AddEventListener(torCountsCh, control.EventCodeCircuit, control.EventCodeStream, control.EventCodeORConn)
	}); err != nil {
		return
	}
	torCounts.Lock()
	// a new connection: what the old one saw open is not known any more
	torCounts.circ, torCounts.stream, torCounts.orOpen = map[string]string{}, map[string]bool{}, 0
	torCounts.on, torCounts.gen = true, gen
	torCounts.Unlock()
}

func torCountsUnsubscribe() {
	torCounts.Lock()
	on, gen := torCounts.on, torCounts.gen
	torCounts.on = false
	torCounts.circ, torCounts.stream = nil, nil
	torCounts.last = torCountsView{}
	torCounts.Unlock()
	if !on {
		return
	}
	evMu.Lock()
	c, g := evConn, evGen
	evMu.Unlock()
	if c != nil && g == gen {
		_ = evDo(c, "SETEVENTS", func() error {
			return c.RemoveEventListener(torCountsCh, control.EventCodeCircuit, control.EventCodeStream, control.EventCodeORConn)
		})
	}
}

// the one reader: bine's pump blocks on a full channel
func torCountsReader() {
	for ev := range torCountsCh {
		torCountsTake(ev)
	}
}

func torCountsTake(ev control.Event) {
	torCounts.Lock()
	defer torCounts.Unlock()
	if torCounts.circ == nil {
		return
	}
	switch e := ev.(type) {
	case *control.CircuitEvent:
		switch e.Status {
		case "LAUNCHED", "EXTENDED":
			torCounts.circ[e.CircuitID] = "pending"
		case "BUILT":
			torCounts.circ[e.CircuitID] = "built"
			torCounts.built++
		case "FAILED":
			delete(torCounts.circ, e.CircuitID)
			torCounts.failed++
		case "CLOSED":
			if _, ok := torCounts.circ[e.CircuitID]; ok {
				delete(torCounts.circ, e.CircuitID)
				torCounts.closed++
			}
		}
	case *control.StreamEvent:
		switch e.Status {
		case "NEW", "NEWRESOLVE":
			torCounts.stream[e.StreamID] = true
			torCounts.newStreams++
		case "FAILED":
			delete(torCounts.stream, e.StreamID)
			torCounts.streamFails++
		case "CLOSED":
			delete(torCounts.stream, e.StreamID)
		}
	case *control.ORConnEvent:
		switch e.Status {
		case "CONNECTED":
			torCounts.orOpen++
		case "CLOSED":
			if torCounts.orOpen > 0 {
				torCounts.orOpen--
			}
		case "FAILED":
			torCounts.orFails++
		}
	}
}

// the counts now, the minute's started again
func torCountsRoll() torCountsView {
	out, waiting := torLineCounts()
	torCounts.Lock()
	defer torCounts.Unlock()
	v := torCountsView{CircBuilt: torCounts.built, CircFailed: torCounts.failed, CircClosed: torCounts.closed,
		StreamNew: torCounts.newStreams, StreamFail: torCounts.streamFails, StreamOpen: len(torCounts.stream),
		ORConnOpen: torCounts.orOpen, ORConnFail: torCounts.orFails, LineOut: out, LineWaiting: waiting}
	for _, st := range torCounts.circ {
		if st == "pending" {
			v.CircPending++
		} else {
			v.CircOpen++
		}
	}
	torCounts.built, torCounts.failed, torCounts.closed, torCounts.newStreams, torCounts.streamFails, torCounts.orFails = 0, 0, 0, 0, 0, 0
	torCounts.last = v
	return v
}

// the last minute's counts, nil unless the debug switch is on
func torCountsNow() *torCountsView {
	if atomic.LoadInt32(&debugOn) == 0 {
		return nil
	}
	torCounts.Lock()
	defer torCounts.Unlock()
	if !torCounts.on {
		return nil
	}
	v := torCounts.last
	return &v
}
