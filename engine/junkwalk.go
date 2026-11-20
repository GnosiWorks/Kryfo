// SPDX-License-Identifier: GPL-3.0-or-later
package main

// a first-contact address is public: anyone can write wraps to it that never
// open, and a relay hands them over again with every window that holds them.
// what a walk fetched whole there with nothing new opening in it is kept as
// a stretch the next walks step over, on disk too, so a start does not fetch
// the same junk again. only the part a late wrap cannot reach is kept: a
// wrap is stamped at most ~10 h before it is sent (a late top-up gets a
// fresh stamp), so nothing reaching the relay after the walk began is
// stamped below began - junkClip, a clock off by hours included. a walk
// there also stops after junkWalkCap wraps in a row that do not open, and
// goes on from its place after junkPause on the same socket: what it costs
// is spread out, and a real one below the junk still comes.

import (
	"context"
	"strconv"
	"strings"
	"sync"
	"time"

	"fiatjaf.com/nostr"
	"github.com/halo/engine/catchup"
)

const (
	// past the newest 10 h of jitter, with room for a clock off by hours
	junkClip = 24 * time.Hour
	// the file holds stamps to this, inward, so it says less than was walked
	junkStep = 15 * 60
)

// tests make these small
var (
	junkWalkCap = 300
	junkPause   = 5 * time.Minute
)

var (
	junkMu sync.Mutex
	// catchupKey to the stretch walked whole with nothing opening in it
	junkAt = map[string]catchup.Mark{}
)

func junkFile(rcvPk string) string {
	dir := savedDataDir()
	if dir == "" {
		return ""
	}
	short := rcvPk
	if len(short) > 16 {
		short = short[:16]
	}
	return dir + "/nostr_walk_" + short
}

// what the file says of an address, for a runner starting on it
func loadJunk(rcvPk string) {
	p := junkFile(rcvPk)
	if p == "" {
		return
	}
	b, err := vRead(p)
	if err != nil {
		return
	}
	junkMu.Lock()
	defer junkMu.Unlock()
	for _, line := range strings.Split(string(b), "\n") {
		f := strings.Fields(line)
		if len(f) != 3 {
			continue
		}
		top, terr := strconv.ParseInt(f[1], 10, 64)
		cur, cerr := strconv.ParseInt(f[2], 10, 64)
		if terr != nil || cerr != nil || top <= 0 || cur < 0 || cur >= top {
			continue
		}
		k := catchupKey(f[0], rcvPk)
		if _, ok := junkAt[k]; !ok {
			junkAt[k] = catchup.Mark{Top: nostr.Timestamp(top), Cursor: nostr.Timestamp(cur)}
		}
	}
}

func junkOf(key string) catchup.Mark {
	junkMu.Lock()
	defer junkMu.Unlock()
	return junkAt[key]
}

// the top of what a walk on a connection that began at began may keep:
// below where a late wrap lands, and below the lowest that opened (0 none)
func junkTop(began time.Time, opened int64) nostr.Timestamp {
	top := nostr.Timestamp(began.Add(-junkClip).Unix())
	if opened > 0 {
		top = min(top, nostr.Timestamp(opened-1))
	}
	return top
}

// a walk on key fetched everything from bottom up to top whole, and
// nothing in it opened
func noteJunkWalk(ctx context.Context, key, rcvPk string, bottom, top nostr.Timestamp) {
	top = top / junkStep * junkStep
	bottom = (bottom + junkStep - 1) / junkStep * junkStep
	if top <= bottom || ctx.Err() != nil {
		return
	}
	s := catchup.Mark{Top: top, Cursor: bottom}
	junkMu.Lock()
	old := junkAt[key]
	switch {
	case !old.Started():
	case s.Cursor <= old.Top && old.Cursor <= s.Top:
		s = catchup.Mark{Top: max(s.Top, old.Top), Cursor: min(s.Cursor, old.Cursor)}
	case old.Top-old.Cursor > s.Top-s.Cursor:
		// apart and smaller: the old one still spares more
		junkMu.Unlock()
		return
	}
	if s == old {
		junkMu.Unlock()
		return
	}
	junkAt[key] = s
	suffix := " " + rcvPk
	var lines []string
	for k, m := range junkAt {
		if relay, ok := strings.CutSuffix(k, suffix); ok {
			lines = append(lines, relay+" "+strconv.FormatInt(int64(m.Top), 10)+" "+strconv.FormatInt(int64(m.Cursor), 10))
		}
	}
	junkMu.Unlock()
	saveJunk(ctx, rcvPk, lines)
}

func saveJunk(ctx context.Context, rcvPk string, lines []string) {
	p := junkFile(rcvPk)
	if p == "" || engineHeld.Load() {
		return
	}
	seenFileMu.Lock()
	defer seenFileMu.Unlock()
	if fileGone(p) || ctx.Err() != nil {
		return
	}
	tmp := p + ".tmp"
	if vWrite(tmp, []byte(strings.Join(lines, "\n")+"\n")) != nil {
		return
	}
	if vRename(tmp, p) != nil {
		vRemove(tmp)
	}
}

// the address was let go of: its stretches go with its other files
func dropJunk(rcvPk string) {
	junkMu.Lock()
	suffix := " " + rcvPk
	for k := range junkAt {
		if strings.HasSuffix(k, suffix) {
			delete(junkAt, k)
		}
	}
	junkMu.Unlock()
}
