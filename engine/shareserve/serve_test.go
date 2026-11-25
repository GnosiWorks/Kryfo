// SPDX-License-Identifier: GPL-3.0-or-later
//go:build !play

package shareserve

import (
	"bytes"
	"encoding/hex"
	"fmt"
	"io"
	"log"
	"net"
	"net/http"
	"os"
	"path/filepath"
	"strings"
	"sync"
	"testing"
	"time"
)

func TestWords4ReleaseKey(t *testing.T) {
	w, err := Words4Hex("10928a61642c5cc471a99869e2ea4e2d4d70026e797dfba48c0f306b5b3473db")
	if err != nil {
		t.Fatal(err)
	}
	if got := strings.Join(w[:], " "); got != "awesome nephew obscure sign" {
		t.Fatalf("release key words: %q", got)
	}
}

func TestWords4Edges(t *testing.T) {
	zero := make([]byte, 32)
	w, _ := Words4(zero)
	if strings.Join(w[:], " ") != "abandon abandon abandon abandon" {
		t.Fatalf("zero: %v", w)
	}
	ff := bytes.Repeat([]byte{0xff}, 32)
	w, _ = Words4(ff)
	if strings.Join(w[:], " ") != "zoo zoo zoo zoo" {
		t.Fatalf("ff: %v", w)
	}
	// the words are the first 11 hex characters: a desktop file checks with
	// sha256sum alone. 3d0b65bbcf4 is a windows example
	d, _ := hex.DecodeString("3d0b65bbcf4" + strings.Repeat("0", 53))
	w, _ = Words4(d)
	if strings.Join(w[:], " ") != "dial forest humble ozone" {
		t.Fatalf("windows example: %v", w)
	}
	if _, err := Words4Hex("abcd"); err == nil {
		t.Fatal("short hex taken")
	}
	if _, err := Words4Hex(strings.Repeat("zz", 32)); err == nil {
		t.Fatal("bad hex taken")
	}
}

type fixture struct {
	dir  string
	path string
	data []byte
}

func newFixture(t *testing.T, size int) fixture {
	t.Helper()
	dir := t.TempDir()
	data := make([]byte, size)
	for i := range data {
		data[i] = byte(i * 7)
	}
	p := filepath.Join(dir, "base.apk")
	if err := os.WriteFile(p, data, 0o600); err != nil {
		t.Fatal(err)
	}
	// a file next to it that no request may ever reach
	os.WriteFile(filepath.Join(dir, "secret.txt"), []byte("secret"), 0o600)
	return fixture{dir: dir, path: p, data: data}
}

func cfg(f fixture) Config {
	return Config{
		BindIP: "127.0.0.1",
		Files:  []File{{ID: "arm64", Path: f.path, Name: "Kryfo-0.6.3.apk", Mime: "application/vnd.android.package-archive"}},
		Pages: map[string]string{
			"en":      `<a href="{base}f/arm64">en</a>`,
			"de":      `<a href="{base}f/arm64">de</a>`,
			"zh":      "zh",
			"zh_Hant": "zh_Hant",
			"ios:en":  "ios en",
			"ios:de":  "ios de",
		},
		CSP: "default-src 'none'",
	}
}

func start(t *testing.T, c Config) *Server {
	t.Helper()
	s, err := Start(c)
	if err != nil {
		t.Fatal(err)
	}
	t.Cleanup(func() { s.Stop(0); <-s.Done() })
	return s
}

func url(s *Server, tok, rest string) string {
	return fmt.Sprintf("http://127.0.0.1:%d/%s%s", s.Port, tok, rest)
}

func get(t *testing.T, u string, hdr map[string]string) (*http.Response, []byte) {
	t.Helper()
	req, _ := http.NewRequest("GET", u, nil)
	for k, v := range hdr {
		req.Header.Set(k, v)
	}
	resp, err := http.DefaultClient.Do(req)
	if err != nil {
		t.Fatal(err)
	}
	b, _ := io.ReadAll(resp.Body)
	resp.Body.Close()
	return resp, b
}

func TestRefusesPublicAndAny(t *testing.T) {
	f := newFixture(t, 10)
	for _, ip := range []string{"0.0.0.0", "8.8.8.8", "", "::1", "fe80::1", "not an ip", "100.64.0.1"} {
		c := cfg(f)
		c.BindIP = ip
		if s, err := Start(c); err == nil {
			s.Stop(0)
			t.Fatalf("%q was taken", ip)
		}
	}
	for _, ip := range []string{"192.168.49.1", "10.0.0.1", "172.16.5.1", "169.254.3.1", "127.0.0.1"} {
		if !private(net.ParseIP(ip)) {
			t.Fatalf("%s refused", ip)
		}
	}
}

func TestBindsOnlyTheGivenAddress(t *testing.T) {
	f := newFixture(t, 10)
	s := start(t, cfg(f))
	if s.Port < portLow || s.Port > portHigh {
		t.Fatalf("port %d out of range", s.Port)
	}
	// the same port on another loopback address is not this server
	c, err := net.DialTimeout("tcp", fmt.Sprintf("127.0.0.2:%d", s.Port), time.Second)
	if err == nil {
		c.Close()
		t.Fatal("reachable on another address")
	}
	c, err = net.DialTimeout("tcp", fmt.Sprintf("127.0.0.1:%d", s.Port), time.Second)
	if err != nil {
		t.Fatal(err)
	}
	c.Close()
}

func TestTokensFreshEachStart(t *testing.T) {
	f := newFixture(t, 10)
	seen := map[string]bool{}
	ports := map[int]bool{}
	for i := 0; i < 6; i++ {
		s, err := Start(cfg(f))
		if err != nil {
			t.Fatal(err)
		}
		if len(s.Short) != shortLen || len(s.Long) != longLen {
			t.Fatalf("token lengths %d %d", len(s.Short), len(s.Long))
		}
		for _, c := range s.Short + s.Long {
			if !strings.ContainsRune(alphabet, c) {
				t.Fatalf("token char %q", c)
			}
		}
		if seen[s.Short] || seen[s.Long] {
			t.Fatal("token repeated")
		}
		seen[s.Short], seen[s.Long] = true, true
		ports[s.Port] = true
		s.Stop(0)
		<-s.Done()
	}
	if len(ports) < 2 {
		t.Fatal("port never changes")
	}
}

func TestPageAndHeaders(t *testing.T) {
	f := newFixture(t, 10)
	s := start(t, cfg(f))
	for _, tok := range []string{s.Short, s.Long} {
		for _, rest := range []string{"", "/"} {
			resp, body := get(t, url(s, tok, rest), nil)
			if resp.StatusCode != 200 {
				t.Fatalf("page %d", resp.StatusCode)
			}
			want := `<a href="/` + tok + `/f/arm64">en</a>`
			if string(body) != want {
				t.Fatalf("page body %q", body)
			}
			h := resp.Header
			if h.Get("Content-Security-Policy") != "default-src 'none'" || h.Get("X-Content-Type-Options") != "nosniff" ||
				h.Get("Cache-Control") != "no-store" || h.Get("Server") != "" || h.Get("Date") != "" {
				t.Fatalf("headers %v", h)
			}
		}
	}
	if st := s.Status(); st.Visits != 4 {
		t.Fatalf("visits %d", st.Visits)
	}
}

func TestPageLanguage(t *testing.T) {
	f := newFixture(t, 10)
	s := start(t, cfg(f))
	for _, c := range []struct{ al, ua, want string }{
		{"de-DE,de;q=0.9,en;q=0.8", "", "de"},
		{"fr-FR,de;q=0.5", "", "de"},
		{"fr-FR", "", "en"},
		{"", "", "en"},
		{"zh-TW,zh;q=0.9", "", "zh_Hant"},
		{"zh-Hant-HK", "", "zh_Hant"},
		{"zh-CN", "", "zh"},
		{"en;q=0.1,de;q=0.9", "", "de"},
		{"de;q=0", "", "en"},
		{"de", "Mozilla/5.0 (iPhone; CPU iPhone OS 17_0 like Mac OS X)", "ios de"},
		{"fr", "Mozilla/5.0 (iPad; CPU OS 17_0 like Mac OS X)", "ios en"},
		{"zh-TW", "Mozilla/5.0 (iPhone)", "ios en"},
	} {
		hdr := map[string]string{"Accept-Language": c.al}
		if c.ua != "" {
			hdr["User-Agent"] = c.ua
		}
		_, body := get(t, url(s, s.Short, "/"), hdr)
		got := string(body)
		if strings.Contains(got, "<a") {
			got = strings.TrimSuffix(got[strings.Index(got, ">")+1:], "</a>")
		}
		if got != c.want {
			t.Fatalf("%q %q: got %q want %q", c.al, c.ua, got, c.want)
		}
	}
}

func TestFileDownloadCountsOnce(t *testing.T) {
	f := newFixture(t, 3_000_000)
	s := start(t, cfg(f))
	resp, body := get(t, url(s, s.Long, "/f/arm64"), nil)
	if resp.StatusCode != 200 || !bytes.Equal(body, f.data) {
		t.Fatalf("file %d len %d", resp.StatusCode, len(body))
	}
	if cd := resp.Header.Get("Content-Disposition"); cd != `attachment; filename="Kryfo-0.6.3.apk"` {
		t.Fatalf("disposition %q", cd)
	}
	if ct := resp.Header.Get("Content-Type"); ct != "application/vnd.android.package-archive" {
		t.Fatalf("type %q", ct)
	}
	if s.Status().Served != 1 {
		t.Fatalf("served %d", s.Status().Served)
	}
	// a resume: the first half breaks off, the second range finishes it.
	// one person, one count
	resp, body = get(t, url(s, s.Short, "/f/arm64"), map[string]string{"Range": "bytes=0-99999"})
	if resp.StatusCode != 206 || len(body) != 100000 {
		t.Fatalf("range %d %d", resp.StatusCode, len(body))
	}
	if s.Status().Served != 1 {
		t.Fatal("a part counted as a download")
	}
	resp, body = get(t, url(s, s.Short, "/f/arm64"), map[string]string{"Range": "bytes=100000-"})
	if resp.StatusCode != 206 || !bytes.Equal(body, f.data[100000:]) {
		t.Fatalf("resume %d %d", resp.StatusCode, len(body))
	}
	if s.Status().Served != 2 {
		t.Fatalf("served %d", s.Status().Served)
	}
	// the last byte alone is no download
	resp, _ = get(t, url(s, s.Short, "/f/arm64"), map[string]string{"Range": "bytes=-1"})
	if resp.StatusCode != 206 || s.Status().Served != 2 {
		t.Fatalf("suffix range %d served %d", resp.StatusCode, s.Status().Served)
	}
	// a head asks the size only
	req, _ := http.NewRequest("HEAD", url(s, s.Short, "/f/arm64"), nil)
	r2, err := http.DefaultClient.Do(req)
	if err != nil {
		t.Fatal(err)
	}
	r2.Body.Close()
	if r2.ContentLength != int64(len(f.data)) || s.Status().Served != 2 {
		t.Fatalf("head %d served %d", r2.ContentLength, s.Status().Served)
	}
}

func TestBrokenDownloadNotCounted(t *testing.T) {
	f := newFixture(t, 4<<20)
	s := start(t, cfg(f))
	c, err := net.Dial("tcp", fmt.Sprintf("127.0.0.1:%d", s.Port))
	if err != nil {
		t.Fatal(err)
	}
	fmt.Fprintf(c, "GET /%s/f/arm64 HTTP/1.1\r\nHost: x\r\n\r\n", s.Short)
	buf := make([]byte, 64<<10)
	io.ReadFull(c, buf)
	// it shows as running while it runs
	deadline := time.Now().Add(2 * time.Second)
	for len(s.Status().Active) == 0 && time.Now().Before(deadline) {
		time.Sleep(10 * time.Millisecond)
	}
	if a := s.Status().Active; len(a) != 1 || a[0].Size != int64(len(f.data)) || a[0].At <= 0 {
		t.Fatalf("active %+v", a)
	}
	c.Close()
	deadline = time.Now().Add(3 * time.Second)
	for len(s.Status().Active) != 0 && time.Now().Before(deadline) {
		time.Sleep(10 * time.Millisecond)
	}
	if st := s.Status(); st.Served != 0 || len(st.Active) != 0 {
		t.Fatalf("broken download: %+v", st)
	}
}

func TestNoRouteOutsideTheToken(t *testing.T) {
	f := newFixture(t, 10)
	c := cfg(f)
	c.MaxBad = 1000
	c.MaxBadAll = 1000
	s := start(t, c)
	tok := s.Short
	bad := []string{
		"/", "/x", "/" + tok + "x/", "/" + strings.ToUpper(tok) + "/",
		"/" + tok + "/f/", "/" + tok + "/f/universal", "/" + tok + "/f/../secret.txt",
		"/" + tok + "/f/..%2fsecret.txt", "/" + tok + "/f/%2e%2e/secret.txt", "/" + tok + "/../" + tok + "/f/arm64",
		"/" + tok + "%2ff%2farm64", "/" + tok + "/secret.txt", "/" + tok + "/f/arm64/x", "/" + tok + "/f//arm64",
		"/" + tok + "/base.apk", "/" + tok + "/?x=1", "/" + tok[:5],
	}
	for _, p := range bad {
		resp, body := get(t, fmt.Sprintf("http://127.0.0.1:%d%s", s.Port, p), nil)
		if resp.StatusCode == 200 || bytes.Contains(body, []byte("secret")) {
			t.Fatalf("%s: %d %q", p, resp.StatusCode, body)
		}
	}
	// a raw request line the client would clean up
	conn, err := net.Dial("tcp", fmt.Sprintf("127.0.0.1:%d", s.Port))
	if err != nil {
		t.Fatal(err)
	}
	fmt.Fprintf(conn, "GET /%s/f/../../secret.txt HTTP/1.1\r\nHost: x\r\nConnection: close\r\n\r\n", tok)
	raw, _ := io.ReadAll(conn)
	conn.Close()
	if bytes.Contains(raw, []byte("secret\n")) || bytes.Contains(raw, []byte("200 OK")) {
		t.Fatalf("raw traversal: %q", raw)
	}
	req, _ := http.NewRequest("POST", url(s, tok, "/"), nil)
	resp, err := http.DefaultClient.Do(req)
	if err != nil {
		t.Fatal(err)
	}
	resp.Body.Close()
	if resp.StatusCode != 405 {
		t.Fatalf("post %d", resp.StatusCode)
	}
}

// a client that dials from another loopback address, as another host
func from(ip string) *http.Client {
	d := &net.Dialer{LocalAddr: &net.TCPAddr{IP: net.ParseIP(ip)}, Timeout: time.Second}
	return &http.Client{Transport: &http.Transport{DialContext: d.DialContext}}
}

func TestTooManyWrongLinksShutOneHost(t *testing.T) {
	f := newFixture(t, 10)
	s := start(t, cfg(f))
	// a browser's own favicon ask is no guess
	for i := 0; i < 20; i++ {
		get(t, fmt.Sprintf("http://127.0.0.1:%d/favicon.ico", s.Port), nil)
	}
	if s.Status().Stopped != "" {
		t.Fatal("favicon counted")
	}
	bad := from("127.0.0.2")
	for i := 0; i < defBad; i++ {
		if resp, err := bad.Get(fmt.Sprintf("http://127.0.0.1:%d/guess%d/", s.Port, i)); err == nil {
			resp.Body.Close()
		}
	}
	// that host is out, even with the right link
	if resp, err := from("127.0.0.2").Get(url(s, s.Short, "/")); err == nil {
		resp.Body.Close()
		if resp.StatusCode == 200 {
			t.Fatal("a shut out host still gets the page")
		}
	}
	// everyone else goes on
	resp, _ := get(t, url(s, s.Short, "/"), nil)
	if resp.StatusCode != 200 {
		t.Fatalf("another host got %d", resp.StatusCode)
	}
	if st := s.Status(); st.Stopped != "" {
		t.Fatalf("one host stopped the share: %q", st.Stopped)
	}
}

func TestWrongLinksFromManyHostsStop(t *testing.T) {
	f := newFixture(t, 10)
	c := cfg(f)
	c.MaxBad = 2
	c.MaxBadAll = 6
	s := start(t, c)
	for h := 2; h < 5; h++ {
		cl := from(fmt.Sprintf("127.0.0.%d", h))
		for i := 0; i < 2; i++ {
			if resp, err := cl.Get(fmt.Sprintf("http://127.0.0.1:%d/guess%d/", s.Port, i)); err == nil {
				resp.Body.Close()
			}
		}
	}
	select {
	case <-s.Done():
	case <-time.After(3 * time.Second):
		t.Fatal("still up after the wrong links")
	}
	if st := s.Status(); st.Stopped != StopGuess {
		t.Fatalf("stopped %q", st.Stopped)
	}
	if _, err := net.DialTimeout("tcp", fmt.Sprintf("127.0.0.1:%d", s.Port), time.Second); err == nil {
		t.Fatal("port still open")
	}
}

// a token holder who opens downloads and reads nothing holds two slots at
// most, and lets go of them after the stall time
func TestStalledReaderLetsGo(t *testing.T) {
	f := newFixture(t, 48<<20)
	c := cfg(f)
	c.Stall = 800 * time.Millisecond
	c.IdleStop = 1500 * time.Millisecond
	s := start(t, c)
	var conns []net.Conn
	defer func() {
		for _, cn := range conns {
			cn.Close()
		}
	}()
	for i := 0; i < 2; i++ {
		cn, err := net.Dial("tcp", fmt.Sprintf("127.0.0.1:%d", s.Port))
		if err != nil {
			t.Fatal(err)
		}
		fmt.Fprintf(cn, "GET /%s/f/arm64 HTTP/1.1\r\nHost: x\r\n\r\n", s.Short)
		conns = append(conns, cn)
	}
	deadline := time.Now().Add(2 * time.Second)
	for len(s.Status().Active) < 2 && time.Now().Before(deadline) {
		time.Sleep(10 * time.Millisecond)
	}
	// the same host gets no third slot, another host does
	if resp, err := http.Get(url(s, s.Short, "/f/arm64")); err == nil {
		resp.Body.Close()
		if resp.StatusCode != http.StatusServiceUnavailable {
			t.Fatalf("third download from one host: %d", resp.StatusCode)
		}
	}
	req, _ := http.NewRequest("HEAD", url(s, s.Short, "/f/arm64"), nil)
	if resp, err := from("127.0.0.2").Do(req); err != nil || resp.StatusCode != 200 {
		t.Fatalf("another host: %v %v", resp, err)
	}
	// nobody reads: the slots go, and the idle stop comes
	select {
	case <-s.Done():
	case <-time.After(8 * time.Second):
		t.Fatalf("stalled readers held the share: %+v", s.Status())
	}
	if st := s.Status(); st.Stopped != StopIdle {
		t.Fatalf("stopped %q", st.Stopped)
	}
}

func TestParallelCap(t *testing.T) {
	f := newFixture(t, 8<<20)
	c := cfg(f)
	c.MaxParallel = 2
	s := start(t, c)
	var conns []net.Conn
	for i := 0; i < 2; i++ {
		cn, err := net.Dial("tcp", fmt.Sprintf("127.0.0.1:%d", s.Port))
		if err != nil {
			t.Fatal(err)
		}
		fmt.Fprintf(cn, "GET /%s/f/arm64 HTTP/1.1\r\nHost: x\r\n\r\n", s.Short)
		io.ReadFull(cn, make([]byte, 4096))
		conns = append(conns, cn)
	}
	deadline := time.Now().Add(2 * time.Second)
	for len(s.Status().Active) < 2 && time.Now().Before(deadline) {
		time.Sleep(10 * time.Millisecond)
	}
	resp, _ := get(t, url(s, s.Short, "/f/arm64"), nil)
	if resp.StatusCode != http.StatusServiceUnavailable {
		t.Fatalf("third download %d", resp.StatusCode)
	}
	for _, cn := range conns {
		cn.Close()
	}
}

func TestIdleStop(t *testing.T) {
	f := newFixture(t, 10)
	c := cfg(f)
	c.IdleStop = 200 * time.Millisecond
	s := start(t, c)
	select {
	case <-s.Done():
	case <-time.After(3 * time.Second):
		t.Fatal("no idle stop")
	}
	if s.Status().Stopped != StopIdle {
		t.Fatalf("stopped %q", s.Status().Stopped)
	}
}

func TestStopClosesPortAndGraceLetsDownloadFinish(t *testing.T) {
	f := newFixture(t, 2<<20)
	s := start(t, cfg(f))
	cn, err := net.Dial("tcp", fmt.Sprintf("127.0.0.1:%d", s.Port))
	if err != nil {
		t.Fatal(err)
	}
	fmt.Fprintf(cn, "GET /%s/f/arm64 HTTP/1.1\r\nHost: x\r\nConnection: close\r\n\r\n", s.Short)
	head := make([]byte, 1024)
	io.ReadFull(cn, head)
	deadline := time.Now().Add(2 * time.Second)
	for len(s.Status().Active) == 0 && time.Now().Before(deadline) {
		time.Sleep(10 * time.Millisecond)
	}
	s.Stop(5 * time.Second)
	// no new person gets in
	time.Sleep(50 * time.Millisecond)
	if c2, err := net.DialTimeout("tcp", fmt.Sprintf("127.0.0.1:%d", s.Port), time.Second); err == nil {
		c2.Close()
		t.Fatal("new connection taken while stopping")
	}
	// the running one finishes
	rest, _ := io.ReadAll(cn)
	cn.Close()
	if len(head)+len(rest) < len(f.data) {
		t.Fatalf("grace cut the download: %d", len(head)+len(rest))
	}
	<-s.Done()
	if st := s.Status(); st.Served != 1 || st.Stopped != StopAsked {
		t.Fatalf("after grace %+v", st)
	}
}

func TestLogsNothing(t *testing.T) {
	var buf bytes.Buffer
	var mu sync.Mutex
	log.SetOutput(writerFunc(func(p []byte) (int, error) { mu.Lock(); defer mu.Unlock(); return buf.Write(p) }))
	defer log.SetOutput(os.Stderr)
	f := newFixture(t, 1<<20)
	s := start(t, cfg(f))
	get(t, url(s, s.Short, "/"), nil)
	get(t, url(s, "nope", "/"), nil)
	// a broken request and a cut download, the usual sources of server log lines
	cn, _ := net.Dial("tcp", fmt.Sprintf("127.0.0.1:%d", s.Port))
	fmt.Fprintf(cn, "GARBAGE\r\n\r\n")
	cn.Close()
	cn, _ = net.Dial("tcp", fmt.Sprintf("127.0.0.1:%d", s.Port))
	fmt.Fprintf(cn, "GET /%s/f/arm64 HTTP/1.1\r\nHost: x\r\n\r\n", s.Short)
	io.ReadFull(cn, make([]byte, 1000))
	cn.Close()
	time.Sleep(200 * time.Millisecond)
	s.Stop(0)
	<-s.Done()
	mu.Lock()
	defer mu.Unlock()
	if buf.Len() != 0 {
		t.Fatalf("logged: %q", buf.String())
	}
}

func TestBadConfigs(t *testing.T) {
	f := newFixture(t, 10)
	c := cfg(f)
	c.Files = nil
	if _, err := Start(c); err == nil {
		t.Fatal("no files taken")
	}
	c = cfg(f)
	c.Files = []File{{ID: "../x", Path: f.path}}
	if _, err := Start(c); err == nil {
		t.Fatal("bad id taken")
	}
	c = cfg(f)
	c.Files = []File{{ID: "dir", Path: f.dir}}
	if _, err := Start(c); err == nil {
		t.Fatal("a folder taken")
	}
	c = cfg(f)
	delete(c.Pages, "en")
	if _, err := Start(c); err == nil {
		t.Fatal("no english page taken")
	}
	if safeName(`a"b\r\n.apk`) != "abrn.apk" || safeName("") != "Kryfo.apk" {
		t.Fatal("name not cleaned")
	}
}

type writerFunc func([]byte) (int, error)

func (f writerFunc) Write(p []byte) (int, error) { return f(p) }
