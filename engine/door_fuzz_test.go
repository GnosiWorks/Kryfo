// SPDX-License-Identifier: GPL-3.0-or-later
package main

import (
	"bufio"
	"bytes"
	"context"
	"encoding/base64"
	"encoding/hex"
	"io"
	"log"
	"net"
	"os"
	"path/filepath"
	"strings"
	"testing"
	"time"

	"github.com/halo/engine/devices"
)

// anyone holding the onion can write to the door. these run its bytes
// through the line reader, the whole stream handler and the history asks
// it answers. scripts/fuzz.sh runs them for a fixed time

func doorFuzzQuiet(f *testing.F) {
	log.SetOutput(io.Discard)
	f.Cleanup(func() { log.SetOutput(os.Stderr) })
}

// the door's inbox and budget as a fresh process has them
func doorFuzzReset() {
	mu.Lock()
	inboxDrained()
	inboxTokens, inboxFilled = inboxBurst, time.Time{}
	mu.Unlock()
}

func FuzzDoorLine(f *testing.F) {
	f.Add([]byte("AgAAAAAAAAAA\n"))
	f.Add([]byte("a\r\nb\n\nc"))
	f.Add(bytes.Repeat([]byte("x"), 70<<10))
	f.Add([]byte(histAskPrefix + "00 hello - 00\n" + linkLinePrefix + "00 0/1 AA==\n"))
	f.Fuzz(func(t *testing.T, data []byte) {
		r := bufio.NewReaderSize(bytes.NewReader(data), 64<<10)
		read := 0
		for {
			line, err := readDoorLine(r)
			if err != nil {
				break
			}
			if len(line) > inboxMaxLine+2 {
				t.Fatalf("a line of %d bytes came through", len(line))
			}
			if i := strings.IndexByte(line, '\n'); i >= 0 && i != len(line)-1 {
				t.Fatal("two lines read as one")
			}
			read += len(line)
			if read > len(data) {
				t.Fatal("more read than written")
			}
		}
	})
}

// a stranger's stream, whole: whatever it writes, the handler ends once it
// stops, and only what looks like a message reaches the inbox
func FuzzDoorConn(f *testing.F) {
	doorFuzzQuiet(f)
	msg := base64.StdEncoding.EncodeToString(append([]byte{3}, bytes.Repeat([]byte{7}, 40)...))
	f.Add([]byte(msg + "\n"))
	f.Add([]byte(msg + "\n" + msg + "\n" + "{\"j\":1}\n"))
	f.Add([]byte(histAskPrefix + strings.Repeat("ab", 16) + " hello - " + strings.Repeat("00", 32) + "\n"))
	f.Add([]byte(linkLinePrefix + strings.Repeat("ab", 32) + " 0/1 AAAA\n"))
	f.Add([]byte("\n\n\n"))
	f.Fuzz(func(t *testing.T, data []byte) {
		doorFuzzReset()
		defer doorFuzzReset()
		cli, srv := net.Pipe()
		done := make(chan struct{})
		go func() {
			handleConn(srv)
			close(done)
		}()
		go io.Copy(io.Discard, cli)
		cli.SetWriteDeadline(time.Now().Add(3 * time.Second))
		cli.Write(data)
		cli.Close()
		select {
		case <-done:
		case <-time.After(5 * time.Second):
			t.Fatal("the door kept a closed stream")
		}
		mu.Lock()
		got := append([]string(nil), inbox...)
		mu.Unlock()
		for _, l := range got {
			if !inboxShapeOK(l) {
				t.Fatalf("a line that is not a message reached the inbox: %q", l)
			}
		}
	})
}

// a phone serving a copy over the door, for the asks below
type histFuzzPhone struct {
	key  *[devices.StreamKeySize]byte
	bind [32]byte
	tag  string
	ask  *devices.Ask
	gen  uint32
	sid  [devices.IDSize]byte
}

func histFuzzServe(f *testing.F) *histFuzzPhone {
	key, _ := devices.NewStreamKey()
	p := &histFuzzPhone{key: key, gen: 2}
	copy(p.bind[:], bytes.Repeat([]byte{9}, 32))
	args := &histServeArgs{Key: hex.EncodeToString(key[:]), Bind: hex.EncodeToString(p.bind[:]), Gen: p.gen}
	out := &histServeOut{}
	if err := histServeCall("open", args, out); err != nil {
		f.Fatal(err)
	}
	p.tag = out.Tag
	k, _ := hex.DecodeString(out.Key)
	var gk [devices.StreamKeySize]byte
	copy(gk[:], k)
	dir := f.TempDir()
	os.WriteFile(filepath.Join(dir, "a.jpg"), make([]byte, 3000), 0o600)
	s, err := devices.NewSender(&gk, p.bind, histIdentity(), devices.SendOptions{Spool: filepath.Join(dir, "spool"), Root: dir, Chunk: devices.MinChunk})
	if err != nil {
		f.Fatal(err)
	}
	s.Chat([]byte(`{"halo_id":"a"}`))
	s.Message([]byte(`{"plaintext":"hi"}`))
	s.Media(0, 1, "a.jpg")
	if err := s.Plan(); err != nil {
		f.Fatal(err)
	}
	p.sid = s.ID()
	h := int64(histAdd(s, nil))
	if err := histServeCall("serve", &histServeArgs{Tag: p.tag, Send: h, Gen: p.gen}, &histServeOut{}); err != nil {
		f.Fatal(err)
	}
	rows := []byte(`[["u1","ana",5],["u2","group:g:ben",6]]`)
	if err := histServeCall("gone", &histServeArgs{Tag: p.tag, Gone: rows}, &histServeOut{}); err != nil {
		f.Fatal(err)
	}
	if p.ask, err = devices.AskFor(key, p.bind); err != nil {
		f.Fatal(err)
	}
	f.Cleanup(func() {
		histServeCall("drop", &histServeArgs{Tag: p.tag}, &histServeOut{})
		histSendClose(h)
	})
	return p
}

// the asks a linked device makes: signed with the copy's key, so the ops
// and args behind the mac are reached, and as raw lines, so the mac is.
// an answer is one line, or the stream's framing breaks
func FuzzHistDoorTake(f *testing.F) {
	doorFuzzQuiet(f)
	p := histFuzzServe(f)
	f.Add(true, "hello", "-", "")
	f.Add(true, "rec", "2.0", "")
	f.Add(true, "rec", "2.18446744073709551615", "")
	f.Add(true, "gone", "2.0", "")
	f.Add(true, "tally", "0/1:AAAA", "")
	f.Add(true, "tally", "1/2:"+strings.Repeat("A", 64), "")
	f.Add(false, "", "", histAskPrefix+hex.EncodeToString(p.ask.Tag[:])+" hello - 00")
	f.Fuzz(func(t *testing.T, signed bool, op, arg, raw string) {
		line := raw
		if signed {
			line = histAskLine(p.ask, op, arg)
		}
		ans, ok := histDoorTake(strings.TrimSpace(line))
		if !ok {
			return
		}
		if strings.ContainsAny(ans, "\r\n") {
			t.Fatalf("an answer of more than one line: %q", ans)
		}
		if len(ans) > histAnswerMost {
			t.Fatalf("an answer of %d bytes", len(ans))
		}
	})
}

// the seed asks above are answered, so the fuzz starts past the mac
func TestHistFuzzSeedsAreAnswered(t *testing.T) {
	key, _ := devices.NewStreamKey()
	var bind [32]byte
	args := &histServeArgs{Key: hex.EncodeToString(key[:]), Bind: hex.EncodeToString(bind[:]), Gen: 1}
	out := &histServeOut{}
	if err := histServeCall("open", args, out); err != nil {
		t.Fatal(err)
	}
	defer histServeCall("drop", &histServeArgs{Tag: out.Tag}, &histServeOut{})
	ask, _ := devices.AskFor(key, bind)
	if _, ok := histDoorTake(histAskLine(ask, "hello", "-")); !ok {
		t.Fatal("a signed hello is not taken")
	}
}

// what a phone answers a linked device: the device reads it, whatever it
// is, and ends with an answer or an error
func FuzzHistAnswer(f *testing.F) {
	doorFuzzQuiet(f)
	f.Add(byte(0), []byte(histAnswerYes+" 2 "+strings.Repeat("ab", devices.IDSize)+"\n"))
	f.Add(byte(1), []byte(histAnswerYes+" AAAA\n"))
	f.Add(byte(2), []byte(histAnswerYes+" 1 AAAA\n"))
	f.Add(byte(2), []byte(histAnswerYes+" 9999999 AAAA\n"))
	f.Add(byte(3), []byte(histAnswerYes+"\n"))
	f.Add(byte(0), []byte("KHN1 ended\n"))
	f.Add(byte(0), []byte("\n"))
	key, _ := devices.NewStreamKey()
	var bind [32]byte
	sid := strings.Repeat("cd", devices.IDSize)
	was := histDialNow
	f.Cleanup(func() {
		histDialNow = was
		histCli.Lock()
		histDropConn()
		histCli.Unlock()
	})
	f.Fuzz(func(t *testing.T, which byte, answer []byte) {
		histDialNow = func(ctx context.Context, onion string) (net.Conn, error) {
			a, b := net.Pipe()
			go func() {
				defer b.Close()
				b.SetDeadline(time.Now().Add(2 * time.Second))
				r := bufio.NewReader(b)
				for {
					if _, err := r.ReadString('\n'); err != nil {
						return
					}
					if _, err := b.Write(answer); err != nil {
						return
					}
				}
			}()
			return a, nil
		}
		defer func() {
			histCli.Lock()
			histDropConn()
			histCli.Unlock()
		}()
		ops := []string{"hello", "rec", "gone", "tally"}
		op := ops[int(which)%len(ops)]
		a := &histServeArgs{
			Onion: histTestOnion, Key: hex.EncodeToString(key[:]), Bind: hex.EncodeToString(bind[:]),
			Gen: 2, ID: sid, Tally: []byte("tally"),
		}
		out := &histServeOut{}
		doneC := make(chan error, 1)
		go func() { doneC <- histFetchCall(op, a, out) }()
		select {
		case err := <-doneC:
			if err != nil && (out.Ok || len(out.Rec) > 0) {
				t.Fatalf("%s failed and still answered: %+v", op, out)
			}
			if len(out.Rec) > histMaxRecord {
				t.Fatalf("a record of %d bytes", len(out.Rec))
			}
		case <-time.After(8 * time.Second):
			t.Fatalf("%s never ended", op)
		}
	})
}
