// SPDX-License-Identifier: GPL-3.0-or-later
package main

import (
	"encoding/json"
	"net"
	"net/http"
	"net/http/httptest"
	"path/filepath"
	"strconv"
	"strings"
	"testing"
	"time"
)

// a stand-in service: the head, then body bytes as send writes them, the
// connection kept open after
func stallServer(t *testing.T, sealed int64, send func(w http.ResponseWriter, f http.Flusher)) {
	stop := make(chan struct{})
	srv := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
		w.Header().Set("Content-Length", strconv.FormatInt(sealed, 10))
		w.WriteHeader(http.StatusOK)
		f := w.(http.Flusher)
		f.Flush()
		send(w, f)
		select {
		case <-stop:
		case <-r.Context().Done():
		}
	}))
	oldHosts, oldDial, oldTries := dropHosts, dropDial, dropTries
	// one try: the call's own retries would each wait out the stall again
	dropTries = 1
	dropHosts = map[string]string{"f1": srv.URL}
	dropDial = func(string) (dialFn, error) { return (&net.Dialer{}).DialContext, nil }
	t.Cleanup(func() {
		close(stop)
		srv.Close()
		dropHosts, dropDial, dropTries = oldHosts, oldDial, oldTries
	})
}

func stallJob(t *testing.T, id string, chunks int) string {
	job, _ := json.Marshal(dropFetchJob{
		Host: "f1", ID: id, Size: int64(chunks) * dropChunk, Chunks: chunks,
		Path: filepath.Join(t.TempDir(), "got.bin"), Token: strings.Repeat("ef", 32),
		Blind: true,
	})
	return string(job)
}

func setStall(t *testing.T, d time.Duration) {
	old := dropStall
	dropStall = d
	t.Cleanup(func() { dropStall = old })
}

// a download whose bytes stop coming part way (a silent wi-fi drop, a
// circuit that died without a word) ends as "net" and goes on later from
// its .part. the app fetches one file at a time, so a fetch that waits for
// good holds every other file behind it
func TestDropFetchStalledBodyEnds(t *testing.T) {
	setStall(t, 2*time.Second)
	const chunks = 16
	stallServer(t, int64(chunks)*dropSealed, func(w http.ResponseWriter, f http.Flusher) {
		w.Write(make([]byte, 2*dropSealed))
		f.Flush()
	})
	id := "abcd0123456789abcdef0123456789ab"
	done := make(chan string, 1)
	go func() { done <- dropFetch(stallJob(t, id, chunks)) }()
	select {
	case r := <-done:
		if r != "error: net" {
			t.Fatalf("stalled fetch: %s", r)
		}
	case <-time.After(20 * time.Second):
		dropCancel("f:" + id)
		<-done
		t.Fatal("a fetch with no byte for 20 s still waits: nothing ends a stalled body")
	}
}

// slow is not stalled: a body that trickles in, each gap shorter than the
// watch, comes whole however long it takes
func TestDropFetchSlowBodyNotCut(t *testing.T) {
	setStall(t, time.Second)
	stallServer(t, dropSealed, func(w http.ResponseWriter, f http.Flusher) {
		b := make([]byte, dropSealed)
		for len(b) > 0 {
			n := min(len(b), 8<<10)
			w.Write(b[:n])
			f.Flush()
			b = b[n:]
			time.Sleep(300 * time.Millisecond)
		}
	})
	t0 := time.Now()
	if r := dropFetch(stallJob(t, "abcd0123456789abcdef0123456789ac", 1)); r != "held" {
		t.Fatalf("slow fetch: %s", r)
	}
	if time.Since(t0) < 2*time.Second {
		t.Fatal("the stand-in sent too fast to prove anything")
	}
}

// a pause during a stall is still a pause, not a network fault
func TestDropFetchCancelDuringStall(t *testing.T) {
	setStall(t, 30*time.Second)
	stallServer(t, 4*dropSealed, func(w http.ResponseWriter, f http.Flusher) {
		w.Write(make([]byte, dropSealed))
		f.Flush()
	})
	id := "abcd0123456789abcdef0123456789ad"
	done := make(chan string, 1)
	go func() { done <- dropFetch(stallJob(t, id, 4)) }()
	time.Sleep(500 * time.Millisecond)
	dropCancel("f:" + id)
	select {
	case r := <-done:
		if r != "error: cancelled" {
			t.Fatalf("cancelled fetch: %s", r)
		}
	case <-time.After(10 * time.Second):
		t.Fatal("a cancel during a stall did not end the fetch")
	}
}
