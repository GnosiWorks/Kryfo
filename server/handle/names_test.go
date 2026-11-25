// SPDX-License-Identifier: GPL-3.0-or-later
package main

import (
	"bytes"
	"encoding/json"
	"fmt"
	"io"
	"log"
	"net/http"
	"os"
	"path/filepath"
	"strings"
	"syscall"
	"testing"
	"time"
)

// the made-up words the tests use; the real file is on the server only
const fixture = "testdata/names-fixture.txt"

// a name held from before the five-character rule, the way the store has it
func holdOld(t *testing.T, st *store, h string, o owner) {
	t.Helper()
	if err := st.update(h, func(tx *tx) error {
		tx.put(entry{Invite: o.invite(), Pubkey: o.hexPub()})
		return nil
	}); err != nil {
		t.Fatal(err)
	}
}

// the fixture's words in use for one test, the built-in ones after
func useFixture(t *testing.T) {
	t.Helper()
	w, err := readWords(fixture)
	if err != nil {
		t.Fatal(err)
	}
	setWords(w)
	t.Cleanup(func() { setWords(nil) })
}

// status and body of a post, as bytes
func rawPost(t *testing.T, c *http.Client, base, path string, body map[string]string) (int, string) {
	t.Helper()
	b, _ := json.Marshal(body)
	resp, err := c.Post(base+path, "application/json", bytes.NewReader(b))
	if err != nil {
		t.Fatal(err)
	}
	defer resp.Body.Close()
	out, _ := io.ReadAll(resp.Body)
	return resp.StatusCode, string(out)
}

func free(t *testing.T, c *http.Client, base, h string) bool {
	t.Helper()
	return post(t, c, base, "/handle/check", map[string]string{"h": h})["free"] == true
}

func TestNewClaimNeedsFiveCharacters(t *testing.T) {
	srv, st := service(t, newLimiter(100, 100))
	c := srv.Client()
	now := time.Now().Unix()
	for _, h := range []string{"abc", "abcd", "ab_d"} {
		if free(t, c, srv.URL, h) {
			t.Errorf("%s checks free", h)
		}
		if out := post(t, c, srv.URL, "/handle/claim", claimBody(h, "", newOwner(t), now)); out["error"] != takenMsg {
			t.Errorf("claim %s: %v", h, out)
		}
		if held(st, h) {
			t.Errorf("%s was taken", h)
		}
	}
	if !free(t, c, srv.URL, "abcde") {
		t.Fatal("a five-character name checks taken")
	}
	claim(t, c, srv.URL, "abcde", newOwner(t))
	long := strings.Repeat("a", 20)
	claim(t, c, srv.URL, long, newOwner(t))
	if out := post(t, c, srv.URL, "/handle/claim", claimBody(long+"a", "", newOwner(t), now)); out["ok"] == true {
		t.Fatal("21 characters taken")
	}
}

// a 3 or 4 character name held from before stays with its key: repointed
// (v1 and v2), listed, unlisted and released by it, taken by nobody else
func TestShortNameStaysWithItsKey(t *testing.T) {
	srv, st := service(t, newLimiter(100, 100))
	c := srv.Client()
	now := time.Now().Unix()
	o, other := newOwner(t), newOwner(t)
	holdOld(t, st, "owl", o)
	holdOld(t, st, "wren", o)

	v1 := map[string]string{"handle": "owl", "invite": o.invite(), "bio": "v1 bio", "pubkey": o.hexPub(), "sig": o.sign("kryfo-handle-v1:owl")}
	if out := post(t, c, srv.URL, "/handle/claim", v1); out["ok"] != true {
		t.Fatalf("v1 repoint of a 3-character name: %v", out)
	}
	for _, h := range []string{"owl", "wren"} {
		if out := post(t, c, srv.URL, "/handle/claim", claimBody(h, "new bio", o, now)); out["ok"] != true {
			t.Fatalf("v2 repoint of %s: %v", h, out)
		}
		if e, _ := st.get(h); e.Bio != "new bio" {
			t.Fatalf("%s not repointed: %+v", h, e)
		}
		if out := post(t, c, srv.URL, "/handle/claim", claimBody(h, "", other, now)); out["error"] != takenMsg {
			t.Fatalf("another key on %s: %v", h, out)
		}
	}
	if out := list(t, c, srv.URL, "wren", o, true, "Wren", now); out["ok"] != true {
		t.Fatalf("list: %v", out)
	}
	if a := search(t, c, srv.URL, "wren"); len(a.results) != 1 {
		t.Fatalf("search: %v", handles(a))
	}
	if out := list(t, c, srv.URL, "wren", o, false, "", now+1); out["ok"] != true {
		t.Fatalf("unlist: %v", out)
	}
	if out := post(t, c, srv.URL, "/handle/release", releaseBody("wren", o, now+2)); out["ok"] != true || held(st, "wren") {
		t.Fatalf("release: %v", out)
	}
	// released, it goes to nobody: not the same key either, also long
	// after the release mark is gone
	for _, k := range []owner{o, other} {
		if out := post(t, c, srv.URL, "/handle/claim", claimBody("wren", "", k, now+3)); out["error"] != takenMsg {
			t.Fatalf("a released short name taken again: %v", out)
		}
	}
	st.tidy(time.Unix(now+3*signSkew, 0))
	if out := post(t, c, srv.URL, "/handle/claim", claimBody("wren", "", o, time.Now().Unix())); out["error"] != takenMsg || held(st, "wren") {
		t.Fatalf("after the window: %v", out)
	}
}

// a short name, a word and every look-alike get the very answer a held
// name gets: same status, same body, signed or not
func TestRefusalsReadAsTaken(t *testing.T) {
	useFixture(t)
	srv, st := service(t, newLimiter(100, 100))
	c := srv.Client()
	now := time.Now().Unix()
	claim(t, c, srv.URL, "heronry", newOwner(t))
	o := newOwner(t)
	wantCode, want := rawPost(t, c, srv.URL, "/handle/claim", claimBody("heronry", "", o, now))
	bad := claimBody("heronry", "", o, now)
	bad["sig"] = strings.Repeat("00", 64)
	badCode, badWant := rawPost(t, c, srv.URL, "/handle/claim", bad)
	if !strings.Contains(want, takenMsg) {
		t.Fatalf("taken reads %s", want)
	}
	refused := []string{
		"abcd", "zorbleek", "z0rb1eek", "zorb_leek", "_zorbleek_", "quandr1x", "f_l_i_m_b_o",
		"admin", "adm1n", "4dmin", "supp0rt", "s3cur1ty", "kryfo", "kryf0", "k_r_y_f_o", "mykryfo_app",
		"official_bob", "0ff1c1al_bob", "bob_official", "support_desk", "admin_jo",
	}
	for _, h := range refused {
		if free(t, c, srv.URL, h) {
			t.Errorf("%s checks free", h)
		}
		if code, body := rawPost(t, c, srv.URL, "/handle/claim", claimBody(h, "", o, now)); code != wantCode || body != want {
			t.Errorf("%s: %d %s, a taken name: %d %s", h, code, body, wantCode, want)
		}
		b := claimBody(h, "", o, now)
		b["sig"] = strings.Repeat("00", 64)
		if code, body := rawPost(t, c, srv.URL, "/handle/claim", b); code != badCode || body != badWant {
			t.Errorf("%s unsigned: %d %s, a taken name: %d %s", h, code, body, badCode, badWant)
		}
		if held(st, h) {
			t.Errorf("%s was taken", h)
		}
	}
	if free(t, c, srv.URL, "ZorBleek") {
		t.Error("a word in capitals checks free")
	}
	// near the words but not them
	for _, h := range []string{"officially", "supporter", "administer", "zorbleeks", "heron", "bob_officials"} {
		if !free(t, c, srv.URL, h) {
			t.Errorf("%s checks taken", h)
		}
	}
	claim(t, c, srv.URL, "supporter", newOwner(t))
}

// a word on the list that someone already holds stays theirs
func TestHeldWordKeepsItsName(t *testing.T) {
	srv, st := service(t, newLimiter(100, 100))
	c := srv.Client()
	o := newOwner(t)
	claim(t, c, srv.URL, "zorbleek", o)
	useFixture(t)
	now := time.Now().Unix()
	if out := post(t, c, srv.URL, "/handle/claim", claimBody("zorbleek", "still mine", o, now)); out["ok"] != true {
		t.Fatalf("repoint: %v", out)
	}
	if out := post(t, c, srv.URL, "/handle/claim", claimBody("zorbleek", "", newOwner(t), now)); out["error"] != takenMsg {
		t.Fatalf("another key: %v", out)
	}
	if out := list(t, c, srv.URL, "zorbleek", o, true, "Z", now); out["ok"] != true {
		t.Fatalf("list: %v", out)
	}
	if e, _ := st.get("zorbleek"); e.Bio != "still mine" || !e.Listed {
		t.Fatalf("%+v", e)
	}
}

// logs of a load, with the words in use after it
func loadLogged(t *testing.T, path string) (int, string) {
	t.Helper()
	var buf bytes.Buffer
	log.SetOutput(&buf)
	defer log.SetOutput(os.Stderr)
	n := loadWords(path)
	return n, buf.String()
}

func quiet(t *testing.T, line, path string) {
	t.Helper()
	for _, bad := range []string{"reserved", "blocked", "zorbleek", "plinkett", path, filepath.Base(path)} {
		if strings.Contains(strings.ToLower(line), bad) {
			t.Errorf("log line %q says %q", line, bad)
		}
	}
}

func TestMissingWordsFileKeepsTheBuiltIns(t *testing.T) {
	t.Cleanup(func() { setWords(nil) })
	dir := t.TempDir()
	for _, p := range []string{filepath.Join(dir, "reserved.txt"), dir} {
		useFixture(t)
		n, line := loadLogged(t, p)
		if n != len(builtinWords) {
			t.Fatalf("%s: %d words", p, n)
		}
		quiet(t, line, p)
		if newNameOK("adm1n") || newNameOK("support_x") || !newNameOK("zorbleek") {
			t.Fatal("not the built-in words alone")
		}
	}
	// unreadable
	p := filepath.Join(dir, "locked.txt")
	os.WriteFile(p, []byte("zorbleek\n"), 0)
	if os.Getuid() != 0 {
		if n, line := loadLogged(t, p); n != len(builtinWords) {
			t.Fatalf("unreadable: %d", n)
		} else {
			quiet(t, line, p)
		}
	}
	if n := setWords(nil); n != len(builtinWords) {
		t.Fatal(n)
	}
}

func TestWordsFileReadAgainOnSIGHUP(t *testing.T) {
	t.Cleanup(func() { setWords(nil) })
	p := filepath.Join(t.TempDir(), "reserved.txt")
	if err := os.WriteFile(p, []byte("zorbleek\n"), 0o600); err != nil {
		t.Fatal(err)
	}
	watchWords(p)
	n, line := loadLogged(t, p)
	quiet(t, line, p)
	if n != len(builtinWords)+1 || newNameOK("zorbleek") || !newNameOK("plinkett") {
		t.Fatalf("first read: %d", n)
	}
	if err := os.WriteFile(p, []byte("plinkett\r\n# a note\n"), 0o600); err != nil {
		t.Fatal(err)
	}
	if err := syscall.Kill(os.Getpid(), syscall.SIGHUP); err != nil {
		t.Fatal(err)
	}
	for i := 0; newNameOK("plinkett"); i++ {
		if i > 200 {
			t.Fatal("not read again on SIGHUP")
		}
		time.Sleep(10 * time.Millisecond)
	}
	if !newNameOK("zorbleek") {
		t.Fatal("the old word stayed")
	}
}

func TestCheckNamesCountsOnly(t *testing.T) {
	t.Cleanup(func() { setWords(nil) })
	st := openStore(filepath.Join(t.TempDir(), "handles.json"))
	o := newOwner(t)
	for _, h := range []string{"owl", "wren", "zorbleek", "kryfo_fan", "heronry"} {
		holdOld(t, st, h, o)
	}
	var out bytes.Buffer
	if rc := checkNames(&out, st.path, fixture); rc != 0 {
		t.Fatal(rc)
	}
	want := fmt.Sprintf("%d words; 5 handles; kept with their keys: 2 under 5 characters, 2 by the words\n", len(builtinWords)+4)
	if out.String() != want {
		t.Fatalf("%q", out.String())
	}
}

func TestDigitsAfterABrandOrOfficialWord(t *testing.T) {
	useFixture(t)
	for _, h := range []string{"glorbcorp42", "glorbcorp_7", "gl0rbcorp9", "support42", "support_42", "official2", "admin_99", "kryfo42", "security1"} {
		if newNameOK(h) {
			t.Errorf("%s: free", h)
		}
	}
	// a plain list word with digits, and a brand inside a longer name, stay free
	for _, h := range []string{"zorbleek42", "flimbo_7", "glorbcorpfan", "football7", "supporter7"} {
		if !newNameOK(h) {
			t.Errorf("%s: refused", h)
		}
	}
	// the marked word itself is a word like any other
	if newNameOK("glorbcorp") {
		t.Error("glorbcorp: free")
	}
}
