// SPDX-License-Identifier: GPL-3.0-or-later
package main

// which names a new claim may take. a name already held stays with its key
// whatever its length or its words: that key still repoints, lists and
// releases it. only a claim of a name nobody holds is checked here, and a
// refusal reads exactly as a taken name does.
//
// the words come from two places: the few below, and a longer list kept on
// the server only (HANDLE_NAMES, by default <HANDLE_DIR>/reserved.txt, one
// word a line, # for a comment), read at start and again on SIGHUP. that
// list is not in this repo. without it the words below are used alone.

import (
	"bufio"
	"bytes"
	"encoding/json"
	"fmt"
	"io"
	"log"
	"os"
	"os/signal"
	"path/filepath"
	"strings"
	"sync/atomic"
	"syscall"
)

// the shortest name a new claim takes
const newMin = 5

// what a claim nobody may take is told: the same as a name someone holds
const takenMsg = "that handle is taken"

// names that would let someone pose as us, or that collide with paths we
// might want later
var builtinWords = []string{
	"admin", "kryfo", "support", "help", "root", "system", "official", "team",
	"security", "abuse", "handle", "api", "well", "static", "assets", "about",
}

// a word that goes first or last, behind or before an underscore, to pass a
// name off as ours: official_x, x_official, support_x, admin_x
var (
	headWords = []string{"official", "support", "admin"}
	tailWords = []string{"official"}
)

// the built-in words a name may not take with digits after them either:
// support42 passes for us as well as support does
var builtinStrict = []string{
	"admin", "kryfo", "support", "official", "security", "abuse", "root", "system",
}

// the words in use, in their folded form (fold), and those of them that
// digits after do not free (a line marked + in the file: brands, ours)
var (
	words  atomic.Pointer[map[string]bool]
	strict atomic.Pointer[map[string]bool]
)

func init() { setWords(nil) }

// the built-in words and the given ones, folded. a given word marked +
// also takes the names made of it and digits
func setWords(extra []string) int {
	m := make(map[string]bool, len(builtinWords)+len(extra))
	st := make(map[string]bool, len(builtinStrict))
	add := func(w string, hard bool) {
		if f := strings.ReplaceAll(fold(w), "_", ""); f != "" {
			m[f] = true
			if hard {
				st[f] = true
			}
		}
	}
	for _, w := range builtinWords {
		add(w, false)
	}
	for _, w := range builtinStrict {
		add(w, true)
	}
	for _, w := range extra {
		hard := strings.HasPrefix(w, "+")
		add(strings.TrimPrefix(w, "+"), hard)
	}
	words.Store(&m)
	strict.Store(&st)
	return len(m)
}

// digits read as the letters they stand in for, and 1, i and l as one, so
// a name and its look-alikes fold the same. underscores stay
func fold(s string) string {
	b := []byte(strings.ToLower(s))
	for i, c := range b {
		switch c {
		case '0':
			b[i] = 'o'
		case '1', 'i':
			b[i] = 'l'
		case '3':
			b[i] = 'e'
		case '4':
			b[i] = 'a'
		case '5':
			b[i] = 's'
		case '7':
			b[i] = 't'
		}
	}
	return string(b)
}

// whether a claim may take h when nobody holds it
func newNameOK(h string) bool {
	if len(h) < newMin || !handleOK.MatchString(h) {
		return false
	}
	f := fold(h)
	bare := strings.ReplaceAll(f, "_", "")
	m := *words.Load()
	if m[bare] || strings.Contains(bare, fold("kryfo")) {
		return false
	}
	// digits after a brand or one of ours: the word before them, folded
	if core := strings.TrimRight(h, "0123456789_"); core != h && core != "" {
		if (*strict.Load())[strings.ReplaceAll(fold(core), "_", "")] {
			return false
		}
	}
	var parts []string
	for _, p := range strings.Split(f, "_") {
		if p != "" {
			parts = append(parts, p)
		}
	}
	if len(parts) > 1 {
		for _, w := range headWords {
			if parts[0] == fold(w) {
				return false
			}
		}
		for _, w := range tailWords {
			if parts[len(parts)-1] == fold(w) {
				return false
			}
		}
	}
	return true
}

// the words file's path: HANDLE_NAMES, or reserved.txt in the store's folder
func namesPath(dir string) string {
	if p := os.Getenv("HANDLE_NAMES"); p != "" {
		return p
	}
	return filepath.Join(dir, "reserved.txt")
}

// the words in a file, one a line, + in front for a brand or one of ours.
// a line that is not a name is skipped
func readWords(path string) ([]string, error) {
	b, err := os.ReadFile(path)
	if err != nil {
		return nil, err
	}
	var out []string
	sc := bufio.NewScanner(bytes.NewReader(b))
	for sc.Scan() {
		w := strings.ToLower(strings.TrimSpace(sc.Text()))
		if w == "" || strings.HasPrefix(w, "#") || len(w) > 40 {
			continue
		}
		ok := true
		for i := 0; i < len(w); i++ {
			if i == 0 && w[i] == '+' && len(w) > 1 {
				continue
			}
			if c := w[i]; !(c >= 'a' && c <= 'z' || c >= '0' && c <= '9' || c == '_') {
				ok = false
				break
			}
		}
		if ok {
			out = append(out, w)
		}
	}
	return out, sc.Err()
}

// reads the file into use. one that is missing or cannot be read leaves the
// built-in words alone. the line says a count, never a word or why
func loadWords(path string) int {
	extra, err := readWords(path)
	if err != nil {
		n := setWords(nil)
		log.Printf("handles: %d words (built in only)", n)
		return n
	}
	n := setWords(extra)
	log.Printf("handles: %d words", n)
	return n
}

// reads the file again on every SIGHUP. the signal is taken before this
// returns, so a SIGHUP right after cannot stop the registry
func watchWords(path string) {
	c := make(chan os.Signal, 1)
	signal.Notify(c, syscall.SIGHUP)
	go func() {
		for range c {
			loadWords(path)
		}
	}()
}

// a pre-deploy count over the live file: how many held names a new claim
// could not take today (they stay with their keys). counts only, never a
// name:
//
//	handle -check-names /opt/kryfo-handles/handles.json /opt/kryfo-handles/reserved.txt
func checkNames(out io.Writer, store, list string) int {
	b, err := os.ReadFile(store)
	if err != nil {
		fmt.Fprintln(os.Stderr, "cannot read the store")
		return 2
	}
	var all map[string]entry
	if err := json.Unmarshal(b, &all); err != nil {
		fmt.Fprintln(os.Stderr, "cannot parse the store")
		return 2
	}
	extra, err := readWords(list)
	if err != nil {
		fmt.Fprintln(os.Stderr, "cannot read the words file")
		return 2
	}
	n := setWords(extra)
	short, other := 0, 0
	for h := range all {
		switch {
		case len(h) < newMin:
			short++
		case !newNameOK(h):
			other++
		}
	}
	fmt.Fprintf(out, "%d words; %d handles; kept with their keys: %d under %d characters, %d by the words\n",
		n, len(all), short, newMin, other)
	return 0
}
