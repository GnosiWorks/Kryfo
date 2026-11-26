// SPDX-License-Identifier: GPL-3.0-or-later
package main

import (
	"bytes"
	"encoding/json"
	"net/http"
	"testing"
	"time"
)

type exactAnswer struct {
	code    int
	results []hit
	exact   *hit
	has     bool
}

func searchExact(t *testing.T, c *http.Client, base string, body map[string]string) exactAnswer {
	t.Helper()
	b, _ := json.Marshal(body)
	resp, err := c.Post(base+"/handle/search", "application/json", bytes.NewReader(b))
	if err != nil {
		t.Fatal(err)
	}
	defer resp.Body.Close()
	var raw map[string]json.RawMessage
	_ = json.NewDecoder(resp.Body).Decode(&raw)
	a := exactAnswer{code: resp.StatusCode}
	_ = json.Unmarshal(raw["results"], &a.results)
	if e, ok := raw["exact"]; ok {
		a.has = true
		_ = json.Unmarshal(e, &a.exact)
	}
	return a
}

// an exact name is found listed or not, alone or beside a search; an
// unlisted one gives only its handle and key print; nobody is null; a
// query without exact answers as before, with no exact key
func TestSearchExact(t *testing.T) {
	srv, _ := service(t, newLimiter(1000, 1000))
	c, base := srv.Client(), srv.URL
	quiet, shown := newOwner(t), newOwner(t)
	claim(t, c, base, "marek", quiet)
	claim(t, c, base, "marek_k", shown)
	if out := list(t, c, base, "marek_k", shown, true, "Marek K", time.Now().Unix()); out["ok"] != true {
		t.Fatalf("list: %v", out)
	}

	a := searchExact(t, c, base, map[string]string{"exact": "@Marek"})
	if a.code != 200 || !a.has || a.exact == nil || a.exact.Handle != "marek" {
		t.Fatalf("unlisted exact: %+v", a)
	}
	if a.exact.Name != "" || a.exact.Bio != "" || a.exact.FP != fingerprint(quiet.hexPub()) {
		t.Fatalf("unlisted card says more than handle and print: %+v", a.exact)
	}
	if len(a.results) != 0 {
		t.Fatalf("exact alone browsed: %v", handles(answer{results: a.results}))
	}

	a = searchExact(t, c, base, map[string]string{"q": "mare", "exact": "marek"})
	if a.exact == nil || a.exact.Handle != "marek" {
		t.Fatalf("exact beside a search: %+v", a)
	}
	if got := handles(answer{results: a.results}); len(got) != 1 || got[0] != "marek_k" {
		t.Fatalf("the search still lists only listed names: %v", got)
	}

	a = searchExact(t, c, base, map[string]string{"exact": "marek_k"})
	if a.exact == nil || a.exact.Name != "Marek K" || a.exact.Bio == "" {
		t.Fatalf("listed exact keeps name and bio: %+v", a.exact)
	}

	a = searchExact(t, c, base, map[string]string{"exact": "nobody_here"})
	if a.code != 200 || !a.has || a.exact != nil {
		t.Fatalf("nobody: %+v", a)
	}

	a = searchExact(t, c, base, map[string]string{"q": "mare"})
	if a.code != 200 || a.has {
		t.Fatalf("a plain search grew an exact key: %+v", a)
	}

	for _, bad := range []map[string]string{
		{"exact": "ma"},
		{"exact": "mar%"},
		{"exact": "marek", "q": "m!"},
		{"exact": ""},
	} {
		if a := searchExact(t, c, base, bad); a.code != 400 {
			t.Fatalf("%v: %d", bad, a.code)
		}
	}
}

// an exact ask costs one search token, as a search does
func TestSearchExactLimited(t *testing.T) {
	srv, _ := service(t, newLimiter(0.0001, 1))
	c, base := srv.Client(), srv.URL
	if a := searchExact(t, c, base, map[string]string{"exact": "wren"}); a.code != 200 {
		t.Fatalf("first: %d", a.code)
	}
	if a := searchExact(t, c, base, map[string]string{"exact": "wren"}); a.code != 429 {
		t.Fatalf("second: %d", a.code)
	}
}
