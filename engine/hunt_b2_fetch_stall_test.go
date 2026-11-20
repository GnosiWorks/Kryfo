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

// a download whose bytes stop coming part way (a silent wi-fi drop, a
// circuit that died without a word) ends as "net" and goes on later from
// its .part. the app fetches one file at a time, so a fetch that waits for
// good holds every other file behind it
func TestDropFetchStalledBodyEnds(t *testing.T) {
	const chunks = 16
	sealed := int64(chunks) * dropSealed
	stop := make(chan struct{})
	srv := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
		w.Header().Set("Content-Length", strconv.FormatInt(sealed, 10))
		w.WriteHeader(http.StatusOK)
		w.Write(make([]byte, 2*dropSealed))
		w.(http.Flusher).Flush()
		// then nothing, the connection open
		select {
		case <-stop:
		case <-r.Context().Done():
		}
	}))
	defer srv.Close()
	defer close(stop)
	oldHosts, oldDial, oldTries := dropHosts, dropDial, dropTries
	// one try: the call's own retries would each wait out the stall again
	dropTries = 1
	dropHosts = map[string]string{"f1": srv.URL}
	dropDial = func(string) (dialFn, error) { return (&net.Dialer{}).DialContext, nil }
	defer func() { dropHosts, dropDial, dropTries = oldHosts, oldDial, oldTries }()

	job, _ := json.Marshal(dropFetchJob{
		Host: "f1", ID: "ab" + "cd0123456789abcdef0123456789ab", Size: chunks * dropChunk, Chunks: chunks,
		Path: filepath.Join(t.TempDir(), "got.bin"), Token: strings.Repeat("ef", 32),
		Blind: true,
	})
	done := make(chan string, 1)
	go func() { done <- dropFetch(string(job)) }()
	// longer than the transport's only timeout (the header wait, 60 s)
	select {
	case r := <-done:
		if r != "error: net" {
			t.Fatalf("stalled fetch: %s", r)
		}
	case <-time.After(75 * time.Second):
		dropCancel("f:abcd0123456789abcdef0123456789ab")
		<-done
		t.Fatal("a fetch with no byte for 75 s still waits: nothing ends a stalled body")
	}
}
