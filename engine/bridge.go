// SPDX-License-Identifier: GPL-3.0-or-later
// the engine's ffi bridge for flutter: identity, the tor onion, ecdh, and
// key export and restore.

package main

import "C"

import (
	"bufio"
	"bytes"
	"context"
	"crypto/aes"
	"crypto/cipher"
	"crypto/ed25519"
	"crypto/rand"
	"crypto/sha256"
	"encoding/base64"
	"encoding/hex"
	"errors"
	"fmt"
	"golang.org/x/crypto/scrypt"
	"io"
	"log"
	"net"
	"net/textproto"
	"os"
	"strings"
	"sync"
	"sync/atomic"
	"time"
	"unsafe"

	"github.com/cretz/bine/control"
	"github.com/cretz/bine/tor"
	"github.com/tyler-smith/go-bip39"
	"golang.org/x/crypto/curve25519"
)

var (
	mu       sync.Mutex
	startMu  sync.Mutex
	torNode  *tor.Tor
	listener net.Listener
	myAddr   string
	inbox    []string

	myEdPriv ed25519.PrivateKey
	myEdPub  ed25519.PublicKey
	myXPriv  [32]byte
	myXPub   [32]byte
	myId     string
)

// kept so the dialer watchdog can relaunch tor. runners read it while a
// start sets it, so it is never a plain string
var savedDir atomic.Pointer[string]

func savedDataDir() string {
	if p := savedDir.Load(); p != nil {
		return *p
	}
	return ""
}

func setSavedDataDir(d string) { savedDir.Store(&d) }

var (
	statusMu     sync.RWMutex
	torStatus    = "off"
	bootstrapPct = 0
	hsdirUploads = 0
)

// debugOn gates every engine log line (see androidLogWriter). off by default
// so release builds stay silent; dart flips it on in debug via HaloSetDebug.
var debugOn int32

//export HaloSetDebug
func HaloSetDebug(on C.int) {
	v := int32(0)
	if on != 0 {
		v = 1
	}
	atomic.StoreInt32(&debugOn, v)
	if v == 1 {
		torCountsWatch()
	}
	mu.Lock()
	dbg := debugTorWriter
	mu.Unlock()
	if dbg != nil {
		atomic.StoreInt32(&dbg.on, v)
	}
}

// gatedWriter feeds tor's DebugWriter. when off it discards everything so
// tor's circuit/HSDir chatter never reaches release logcat.
type gatedWriter struct{ on int32 }

func (g *gatedWriter) Write(p []byte) (int, error) {
	if atomic.LoadInt32(&g.on) == 0 {
		return len(p), nil
	}
	if _, err := log.Writer().Write([]byte(scrubBridges(string(p)))); err != nil {
		return 0, err
	}
	return len(p), nil
}

var debugTorWriter *gatedWriter

func setStatus(s string) {
	statusMu.Lock()
	defer statusMu.Unlock()
	if torStatus != s {
		log.Printf("halo: status %s -> %s", torStatus, s)
		if torStatus == "publishing" {
			notePublished()
		}
		torStatus = s
		torStatusMoved()
		if s == "bootstrapped" || s == "publishing" || s == "reachable" {
			openStartGate()
		}
	}
}

//export HaloPing
func HaloPing() *C.char {
	return C.CString("pong from go engine")
}

//export HaloVersion
func HaloVersion() *C.char {
	return C.CString("halo-engine v0.1.4")
}

//export HaloGenerateIdentity
func HaloGenerateIdentity() *C.char {
	mu.Lock()
	defer mu.Unlock()

	pub, priv, err := ed25519.GenerateKey(rand.Reader)
	if err != nil {
		return C.CString(fmt.Sprintf("error: ed keygen: %v", err))
	}
	setEdKeyLocked(priv)

	if _, err := rand.Read(myXPriv[:]); err != nil {
		return C.CString(fmt.Sprintf("error: x keygen: %v", err))
	}
	curve25519.ScalarBaseMult(&myXPub, &myXPriv)
	putIdentity(mainIdent, xid{priv: myXPriv, pub: myXPub})

	myId = idFromPubkey(pub)
	log.Printf("halo: identity generated: %s", myId)
	return C.CString(myId)
}

// restores identity from hex-encoded ed25519 priv (64 bytes hex = 128 chars) +
// X25519 priv (32 bytes hex = 64 chars). recomputes pubkeys + halo_id.
//
//export HaloRestoreIdentity
func HaloRestoreIdentity(cEdPriv *C.char, cXPriv *C.char) *C.char {
	mu.Lock()
	defer mu.Unlock()

	// as bytes, cleared once decoded: a go string of a key never goes
	edPrivHex := goSecret(cEdPriv)
	xPrivHex := goSecret(cXPriv)
	defer clear(edPrivHex)
	defer clear(xPrivHex)

	edPrivBytes, ok := hexSecret(edPrivHex, ed25519.PrivateKeySize)
	if !ok {
		return C.CString("error: bad ed priv hex")
	}
	xPrivBytes, ok := hexSecret(xPrivHex, 32)
	if !ok {
		clear(edPrivBytes)
		return C.CString("error: bad x priv hex")
	}
	defer clear(xPrivBytes)

	setEdKeyLocked(ed25519.PrivateKey(edPrivBytes))

	copy(myXPriv[:], xPrivBytes)
	curve25519.ScalarBaseMult(&myXPub, &myXPriv)
	putIdentity(mainIdent, xid{priv: myXPriv, pub: myXPub})
	// a restore may have landed another batch book
	batchBookReset()

	myId = idFromPubkey(myEdPub)
	log.Printf("halo: identity restored: %s", myId)
	return C.CString(myId)
}

// swaps the main ed key, mu held. the key it replaces goes from memory:
// readers only ever hold a copy (edKeyCopy), so none signs with zeros
func setEdKeyLocked(priv ed25519.PrivateKey) {
	clear(myEdPriv)
	myEdPriv = priv
	myEdPub = priv.Public().(ed25519.PublicKey)
}

// a copy of the main ed key for one use, nil with none. the caller clears it
func edKeyCopy() ed25519.PrivateKey {
	mu.Lock()
	defer mu.Unlock()
	if myEdPriv == nil {
		return nil
	}
	return bytes.Clone(myEdPriv)
}

//export HaloMyId
func HaloMyId() *C.char {
	mu.Lock()
	defer mu.Unlock()
	return C.CString(myId)
}

//export HaloMyEdPubkey
func HaloMyEdPubkey() *C.char {
	mu.Lock()
	defer mu.Unlock()
	if myEdPub == nil {
		return C.CString("")
	}
	return C.CString(hex.EncodeToString(myEdPub))
}

//export HaloMyXPubkey
func HaloMyXPubkey() *C.char {
	mu.Lock()
	defer mu.Unlock()
	return C.CString(hex.EncodeToString(myXPub[:]))
}

// exports private keys so the dart side can persist them encrypted.
// only call this once after generation; never log or transmit.
//
//export HaloMyEdPrivkey
func HaloMyEdPrivkey() *C.char {
	mu.Lock()
	defer mu.Unlock()
	if myEdPriv == nil {
		return C.CString("")
	}
	return C.CString(hex.EncodeToString(myEdPriv))
}

//export HaloMyXPrivkey
func HaloMyXPrivkey() *C.char {
	mu.Lock()
	defer mu.Unlock()
	return C.CString(hex.EncodeToString(myXPriv[:]))
}

//export HaloIdFromPubkey
func HaloIdFromPubkey(cHex *C.char) *C.char {
	pubHex := goStr(cHex)
	pub, err := hex.DecodeString(pubHex)
	if err != nil {
		return C.CString(fmt.Sprintf("error: bad hex: %v", err))
	}
	return C.CString(idFromPubkey(pub))
}

func idFromPubkey(pub []byte) string {
	h := sha256.Sum256(pub)
	wordlist := bip39.GetWordList()
	bits := uint64(h[0])<<32 | uint64(h[1])<<24 | uint64(h[2])<<16 | uint64(h[3])<<8 | uint64(h[4])
	w1 := wordlist[(bits>>22)&0x7FF]
	w2 := wordlist[(bits>>11)&0x7FF]
	w3 := wordlist[bits&0x7FF]
	return fmt.Sprintf("%s-%s-%s", w1, w2, w3)
}

func deriveSharedKey(ident int, peerXPubHex string) ([32]byte, error) {
	var key [32]byte
	me, err := identityOf(ident)
	if err != nil {
		return key, err
	}
	peerPub, err := hex.DecodeString(peerXPubHex)
	if err != nil || len(peerPub) != 32 {
		return key, fmt.Errorf("bad peer pubkey")
	}
	var peer [32]byte
	copy(peer[:], peerPub)

	shared, err := curve25519.X25519(me.priv[:], peer[:])
	if err != nil {
		return key, err
	}
	key = sha256.Sum256(shared)
	return key, nil
}

//export HaloEncryptFor
func HaloEncryptFor(cIdent C.int, cPeerPub *C.char, cPlain *C.char) *C.char {
	peerPub := goStr(cPeerPub)
	plain := goStr(cPlain)

	key, err := deriveSharedKey(identArg(cIdent), peerPub)
	if err != nil {
		return C.CString(fmt.Sprintf("error: derive: %v", err))
	}

	block, err := aes.NewCipher(key[:])
	if err != nil {
		return C.CString(fmt.Sprintf("error: cipher: %v", err))
	}
	gcm, err := cipher.NewGCM(block)
	if err != nil {
		return C.CString(fmt.Sprintf("error: gcm: %v", err))
	}
	nonce := make([]byte, gcm.NonceSize())
	if _, err := rand.Read(nonce); err != nil {
		return C.CString(fmt.Sprintf("error: nonce: %v", err))
	}
	ct := gcm.Seal(nil, nonce, []byte(plain), nil)
	out := append(nonce, ct...)
	return C.CString(base64.StdEncoding.EncodeToString(out))
}

//export HaloDecryptFrom
func HaloDecryptFrom(cIdent C.int, cPeerPub *C.char, cB64 *C.char) *C.char {
	peerPub := goStr(cPeerPub)
	b64 := goStr(cB64)

	key, err := deriveSharedKey(identArg(cIdent), peerPub)
	if err != nil {
		return C.CString(fmt.Sprintf("error: derive: %v", err))
	}

	raw, err := base64.StdEncoding.DecodeString(b64)
	if err != nil {
		return C.CString(fmt.Sprintf("error: b64: %v", err))
	}
	block, err := aes.NewCipher(key[:])
	if err != nil {
		return C.CString(fmt.Sprintf("error: cipher: %v", err))
	}
	gcm, err := cipher.NewGCM(block)
	if err != nil {
		return C.CString(fmt.Sprintf("error: gcm: %v", err))
	}
	nsize := gcm.NonceSize()
	if len(raw) < nsize {
		return C.CString("error: ciphertext too short")
	}
	nonce, ct := raw[:nsize], raw[nsize:]
	plain, err := gcm.Open(nil, nonce, ct, nil)
	if err != nil {
		return C.CString(fmt.Sprintf("error: open: %v", err))
	}
	return C.CString(string(plain))
}

//export HaloStartListener
func HaloStartListener(cDataDir *C.char) *C.char {
	return C.CString(startListener(goStr(cDataDir)))
}

// the onion address, or a line starting with "error:". plain go so the
// tor tests can drive it; cgo cannot be called from a _test.go file.
func startListener(dataDir string) string {
	// startMu serializes start against shutdown. mu is only taken around
	// the shared vars so other ffi calls don't freeze for the seconds tor
	// takes to come up.
	startMu.Lock()
	defer startMu.Unlock()

	if torIsPaused() {
		return "error: tor is stopped, resume first"
	}
	startRouteWatch()
	startSteps.begin()
	mu.Lock()
	if myAddr != "" && !torClientOnly() {
		addr := myAddr
		mu.Unlock()
		return addr
	}
	up := torNode
	mu.Unlock()
	// a client's tor is started once and never again, with or without an
	// onion left to take down from before it was a client
	if up != nil && torClientOnly() {
		if r := dropOnion(); r != "ok" {
			return r
		}
		return torClientAddr
	}

	if dataDir == "" {
		return "error: empty data dir"
	}
	// a phone's tor is started once per process too: a listen that failed
	// goes again on the same tor, never on a second one
	if up != nil {
		log.Println("halo: tor is up, listening again")
		return onionIn(up, dataDir, false)
	}
	torDataDir := dataDir + "/tor"
	if err := os.MkdirAll(torDataDir, 0700); err != nil {
		return fmt.Sprintf("error: mkdir tor: %v", err)
	}
	torDataDir = torDirTarget(torDataDir)
	setSavedDataDir(dataDir)

	// a hard-killed previous process can leave tor's lock and run files
	// behind, which fail this start. tor is single-instance per data dir and
	// we hold startMu, so removing them here is safe.
	cleanTorRunFiles(torDataDir)

	// a third tor in one process aborts it: only a new process starts one
	if !torMayLaunch() {
		log.Println("halo: tor ran twice in this process, a new one needs a restart")
		return "error: tor start: no more tors in this process"
	}
	setStatus("starting")
	armStartGate()
	log.Println("halo: starting embedded tor...")
	// torArgs start it with DisableNetwork 1
	netWentOff()
	choosePinnedSocks()
	start := func() (*tor.Tor, error) {
		return startTor(nil, &tor.StartConf{
			ProcessCreator: libtorCreator{},
			DataDir:        torDataDir,
			DebugWriter:    newTorDebugWriter(),
			ExtraArgs:      torArgs(),
			// torArgs names the port itself when the pin holds; bine would
			// otherwise add "--SocksPort auto" alongside it.
			NoAutoSocksPort: socksPin() != 0,
			// bine's handshake has no deadline: done below, bounded
			DisableEagerAuth: true,
		})
	}
	t, err := start()
	if err != nil && socksPin() != 0 && torMayLaunch() {
		// something else took the port between choosing it and tor binding
		// it. not worth failing a start over: let tor choose, and the cache
		// resets keep one-shot requests working across a bounce.
		dropSocksPin(err.Error())
		t, err = start()
	}
	if err != nil {
		return fmt.Sprintf("error: tor start: %v", err)
	}
	mu.Lock()
	torNode = t
	// a new tor publishes its onion afresh
	publishedOnce.Store(false)
	close(torGone)
	torGone = make(chan struct{})
	mu.Unlock()
	// whatever control socket we held belonged to the tor before this one,
	// and so did the socks port any cached http client was built against.
	ctrlReset()
	eventReset()
	onionReset()
	nostrResetClient()
	// bine's own connection, only the fallback of ctrlDo now. a tor that
	// does not answer leaves it as it is and the start goes on
	if err := ctrlFallback(t, "AUTHENTICATE", func(c *control.Conn) error {
		return c.Authenticate("")
	}); err != nil {
		log.Printf("halo: bine's control connection: %v", err)
	}
	// stay "starting": tor.Start returns before any circuit exists. the
	// bootstrap watcher owns the flip at a real 100%.
	goWatchBootstrap(t)

	// a linked device's: no onion key, no service, the network on as below
	if torClientOnly() {
		networkOnAtStart(t)
		log.Println("halo: tor runs as a client, no onion of its own")
		return torClientAddr
	}
	return onionIn(t, dataDir, true)
}

// tor's own start, the tests' to stand in for
var startTor = tor.Start

// our onion on tor t, with the key kept in dataDir
func onionIn(t *tor.Tor, dataDir string, first bool) string {
	if t.Control == nil {
		return "error: listen: no control connection"
	}
	// a client from the middle of this start on: the app shreds the old key
	// then, and none is read or made again
	if torClientOnly() {
		return clientStartEnds(t, first)
	}
	keyPath := dataDir + "/onion.key"
	var key ed25519.PrivateKey
	var err error
	if data, rerr := vRead(keyPath); rerr == nil && len(data) == ed25519.PrivateKeySize {
		key = ed25519.PrivateKey(data)
		log.Println("halo: loaded onion key from disk")
	} else {
		_, key, err = ed25519.GenerateKey(rand.Reader)
		if err != nil {
			return fmt.Sprintf("error: gen onion key: %v", err)
		}
		if torClientOnly() {
			return clientStartEnds(t, first)
		}
		if werr := vWrite(keyPath, key); werr != nil {
			log.Printf("halo: onion key save failed: %v", werr)
		} else {
			log.Println("halo: generated and saved new onion key")
		}
	}
	return onionOn(t, key, first)
}

// a start that became a client's after its check: what the client branch
// of the start does
func clientStartEnds(t *tor.Tor, first bool) string {
	if first {
		networkOnAtStart(t)
	}
	log.Println("halo: tor runs as a client, no onion of its own")
	return torClientAddr
}

// our onion on tor t with key. [first]: the start that made t, which also
// puts it on the network. one that does not go up is tried again later
// with the same key: a retry never reads or makes one
func onionOn(t *tor.Tor, key ed25519.PrivateKey, first bool) string {
	if t.Control == nil {
		return "error: listen: no control connection"
	}
	// no status flip here: publishing means nothing while bootstrap is at
	// 50%. the watcher sets it when tor is actually there.
	hsCh, hsSubbed := listenForUploads(t)
	// tor starts with the network off. bine turns it on inside Listen, but
	// only on the branch NoWait skips, so turn it on here, over the engine's
	// own connection (see control_events.go). with no bridge mode yet it
	// stays off: the bounce that sets the mode turns it on.
	if first {
		networkOnAtStart(t)
	}

	listenStart := time.Now()
	var onion *tor.OnionService
	err := onionDo(t, "ADD_ONION", onionAddDeadline(), func(tc *tor.Tor) error {
		var lerr error
		onion, lerr = tc.Listen(context.Background(), &tor.ListenConf{
			NoWait:      true,
			Version3:    true,
			RemotePorts: []int{80},
			Key:         key,
		})
		return lerr
	})
	if err != nil {
		log.Printf("halo: listen failed after %.0fs: %v", time.Since(listenStart).Seconds(), err)
		// the next try listens again and subscribes afresh
		if hsSubbed {
			unlistenUploads(hsCh)
		}
		onionLater(t, key)
		return fmt.Sprintf("error: listen: %v", err)
	}
	log.Printf("halo: listen returned in %.0fs", time.Since(listenStart).Seconds())
	mu.Lock()
	listener = onion
	myAddr = fmt.Sprintf("%s.onion", onion.ID)
	addr := myAddr
	mu.Unlock()
	// made a client while this listened: the onion goes again at once
	if torClientOnly() {
		if r := dropOnion(); r != "ok" {
			return r
		}
		return torClientAddr
	}

	if atomic.CompareAndSwapInt32(&publishWatching, 0, 1) {
		go func() {
			defer atomic.StoreInt32(&publishWatching, 0)
			watchPublishedOn(t, hsCh, hsSubbed, onion.ID)
		}()
	}

	go acceptLoop(onion)

	log.Printf("halo: listening on %s", addr)
	return addr
}

// the first time a new tor goes on the network. held, a picked mode is put
// in place by a bounce of its own; automatic's pass does it for automatic,
// and an unknown mode waits for the bounce that sets it
func networkOnAtStart(t *tor.Tor) {
	if why := networkHold(); why != "" {
		log.Printf("halo: tor stays off the network (%s)", why)
		if mode, _, _ := bridgeMode(); why != errNoMode && mode != bmAuto {
			go reconnectNowFor(whyBridges)
		}
		return
	}
	why, err := networkOn(t, nil)
	switch {
	case err != nil:
		log.Printf("halo: enable network: %v", err)
	case why == errOffline:
		log.Println("halo: tor stays off the network until there is one")
		netParked()
	case why != "":
		log.Printf("halo: tor stays off the network (%s)", why)
	}
}

// DisableNetwork 0, unless there is no network or tor may not go out now.
// both are looked at under the control port's lock, so a park or a mode
// change that comes later goes to tor after this. before runs just ahead
// of the command. why it was not sent, or "" once it was
func networkOn(t *tor.Tor, before func()) (string, error) {
	why := ""
	err := ctrlDo(t, "DisableNetwork 0", func(c *control.Conn) error {
		// put to sleep after the caller looked: it stays asleep
		if torIsPaused() {
			why = "error: tor is asleep"
			return nil
		}
		if netAway() {
			why = errOffline
			return nil
		}
		if why = networkHold(); why != "" {
			return nil
		}
		if before != nil {
			before()
		}
		if err := c.SetConf(control.KeyVals("DisableNetwork", "0")...); err != nil {
			return err
		}
		// here, not after ctrlDo: a fallback call that timed out can still
		// land later, and tor is on the network then all the same
		netWentOn()
		return nil
	})
	// a fallback call that timed out may still write why
	if err != nil {
		return "", err
	}
	return why, nil
}

// tor answered and said no, as against a control port that did not answer
func torRefused(err error) bool {
	var te *textproto.Error
	return errors.As(err, &te)
}

// no network: tor holds its config and stays off until one comes, so it
// does not mark every guard down trying to reach them. told again, as a
// start or a wake may have put it on since this reconnect took it off
func reconnectParks(t *tor.Tor) string {
	log.Println("halo: leaving tor off the network (no network)")
	if err := ctrlDo(t, "DisableNetwork 1", func(c *control.Conn) error {
		if err := c.SetConf(control.KeyVals("DisableNetwork", "1")...); err != nil {
			return err
		}
		netWentOff()
		return nil
	}); err != nil {
		log.Printf("halo: tor would not leave the network: %v", err)
	}
	atomic.StoreInt32(&bounceOff, 0)
	netParked()
	return errOffline
}

// bine writes a fresh torrc and control-port file per run and does not always
// clean them up. a half-written one left by a dying process is read by the
// next start as "invalid port format" and fails it.
func cleanTorRunFiles(dir string) {
	os.Remove(dir + "/lock")
	ents, err := os.ReadDir(dir)
	if err != nil {
		return
	}
	for _, e := range ents {
		n := e.Name()
		if strings.HasPrefix(n, "control-port-") || strings.HasPrefix(n, "torrc-") {
			os.Remove(dir + "/" + n)
		}
	}
}

// tor 0.4.9.5, as go-libtor vendors it, survives exactly one shutdown per
// process. the second tor.Close() either hangs inside the control connection
// or aborts the whole app:
//
//	INTERNAL ERROR: Raw assertion failed in Tor 0.4.9.5 at
//	compat_mutex_pthreads.c:120: Error destroying a mutex.  SIGABRT
//
// so nothing here closes tor, ever. a wedged dialer, a bridge change or a hop
// back onto onion hands tor the config it needs and bounces DisableNetwork,
// which closes every circuit and connection, as tor browser and orbot do to
// apply a bridge change. the consensus and the guards stay, so coming back
// takes a quarter of a second instead of a bootstrap.
//
// serialized on startMu against a start so the two cannot overlap.
var torRestarting int32

var lastTorRestart int64 // unix seconds of the last one, for the cooldown

// how often and how long a publish seen early waits for the status to leave
// starting
var (
	publishSettle    = 200 * time.Millisecond
	publishSettleMax = time.Minute
)

// one watcher of each kind at a time. each parks on a control event listener,
// and one left behind per reconnect is a leak.
var (
	bootstrapWatching int32
	publishWatching   int32
)

func goWatchBootstrap(t *tor.Tor) {
	if !atomic.CompareAndSwapInt32(&bootstrapWatching, 0, 1) {
		return
	}
	go func() {
		defer atomic.StoreInt32(&bootstrapWatching, 0)
		watchBootstrap(t)
	}()
}

func goWatchPublished(t *tor.Tor, onionID string) {
	if t == nil || t.Control == nil || onionID == "" || torClientOnly() {
		return
	}
	if !atomic.CompareAndSwapInt32(&publishWatching, 0, 1) {
		return
	}
	go func() {
		defer atomic.StoreInt32(&publishWatching, 0)
		hsCh, hsSubbed := listenForUploads(t)
		watchPublishedOn(t, hsCh, hsSubbed, onionID)
	}()
}

// subscribe before the thing that would fire: at a start the first UPLOADED
// can arrive while Listen is still setting the onion up, and missing it means
// sitting out the full fallback.
func listenForUploads(t *tor.Tor) (chan control.Event, bool) {
	hsCh := make(chan control.Event, 16)
	return hsCh, subscribeUploads(t, hsCh)
}

// the event connection each HS_DESC watch subscribed on. a SETEVENTS that
// runs out anywhere closes the shared one, and a watch on it hears nothing
// more: it subscribes again (watchPublishedOn)
var uploadSubs sync.Map // chan control.Event -> *control.Conn

func subscribeUploads(t *tor.Tor, hsCh chan control.Event) bool {
	if t == nil || t.Control == nil {
		return false
	}
	// on the event connection, never on bine's: see control_events.go
	c, err := eventConn(t)
	if err != nil {
		log.Printf("halo: HSDesc subscribe failed: %v", err)
		return false
	}
	if aerr := evDo(c, "SETEVENTS HS_DESC", func() error {
		return c.AddEventListener(hsCh, control.EventCodeHSDesc)
	}); aerr != nil {
		log.Printf("halo: HSDesc subscribe failed: %v", aerr)
		uploadSubs.Delete(hsCh)
		return false
	}
	uploadSubs.Store(hsCh, c)
	return true
}

// whether hsCh still hears HS_DESC: subscribed, on the event connection up
// now. a channel subscribed elsewhere (the tests') counts as heard
func uploadsHeard(hsCh chan control.Event, subbed bool) bool {
	if !subbed {
		return false
	}
	v, known := uploadSubs.Load(hsCh)
	if !known {
		return true
	}
	evMu.Lock()
	defer evMu.Unlock()
	return evConn != nil && evConn == v.(*control.Conn)
}

// the HS_DESC subscription of hsCh goes. one whose connection went, went
// with it
func unlistenUploads(hsCh chan control.Event) {
	v, known := uploadSubs.LoadAndDelete(hsCh)
	evMu.Lock()
	c := evConn
	evMu.Unlock()
	if c == nil || (known && v.(*control.Conn) != c) {
		return
	}
	_ = evDo(c, "SETEVENTS", func() error {
		return c.RemoveEventListener(hsCh, control.EventCodeHSDesc)
	})
}

func watchPublishedOn(t *tor.Tor, hsCh chan control.Event, hsSubbed bool, onionID string) {
	gone := torGoneCh()
	defer func() {
		if hsSubbed {
			unlistenUploads(hsCh)
		}
	}()
	for {
		// a subscription that failed or went with its event connection is
		// made again, or the status stays publishing with the onion up
		if !uploadsHeard(hsCh, hsSubbed) {
			hsSubbed = subscribeUploads(t, hsCh)
		}
		if watchHSDirUpload(t, hsCh, hsSubbed, onionID, gone) {
			// a client by now: that onion was taken down
			if torClientOnly() {
				return
			}
			publishedOnce.Store(true)
			break
		}
		select {
		case <-gone:
			return
		default:
		}
		statusMu.RLock()
		stillPub := torStatus == "publishing" || torStatus == "starting"
		statusMu.RUnlock()
		if !stillPub || torClientOnly() {
			return
		}
		// no confirmed upload yet: the same listener stays live, so wait for
		// a late descriptor instead of claiming reachable.
	}
	// up before 100% was read: the flip waits for the status to catch up
	// rather than being lost, within this route
	gen, waited := routeGeneration(), time.Now()
	for torStatusNow() == "starting" {
		if routeGeneration() != gen || time.Since(waited) > publishSettleMax {
			return
		}
		select {
		case <-gone:
			return
		case <-time.After(publishSettle):
		}
	}
	statusMu.Lock()
	if torStatus == "publishing" {
		log.Println("halo: status publishing -> reachable (HSDir uploaded)")
		torStatus = "reachable"
		torStatusMoved()
		notePublished()
		go func() {
			for _, lane := range mainLanes() {
				if _, err := torNostrClientFor(lane); err != nil {
					log.Printf("halo: nostr client pre-warm failed: %v", err)
					return
				}
			}
			log.Println("halo: nostr clients pre-warmed")
		}()
	}
	statusMu.Unlock()
}

// hands tor the bridge configuration it should be using right now. the
// plugin lines, UseBridges and the whole set of Bridge lines go in one
// SETCONF every time bridges are on. naming the plugins again never hangs
// and costs nothing (tor_plugin_test.go), and replacing the whole set means
// tor never mixes a dead set with a new one.
func applyBridgeConf(t *tor.Tor) error {
	if t == nil || t.Control == nil {
		return fmt.Errorf("no control connection")
	}
	if !bridgesEnabled() {
		noteStep("setconf bridges off")
		if err := ctrlDo(t, "UseBridges 0", func(c *control.Conn) error {
			return c.SetConf(control.KeyVals("UseBridges", "0")...)
		}); err != nil {
			return err
		}
		// the lines go too, or a later UseBridges 1 would quietly use the
		// list from last time
		if err := ctrlDo(t, "RESETCONF Bridge", func(c *control.Conn) error {
			return c.ResetConf(&control.KeyVal{Key: "Bridge"})
		}); err != nil {
			return err
		}
		if kv := censorConf(false); kv != nil {
			return ctrlDo(t, "SETCONF censor", func(c *control.Conn) error {
				return c.SetConf(kv...)
			})
		}
		return nil
	}
	noteStep("pt listeners")
	if err := startPTListeners(); err != nil {
		return err
	}
	gen := linesGen.Load()
	var kv []*control.KeyVal
	for _, p := range ptPlugins() {
		kv = append(kv, control.NewKeyVal("ClientTransportPlugin", p))
	}
	kv = append(kv, censorConf(true)...)
	kv = append(kv, control.NewKeyVal("UseBridges", "1"))
	lines := torBridgeLines()
	for _, b := range lines {
		kv = append(kv, control.NewKeyVal("Bridge", b))
	}
	log.Printf("bridges: handing tor %d bridge lines", len(lines))
	noteStep("setconf plugin+bridges")
	if err := ctrlDo(t, "ClientTransportPlugin+Bridge", func(c *control.Conn) error {
		return c.SetConf(kv...)
	}); err != nil {
		return err
	}
	// tor holds these now, unless they changed while it was told
	noteLinesApplied(gen)
	return nil
}

// where the last reconnect got to, and how it ended. a bounce that stalls
// does so inside tor's control port, which says nothing in a release build,
// so it is written down here and shown on the transport screen.
// two slots: the step says where a reconnect is right now, the outcome how
// the last one ended. an outcome is never built from an outcome, or each
// timeout nests inside the one before it.
var (
	reconnectStep    atomic.Value // string, where a running reconnect is
	reconnectOutcome atomic.Value // string, how the last one ended
	reconnectRunning int32
	// when the running one began, unix nanos, 0 when none is
	reconnectSince int64
)

func noteStep(s string) { reconnectStep.Store(s) }

func noteOutcome(s string) { reconnectOutcome.Store(s) }

func lastReconnectStep() string {
	if v, ok := reconnectStep.Load().(string); ok {
		return v
	}
	return ""
}

func lastReconnectOutcome() string {
	if atomic.LoadInt32(&reconnectRunning) == 1 {
		if st := lastReconnectStep(); st != "" {
			return "running, at " + st
		}
		return "running"
	}
	if v, ok := reconnectOutcome.Load().(string); ok {
		return v
	}
	return ""
}

//export HaloLastReconnect
func HaloLastReconnect() *C.char { return C.CString(lastReconnectOutcome()) }

// the bounce itself. "ok", or a line starting with "error:"
func reconnectTor() string { return reconnectTorFor(whyOther) }

// the same, with why it is wanted for the transport screen
func reconnectTorFor(why string) string { return reconnectTorAs(false, why) }

// automatic's own bounce: past the gate and the floor, and it replaces a
// reconnect still running
func reconnectAuto() string { return reconnectTorBy(true, true, whyAuto) }

// how long a reconnect may run before the next one takes over. every control
// command in one carries a deadline, so a healthy one is done well inside it
var stuckAfter = 2 * time.Minute

// how many reconnects got past the guards, for the tests that count storms
var reconnectRuns atomic.Int64

// reconnects claimed and not yet released, replaced ones too, so a test
// can see them all out before it puts back what they read
var reconnectsLive atomic.Int32

// one reconnect at a time, ever. the owner, the running flags and the done
// channel of the one running change together under reconnectMu: a reconnect
// that takes over makes itself the owner and waits for the one it replaced
// to stop at its next step, so two never touch tor at once
var (
	reconnectMu    sync.Mutex
	reconnectOwner int64
	reconnectDone  chan struct{} // closed when the running one has stopped
)

// how long a reconnect that took over waits for the one it replaced. every
// step of that one is bounded, so this is only reached by something new
var supersedeWait = time.Minute

// how long tor gets to drop what it had between network off and the config
var bounceSettle = 500 * time.Millisecond

// tests watch each step a reconnect takes, and which reconnect took it
var reconnectStepHook func(owner int64, step string)

// asked for by hand: no floor, no back-off, and a reconnect still running is
// replaced at once. the result says whether tor took it; an error naming
// the control port means tor is not answering and only a new process helps
func reconnectNow() string { return reconnectNowFor(whyByHand) }

// the same for a change the app asked for, named for the transport screen
func reconnectNowFor(why string) string { return reconnectNowAfter(why, 0) }

// the same, refused when another bounce took the slot less than fresh ago
// or still runs (fresh above zero): that one is still bringing the route back
func reconnectNowAfter(why string, fresh time.Duration) string {
	if torIsPaused() {
		return "error: tor is asleep"
	}
	// asked for by hand while the two calls disagree on the network: the
	// valve tries tor now
	if netOffline.Load() && netDisputed() && modeNeedsTor() && !netValveOpen.Load() {
		log.Println("halo: a reconnect by hand while the network is disputed")
		// counted as a try, so a scheduled one waits its back-off after it
		netGoneMu.Lock()
		netValveN++
		netValveLast = time.Now()
		netGoneMu.Unlock()
		go netValveTry()
		return "ok"
	}
	if autoGateHeld() {
		log.Println("halo: reconnect deferred: automatic is trying a way in")
		return "error: automatic is connecting"
	}
	if fresh > 0 && bouncedWithin(fresh) {
		return "error: too soon"
	}
	routeFreshNetwork()
	atomic.StoreInt64(&lastTorRestart, 0)
	routeBump()
	return reconnectTorFresh(true, false, why, fresh)
}

// the strip's own reconnect for a send that has waited long: the button's,
// but never within a minute of another bounce, which is still bringing the
// route back then. a refusal is a wait, and the strip goes on offering it
//
//export HaloReconnectWaiting
func HaloReconnectWaiting() *C.char { return C.CString(reconnectForWait()) }

func reconnectForWait() string { return reconnectNowAfter(whyRelays, time.Minute) }

// when a reconnect last took the slot. never zeroed, unlike lastTorRestart,
// which the watch clears before its own. reconnectMu
var lastBounceAt time.Time

// a reconnect runs, or one took the slot less than d ago
func bouncedWithin(d time.Duration) bool {
	reconnectMu.Lock()
	defer reconnectMu.Unlock()
	return bouncedWithinLocked(d)
}

func bouncedWithinLocked(d time.Duration) bool {
	return reconnectDone != nil || (!lastBounceAt.IsZero() && time.Since(lastBounceAt) < d)
}

// takes the running slot, or says why not. force, or a running one stuck
// past stuckAfter, replaces the running one; what comes back is then the
// done channel to wait on before touching tor
// and the new run's own done channel, all taken under the one lock: it
// closes that channel and no other
func reconnectClaim(force bool, fresh time.Duration) (me int64, prev, done chan struct{}, err string) {
	reconnectMu.Lock()
	defer reconnectMu.Unlock()
	// checked where the slot is taken, so two such asks can never both pass
	if fresh > 0 && bouncedWithinLocked(fresh) {
		return 0, nil, nil, "error: too soon"
	}
	if reconnectDone != nil {
		since := atomic.LoadInt64(&reconnectSince)
		if !force && (since == 0 || time.Since(time.Unix(0, since)) < stuckAfter) {
			return 0, nil, nil, "error: one already running"
		}
		log.Printf("halo: replacing a reconnect at %q", lastReconnectStep())
		prev = reconnectDone
	}
	reconnectOwner++
	me = reconnectOwner
	done = make(chan struct{})
	reconnectDone = done
	lastBounceAt = time.Now()
	atomic.StoreInt32(&torRestarting, 1)
	reconnectRuns.Add(1)
	reconnectsLive.Add(1)
	return me, prev, done, ""
}

func reconnectMine(me int64) bool {
	reconnectMu.Lock()
	defer reconnectMu.Unlock()
	return reconnectOwner == me
}

// the slot goes back, unless a newer reconnect owns it by now
func reconnectRelease(me int64, done chan struct{}) {
	reconnectMu.Lock()
	if reconnectOwner == me {
		reconnectDone = nil
		atomic.StoreInt32(&torRestarting, 0)
		atomic.StoreInt32(&reconnectRunning, 0)
		atomic.StoreInt64(&reconnectSince, 0)
	}
	reconnectMu.Unlock()
	close(done)
	reconnectsLive.Add(-1)
}

func reconnectTorAs(force bool, why string) string { return reconnectTorBy(force, false, why) }

// the one gate for every bounce. while automatic tries a way in, it alone
// bounces tor: a rescue, the network bounce, the relay watchdog, a mode
// switch or a manual restart would cut its attempt short. the gate has a
// lifetime cap, see autoGateHeld.
func reconnectTorBy(force, auto bool, why string) string {
	return reconnectTorFresh(force, auto, why, 0)
}

// the same, refused as reconnectClaim says for fresh
func reconnectTorFresh(force, auto bool, why string, fresh time.Duration) string {
	// asleep on purpose: the check-in mode takes tor off the network between
	// checks, and every watchdog that finds it quiet comes through here. none
	// of them may bring it back: that is the app's call, not a watchdog's.
	if torIsPaused() {
		log.Println("halo: reconnect skipped: tor is asleep on purpose")
		return "error: tor is asleep"
	}
	if !auto && autoGateHeld() {
		log.Println("halo: reconnect deferred: automatic is trying a way in")
		return "error: automatic is connecting"
	}
	me, prev, done, refused := reconnectClaim(force, fresh)
	if refused != "" {
		return refused
	}
	defer reconnectRelease(me, done)
	if prev != nil {
		select {
		case <-prev:
		case <-time.After(supersedeWait):
			log.Printf("halo: the replaced reconnect did not stop in %s", supersedeWait)
		}
		if !reconnectMine(me) {
			return "error: superseded"
		}
	}

	// a quiet-but-alive relay should not drive a loop. a bounce is cheap, so
	// the floor is a minute.
	now := time.Now().Unix()
	if prev := atomic.LoadInt64(&lastTorRestart); !force && !auto && prev != 0 && now-prev < 60 {
		log.Printf("halo: reconnect skipped: %ds since the last (floor 60s)", now-prev)
		return "error: too soon"
	}
	atomic.StoreInt64(&lastTorRestart, now)
	noteBounce(why)
	noteTorBounced()

	mu.Lock()
	t := torNode
	dir := savedDataDir()
	addr := myAddr
	mu.Unlock()

	if dir == "" {
		log.Println("halo: reconnect skipped: no saved data dir")
		setStatus("off")
		return "error: no data dir"
	}
	// no tor in this process yet, or one that never got a control port: this
	// is a first start, and a first start is the one that is safe. it takes
	// startMu itself.
	if t == nil || t.Control == nil {
		out := startListener(dir)
		if strings.HasPrefix(out, "error:") {
			return out
		}
		return "ok"
	}

	// every control command inside reconnectOn carries its own deadline, so
	// this returns whatever tor does; a wedged control port comes back as an
	// error rather than as a lock nobody will ever release.
	started := time.Now()
	reconnectMu.Lock()
	if reconnectOwner == me {
		atomic.StoreInt64(&reconnectSince, started.UnixNano())
		atomic.StoreInt32(&reconnectRunning, 1)
	}
	reconnectMu.Unlock()
	r := reconnectOn(t, addr, me, auto, reconnectMade(why))
	if reconnectMine(me) {
		noteOutcome(fmt.Sprintf("%s after %s", r, time.Since(started).Round(time.Millisecond)))
	}
	return r
}

// the control work. it does not take startMu: a lock held across a control
// command that never answers blocks every later start. before every step it
// asks whether it is still the reconnect that owns the slot, and one that
// was replaced stops there and touches nothing more: not tor, not the
// status. against other control users ctrlDo's own bounded lock serializes.
// for automatic the relay side is redone in the background: it waits on
// dialers that can take half a minute, and a switch is judged by tor alone.
// made: for a network change, whose kick the open chat takes no turn under
func reconnectOn(t *tor.Tor, addr string, me int64, auto, made bool) string {
	step := func(name string) bool {
		if !reconnectMine(me) {
			log.Printf("halo: reconnect replaced before %q", name)
			return false
		}
		if h := reconnectStepHook; h != nil {
			h(me, name)
		}
		noteStep(name)
		return true
	}
	const superseded = "error: superseded"
	log.Println("halo: reconnecting tor (config change or wedged dialer)")
	if !step("start") {
		return superseded
	}
	atomic.StoreInt32(&bounceOff, 1)
	routeBump()
	statusMu.Lock()
	hsdirUploads = 0
	bootstrapPct = 0
	statusMu.Unlock()
	setStatus("starting")
	// dropped in the background: torNostrClientFor holds that same mutex
	// while it builds a dialer, and without a pinned socks port that waits on
	// the control port. nothing is lost by being late; this only shakes off a
	// dialer that wedged.
	go nostrResetClient()

	// the network goes down first, and the config changes while it is down.
	// changing bridges under a live tor that is part way through a handshake
	// with an unreachable one makes it stop answering its control port
	// altogether: SETCONF never returns and everything queued behind it waits
	// for ever. this is the order tor browser uses for the same change.
	if !step("network off") {
		return superseded
	}
	if err := ctrlDo(t, "DisableNetwork 1", func(c *control.Conn) error {
		if err := c.SetConf(control.KeyVals("DisableNetwork", "1")...); err != nil {
			return err
		}
		netWentOff()
		return nil
	}); err != nil {
		log.Printf("halo: tor would not leave the network: %v", err)
		if !reconnectMine(me) {
			return superseded
		}
		atomic.StoreInt32(&bounceOff, 0)
		setStatus("off")
		return "error: " + err.Error()
	}
	// let it drop what it had before it is told anything else
	time.Sleep(bounceSettle)
	// no network: parked whatever the mode, so the outage valve can find it
	if netAway() && !torIsPaused() {
		return reconnectParks(t)
	}
	// no bridge wanted and none allowed out: nothing to configure, and
	// the network stays off
	if why := networkHold(); why == errNoMode || why == errAutoWait {
		log.Printf("halo: leaving tor off the network (%s)", why)
		atomic.StoreInt32(&bounceOff, 0)
		return why
	}
	if !step("bridge config") {
		return superseded
	}
	confOK := true
	confErr := applyBridgeConf(t)
	if confErr != nil {
		log.Println("halo: bridge config not applied")
		bridgeConfErr.Store(confErr.Error())
		confOK = false
	} else {
		bridgeConfErr.Store("")
	}
	if !step("network on") {
		return superseded
	}
	// put to sleep while this ran: it stays asleep, the wake is the app's
	if torIsPaused() {
		log.Println("halo: tor was put to sleep during the reconnect, leaving it off")
		atomic.StoreInt32(&bounceOff, 0)
		return "error: tor is asleep"
	}
	if netAway() {
		return reconnectParks(t)
	}
	// an unknown mode is never direct, and neither are bridges tor did not
	// take: it would go out on whatever it had before
	why := networkHold()
	if why == "" && !confOK && bridgesEnabled() {
		why = errNoConf
	}
	// tor never answered the config: a control port that is stuck, not
	// bridges tor refused, and the app's restart is for that
	if why == errNoConf && confErr != nil && !torRefused(confErr) {
		why = "error: " + confErr.Error()
	}
	if why != "" {
		log.Printf("halo: leaving tor off the network (%s)", why)
		atomic.StoreInt32(&bounceOff, 0)
		return why
	}
	// what tor says from here on is about the switch an attempt waits on
	why, err := networkOn(t, func() {
		obsArm()
		bounceEpoch.Store(netEpoch.Load())
	})
	if err != nil {
		log.Printf("halo: tor would not come back: %v", err)
		if !reconnectMine(me) {
			return superseded
		}
		atomic.StoreInt32(&bounceOff, 0)
		setStatus("off")
		return "error: " + err.Error()
	}
	if why == errOffline {
		return reconnectParks(t)
	}
	if why != "" {
		log.Printf("halo: leaving tor off the network (%s)", why)
		atomic.StoreInt32(&bounceOff, 0)
		return why
	}
	if !step("watchers") {
		return superseded
	}
	// the new route starts here. anything that connects from now on went
	// through the tor that came back, so it may vouch for it.
	routeBump()
	atomic.StoreInt32(&bounceOff, 0)
	// and again now the network is back, which is the one that matters.
	// tor reopens its socks listener on the way back, and anything rebuilt
	// during the bounce (relay runners loop through torNostrClientFor()
	// throughout) holds a client bound to the old port. the relays heal
	// through relaysAllDead(), a one-shot request does not.
	if auto {
		go func() {
			nostrResetClient()
			relayClearBenches()
			kickRelaysAs(made)
		}()
	} else {
		nostrResetClient()
		relayClearBenches()
		kickRelaysAs(made)
	}
	goWatchBootstrap(t)
	goWatchPublished(t, strings.TrimSuffix(addr, ".onion"))
	log.Println("halo: tor reconnected")
	return "ok"
}

// how long a wake waits for a reconnect under way, and how often it looks
var (
	resumeWait = stuckAfter
	resumeStep = 200 * time.Millisecond
)

// set while tor is quiet because the app asked for it to be: the check-in
// mode runs tor for a minute at a time and wants it silent in between.
var torPaused int32

func torIsPaused() bool { return atomic.LoadInt32(&torPaused) == 1 }

// puts tor to sleep and keeps it there. it does not shut tor down: tor
// survives one shutdown per process, and a day of check-ins is ninety-six of
// them. DisableNetwork=1 closes every connection and circuit instead, and
// waking is the same setting turned back, quick with the consensus it kept.
//
// "ok" when tor went quiet or was not running, "error: ..." when it would
// not take the setting. on an error tor is left exactly as it was.
//
//export HaloTorStop
func HaloTorStop() *C.char { return C.CString(torStop()) }

func torStop() string {
	atomic.StoreInt32(&torPaused, 1)
	mu.Lock()
	t := torNode
	mu.Unlock()
	// in the background, as in reconnectOn: this takes cachedNostrClientMu,
	// which a dialer being built holds for up to half a minute.
	go nostrResetClient()
	if t == nil || t.Control == nil {
		setStatus("off")
		return "ok"
	}
	if err := ctrlDo(t, "DisableNetwork 1", func(c *control.Conn) error {
		if err := c.SetConf(control.KeyVals("DisableNetwork", "1")...); err != nil {
			return err
		}
		netWentOff()
		return nil
	}); err != nil {
		log.Printf("halo: tor would not leave the network: %v", err)
		atomic.StoreInt32(&torPaused, 0)
		return "error: " + err.Error()
	}
	statusMu.Lock()
	hsdirUploads = 0
	bootstrapPct = 0
	statusMu.Unlock()
	setStatus("off")
	log.Println("halo: tor is off the network")
	return "ok"
}

// lets tor run again, and wakes it if it is only asleep. "ok" means awake
// or waking, "start" means there is no tor in this process yet and
// HaloStartListener has to make one.
//
//export HaloTorResume
func HaloTorResume() *C.char { return C.CString(torResume()) }

func torResume() string {
	// put back as it was if the wake is refused
	was := atomic.SwapInt32(&torPaused, 0)
	mu.Lock()
	t := torNode
	addr := myAddr
	mu.Unlock()
	if t == nil || t.Control == nil {
		return "start"
	}
	// a reconnect under way puts the network back itself, with its config:
	// waited for, as long as one may run, then refused
	for t0 := time.Now(); atomic.LoadInt32(&torRestarting) == 1; {
		if time.Since(t0) >= resumeWait {
			atomic.StoreInt32(&torPaused, was)
			return "error: a reconnect is running"
		}
		time.Sleep(resumeStep)
	}
	// bridges wanted that tor does not hold yet: told first, as a check-in
	// does, and never woken without them
	if bridgesEnabled() && !bridgesApplied() && bridgeModeKnown() {
		if err := applyBridgeConf(t); err != nil {
			log.Println("halo: bridge config not applied before the wake")
		}
	}
	if why := networkHold(); why != "" {
		// automatic is awake now and finds its way in: its pass puts a
		// step in place, and the hold keeps tor off until then
		if mode, _, _ := bridgeMode(); mode == bmAuto && why != errNoMode {
			log.Printf("halo: awake, off the network until automatic has a way (%s)", why)
			autoKick()
			return "ok"
		}
		log.Printf("halo: tor stays asleep (%s)", why)
		atomic.StoreInt32(&torPaused, was)
		return why
	}
	why, err := networkOn(t, nil)
	if err != nil {
		log.Printf("halo: tor would not come back: %v", err)
		return "error: " + err.Error()
	}
	switch why {
	case "":
	case errOffline:
		// awake, but off the network until there is one: the change that
		// brings it bounces tor on
		log.Println("halo: awake, off the network until there is one")
		netParked()
		setStatus("starting")
		return "ok"
	case "error: tor is asleep":
		// put back to sleep while this woke it: it stays asleep, and the
		// app keeps it held
		log.Println("halo: put back to sleep during the wake")
		return why
	default:
		// a mode that came meanwhile puts its own way in place
		log.Printf("halo: awake, off the network (%s)", why)
		setStatus("starting")
		return "ok"
	}
	statusMu.Lock()
	hsdirUploads = 0
	statusMu.Unlock()
	// the socks port the sleeping tor had is not the one it has now, so the
	// cached client goes
	nostrResetClient()
	setStatus("starting")
	goWatchBootstrap(t)
	if id := strings.TrimSuffix(addr, ".onion"); id != "" {
		goWatchPublished(t, id)
	}
	// every relay runner that found tor asleep is parked in a fifteen-minute
	// sleep that only a kick ends, so the wake kicks, whoever asked for it.
	relayClearBenches()
	kickForTorBack()
	log.Println("halo: tor is back on the network")
	return "ok"
}

//export HaloTorPaused
func HaloTorPaused() C.int {
	if torIsPaused() {
		return 1
	}
	return 0
}

func newTorDebugWriter() *gatedWriter {
	mu.Lock()
	defer mu.Unlock()
	debugTorWriter = &gatedWriter{on: atomic.LoadInt32(&debugOn)}
	return debugTorWriter
}

func acceptLoop(l net.Listener) {
	for {
		conn, err := l.Accept()
		if err != nil {
			log.Printf("halo: accept err: %v", err)
			return
		}
		log.Printf("halo: incoming connection from %s", conn.RemoteAddr())
		go handleConn(conn)
	}
}

func handleConn(conn net.Conn) {
	defer conn.Close()
	// so many doors at once, no more. the ninth is shut unread.
	select {
	case inboxSlots <- struct{}{}:
	default:
		log.Printf("halo: door full, dropped a connection")
		return
	}
	defer func() { <-inboxSlots }()
	// a line is one write: ten seconds is generous over tor. a sender with
	// more lines for us keeps the stream, up to doorLife and
	// doorLinesPerStream, each within doorNextLine of the last.
	opened := time.Now()
	deadline := func(d time.Duration) time.Time {
		if end := opened.Add(doorLife); opened.Add(d).After(end) || time.Now().Add(d).After(end) {
			return end
		}
		return time.Now().Add(d)
	}
	conn.SetReadDeadline(deadline(doorFirstLine))
	r := bufio.NewReaderSize(conn, 64<<10)
	for n := 0; n < doorLinesPerStream; n++ {
		// a linking device's bundles line is long (~87 KB): over a slow
		// bridge it gets longer, while a link waits for it
		if b, err := r.Peek(len(linkLinePrefix)); err == nil && string(b) == linkLinePrefix && linkWaiting() {
			conn.SetReadDeadline(deadline(linkLineWait))
		}
		line, err := readDoorLine(r)
		if err != nil {
			if err != io.EOF {
				log.Printf("halo: read err: %v", err)
			}
			return
		}
		line = strings.TrimSpace(line)
		// a linked device asking for its history copy, under the link's
		// key: answered with what it asked for, never the inbox
		if ans, ok := histDoorTake(line); ok {
			conn.SetWriteDeadline(time.Now().Add(histAskWait))
			if _, err := conn.Write([]byte(ans + "\n")); err != nil {
				return
			}
			conn.SetReadDeadline(deadline(doorNextLine))
			continue
		}
		// a linking device's bundles, for the link that waits with its
		// token: never the inbox. with no link waiting it is junk below
		if linkDoorTake(line) {
			conn.SetWriteDeadline(time.Now().Add(10 * time.Second))
			if _, err := conn.Write([]byte(doorAck)); err != nil {
				return
			}
			conn.SetReadDeadline(deadline(doorNextLine))
			continue
		}
		// junk never reaches dart's trial decrypts, and a full or repeated
		// inbox takes nothing more. no ack either way: an honest sender
		// retries through its backoff, a flood learns nothing.
		if !inboxShapeOK(line) {
			log.Printf("halo: dropped %d bytes that are not a message", len(line))
			return
		}
		if !inboxPut(line) {
			log.Printf("halo: inbox full or repeat, dropped %d bytes", len(line))
			return
		}
		conn.SetWriteDeadline(time.Now().Add(10 * time.Second))
		if _, err := conn.Write([]byte(doorAck)); err != nil {
			return
		}
		log.Printf("halo: received %d bytes", len(line))
		conn.SetReadDeadline(deadline(doorNextLine))
	}
}

//export HaloGetStatus
func HaloGetStatus() *C.char {
	return C.CString(statusLine())
}

//export HaloDrainInbox
func HaloDrainInbox() *C.char {
	mu.Lock()
	defer mu.Unlock()
	if len(inbox) == 0 {
		return C.CString("")
	}
	out := strings.Join(inbox, "\n")
	inboxDrained()
	return C.CString(out)
}

//export HaloSendTo
func HaloSendTo(cAddr *C.char, cMsg *C.char) *C.char {
	return C.CString(sendDirect(goStr(cAddr), goStr(cMsg)))
}

// HaloSendTo with the line's place in the door's queue: 1 a message, 2 the
// rest (doorq.go). anything else is a message
//
//export HaloSendToAs
func HaloSendToAs(cPri C.int, cAddr *C.char, cMsg *C.char) *C.char {
	pri := int(cPri)
	if pri != doorRest {
		pri = doorMessage
	}
	return C.CString(sendDirectAs(goStr(cAddr), goStr(cMsg), pri))
}

// the chat on screen, "" when none: its lines go first and its onion stops
// resting
//
//export HaloDoorFocus
func HaloDoorFocus(cOnion *C.char) *C.char {
	doorFocus(goStr(cOnion))
	return C.CString("ok")
}

// a message came from this contact: their onion stops resting
//
//export HaloDoorAwake
func HaloDoorAwake(cOnion *C.char) *C.char {
	doorAwake(goStr(cOnion))
	return C.CString("ok")
}

// what HaloSendTo answers before our onion is published. callers take the
// relay at once, as for a direct route that is down
const errNotPublished = "error: not published yet"

// set once this tor has put our descriptor up, kept through bounces and
// wakes: tor keeps its intro points through those and uploads again only
// on its own clock, an hour or two later
var publishedOnce atomic.Bool

// how long a first publish may hold the direct route, for an upload that
// is never heard of (no event subscription, a stuck event connection)
var directAfter = 30 * time.Second

// the direct route joins once our onion is published: until then a send
// goes by the relays alone instead of waiting on a dial beside the publish.
// only the first publish of this tor counts, so a bounce changes nothing
func directOpen() bool {
	switch torStatusNow() {
	case "reachable":
		return true
	case "publishing":
		if publishedOnce.Load() {
			return true
		}
		txMu.RLock()
		since := pubSince
		txMu.RUnlock()
		return !since.IsZero() && time.Since(since) > directAfter
	}
	return false
}

func sendDirect(addr, msg string) string { return sendDirectAs(addr, msg, doorMessage) }

func sendDirectAs(addr, msg string, pri int) string {
	mu.Lock()
	t := torNode
	mu.Unlock()
	if t == nil {
		return "error: tor not started"
	}
	if !directOpen() {
		return errNotPublished
	}
	if err := sendToAs(t, addr, msg, pri); err != nil {
		return "error: " + err.Error()
	}
	log.Printf("halo: sent %d bytes to %s", len(msg), addr)
	return "ok"
}

// a typing frame straight to the peer's door (sendTyping). nothing about
// it is logged: not the onion, not the size, not the outcome
//
//export HaloSendTyping
func HaloSendTyping(cAddr *C.char, cMsg *C.char) *C.char {
	addr := goStr(cAddr)
	msg := goStr(cMsg)
	mu.Lock()
	t := torNode
	mu.Unlock()
	if t == nil {
		return C.CString("error: tor not started")
	}
	if err := sendTyping(t, addr, msg); err != nil {
		return C.CString("error: " + typingWhy(err))
	}
	return C.CString("ok")
}

// what dart hears of a failed typing line: the kind of failure, never a
// dial error that could name the onion
func typingWhy(err error) string {
	switch {
	case errors.Is(err, errTypingRoute), errors.Is(err, errTypingShape), errors.Is(err, errTypingTo):
		return err.Error()
	case errors.Is(err, context.DeadlineExceeded):
		return "timeout"
	default:
		return "not delivered"
	}
}

// the door answers "ack\n" and nothing else. only that many bytes are read,
// and anything other than exactly that is no ack
func readAck(r io.Reader) error {
	b := make([]byte, len(doorAck))
	if _, err := io.ReadFull(r, b); err != nil {
		return err
	}
	if string(b) != doorAck {
		return fmt.Errorf("not an ack")
	}
	return nil
}

const doorAck = "ack\n"

func main() {}

// derives the 3-word BIP-39 halo id from an ed25519 public key hex string.
// used during back-pair when a stranger's first message arrives and we need
// to compute their halo id from the identity key in the libsignal envelope.
//
//export HaloIdFromEdPub
func HaloIdFromEdPub(cHexPub *C.char) *C.char {
	hexPub := goStr(cHexPub)
	pub, err := hex.DecodeString(hexPub)
	if err != nil || len(pub) != 32 {
		return C.CString("")
	}
	return C.CString(idFromPubkey(pub))
}

// opens a v1 backup: "halo-backup:v1:" + base64(salt || nonce ||
// ciphertext+tag), scrypt (32768 / 8 / 1) and AES-256-GCM. returns the
// plaintext, or "error: wrong passphrase or corrupt" on auth failure.
//
//export HaloDecryptBackup
func HaloDecryptBackup(cBlob, cPassphrase *C.char) *C.char {
	blob := goStr(cBlob)
	passphrase := goStr(cPassphrase)
	prefix := "halo-backup:v1:"
	if !strings.HasPrefix(blob, prefix) {
		return C.CString("error: not a halo backup")
	}
	raw, err := base64.StdEncoding.DecodeString(blob[len(prefix):])
	if err != nil {
		return C.CString("error: bad base64")
	}
	if len(raw) < 16+12+16 {
		return C.CString("error: blob too short")
	}
	salt := raw[:16]
	rest := raw[16:]
	key, err := scrypt.Key([]byte(passphrase), salt, 32768, 8, 1, 32)
	if err != nil {
		return C.CString("error: scrypt: " + err.Error())
	}
	block, err := aes.NewCipher(key)
	if err != nil {
		return C.CString("error: aes: " + err.Error())
	}
	gcm, err := cipher.NewGCM(block)
	if err != nil {
		return C.CString("error: gcm: " + err.Error())
	}
	nonceSize := gcm.NonceSize()
	nonce := rest[:nonceSize]
	ct := rest[nonceSize:]
	plain, err := gcm.Open(nil, nonce, ct, nil)
	if err != nil {
		return C.CString("error: wrong passphrase or corrupt")
	}
	return C.CString(string(plain))
}

// the streamed backup. the v1 blob above holds the whole payload in memory
// several times over; v2 is written a chunk at a time: one key from the
// passphrase and a salt, then every record sealed on its own with a nonce
// made of its index. same scrypt and aes-256-gcm as v1. the record layout
// lives on the dart side; these three do the cryptography on raw buffers so
// a chunk is not copied through a c string.

// derives the backup key. salt is exactly 16 bytes. returns the key as
// hex, or "error: ...". the passphrase and the key are cleared here
//
//export HaloBackupKey
func HaloBackupKey(cPassphrase *C.char, cSalt *C.uchar) *C.char {
	salt := C.GoBytes(unsafe.Pointer(cSalt), 16)
	pass := goSecret(cPassphrase)
	key, err := scrypt.Key(pass, salt, 32768, 8, 1, 32)
	clear(pass)
	if err != nil {
		return C.CString("error: scrypt: " + err.Error())
	}
	defer clear(key)
	return cHexSecret(key)
}

func backupGCM(key []byte) (cipher.AEAD, error) {
	if len(key) != 32 {
		return nil, fmt.Errorf("bad key")
	}
	block, err := aes.NewCipher(key)
	if err != nil {
		return nil, err
	}
	return cipher.NewGCM(block)
}

// the nonce is the record index, so no two records under one key share
// one, and a record moved to another place in the file fails to open.
// the record type rides as additional data for the same reason.
func backupNonce(index uint64) []byte {
	n := make([]byte, 12)
	for i := 0; i < 8; i++ {
		n[11-i] = byte(index >> (8 * i))
	}
	return n
}

// seals inLen bytes at in into out, which must have room for inLen+16,
// under the key handle [h] (HaloChunkKeyOpen). the bytes are read and
// written in place: no go copy of the plaintext is made. returns the
// sealed length, or -1.
//
//export HaloSealChunk
func HaloSealChunk(h C.longlong, index C.ulonglong, typ C.uchar, in *C.uchar, inLen C.int, out *C.uchar) C.int {
	if inLen < 0 || in == nil || out == nil {
		return -1
	}
	n := int(inLen)
	plain := unsafe.Slice((*byte)(unsafe.Pointer(in)), n)
	dst := unsafe.Slice((*byte)(unsafe.Pointer(out)), n+16)
	return C.int(sealChunkAt(int64(h), uint64(index), byte(typ), plain, dst))
}

// [plain] sealed into [dst], which has room for it and the tag: the
// sealed length, or -1
func sealChunkAt(h int64, index uint64, typ byte, plain, dst []byte) int {
	gcm := chunkKeyOf(h)
	if gcm == nil || cap(dst) < len(plain)+gcm.Overhead() {
		return -1
	}
	return len(gcm.Seal(dst[:0], backupNonce(index), plain, []byte{typ}))
}

// opens inLen sealed bytes at in into out, which must have room for inLen,
// under the key handle [h]. returns the plaintext length, or -1 when the
// key is wrong, the record was moved, or the bytes were changed.
//
//export HaloOpenChunk
func HaloOpenChunk(h C.longlong, index C.ulonglong, typ C.uchar, in *C.uchar, inLen C.int, out *C.uchar) C.int {
	if inLen < 16 || in == nil || out == nil {
		return -1
	}
	n := int(inLen)
	ct := unsafe.Slice((*byte)(unsafe.Pointer(in)), n)
	dst := unsafe.Slice((*byte)(unsafe.Pointer(out)), n)
	return C.int(openChunkAt(int64(h), uint64(index), byte(typ), ct, dst))
}

// [sealed] opened into [dst]: the plaintext length, or -1
func openChunkAt(h int64, index uint64, typ byte, sealed, dst []byte) int {
	gcm := chunkKeyOf(h)
	if gcm == nil || len(sealed) < gcm.Overhead() || cap(dst) < len(sealed) {
		return -1
	}
	plain, err := gcm.Open(dst[:0], backupNonce(index), sealed, []byte{typ})
	if err != nil {
		return -1
	}
	return len(plain)
}

// how long one watch waits for an upload before it looks again. set by the
// tests alone
var hsdirWaitNs atomic.Int64

func hsdirWait() time.Duration {
	if d := hsdirWaitNs.Load(); d > 0 {
		return time.Duration(d)
	}
	return 120 * time.Second
}

// watchHSDirUpload reads tor's HS_DESC events and returns true as soon as
// our descriptor is uploaded, or false after hsdirWait. most networks
// upload within 5-15 seconds.
func watchHSDirUpload(t *tor.Tor, ch chan control.Event, subbed bool, onionID string, gone chan struct{}) bool {
	timeout := time.After(hsdirWait())
	if t == nil || t.Control == nil || !subbed {
		select {
		case <-gone:
		case <-timeout:
		}
		return false
	}

	// how many hsdirs we have handed the descriptor to. the hashring is six
	// per replica, so three is a comfortable majority of one replica and the
	// descriptor is fetchable well before that.
	uploads := 0
	const enough = 3
	for {
		select {
		case ev := <-ch:
			hs, ok := ev.(*control.HSDescEvent)
			if !ok {
				continue
			}
			// log every action, not just the two we care about. an upload
			// that is never attempted looks identical to one that fails if
			// you only watch for FAILED.
			mine := hs.Address == onionID || hs.Address == onionID+".onion"
			log.Printf(
				"halo: HS_DESC %s addr=%s hsdir=%s reason=%s mine=%t",
				hs.Action, hs.Address, hs.HSDir, hs.Reason, mine,
			)
			if hs.Action == "UPLOAD" && mine {
				uploads++
				statusMu.Lock()
				hsdirUploads = uploads
				statusMu.Unlock()
				if uploads == enough {
					log.Printf(
						"halo: descriptor handed to %d hsdirs, treating as published",
						uploads,
					)
					return true
				}
			}
			if hs.Action == "UPLOADED" && mine {
				log.Printf("halo: HS_DESC UPLOADED received for %s", onionID)
				return true
			}
		// a watcher for a tor that is gone gives up its slot
		case <-gone:
			return false
		case <-timeout:
			log.Printf("halo: no hsdir upload confirmed in %s, staying in publishing and still trying", hsdirWait())
			return false
		}
	}
}

// closed and replaced under mu whenever torNode changes, so a watcher of
// the tor before lets go
var torGone = make(chan struct{})

func torGoneCh() chan struct{} {
	mu.Lock()
	defer mu.Unlock()
	return torGone
}

// for the tests, which set torNode themselves
func torGoneNow() {
	mu.Lock()
	close(torGone)
	torGone = make(chan struct{})
	mu.Unlock()
}

// polls tor for real bootstrap progress. tor.Start only means the process
// is up; the network comes alive inside Listen, so this is the only true
// progress signal. it stops at 100%, when tor is put to sleep, or when the
// tor it watches is not this process's any more. never on a clock: a
// watcher that gave up left the status at starting for good after a long
// spell with no network.
var (
	bootPoll     = 2 * time.Second
	bootPollSlow = 15 * time.Second
	bootFast     = 10 * time.Minute
	// past bootEndPct tor is building its first circuits and 100% is
	// close: asked this often, so tor up is read as it happens. no event
	// subscription for it: a SETEVENTS that never answers holds the event
	// connection's read lock, and the onion's upload events with it
	bootPollEnd = 250 * time.Millisecond
	bootEndPct  = 75
	// a tor held there, behind a censor, goes back to the usual poll
	bootEndFor = 30 * time.Second
)

func watchBootstrap(t *tor.Tor) {
	clockTorClear()
	lastPct := -1
	gen := routeGeneration()
	began := time.Now()
	var endAt time.Time
	// asks in a row tor's control port did not answer
	silent := 0
	for {
		if t == nil || t.Control == nil || torIsPaused() {
			return
		}
		mu.Lock()
		cur := torNode
		mu.Unlock()
		if cur != t {
			return
		}
		// a bounce set the percentage to 0: whatever tor says next is news,
		// even the number this watcher saw before it
		if g := routeGeneration(); g != gen {
			gen, lastPct, endAt = g, -1, time.Time{}
		}
		var kv []*control.KeyVal
		err := ctrlDo(t, "GETINFO bootstrap-phase", func(c *control.Conn) error {
			var gerr error
			kv, gerr = c.GetInfo("status/bootstrap-phase")
			return gerr
		})
		if err != nil {
			// a control port that stopped answering says nothing of tor:
			// the start's sockets do not wait on it, their dials tell
			if silent++; silent == 3 {
				log.Println("halo: tor's control port is silent, the start's sockets dial")
				openStartGate()
			}
		} else {
			silent = 0
		}
		if err == nil && len(kv) > 0 {
			noteTorPhaseClock(kv[0].Val)
			pct := parseBootstrapPct(kv[0].Val)
			if pct != lastPct {
				lastPct = pct
				statusMu.Lock()
				bootstrapPct = pct
				noteBootstrapProgress(pct)
				statusMu.Unlock()
				startSteps.torPct(pct)
				log.Printf("halo: tor bootstrap %d%%", pct)
			}
			if pct >= 100 {
				noteTorUp(t)
				startSteps.torReady()
				statusMu.Lock()
				cur := torStatus
				statusMu.Unlock()
				if cur != "reachable" {
					setStatus(upStatus())
					if !torClientOnly() {
						notePublishing()
					}
				}
				return
			}
		}
		// with no network there is nothing to climb: ask less often
		wait := bootPoll
		if lastPct >= bootEndPct {
			if endAt.IsZero() {
				endAt = time.Now()
			}
			if time.Since(endAt) < bootEndFor {
				wait = bootPollEnd
			}
		}
		if time.Since(began) > bootFast || netAway() {
			wait = bootPollSlow
		}
		time.Sleep(wait)
	}
}

func parseBootstrapPct(v string) int {
	i := strings.Index(v, "PROGRESS=")
	if i < 0 {
		return 0
	}
	v = v[i+len("PROGRESS="):]
	n := 0
	for _, c := range v {
		if c < '0' || c > '9' {
			break
		}
		n = n*10 + int(c-'0')
	}
	return n
}
