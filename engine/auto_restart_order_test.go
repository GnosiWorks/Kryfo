// SPDX-License-Identifier: GPL-3.0-or-later
package main

import (
	"encoding/json"
	"testing"
	"time"
)

// a new process starts with what worked here last, also a bridge moat
// gave: its lines come back from the app's store before the first pass
func TestTheLastWorkingBridgeGoesFirstAfterARestart(t *testing.T) {
	today := dayOf(time.Now())
	lines := builtinLines("obfs4")
	if len(lines) == 0 {
		t.Skip("no built-in obfs4 lines in this build")
	}
	line := lines[0]
	oldMem := memSnapshot()
	t.Cleanup(func() {
		memMu.Lock()
		autoMem = oldMem
		memMu.Unlock()
		dropMoatSettings()
	})
	mem, _ := json.Marshal(autoMemory{V: 1,
		Last:   map[string]autoUse{"wifi": {Method: "obfs4", Source: "moat", Day: today}},
		Worked: map[string]map[string]autoUse{"wifi": {"obfs4": {Method: "obfs4", Source: "moat", Day: today}}},
	})
	// the process that had it is gone: nothing of moat in memory
	dropMoatSettings()
	memIn(string(mem), today)
	cache, _ := json.Marshal(map[string]any{"v": 2, "moat": map[string]any{"day": today, "lines": []string{line}}})
	bridgeCacheIn(string(cache))
	for _, censored := range []bool{false, true} {
		m := memSnapshot()
		if censored {
			m.Blocked = map[string]int64{"wifi": today}
		}
		steps := planPass("wifi", m, modeOpts{}, today)
		if len(steps) == 0 || steps[0].Method != "obfs4" || steps[0].Source != "moat" || !steps[0].pinned {
			t.Fatalf("censored %v: first step %+v", censored, steps)
		}
		if len(steps[0].Lines) != 1 || steps[0].Lines[0] != line {
			t.Fatalf("the moat bridge that worked is not the first one tried: %q", steps[0].Lines)
		}
		if steps[0].Limit != lastLimit {
			t.Fatalf("what worked last gets %s, want %s", steps[0].Limit, lastLimit)
		}
	}
}
