// SPDX-License-Identifier: GPL-3.0-or-later
//go:build !play

// Package shareserve hands Kryfo's own app files to someone nearby: a small
// http server on one local address, a random port and a fresh token, the
// receiver's page and the files the app names, nothing else. it keeps no
// log and no address, and counts only in memory.
package shareserve

import (
	"context"
	"crypto/rand"
	"crypto/subtle"
	"errors"
	"io"
	"log"
	"math/big"
	"net"
	"net/http"
	"os"
	"sort"
	"strconv"
	"strings"
	"sync"
	"time"
)

// the token alphabet: no i, l, o, 0 or 1, so the short one reads out
const alphabet = "abcdefghjkmnpqrstuvwxyz23456789"

const (
	portLow  = 20000
	portHigh = 60999
	// the short token is typed from the screen; the qr carries the long one
	shortLen = 6
	longLen  = 26
)

// File is one package the page offers. the path comes from the app, never
// from a request
type File struct {
	ID   string `json:"id"`
	Path string `json:"path"`
	// the name the browser saves it under
	Name string `json:"name"`
	Mime string `json:"mime"`
}

// Config is what the app hands over
type Config struct {
	BindIP string `json:"bind"`
	Files  []File `json:"files"`
	// the page per language tag ("en", "de", "zh_Hant"), and a variant for a
	// system under "<os>:<tag>" (ios, android, windows, linux; see osOf).
	// "{base}" in a page becomes "/<token>/"
	Pages map[string]string `json:"pages"`
	// the page's content security policy
	CSP string `json:"csp"`
	// 0 takes the defaults below
	IdleStop    time.Duration `json:"-"`
	MaxParallel int           `json:"maxParallel"`
	// wrong links from one address before that address is shut out
	MaxBad int `json:"maxBad"`
	// wrong links from all addresses together before the share stops
	MaxBadAll int `json:"maxBadAll"`
	// a download that moves no byte for this long is closed
	Stall time.Duration `json:"-"`
}

// the least a resumed download carries to count as one
const minResume = 1 << 20

const (
	defIdle     = 10 * time.Minute
	defParallel = 4
	defBad      = 10
	defBadAll   = 60
	defStall    = time.Minute
	// downloads one address may run at once, so one person can't hold
	// every slot
	perHostDownloads = 2
	// open connections, in all and per address: each one is a file
	// descriptor of the app, which also runs tor and the databases
	maxConns     = 48
	maxHostConns = 12
)

// why a server stopped
const (
	StopAsked = "asked"
	StopIdle  = "idle"
	StopGuess = "guess"
)

// Progress is one running download
type Progress struct {
	ID   string `json:"id"`
	At   int64  `json:"at"`
	Size int64  `json:"size"`
}

// Status is what the share screen shows
type Status struct {
	Served  int        `json:"served"`
	Visits  int        `json:"visits"`
	Active  []Progress `json:"active"`
	Stopped string     `json:"stopped"`
}

type Server struct {
	cfg   Config
	ln    net.Listener
	srv   *http.Server
	Port  int
	Short string
	Long  string

	mu       sync.Mutex
	served   int
	visits   int
	bad      int
	badBy    map[string]int
	active   map[*download]struct{}
	stopped  string
	lastSeen time.Time
	closing  bool
	done     chan struct{}
	files    map[string]File
}

type download struct {
	id   string
	host string
	at   int64
	size int64
}

// private reports an address a share may listen on: a local network's or
// the loopback's, never a public one and never every interface
func private(ip net.IP) bool {
	if ip == nil || ip.IsUnspecified() {
		return false
	}
	v4 := ip.To4()
	if v4 == nil {
		return false
	}
	return v4.IsLoopback() || v4.IsPrivate() || v4.IsLinkLocalUnicast()
}

func token(n int) (string, error) {
	var b strings.Builder
	max := big.NewInt(int64(len(alphabet)))
	for i := 0; i < n; i++ {
		k, err := rand.Int(rand.Reader, max)
		if err != nil {
			return "", err
		}
		b.WriteByte(alphabet[k.Int64()])
	}
	return b.String(), nil
}

func randomPort() (int, error) {
	k, err := rand.Int(rand.Reader, big.NewInt(portHigh-portLow+1))
	if err != nil {
		return 0, err
	}
	return portLow + int(k.Int64()), nil
}

// Start opens the server on cfg.BindIP at a random port with new tokens
func Start(cfg Config) (*Server, error) {
	ip := net.ParseIP(cfg.BindIP)
	if !private(ip) {
		return nil, errors.New("not a local address")
	}
	if len(cfg.Files) == 0 {
		return nil, errors.New("no files")
	}
	if _, ok := cfg.Pages["en"]; !ok {
		return nil, errors.New("no english page")
	}
	files := map[string]File{}
	for _, f := range cfg.Files {
		if f.ID == "" || strings.ContainsAny(f.ID, "/\\.") || f.Path == "" {
			return nil, errors.New("bad file entry")
		}
		st, err := os.Stat(f.Path)
		if err != nil || !st.Mode().IsRegular() {
			return nil, errors.New("file not readable")
		}
		files[f.ID] = f
	}
	if cfg.IdleStop <= 0 {
		cfg.IdleStop = defIdle
	}
	if cfg.MaxParallel <= 0 {
		cfg.MaxParallel = defParallel
	}
	if cfg.MaxBad <= 0 {
		cfg.MaxBad = defBad
	}
	if cfg.MaxBadAll <= 0 {
		cfg.MaxBadAll = defBadAll
	}
	if cfg.Stall <= 0 {
		cfg.Stall = defStall
	}
	short, err := token(shortLen)
	if err != nil {
		return nil, err
	}
	long, err := token(longLen)
	if err != nil {
		return nil, err
	}
	var ln net.Listener
	var port int
	for try := 0; try < 24; try++ {
		port, err = randomPort()
		if err != nil {
			return nil, err
		}
		ln, err = net.Listen("tcp4", net.JoinHostPort(ip.String(), strconv.Itoa(port)))
		if err == nil {
			break
		}
	}
	if err != nil {
		return nil, errors.New("no free port")
	}
	s := &Server{
		cfg:      cfg,
		ln:       ln,
		Port:     port,
		Short:    short,
		Long:     long,
		active:   map[*download]struct{}{},
		badBy:    map[string]int{},
		lastSeen: time.Now(),
		done:     make(chan struct{}),
		files:    files,
	}
	s.srv = &http.Server{
		Handler:           s,
		ReadHeaderTimeout: 10 * time.Second,
		IdleTimeout:       30 * time.Second,
		MaxHeaderBytes:    8 << 10,
		ErrorLog:          log.New(io.Discard, "", 0),
	}
	go s.srv.Serve(&capListener{Listener: ln, s: s, by: map[string]int{}})
	go s.idleWatch()
	return s, nil
}

func (s *Server) idleWatch() {
	t := time.NewTicker(idleTick(s.cfg.IdleStop))
	defer t.Stop()
	for {
		select {
		case <-s.done:
			return
		case <-t.C:
			s.mu.Lock()
			idle := len(s.active) == 0 && time.Since(s.lastSeen) >= s.cfg.IdleStop
			s.mu.Unlock()
			if idle {
				s.stop(StopIdle, 0)
				return
			}
		}
	}
}

func idleTick(d time.Duration) time.Duration {
	if d < 4*time.Second {
		return d / 4
	}
	return time.Second
}

// Status is a snapshot for the screen
func (s *Server) Status() Status {
	s.mu.Lock()
	defer s.mu.Unlock()
	st := Status{Served: s.served, Visits: s.visits, Stopped: s.stopped, Active: []Progress{}}
	for d := range s.active {
		st.Active = append(st.Active, Progress{ID: d.id, At: d.at, Size: d.size})
	}
	sort.Slice(st.Active, func(i, j int) bool { return st.Active[i].At > st.Active[j].At })
	return st
}

// Stop takes no new requests from now on. running downloads get up to
// grace to finish, then everything closes
func (s *Server) Stop(grace time.Duration) { s.stop(StopAsked, grace) }

// Done is closed once the server is fully down
func (s *Server) Done() <-chan struct{} { return s.done }

func (s *Server) stop(why string, grace time.Duration) {
	s.mu.Lock()
	if s.closing {
		s.mu.Unlock()
		return
	}
	s.closing = true
	if s.stopped == "" {
		s.stopped = why
	}
	s.mu.Unlock()
	go func() {
		ctx, cancel := context.WithTimeout(context.Background(), grace)
		defer cancel()
		// closes the listener at once; open downloads run until grace
		if err := s.srv.Shutdown(ctx); err != nil {
			s.srv.Close()
		}
		s.mu.Lock()
		s.active = map[*download]struct{}{}
		s.badBy = map[string]int{}
		s.mu.Unlock()
		close(s.done)
	}()
}

// the counts and the reason stay readable after a stop, until the app
// drops the server

// a wrong link shuts its address out after MaxBad; MaxBadAll from all
// addresses together stops the share, so many addresses can't guess the
// short token either
func (s *Server) noteBad(host string) {
	s.mu.Lock()
	s.bad++
	if _, ok := s.badBy[host]; ok || len(s.badBy) < s.cfg.MaxBadAll {
		s.badBy[host]++
	}
	over := s.bad >= s.cfg.MaxBadAll
	s.mu.Unlock()
	if over {
		s.stop(StopGuess, 0)
	}
}

// whether an address sent too many wrong links
func (s *Server) shut(host string) bool {
	s.mu.Lock()
	defer s.mu.Unlock()
	return s.badBy[host] >= s.cfg.MaxBad
}

func hostOf(addr string) string {
	h, _, err := net.SplitHostPort(addr)
	if err != nil {
		return addr
	}
	return h
}

// which token a path starts with, and the rest after it
func (s *Server) split(p string) (string, bool) {
	p = strings.TrimPrefix(p, "/")
	tok, rest, _ := strings.Cut(p, "/")
	ok := subtle.ConstantTimeCompare([]byte(tok), []byte(s.Short)) == 1
	if !ok {
		ok = subtle.ConstantTimeCompare([]byte(tok), []byte(s.Long)) == 1
	}
	if !ok {
		return "", false
	}
	return rest, true
}

func (s *Server) ServeHTTP(w http.ResponseWriter, r *http.Request) {
	h := w.Header()
	// no date, no server name, nothing cached, nothing sniffed or framed
	h["Date"] = nil
	h.Set("Cache-Control", "no-store")
	h.Set("X-Content-Type-Options", "nosniff")
	h.Set("Referrer-Policy", "no-referrer")
	h.Set("X-Frame-Options", "DENY")
	host := hostOf(r.RemoteAddr)
	s.mu.Lock()
	closing := s.closing
	s.mu.Unlock()
	if closing {
		http.Error(w, "", http.StatusServiceUnavailable)
		return
	}
	if s.shut(host) {
		http.NotFound(w, r)
		return
	}
	// a browser asks for these by itself: not a guess
	if r.URL.Path == "/favicon.ico" || strings.HasPrefix(r.URL.Path, "/apple-touch-icon") {
		http.NotFound(w, r)
		return
	}
	if r.Method != http.MethodGet && r.Method != http.MethodHead {
		h.Set("Allow", "GET, HEAD")
		http.Error(w, "", http.StatusMethodNotAllowed)
		return
	}
	// the raw path: an escaped slash or dot never gets to be a route
	rest, ok := s.split(r.URL.EscapedPath())
	if !ok || r.URL.RawQuery != "" {
		s.noteBad(host)
		http.NotFound(w, r)
		return
	}
	// only someone with the link keeps the share from its idle stop
	s.mu.Lock()
	s.lastSeen = time.Now()
	s.mu.Unlock()
	switch {
	case rest == "":
		s.page(w, r)
	case strings.HasPrefix(rest, "f/"):
		f, ok := s.files[strings.TrimPrefix(rest, "f/")]
		if !ok {
			s.noteBad(host)
			http.NotFound(w, r)
			return
		}
		s.file(w, r, f, host)
	default:
		s.noteBad(host)
		http.NotFound(w, r)
	}
}

// the page, in the browser's language when there is one, and for its
// system when the app made one for it
func (s *Server) page(w http.ResponseWriter, r *http.Request) {
	os := osOf(r.UserAgent())
	tag := pickLang(r.Header.Get("Accept-Language"), s.cfg.Pages)
	body, ok := "", false
	if os != "" {
		body, ok = s.cfg.Pages[os+":"+tag]
		if !ok {
			body, ok = s.cfg.Pages[os+":en"]
		}
	}
	if !ok {
		body = s.cfg.Pages[tag]
	}
	// the link the page uses carries the token this browser came in with
	tok := strings.TrimPrefix(r.URL.EscapedPath(), "/")
	tok, _, _ = strings.Cut(tok, "/")
	body = strings.ReplaceAll(body, "{base}", "/"+tok+"/")
	s.mu.Lock()
	s.visits++
	s.mu.Unlock()
	h := w.Header()
	if s.cfg.CSP != "" {
		h.Set("Content-Security-Policy", s.cfg.CSP)
	}
	h.Set("Content-Type", "text/html; charset=utf-8")
	h.Set("Content-Length", strconv.Itoa(len(body)))
	w.WriteHeader(http.StatusOK)
	if r.Method == http.MethodGet {
		io.WriteString(w, body)
	}
}

func (s *Server) file(w http.ResponseWriter, r *http.Request, f File, host string) {
	fh, err := os.Open(f.Path)
	if err != nil {
		http.Error(w, "", http.StatusNotFound)
		return
	}
	defer fh.Close()
	st, err := fh.Stat()
	if err != nil || !st.Mode().IsRegular() {
		http.Error(w, "", http.StatusNotFound)
		return
	}
	d := &download{id: f.ID, host: host, size: st.Size()}
	s.mu.Lock()
	mine := 0
	for a := range s.active {
		if a.host == host {
			mine++
		}
	}
	if r.Method == http.MethodGet && (len(s.active) >= s.cfg.MaxParallel || mine >= perHostDownloads) {
		s.mu.Unlock()
		w.Header().Set("Retry-After", "30")
		http.Error(w, "", http.StatusServiceUnavailable)
		return
	}
	if r.Method == http.MethodGet {
		s.active[d] = struct{}{}
	}
	s.mu.Unlock()
	h := w.Header()
	mime := f.Mime
	if mime == "" {
		mime = "application/octet-stream"
	}
	h.Set("Content-Type", mime)
	h.Set("Content-Disposition", `attachment; filename="`+safeName(f.Name)+`"`)
	rd := &counting{f: fh, s: s, d: d, start: -1}
	cw := &watchWriter{ResponseWriter: w, rc: http.NewResponseController(w), stall: s.cfg.Stall}
	http.ServeContent(cw, r, "", time.Time{}, rd)
	cw.rc.SetWriteDeadline(time.Time{})
	s.mu.Lock()
	delete(s.active, d)
	// one person counts once: only the answer that carried the file's last
	// byte through, so a resumed or split download is never two. a tail
	// asked for on its own (a suffix range) is not a download
	whole := rd.start == 0 || rd.pos-rd.start >= minResume
	if r.Method == http.MethodGet && cw.err == nil && cw.status < 300 && rd.pos == d.size && d.size > 0 && whole {
		s.served++
	}
	s.mu.Unlock()
}

// a name for content-disposition: plain letters, digits, dot, dash
func safeName(n string) string {
	var b strings.Builder
	for _, c := range n {
		if c < 128 && (c == '.' || c == '-' || c == '_' || c >= '0' && c <= '9' || c >= 'a' && c <= 'z' || c >= 'A' && c <= 'Z') {
			b.WriteRune(c)
		}
	}
	if b.Len() == 0 {
		return "Kryfo.apk"
	}
	return b.String()
}

type counting struct {
	f     *os.File
	s     *Server
	d     *download
	pos   int64
	start int64
}

func (c *counting) Read(p []byte) (int, error) {
	if c.start < 0 {
		c.start = c.pos
	}
	n, err := c.f.Read(p)
	c.pos += int64(n)
	c.s.mu.Lock()
	c.d.at = c.pos
	c.s.mu.Unlock()
	return n, err
}

func (c *counting) Seek(off int64, whence int) (int64, error) {
	p, err := c.f.Seek(off, whence)
	if err == nil {
		c.pos = p
		c.s.mu.Lock()
		c.d.at = p
		c.s.mu.Unlock()
	}
	return p, err
}

type watchWriter struct {
	http.ResponseWriter
	rc     *http.ResponseController
	stall  time.Duration
	err    error
	status int
}

func (w *watchWriter) WriteHeader(code int) {
	if w.status == 0 {
		w.status = code
	}
	w.ResponseWriter.WriteHeader(code)
}

func (w *watchWriter) Write(p []byte) (int, error) {
	if w.status == 0 {
		w.status = http.StatusOK
	}
	// a reader that takes nothing for stall lets go of its slot
	w.rc.SetWriteDeadline(time.Now().Add(w.stall))
	n, err := w.ResponseWriter.Write(p)
	if err != nil && w.err == nil {
		w.err = err
	}
	return n, err
}

func isIOS(ua string) bool {
	return strings.Contains(ua, "iPhone") || strings.Contains(ua, "iPad") || strings.Contains(ua, "iPod")
}

// the system a browser runs on, for the page variants: "ios", "android",
// "windows", "linux", or "" for anything else (macs, chromebooks). the user
// agent only; nothing else of the browser is read
func osOf(ua string) string {
	switch {
	case isIOS(ua):
		return "ios"
	case strings.Contains(ua, "Android"):
		return "android"
	case strings.Contains(ua, "Windows"):
		return "windows"
	case strings.Contains(ua, "CrOS"), strings.Contains(ua, "Macintosh"):
		return ""
	case strings.Contains(ua, "Linux"), strings.Contains(ua, "X11"):
		return "linux"
	}
	return ""
}

// the best page for an accept-language header, "en" when none fits
func pickLang(header string, pages map[string]string) string {
	type cand struct {
		tag string
		q   float64
		at  int
	}
	var cs []cand
	for i, part := range strings.Split(header, ",") {
		part = strings.TrimSpace(part)
		if part == "" {
			continue
		}
		tag, params, _ := strings.Cut(part, ";")
		q := 1.0
		if v, ok := strings.CutPrefix(strings.TrimSpace(params), "q="); ok {
			if f, err := strconv.ParseFloat(v, 64); err == nil {
				q = f
			}
		}
		if q <= 0 {
			continue
		}
		cs = append(cs, cand{strings.ToLower(strings.TrimSpace(tag)), q, i})
	}
	sort.SliceStable(cs, func(i, j int) bool { return cs[i].q > cs[j].q })
	for _, c := range cs {
		if t := matchTag(c.tag, pages); t != "" {
			return t
		}
	}
	return "en"
}

func matchTag(tag string, pages map[string]string) string {
	parts := strings.Split(strings.ReplaceAll(tag, "_", "-"), "-")
	lang := parts[0]
	if lang == "zh" {
		trad := false
		for _, p := range parts[1:] {
			switch p {
			case "hant", "tw", "hk", "mo":
				trad = true
			}
		}
		if trad {
			if _, ok := pages["zh_Hant"]; ok {
				return "zh_Hant"
			}
		}
	}
	if _, ok := pages[lang]; ok {
		return lang
	}
	return ""
}

// capListener closes a connection over the caps at once, and any from an
// address that was shut out, so no host can hold the app's descriptors
type capListener struct {
	net.Listener
	s  *Server
	mu sync.Mutex
	n  int
	by map[string]int
}

func (l *capListener) Accept() (net.Conn, error) {
	for {
		c, err := l.Listener.Accept()
		if err != nil {
			return nil, err
		}
		host := hostOf(c.RemoteAddr().String())
		if l.s.shut(host) {
			c.Close()
			continue
		}
		l.mu.Lock()
		if l.n >= maxConns || l.by[host] >= maxHostConns {
			l.mu.Unlock()
			c.Close()
			continue
		}
		l.n++
		l.by[host]++
		l.mu.Unlock()
		return &capConn{Conn: c, l: l, host: host}, nil
	}
}

type capConn struct {
	net.Conn
	l    *capListener
	host string
	once sync.Once
}

func (c *capConn) Close() error {
	err := c.Conn.Close()
	c.once.Do(func() {
		c.l.mu.Lock()
		c.l.n--
		if c.l.by[c.host]--; c.l.by[c.host] <= 0 {
			delete(c.l.by, c.host)
		}
		c.l.mu.Unlock()
	})
	return err
}
