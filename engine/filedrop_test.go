// SPDX-License-Identifier: GPL-3.0-or-later
package main

import (
	"bytes"
	"context"
	"crypto/rand"
	"encoding/json"
	"fmt"
	"io"
	"net"
	"net/http"
	"net/http/httptest"
	"os"
	"path/filepath"
	"sort"
	"strconv"
	"strings"
	"sync"
	"sync/atomic"
	"testing"
	"time"
)

// a stand-in for server/files: the same paths and words, the parts kept in
// memory, and ways to make it fail
type fakeFiles struct {
	mu    sync.Mutex
	files map[string]*fakeFile
	// what it refuses /new with, when set
	refuse string
	// parts to answer 503 before taking one
	failParts atomic.Int32
	// a download cut after this many bytes, once
	cutAfter atomic.Int64
	puts     atomic.Int32
	gets     atomic.Int32
	ranges   []string
	news     []map[string]any
	// parts it forgets once, to make an end name what it lacks
	forget atomic.Int32
	// what it answers /new with for a file every recipient has
	goneIDs map[string]bool
	// the bits a new file needs, as the service would say, and whether it
	// asks one more each time
	bits      int
	raiseLeft int
	// parts to answer busy, as for a writer still on the file
	busyParts atomic.Int32
	gots      []string
	drops     []string
}

type fakeFile struct {
	size  int64
	parts map[int][]byte
	ended bool
	own   string
	got   []string
}

func newFakeFiles(t *testing.T) (*fakeFiles, *httptest.Server) {
	f := &fakeFiles{files: map[string]*fakeFile{}, goneIDs: map[string]bool{}, bits: 4}
	mux := http.NewServeMux()
	word := func(w http.ResponseWriter, code int, e string) {
		w.WriteHeader(code)
		fmt.Fprintf(w, `{"e":%q}`, e)
	}
	mux.HandleFunc("POST /files/new", func(w http.ResponseWriter, r *http.Request) {
		var m map[string]any
		_ = json.NewDecoder(r.Body).Decode(&m)
		f.mu.Lock()
		defer f.mu.Unlock()
		f.news = append(f.news, m)
		if f.refuse != "" {
			word(w, 507, f.refuse)
			return
		}
		id := m["id"].(string)
		size := int64(m["size"].(float64))
		if f.goneIDs[id] {
			json.NewEncoder(w).Encode(map[string]any{"have": []int{}, "gone": true})
			return
		}
		ff := f.files[id]
		// no work is asked for again every time, so the tests know the count
		pow := uint64(m["pow"].(float64))
		// asks once more of work that would have done
		raised := ff == nil && pow != 0 && f.raiseLeft > 0
		if raised {
			f.raiseLeft--
			f.bits++
		}
		if ff == nil && (raised || pow == 0 || !dropPowHolds(id, size, pow, f.bits)) {
			w.WriteHeader(429)
			fmt.Fprintf(w, `{"e":"work","bits":%d}`, f.bits)
			return
		}
		if ff == nil {
			got := []string{}
			for _, g := range m["got"].([]any) {
				got = append(got, g.(string))
			}
			ff = &fakeFile{size: int64(m["size"].(float64)), parts: map[int][]byte{}, own: m["own"].(string), got: got}
			f.files[id] = ff
		}
		have := []int{}
		for n := range ff.parts {
			have = append(have, n)
		}
		json.NewEncoder(w).Encode(map[string]any{"have": have, "end": ff.ended, "part": dropPart})
	})
	mux.HandleFunc("PUT /files/{id}/{n}", func(w http.ResponseWriter, r *http.Request) {
		f.puts.Add(1)
		if f.busyParts.Add(-1) >= 0 {
			io.Copy(io.Discard, r.Body)
			word(w, 503, "busy")
			return
		}
		if f.failParts.Add(-1) >= 0 {
			io.Copy(io.Discard, r.Body)
			w.WriteHeader(503)
			return
		}
		n, _ := strconv.Atoi(r.PathValue("n"))
		b, _ := io.ReadAll(r.Body)
		f.mu.Lock()
		defer f.mu.Unlock()
		ff := f.files[r.PathValue("id")]
		if ff == nil {
			word(w, 404, "gone")
			return
		}
		if sha256Hex(r.Header.Get(dropOwnHeader)) != ff.own {
			word(w, 403, "denied")
			return
		}
		if f.forget.Add(-1) >= 0 {
			// taken and lost: the end names it
			w.Write([]byte(`{"ok":true}`))
			return
		}
		ff.parts[n] = b
		w.Write([]byte(`{"ok":true}`))
	})
	mux.HandleFunc("POST /files/{id}/end", func(w http.ResponseWriter, r *http.Request) {
		f.mu.Lock()
		defer f.mu.Unlock()
		ff := f.files[r.PathValue("id")]
		if sha256Hex(r.Header.Get(dropOwnHeader)) != ff.own {
			word(w, 403, "denied")
			return
		}
		var n int64
		have := []int{}
		for k, p := range ff.parts {
			n += int64(len(p))
			have = append(have, k)
		}
		if n != ff.size {
			w.WriteHeader(409)
			json.NewEncoder(w).Encode(map[string]any{"e": "clash", "have": have})
			return
		}
		ff.ended = true
		w.Write([]byte(`{"ok":true}`))
	})
	mux.HandleFunc("GET /files/{id}", func(w http.ResponseWriter, r *http.Request) {
		f.gets.Add(1)
		f.mu.Lock()
		ff := f.files[r.PathValue("id")]
		f.ranges = append(f.ranges, r.Header.Get("Range"))
		f.mu.Unlock()
		if ff == nil || !ff.ended {
			word(w, 404, "gone")
			return
		}
		named := false
		for _, g := range ff.got {
			named = named || g == sha256Hex(r.Header.Get(dropTokenHeader))
		}
		if !named {
			word(w, 403, "denied")
			return
		}
		var all []byte
		for n := 0; n < len(ff.parts); n++ {
			all = append(all, ff.parts[n]...)
		}
		if cut := f.cutAfter.Swap(0); cut > 0 {
			// a circuit that dies part way
			from := int64(0)
			if rg := r.Header.Get("Range"); rg != "" {
				fmt.Sscanf(rg, "bytes=%d-", &from)
			}
			w.Header().Set("Content-Length", strconv.FormatInt(int64(len(all))-from, 10))
			if from > 0 {
				w.WriteHeader(206)
			}
			w.Write(all[from : from+cut])
			panic(http.ErrAbortHandler)
		}
		http.ServeContent(w, r, "", time.Time{}, bytes.NewReader(all))
	})
	mux.HandleFunc("POST /files/{id}/got", func(w http.ResponseWriter, r *http.Request) {
		var m map[string]string
		_ = json.NewDecoder(r.Body).Decode(&m)
		f.mu.Lock()
		defer f.mu.Unlock()
		f.gots = append(f.gots, m["t"])
		if f.files[r.PathValue("id")] == nil {
			word(w, 404, "gone")
			return
		}
		w.Write([]byte(`{"left":0}`))
	})
	mux.HandleFunc("POST /files/{id}/drop", func(w http.ResponseWriter, r *http.Request) {
		var m map[string]string
		_ = json.NewDecoder(r.Body).Decode(&m)
		f.mu.Lock()
		defer f.mu.Unlock()
		f.drops = append(f.drops, m["t"])
		ff := f.files[r.PathValue("id")]
		if ff == nil {
			word(w, 404, "gone")
			return
		}
		if sha256Hex(m["t"]) != ff.own {
			word(w, 403, "denied")
			return
		}
		delete(f.files, r.PathValue("id"))
		w.Write([]byte(`{"ok":true}`))
	})
	srv := httptest.NewServer(mux)
	t.Cleanup(srv.Close)
	return f, srv
}

// the engine pointed at the stand-in, dialing straight to it, with a
// secret of the test's own
func dropRig(t *testing.T) (*fakeFiles, *[]string) {
	t.Helper()
	f, srv := newFakeFiles(t)
	oldHosts, oldDial, oldSecret, oldPause := dropHosts, dropDial, dropSecret, dropPause
	lanes := &[]string{}
	var lanesMu sync.Mutex
	dropHosts = map[string]string{"f1": srv.URL}
	dropDial = func(lane string) (dialFn, error) {
		lanesMu.Lock()
		*lanes = append(*lanes, lane)
		lanesMu.Unlock()
		return (&net.Dialer{}).DialContext, nil
	}
	secret := make([]byte, 32)
	rand.Read(secret)
	// a fresh copy each time, as the real one: its caller clears it
	dropSecret = func() ([]byte, error) { return bytes.Clone(secret), nil }
	dropPause = 10 * time.Millisecond
	t.Cleanup(func() {
		dropHosts, dropDial, dropSecret, dropPause = oldHosts, oldDial, oldSecret, oldPause
	})
	return f, lanes
}

func writeRandom(t *testing.T, n int) (string, []byte) {
	t.Helper()
	b := make([]byte, n)
	rand.Read(b)
	p := filepath.Join(t.TempDir(), "file.bin")
	if err := os.WriteFile(p, b, 0o600); err != nil {
		t.Fatal(err)
	}
	return p, b
}

func sendJob(path, uid string, members ...string) string {
	b, _ := json.Marshal(dropSendJob{Path: path, UID: uid, Members: members, Host: "f1"})
	return string(b)
}

func mustSend(t *testing.T, job string) dropSent {
	t.Helper()
	out := dropSend(job)
	var s dropSent
	if err := json.Unmarshal([]byte(out), &s); err != nil {
		t.Fatalf("send: %s", out)
	}
	return s
}

// the fetch as the first member it was sent to makes it
func fetchJob(s dropSent, path string) string {
	tok := ""
	for _, t := range s.Tokens {
		if tok == "" || t < tok {
			tok = t
		}
	}
	b, _ := json.Marshal(dropFetchJob{Host: "f1", ID: s.ID, Key: s.Key, Size: s.Size, Chunks: s.Chunks, Path: path, Token: tok, Sum: s.Sum})
	return string(b)
}

// a file of a little over two parts goes up sealed and comes down whole,
// each on a lane of its own file
func TestDropSendAndFetch(t *testing.T) {
	f, lanes := dropRig(t)
	path, plain := writeRandom(t, 2*80*dropChunk+12345)
	s := mustSend(t, sendJob(path, "uid1", "alice"))
	if s.Size != int64(len(plain)) || s.Chunks != dropPadChunks(161) || len(s.Tokens) != 1 || !s.Sent || len(s.Sum) != 64 {
		t.Fatalf("sent %+v", s)
	}
	stored := f.files[s.ID]
	var all []byte
	for n := 0; n < len(stored.parts); n++ {
		all = append(all, stored.parts[n]...)
	}
	if int64(len(all)) != int64(s.Chunks)*dropSealed {
		t.Fatalf("stored %d bytes", len(all))
	}
	if bytes.Contains(all, plain[:64]) {
		t.Fatal("the service holds plain bytes")
	}
	if got := stored.got[0]; got != sha256Hex(s.Tokens["alice"]) {
		t.Fatal("the service was not given the hash of the token")
	}
	out := filepath.Join(t.TempDir(), "got.bin")
	if r := dropFetch(fetchJob(s, out)); r != "ok" {
		t.Fatalf("fetch: %s", r)
	}
	back, _ := os.ReadFile(out)
	if !bytes.Equal(back, plain) {
		t.Fatal("the file came back different")
	}
	if _, err := os.Stat(out + ".part"); !os.IsNotExist(err) {
		t.Fatal("the sealed bytes stayed")
	}
	for _, l := range *lanes {
		if l != "files:"+s.ID {
			t.Fatalf("a transfer on lane %q", l)
		}
	}
}

// the same message and file give the same values; another message or a
// changed file gives others
func TestDropValuesStable(t *testing.T) {
	dropRig(t)
	path, _ := writeRandom(t, 1000)
	a, _, _, _ := dropValuesFor(path, "u")
	b, _, _, _ := dropValuesFor(path, "u")
	c, _, _, _ := dropValuesFor(path, "v")
	if a.id != b.id || string(a.key) != string(b.key) || a.token("m") != b.token("m") {
		t.Fatal("the values moved between sends")
	}
	if a.id == c.id || a.token("m") == a.token("n") {
		t.Fatal("two messages or two members share values")
	}
	os.WriteFile(path, []byte("other bytes"), 0o600)
	d, _, _, _ := dropValuesFor(path, "u")
	if d.id == a.id || string(d.key) == string(a.key) {
		t.Fatal("other bytes under the old key")
	}
}

// a send cut off asks again and sends only the parts still missing
func TestDropSendResumes(t *testing.T) {
	f, _ := dropRig(t)
	path, _ := writeRandom(t, 3*80*dropChunk)
	v, _, _, _ := dropValuesFor(path, "uid2")
	// the first go dies on its second part with every try used
	f.failParts.Store(1 + int32(dropTries))
	if r := dropSend(sendJob(path, "uid2", "bob")); r != "error: net" {
		t.Fatalf("first go: %s", r)
	}
	before := len(f.files[v.id].parts)
	if before != 0 && before != 1 {
		t.Fatalf("%d parts in after the first go", before)
	}
	f.puts.Store(0)
	f.failParts.Store(0)
	s := mustSend(t, sendJob(path, "uid2", "bob"))
	if int(f.puts.Load()) != 3-before {
		t.Fatalf("%d parts sent again, want %d", f.puts.Load(), 3-before)
	}
	if s.ID != v.id {
		t.Fatal("the second go is another file")
	}
	// one part refused once is tried again inside the same go
	path2, _ := writeRandom(t, 1000)
	f.failParts.Store(1)
	mustSend(t, sendJob(path2, "uid3", "bob"))
}

// a download cut off goes on from the chunks it has, by range
func TestDropFetchResumes(t *testing.T) {
	f, _ := dropRig(t)
	path, plain := writeRandom(t, 200*dropChunk+77)
	s := mustSend(t, sendJob(path, "uid4", "carol"))
	f.cutAfter.Store(50*dropSealed + 1000)
	oldTries := dropTries
	dropTries = 1
	out := filepath.Join(t.TempDir(), "got.bin")
	if r := dropFetch(fetchJob(s, out)); r != "error: net" {
		t.Fatalf("cut: %s", r)
	}
	dropTries = oldTries
	if st, err := os.Stat(out + ".part"); err != nil || st.Size() < 50*dropSealed {
		t.Fatalf("the sealed bytes did not stay: %v", err)
	}
	if _, err := os.Stat(out); !os.IsNotExist(err) {
		t.Fatal("a half file is in place")
	}
	if r := dropFetch(fetchJob(s, out)); r != "ok" {
		t.Fatalf("again: %s", r)
	}
	last := f.ranges[len(f.ranges)-1]
	if last != fmt.Sprintf("bytes=%d-", 50*dropSealed) {
		t.Fatalf("went on with %q", last)
	}
	back, _ := os.ReadFile(out)
	if !bytes.Equal(back, plain) {
		t.Fatal("the resumed file is different")
	}
}

// a wrong key, a changed byte or a wrong size never makes a file
func TestDropFetchRefusesWhatDoesNotOpen(t *testing.T) {
	f, _ := dropRig(t)
	path, _ := writeRandom(t, 5000)
	s := mustSend(t, sendJob(path, "uid5", "dan"))
	out := filepath.Join(t.TempDir(), "got.bin")
	wrong := s
	wrong.Key = strings.Repeat("ab", 32)
	if r := dropFetch(fetchJob(wrong, out)); r != "error: bad" {
		t.Fatalf("wrong key: %s", r)
	}
	short := s
	short.Size = 100
	if r := dropFetch(fetchJob(short, out)); r != "error: bad" {
		t.Fatalf("a shorter size: %s", r)
	}
	f.mu.Lock()
	f.files[s.ID].parts[0][10] ^= 1
	f.mu.Unlock()
	if r := dropFetch(fetchJob(s, out)); r != "error: bad" {
		t.Fatalf("a changed byte: %s", r)
	}
	for _, p := range []string{out, out + ".part", out + ".open"} {
		if _, err := os.Stat(p); !os.IsNotExist(err) {
			t.Fatalf("%s left behind", p)
		}
	}
	gone := s
	gone.ID = strings.Repeat("0", 32)
	if r := dropFetch(fetchJob(gone, out)); r != "error: gone" {
		t.Fatalf("a file not there: %s", r)
	}
}

// a sealed file past its end holds filler that opens to zeros only
func TestDropFillerMustBeZeros(t *testing.T) {
	v := dropDerive([]byte("k"), "u", []byte("s"))
	a, _ := dropAEAD(v.key)
	chunks := dropPadChunks(17)
	f, err := os.CreateTemp(t.TempDir(), "sealed")
	if err != nil {
		t.Fatal(err)
	}
	for i := 0; i < chunks; i++ {
		plain := make([]byte, dropChunk)
		if i == chunks-1 {
			plain[0] = 1
		}
		f.Write(a.Seal(nil, dropNonce(i), plain, dropAAD(chunks)))
	}
	job := dropFetchJob{Size: 17 * dropChunk, Chunks: chunks, Path: filepath.Join(t.TempDir(), "x")}
	if _, w := dropOpenInto(f, a, job, make([]byte, 32)); w != "bad" {
		t.Fatalf("filler with a byte in it: %q", w)
	}
}

// the service's words come back as the engine's, and none is tried again
// at once
func TestDropSendWords(t *testing.T) {
	f, _ := dropRig(t)
	path, _ := writeRandom(t, 1000)
	for _, w := range []string{"full", "limit", "busy", "big"} {
		f.refuse = w
		n := len(f.news)
		if r := dropSend(sendJob(path, "uid6", "eve")); r != "error: "+w {
			t.Fatalf("%s: %s", w, r)
		}
		if len(f.news) != n+1 {
			t.Fatalf("%s was asked %d times", w, len(f.news)-n)
		}
	}
	f.refuse = ""
	if r := dropSend(sendJob(path, "uid6")); r != "error: bad" {
		t.Fatalf("no recipients: %s", r)
	}
	bad := strings.Replace(sendJob(path, "uid6", "eve"), `"f1"`, `"evil"`, 1)
	if r := dropSend(bad); r != "error: bad" {
		t.Fatalf("a host the app does not know: %s", r)
	}
	if r := dropFetch(strings.Replace(fetchJob(dropSent{ID: strings.Repeat("a", 32), Key: strings.Repeat("a", 64), Size: 10, Chunks: 1}, "/tmp/x"), `"f1"`, `"https://evil"`, 1)); r != "error: bad" {
		t.Fatalf("a fetch from a url: %s", r)
	}
}

// a group's file names every member's token, and each member says got with
// its own
func TestDropGroupTokensAndGot(t *testing.T) {
	f, _ := dropRig(t)
	path, _ := writeRandom(t, 1000)
	s := mustSend(t, sendJob(path, "uid7", "a", "b", "c"))
	if len(f.files[s.ID].got) != 3 {
		t.Fatal("not every member's token")
	}
	if r := dropGot("f1", s.ID, s.Tokens["b"]); r != "ok" {
		t.Fatalf("got: %s", r)
	}
	if f.gots[0] != s.Tokens["b"] {
		t.Fatal("got sent another token")
	}
	if r := dropGot("f1", strings.Repeat("1", 32), s.Tokens["b"]); r != "ok" {
		t.Fatalf("got for a file already gone: %s", r)
	}
	if r := dropGot("f1", "../x", s.Tokens["b"]); r != "error: bad" {
		t.Fatalf("a bad id: %s", r)
	}
}

// the sender takes a file back with its own token, made again from the file
func TestDropTakeBack(t *testing.T) {
	f, _ := dropRig(t)
	path, _ := writeRandom(t, 1000)
	s := mustSend(t, sendJob(path, "uid8", "a"))
	if r := dropDrop(sendJob(path, "uid8", "a")); r != "ok" {
		t.Fatalf("drop: %s", r)
	}
	if f.files[s.ID] != nil {
		t.Fatal("the file stayed")
	}
	if r := dropDrop(sendJob(path, "uid8", "a")); r != "ok" {
		t.Fatalf("drop again: %s", r)
	}
	// by the values alone, read while the file was there
	s = mustSend(t, sendJob(path, "uid8b", "a"))
	var vals map[string]string
	json.Unmarshal([]byte(dropValuesJSON(sendJob(path, "uid8b"))), &vals)
	os.Remove(path)
	b, _ := json.Marshal(dropSendJob{Host: "f1", ID: vals["id"], Own: vals["own"]})
	if r := dropDrop(string(b)); r != "ok" || f.files[s.ID] != nil {
		t.Fatalf("drop by values: %s", r)
	}
}

// a cancel stops a send part way and takes back what went up
func TestDropCancel(t *testing.T) {
	f, _ := dropRig(t)
	path, _ := writeRandom(t, 6*80*dropChunk)
	v, _, _, _ := dropValuesFor(path, "uid9")
	f.failParts.Store(1000)
	dropPause = 200 * time.Millisecond
	done := make(chan string, 1)
	go func() { done <- dropSend(sendJob(path, "uid9", "a")) }()
	deadline := time.Now().Add(5 * time.Second)
	for dropProgress("s:uid9") == "" && time.Now().Before(deadline) {
		time.Sleep(5 * time.Millisecond)
	}
	if p := dropProgress("s:uid9"); !strings.Contains(p, " "+fmt.Sprint(int64(dropPadChunks(480))*dropSealed)+" ") {
		t.Fatalf("progress %q", p)
	}
	dropCancel("s:uid9")
	select {
	case r := <-done:
		if r != "error: cancelled" {
			t.Fatalf("cancelled send: %s", r)
		}
	case <-time.After(5 * time.Second):
		t.Fatal("the cancel did not stop the send")
	}
	if len(f.drops) != 1 || f.files[v.id] != nil {
		t.Fatal("what went up was not taken back")
	}
	if dropProgress("s:uid9") != "" {
		t.Fatal("a finished send still shows progress")
	}
}

// two uploads of one sender carry nothing in common the service can see:
// no key, no day, nothing but their own values
func TestDropUploadsShareNothing(t *testing.T) {
	f, _ := dropRig(t)
	p1, _ := writeRandom(t, 1000)
	p2, _ := writeRandom(t, 1000)
	mustSend(t, sendJob(p1, "uid-a", "alice"))
	mustSend(t, sendJob(p2, "uid-b", "alice"))
	// each asks first with no work, as every phone does, then with the
	// work the service asked
	if len(f.news) != 4 || f.news[0]["pow"].(float64) != 0 || f.news[2]["pow"].(float64) != 0 {
		t.Fatalf("%d begins", len(f.news))
	}
	a, b := f.news[1], f.news[3]
	keys := []string{}
	for k := range a {
		keys = append(keys, k)
		// the nonce is a count from 1 up, so two cheap works often stop at
		// the same number. it ties nothing: the work it proves is over the
		// file's own id and size, checked below
		if k != "size" && k != "pow" && fmt.Sprint(a[k]) == fmt.Sprint(b[k]) {
			t.Fatalf("both uploads carry the same %s", k)
		}
	}
	for _, m := range []map[string]any{a, b} {
		size := int64(m["size"].(float64))
		if !dropPowHolds(m["id"].(string), size, uint64(m["pow"].(float64)), f.bits) {
			t.Fatal("the work is not over the file's own id and size")
		}
	}
	sort.Strings(keys)
	if fmt.Sprint(keys) != "[got id own pow size]" {
		t.Fatalf("an upload says %v", keys)
	}
}

// an end that names a part the service lacks gets that part again
func TestDropEndNamesWhatIsMissing(t *testing.T) {
	f, _ := dropRig(t)
	path, plain := writeRandom(t, 2*80*dropChunk)
	f.forget.Store(1)
	s := mustSend(t, sendJob(path, "uid-c", "a"))
	if f.puts.Load() != 3 {
		t.Fatalf("%d parts sent, want the lost one again", f.puts.Load())
	}
	out := filepath.Join(t.TempDir(), "x")
	if r := dropFetch(fetchJob(s, out)); r != "ok" {
		t.Fatalf("fetch: %s", r)
	}
	back, _ := os.ReadFile(out)
	if !bytes.Equal(back, plain) {
		t.Fatal("different bytes")
	}
}

// a file every recipient already has is not sent again
func TestDropNoUploadAfterGot(t *testing.T) {
	f, _ := dropRig(t)
	path, _ := writeRandom(t, 3*80*dropChunk)
	v, _, _, _ := dropValuesFor(path, "uid-d")
	f.goneIDs[v.id] = true
	s := mustSend(t, sendJob(path, "uid-d", "a"))
	if f.puts.Load() != 0 || s.ID != v.id || s.Sent {
		t.Fatalf("%d parts sent for a file every recipient has", f.puts.Load())
	}
}

// a chunk on disk that a power cut left unwritten is fetched again, not
// the end of the file
func TestDropBadChunkOnDiskFetchedAgain(t *testing.T) {
	f, _ := dropRig(t)
	path, plain := writeRandom(t, 100*dropChunk)
	s := mustSend(t, sendJob(path, "uid-e", "a"))
	out := filepath.Join(t.TempDir(), "got.bin")
	// a .part as a cut left it: its length all there, chunk 40 zeros
	sealed := int64(s.Chunks) * dropSealed
	var all []byte
	for n := 0; n < len(f.files[s.ID].parts); n++ {
		all = append(all, f.files[s.ID].parts[n]...)
	}
	part := append([]byte(nil), all[:sealed]...)
	clear(part[40*dropSealed : 41*dropSealed])
	os.WriteFile(out+".part", part, 0o600)
	if r := dropFetch(fetchJob(s, out)); r != "ok" {
		t.Fatalf("fetch: %s", r)
	}
	back, _ := os.ReadFile(out)
	if !bytes.Equal(back, plain) {
		t.Fatal("the file came back different")
	}
	if last := f.ranges[len(f.ranges)-1]; last != fmt.Sprintf("bytes=%d-", 40*dropSealed) {
		t.Fatalf("fetched again from %q", last)
	}
}

// every chunk opens but the bytes are not the ones the sender read
func TestDropHashMustMatch(t *testing.T) {
	dropRig(t)
	path, _ := writeRandom(t, 5000)
	s := mustSend(t, sendJob(path, "uid-f", "a"))
	s.Sum = strings.Repeat("00", 32)
	out := filepath.Join(t.TempDir(), "got.bin")
	if r := dropFetch(fetchJob(s, out)); r != "error: bad" {
		t.Fatalf("a hash that does not match: %s", r)
	}
	if _, err := os.Stat(out); !os.IsNotExist(err) {
		t.Fatal("a file that is not the sender's is in place")
	}
}

// a download asks with the recipient's token: none, or another, is refused
func TestDropFetchNeedsItsToken(t *testing.T) {
	dropRig(t)
	path, _ := writeRandom(t, 5000)
	s := mustSend(t, sendJob(path, "uid-g", "a"))
	var job dropFetchJob
	json.Unmarshal([]byte(fetchJob(s, filepath.Join(t.TempDir(), "x"))), &job)
	job.Token = strings.Repeat("ab", 32)
	b, _ := json.Marshal(job)
	if r := dropFetch(string(b)); r != "error: denied" {
		t.Fatalf("another token: %s", r)
	}
	job.Token = ""
	b, _ = json.Marshal(job)
	if r := dropFetch(string(b)); r != "error: bad" {
		t.Fatalf("no token: %s", r)
	}
}

// with hidden chats closed: the sealed bytes come and stay sealed, and the
// fetch once they open goes on from them with no download
func TestDropBlindFetchThenOpen(t *testing.T) {
	f, _ := dropRig(t)
	path, plain := writeRandom(t, 3*dropChunk+5)
	s := mustSend(t, sendJob(path, "uid-h", "a"))
	out := filepath.Join(t.TempDir(), "got.bin")
	var job dropFetchJob
	json.Unmarshal([]byte(fetchJob(s, out)), &job)
	job.Key, job.Sum, job.Blind = "", "", true
	b, _ := json.Marshal(job)
	if r := dropFetch(string(b)); r != "held" {
		t.Fatalf("blind: %s", r)
	}
	if _, err := os.Stat(out); !os.IsNotExist(err) {
		t.Fatal("a blind fetch opened the file")
	}
	held, _ := os.ReadFile(out + ".part")
	if bytes.Contains(held, plain[:32]) {
		t.Fatal("the held bytes are not sealed")
	}
	gets := f.gets.Load()
	if r := dropFetch(fetchJob(s, out)); r != "ok" {
		t.Fatalf("open: %s", r)
	}
	if f.gets.Load() != gets {
		t.Fatal("the open downloaded again")
	}
	back, _ := os.ReadFile(out)
	if !bytes.Equal(back, plain) {
		t.Fatal("different bytes")
	}
}

// a transfer's lane goes with it: no name a file is kept
func TestDropLaneGoes(t *testing.T) {
	_, lanes := dropRig(t)
	path, _ := writeRandom(t, 1000)
	s := mustSend(t, sendJob(path, "uid-i", "a"))
	dropFetch(fetchJob(s, filepath.Join(t.TempDir(), "x")))
	if len(*lanes) == 0 {
		t.Fatal("no lane dialed")
	}
	laneMu.Lock()
	_, kept := laneNames["files:"+s.ID]
	laneMu.Unlock()
	if kept {
		t.Fatal("the file's lane name stayed")
	}
}

// the service says the work a new file needs; the engine does it, keeps
// it, and a send that goes on asks with no work at all
func TestDropWorkAskedAndKept(t *testing.T) {
	f, _ := dropRig(t)
	f.bits = 8
	path, _ := writeRandom(t, 3*80*dropChunk)
	f.failParts.Store(int32(dropTries) + 1)
	if r := dropSend(sendJob(path, "uid-w", "a")); r != "error: net" {
		t.Fatalf("first go: %s", r)
	}
	if len(f.news) != 2 || f.news[0]["pow"].(float64) != 0 {
		t.Fatalf("begins: %v", f.news)
	}
	v, _, _, _ := dropValuesFor(path, "uid-w")
	if !dropPowHolds(v.id, int64(dropPadChunks(240))*dropSealed, uint64(f.news[1]["pow"].(float64)), 8) {
		t.Fatal("the work asked was not done")
	}
	// again: the service holds it, and the kept work is sent with no
	// grinding and no second ask
	f.failParts.Store(0)
	n := len(f.news)
	mustSend(t, sendJob(path, "uid-w", "a"))
	if len(f.news) != n+1 {
		t.Fatalf("%d begins for a send that goes on", len(f.news)-n)
	}
	// a service that asks past what a phone grinds is busy for now
	f.bits = dropPowMost + 1
	other, _ := writeRandom(t, 1000)
	if r := dropSend(sendJob(other, "uid-x", "a")); r != "error: busy" {
		t.Fatalf("past the most work: %s", r)
	}
	if p := dropProgress("s:none"); p != "" {
		t.Fatalf("progress of nothing: %q", p)
	}
}

// the work has a time budget: past it the send is busy, not a phone's
// cores ground for an hour
func TestDropWorkHasATimeBudget(t *testing.T) {
	f, _ := dropRig(t)
	f.bits = 28
	old := dropPowBudget
	dropPowBudget = 200 * time.Millisecond
	defer func() { dropPowBudget = old }()
	path, _ := writeRandom(t, 1000)
	start := time.Now()
	if r := dropSend(sendJob(path, "uid-z", "a")); r != "error: busy" {
		t.Fatalf("past the budget: %s", r)
	}
	if time.Since(start) > 3*time.Second {
		t.Fatalf("ground for %v", time.Since(start))
	}
}

// the budget is the send's, not each round's: a service that asks again
// gets no more time than one that asks once
func TestDropWorkBudgetIsTheSends(t *testing.T) {
	f, _ := dropRig(t)
	old, oldGrind := dropPowBudget, dropGrind
	defer func() { dropPowBudget, dropGrind = old, oldGrind }()
	dropPowBudget = 300 * time.Millisecond
	// each round of work takes 200 ms: one fits the budget, two do not
	dropGrind = func(ctx context.Context, id string, sealed int64, want int) (uint64, error) {
		select {
		case <-ctx.Done():
			return 0, ctx.Err()
		case <-time.After(200 * time.Millisecond):
		}
		return dropPow(ctx, id, sealed, want)
	}
	// the service asks once more after the first work
	f.raiseLeft = 1
	path, _ := writeRandom(t, 1000)
	start := time.Now()
	if r := dropSend(sendJob(path, "uid-r", "a")); r != "error: busy" {
		t.Fatalf("two rounds past one budget: %s", r)
	}
	if d := time.Since(start); d > time.Second {
		t.Fatalf("took %v on a budget of %v", d, dropPowBudget)
	}
	// one round inside it goes
	f.raiseLeft = 0
	other, _ := writeRandom(t, 1000)
	mustSend(t, sendJob(other, "uid-s", "a"))
}

// a part answered busy, a writer of a dead circuit still on the file, is
// sent again
func TestDropBusyPartSentAgain(t *testing.T) {
	f, _ := dropRig(t)
	path, _ := writeRandom(t, 1000)
	f.busyParts.Store(1)
	mustSend(t, sendJob(path, "uid-y", "a"))
}

// against a real kryfo-files: KRYFO_FILES_URL=http://127.0.0.1:3342 with
// FILES_POW_BITS=6 on the service
func TestDropAgainstTheService(t *testing.T) {
	url := os.Getenv("KRYFO_FILES_URL")
	if url == "" {
		t.Skip("KRYFO_FILES_URL not set")
	}
	dropRig(t)
	dropHosts = map[string]string{"f1": url}
	path, plain := writeRandom(t, 3*80*dropChunk+999)
	s := mustSend(t, sendJob(path, "uid-live", "a", "b"))
	out := filepath.Join(t.TempDir(), "got.bin")
	if r := dropFetch(fetchJob(s, out)); r != "ok" {
		t.Fatalf("fetch: %s", r)
	}
	back, _ := os.ReadFile(out)
	if !bytes.Equal(back, plain) {
		t.Fatal("different bytes")
	}
	for _, m := range []string{"a", "b"} {
		if r := dropGot("f1", s.ID, s.Tokens[m]); r != "ok" {
			t.Fatalf("got %s: %s", m, r)
		}
	}
	if r := dropFetch(fetchJob(s, out+"2")); r != "error: gone" {
		t.Fatalf("after every got: %s", r)
	}
}

// the secret a drop's values come from is zeroed once they are made
func TestDropValuesClearTheirSecret(t *testing.T) {
	old := dropSecret
	t.Cleanup(func() { dropSecret = old })
	var handed []byte
	dropSecret = func() ([]byte, error) {
		handed = bytes.Repeat([]byte{7}, 32)
		return handed, nil
	}
	p, _ := writeRandom(t, 100)
	if _, _, _, err := dropValuesFor(p, "u1"); err != nil {
		t.Fatal(err)
	}
	if !bytes.Equal(handed, make([]byte, 32)) {
		t.Fatal("the drop secret stayed in memory")
	}
}

// a download follows the mode: direct in fast, tor in private. a hidden chat's file, and every
// blind fetch for hidden chats closed, goes over tor in every mode
func TestDropFetchFollowsTheMode(t *testing.T) {
	_, lanes := dropRig(t)
	var direct atomic.Int64
	old := dropDirectDial
	dropDirectDial = func(ctx context.Context, network, addr string) (net.Conn, error) {
		direct.Add(1)
		return (&net.Dialer{}).DialContext(ctx, network, addr)
	}
	oldMode := currentMode()
	t.Cleanup(func() { dropDirectDial = old; transportMode.Store(oldMode) })
	path, _ := writeRandom(t, dropChunk+10)
	s := mustSend(t, sendJob(path, "uid1", "alice"))
	fetchAs := func(mode string, tor, blind bool) (torDials int, directDials int64) {
		transportMode.Store(mode)
		*lanes = nil
		direct.Store(0)
		var job dropFetchJob
		json.Unmarshal([]byte(fetchJob(s, filepath.Join(t.TempDir(), "got.bin"))), &job)
		job.Tor, job.Blind = tor, blind
		b, _ := json.Marshal(job)
		if r := dropFetch(string(b)); r != "ok" && r != "held" {
			t.Fatalf("%s fetch: %s", mode, r)
		}
		return len(*lanes), direct.Load()
	}
	if tor, d := fetchAs(modeBalanced, false, false); tor != 0 || d == 0 {
		t.Fatalf("fast: %d tor clients, %d direct dials, want direct only", tor, d)
	}
	if tor, d := fetchAs(modePrivate, false, false); tor == 0 || d != 0 {
		t.Fatalf("private: %d tor clients, %d direct dials, want tor only", tor, d)
	}
	if tor, d := fetchAs(modeBalanced, true, false); tor == 0 || d != 0 {
		t.Fatalf("a hidden chat's file in fast: %d tor clients, %d direct dials, want tor only", tor, d)
	}
	if tor, d := fetchAs(modeBalanced, false, true); tor == 0 || d != 0 {
		t.Fatalf("a blind fetch in fast: %d tor clients, %d direct dials, want tor only", tor, d)
	}
}

// an upload follows the mode too (fast is direct, private
// is tor): fast goes straight to the files service, so a blocked tor never
// holds a big file. private, and a hidden chat's file in any mode, keep
// tor. a cut-off send goes on from its parts over the direct dial as well
func TestDropSendFollowsTheMode(t *testing.T) {
	f, lanes := dropRig(t)
	var direct atomic.Int64
	old := dropDirectDial
	dropDirectDial = func(ctx context.Context, network, addr string) (net.Conn, error) {
		direct.Add(1)
		return (&net.Dialer{}).DialContext(ctx, network, addr)
	}
	oldMode := currentMode()
	t.Cleanup(func() { dropDirectDial = old; transportMode.Store(oldMode) })
	sendAs := func(mode string, tor bool, path, uid string) (string, int, int64) {
		transportMode.Store(mode)
		*lanes = nil
		direct.Store(0)
		b, _ := json.Marshal(dropSendJob{Path: path, UID: uid, Members: []string{"bob"}, Host: "f1", Tor: tor})
		return dropSend(string(b)), len(*lanes), direct.Load()
	}
	path, _ := writeRandom(t, dropChunk+10)
	if r, tor, d := sendAs(modeBalanced, false, path, "u1"); strings.HasPrefix(r, "error") || tor != 0 || d == 0 {
		t.Fatalf("fast: %s, %d tor clients, %d direct dials, want direct only", r, tor, d)
	}
	if r, tor, d := sendAs(modePrivate, false, path, "u2"); strings.HasPrefix(r, "error") || tor == 0 || d != 0 {
		t.Fatalf("private: %s, %d tor clients, %d direct dials, want tor only", r, tor, d)
	}
	if r, tor, d := sendAs(modeBalanced, true, path, "u3"); strings.HasPrefix(r, "error") || tor == 0 || d != 0 {
		t.Fatalf("a hidden chat's file in fast: %s, %d tor clients, %d direct dials, want tor only", r, tor, d)
	}
	// fast with no tor at all still sends
	dropDial = func(string) (dialFn, error) { return nil, fmt.Errorf("tor not started") }
	if r, _, _ := sendAs(modeBalanced, false, path, "u4"); strings.HasPrefix(r, "error") {
		t.Fatalf("fast with tor down: %s", r)
	}
	// resumed direct: the parts in stay in
	big, _ := writeRandom(t, 3*80*dropChunk)
	v, _, _, _ := dropValuesFor(big, "u5")
	f.failParts.Store(1 + int32(dropTries))
	if r, _, _ := sendAs(modeBalanced, false, big, "u5"); r != "error: net" {
		t.Fatalf("first go: %s", r)
	}
	before := len(f.files[v.id].parts)
	f.puts.Store(0)
	f.failParts.Store(0)
	if r, _, _ := sendAs(modeBalanced, false, big, "u5"); strings.HasPrefix(r, "error") {
		t.Fatalf("second go: %s", r)
	}
	if int(f.puts.Load()) != 3-before {
		t.Fatalf("%d parts sent again, want %d", f.puts.Load(), 3-before)
	}
	// and a take back in fast goes straight too
	direct.Store(0)
	b, _ := json.Marshal(dropSendJob{Path: big, UID: "u5", Members: []string{"bob"}, Host: "f1"})
	if r := dropDrop(string(b)); r != "ok" || direct.Load() == 0 {
		t.Fatalf("take back in fast: %s, %d direct dials", r, direct.Load())
	}
}
