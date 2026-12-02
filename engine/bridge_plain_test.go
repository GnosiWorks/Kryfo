// SPDX-License-Identifier: GPL-3.0-or-later
package main

import (
	"strings"
	"testing"

	"github.com/cretz/bine/torutil"
)

var plainWebtunnel = "webtunnel [2001:db8::1]:443 " + strings.Repeat("B", 40) + " url=https://wt.example.net/x ver=0.0.1"

// bytes no bridge line has: control bytes, and spaces past ascii that
// strings.Fields would read as a gap
var notPlain = []string{"\r", "\n", "\t", "\v", "\f", "\x00", "\x1b", "\x7f", "\u0085", " ", " ", "\xdf"}

// each line with the byte between two words and inside one
func linesWith(bad string) map[string][]string {
	o4 := builtinBundled["obfs4"][0]
	return map[string][]string{
		"obfs4": {
			strings.Replace(tbObfs4, " iat-mode", bad+"iat-mode", 1),
			strings.Replace(tbObfs4, "cert=", "cert="+bad, 1),
			strings.Replace(o4, " cert=", bad+"cert=", 1),
		},
		"webtunnel": {
			strings.Replace(plainWebtunnel, " url=", bad+"url=", 1),
			strings.Replace(plainWebtunnel, "url=https://", "url=https://"+bad, 1),
		},
		vanillaName: {"192.0.2.4:9001" + bad + strings.Repeat("D", 40)},
	}
}

func TestBridgeLineNotPlainRefusedEverywhere(t *testing.T) {
	defer setBridgeLines("", false)
	for _, bad := range notPlain {
		for tr, lines := range linesWith(bad) {
			for _, ln := range lines {
				if _, err := checkBridgeLine(ln); err == nil {
					t.Errorf("checked as good: %q", ln)
				}
				if n, _ := normaliseBridgeLine(ln); n != ln {
					t.Errorf("normalised into another line: %q -> %q", ln, n)
				}
				// a line break in pasted text is a new line, so only the
				// others are checked as one pasted line
				if bad != "\n" {
					if good, _, _ := sortBridgeLines(ln); len(good) != 0 {
						t.Errorf("pasted line taken: %q -> %q", ln, good)
					}
					setBridgeLines(ln, false)
					if got := bridgeLines(); len(got) != 0 {
						t.Errorf("line in use: %q", got)
					}
				}
				if tr != vanillaName {
					if got := moatLines([]string{ln}, tr); len(got) != 0 {
						t.Errorf("moat line taken: %q -> %q", ln, got)
					}
				}
				if tr == "obfs4" {
					if kept, _ := acceptRefreshed(map[string][]string{tr: {ln}}); len(kept[tr]) != 0 {
						t.Errorf("refreshed line taken: %q", ln)
					}
				}
			}
		}
	}
}

// a paste from windows ends each line in \r\n: the lines are taken, and
// what tor gets has no return in it
func TestBridgeLinesCRLFPaste(t *testing.T) {
	defer setBridgeLines("", false)
	raw := tbObfs4 + "\r\n\t" + plainWebtunnel + " \r\n"
	good, bad, _ := sortBridgeLines(raw)
	if len(good) != 2 || len(bad) != 0 {
		t.Fatalf("good %q bad %q", good, bad)
	}
	setBridgeLines(raw, false)
	for _, ln := range torBridgeLines() {
		if !plainBridgeText(ln) {
			t.Errorf("tor would get %q", ln)
		}
		setconfValueRoundTrips(t, ln)
	}
}

// the value bine writes into SETCONF: quoted, one line, and read back by
// tor's rules as the same line
func setconfValueRoundTrips(t *testing.T, ln string) {
	t.Helper()
	q := torutil.EscapeSimpleQuotedStringIfNeeded(ln)
	if strings.Contains(ln, " ") && !strings.HasPrefix(q, `"`) {
		t.Fatalf("a line with spaces went into SETCONF unquoted: %q", q)
	}
	if !plainBridgeText(q) {
		t.Fatalf("SETCONF value is not plain ascii: %q", q)
	}
	back, err := torutil.UnescapeSimpleQuotedStringIfNeeded(q)
	if err != nil || back != ln {
		t.Fatalf("SETCONF value reads back as %q (%v), want %q", back, err, ln)
	}
}
