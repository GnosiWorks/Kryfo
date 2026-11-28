// SPDX-License-Identifier: GPL-3.0-or-later
package main

import (
	"bytes"
	"context"
	"io"
	"net/http"
	"os"
	"path/filepath"
	"strings"
	"sync/atomic"
	"testing"
	"time"
	"unicode"
)

// what our services and tor's answer: the registry, moat, the files
// service. each sits behind tor, where an exit or a front can answer for
// it, so each answer is read as anyone's

type cannedAnswer struct {
	code int
	body []byte
}

func (c cannedAnswer) RoundTrip(r *http.Request) (*http.Response, error) {
	if r.Body != nil {
		io.Copy(io.Discard, r.Body)
		r.Body.Close()
	}
	return &http.Response{
		StatusCode:    c.code,
		Body:          io.NopCloser(bytes.NewReader(c.body)),
		ContentLength: -1,
		Header:        http.Header{},
		Request:       r,
	}, nil
}

func FuzzServiceAnswers(f *testing.F) {
	doorFuzzQuiet(f)
	f.Add(200, []byte(`{"free":true}`))
	f.Add(200, []byte(`{"settings":[{"bridges":{"type":"obfs4","source":"builtin","bridge_strings":["obfs4 1.2.3.4:443 `+strings.Repeat("A", 40)+` cert=x iat-mode=0"]}}],"country":"IR"}`))
	f.Add(200, []byte(`{"obfs4":["obfs4 1.2.3.4:443 `+strings.Repeat("A", 40)+` cert=x iat-mode=0"]}`))
	f.Add(200, []byte(`{"data":[{"id":"1","type":"moat-challenge","transport":["obfs4"],"image":"aGk=","challenge":"c"}]}`))
	f.Add(200, []byte(`{"data":[{"id":"2","type":"moat-bridges","bridges":["1.2.3.4:443"]}]}`))
	f.Add(200, []byte(`{"errors":[{"code":406,"detail":"x"}]}`))
	f.Add(429, []byte(`{"e":"busy"}`))
	f.Add(502, []byte(``))
	f.Fuzz(func(t *testing.T, code int, body []byte) {
		if code < 100 || code > 999 {
			code = 200 + (code&0xff)%400
		}
		c := &http.Client{Transport: cannedAnswer{code, body}}
		clientOf := func(context.Context) (*http.Client, error) { return c, nil }
		if code != http.StatusBadGateway && code != http.StatusGatewayTimeout {
			if r := handleCheckOn("abc_1", clientOf, nil); r != "free" && r != "taken" && !strings.HasPrefix(r, "error: ") {
				t.Fatalf("the registry check said %q", r)
			}
		}
		// the map and the built-ins come unchecked by design: the builtin
		// refresh checks each line before it keeps one
		readMoatMap(body, code)
		readMoatBuiltin(body, code)
		readMoatFetch(body, code)
		got, _ := readMoatCheck(body, code, "obfs4")
		if st, err := readMoatSettings(body, code); err == nil {
			for _, s := range st.Settings {
				got = append(got, s.Lines...)
			}
		}
		for _, ln := range got {
			bridgeLineClean(t, ln)
		}
		var into struct {
			Have []int `json:"have"`
			Bits int   `json:"bits"`
		}
		req, _ := http.NewRequest(http.MethodPost, "http://files.invalid/files/new", nil)
		if w := dropDo(context.Background(), c, req, &into); w != "" && strings.ContainsAny(w, " \n") {
			t.Fatalf("the files service word %q", w)
		}
	})
}

// a line that reaches tor's SETCONF: one line of printable words, which
// takes the same check again
func bridgeLineClean(t *testing.T, ln string) {
	t.Helper()
	for _, r := range ln {
		if r == unicode.ReplacementChar || (r < 0x20 || r == 0x7f) {
			t.Fatalf("a bridge line with %U in it was taken: %q", r, ln)
		}
	}
	if _, err := checkBridgeLine(ln); err != nil {
		t.Fatalf("a taken line fails its own check (%v): %q", err, ln)
	}
}

// a bridge line pasted, scanned or shared: taken or refused, and once
// taken, normalised to a line that is taken again the same
func FuzzBridgeLine(f *testing.F) {
	for _, s := range []string{
		"obfs4 192.0.2.1:443 " + strings.Repeat("A", 40) + " cert=abc iat-mode=0",
		"webtunnel [2001:db8::1]:443 " + strings.Repeat("B", 40) + " url=https://a.example/x ver=0.0.1",
		"snowflake 192.0.2.3:80 " + strings.Repeat("C", 40) + " fingerprint=" + strings.Repeat("C", 40) + " url=https://b.example/ ice=stun:s.example:3478",
		"192.0.2.4:9001 " + strings.Repeat("D", 40),
		"meek_lite 192.0.2.5:80 url=https://c.example/ front=d.example",
		"obfs4 [1.2.3.4]:443",
	} {
		f.Add(s)
	}
	// one odd byte in each gap of a good line
	good := "webtunnel [2001:db8::1]:443 " + strings.Repeat("B", 40) + " url=https://a.example/x"
	for _, b := range []string{"\t", "\r", "\n", "\x00", "\x7f", "\xc3", "\xff"} {
		f.Add(strings.ReplaceAll(good, " ", b))
		f.Add(good + b)
	}
	f.Fuzz(func(t *testing.T, s string) {
		if _, err := checkBridgeLine(s); err != nil {
			return
		}
		bridgeLineClean(t, s)
		n, _ := normaliseBridgeLine(s)
		if _, err := checkBridgeLine(n); err != nil {
			t.Fatalf("a line normalised out of its check (%v): %q -> %q", err, s, n)
		}
		if n2, _ := normaliseBridgeLine(n); n2 != n {
			t.Fatalf("normalised twice differs: %q -> %q", n, n2)
		}
		setconfValueRoundTrips(t, n)
	})
}

// a files service that answers the upload's questions with anything: the
// send ends, and its progress never runs past the file or below nothing
func FuzzDropUploadAnswers(f *testing.F) {
	doorFuzzQuiet(f)
	f.Add(200, []byte(`{"have":[0,1],"bits":0}`), 200, []byte(`{}`))
	f.Add(200, []byte(`{"have":[-5,99999999]}`), 409, []byte(`{"e":"clash","have":[-1]}`))
	f.Add(403, []byte(`{"e":"work","bits":1}`), 200, []byte(`{}`))
	f.Add(200, []byte(`{"end":true}`), 200, []byte(`{}`))
	oldSecret, oldPause, oldBudget := dropSecret, dropPause, dropPowBudget
	f.Cleanup(func() { dropSecret, dropPause, dropPowBudget = oldSecret, oldPause, oldBudget })
	dropPause, dropPowBudget = time.Millisecond, 200*time.Millisecond
	secret := bytes.Repeat([]byte{4}, 32)
	dropSecret = func() ([]byte, error) { return bytes.Clone(secret), nil }
	path := filepath.Join(f.TempDir(), "file.bin")
	os.WriteFile(path, bytes.Repeat([]byte{1}, 3*dropChunk+5), 0o600)
	f.Fuzz(func(t *testing.T, newCode int, newBody []byte, endCode int, endBody []byte) {
		fix := func(c int) int {
			if c < 100 || c > 599 {
				return 200 + (c&0xff)%400
			}
			return c
		}
		newCode, endCode = fix(newCode), fix(endCode)
		job := &dropJob{}
		mux := roundTripFunc(func(r *http.Request) (*http.Response, error) {
			switch {
			case strings.HasSuffix(r.URL.Path, "/files/new"):
				return cannedAnswer{newCode, newBody}.RoundTrip(r)
			case strings.HasSuffix(r.URL.Path, "/end"):
				return cannedAnswer{endCode, endBody}.RoundTrip(r)
			}
			return cannedAnswer{200, []byte(`{}`)}.RoundTrip(r)
		})
		c := &http.Client{Transport: mux}
		v, _, size, err := dropValuesFor(path, "uid-fuzz")
		if err != nil {
			t.Fatal(err)
		}
		chunks := dropPadChunks(int((size + dropChunk - 1) / dropChunk))
		sealed := int64(chunks) * dropSealed
		ctx, cancel := context.WithTimeout(context.Background(), 5*time.Second)
		defer cancel()
		job.total.Store(sealed)
		dropUploadParts(ctx, c, "http://files.invalid", dropSendJob{Path: path}, v, size, chunks, sealed, []string{"x"}, job)
		if d := job.done.Load(); d < 0 || d > sealed {
			t.Fatalf("progress %d of %d", d, sealed)
		}
	})
}

// parts the service names that the file does not have move no progress
func TestDropProgressStaysInsideTheFile(t *testing.T) {
	oldSecret, oldPause := dropSecret, dropPause
	t.Cleanup(func() { dropSecret, dropPause = oldSecret, oldPause })
	dropPause = time.Millisecond
	dropSecret = func() ([]byte, error) { return bytes.Repeat([]byte{4}, 32), nil }
	path := filepath.Join(t.TempDir(), "file.bin")
	os.WriteFile(path, bytes.Repeat([]byte{1}, 3*dropChunk+5), 0o600)
	v, _, size, err := dropValuesFor(path, "uid-progress")
	if err != nil {
		t.Fatal(err)
	}
	chunks := dropPadChunks(int((size + dropChunk - 1) / dropChunk))
	sealed := int64(chunks) * dropSealed
	j := &dropJob{}
	var most, least atomic.Int64
	c := &http.Client{Transport: roundTripFunc(func(r *http.Request) (*http.Response, error) {
		d := j.done.Load()
		most.Store(max(most.Load(), d))
		least.Store(min(least.Load(), d))
		if strings.HasSuffix(r.URL.Path, "/files/new") {
			return cannedAnswer{200, []byte(`{"have":[-5,99999999]}`)}.RoundTrip(r)
		}
		return cannedAnswer{200, []byte(`{}`)}.RoundTrip(r)
	})}
	ctx, cancel := context.WithTimeout(context.Background(), 5*time.Second)
	defer cancel()
	if w := dropUploadParts(ctx, c, "http://files.invalid", dropSendJob{Path: path}, v, size, chunks, sealed, []string{"x"}, j); w != "" {
		t.Fatalf("upload: %q", w)
	}
	if m, l := most.Load(), least.Load(); l < 0 || m > sealed {
		t.Fatalf("progress from %d to %d of %d on the way", l, m, sealed)
	}
}

// a line goes to tor's SETCONF and its plugin as it is: only printable
// ascii is taken
func TestBridgeLinesArePrintableASCII(t *testing.T) {
	fp := strings.Repeat("0", 40)
	good := "webtunnel [2001:db8::1]:443 " + fp + " url=https://a.example/x"
	if _, err := checkBridgeLine(good); err != nil {
		t.Fatalf("the plain line: %v", err)
	}
	for _, bad := range []string{
		"webtunnel [0::]:1 " + fp + " url=https://\xdf",
		"webtunnel [2001:db8::1]:443 " + fp + " url=https://a.example/\x01",
		"webtunnel [2001:db8::1]:443 " + fp + " url=https://a.example/\x7f",
		"obfs4 192.0.2.1:443 " + fp + " cert=abé iat-mode=0",
		"192.0.2.4:9001 " + fp + "\x00",
	} {
		if _, err := checkBridgeLine(bad); err == nil {
			t.Fatalf("taken: %q", bad)
		}
	}
}
