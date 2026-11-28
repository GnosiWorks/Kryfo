// SPDX-License-Identifier: GPL-3.0-or-later
package main

// public handles: @wren instead of three words, for people who want to be
// findable on purpose. the one central registry in kryfo. it holds a handle,
// the invite it points at (already public) and the key that claimed it, not
// who you talk to or who looked you up. off by default.
//
// ownership is proved with the identity key the invite's three words come
// from. a claim signs the handle, the invite and the time; a release signs
// the handle and the time under a different prefix. so a claim cannot be
// used as a release or the other way round, and the registry takes neither
// once it is old.

import (
	"bytes"
	"context"
	"crypto/ed25519"
	"crypto/sha256"
	"encoding/hex"
	"encoding/json"
	"fmt"
	"io"
	"net/http"
	"net/http/httptrace"
	"regexp"
	"strings"
	"sync/atomic"
	"time"
)

import "C"

// the service lives on the same box as the relay, and is reached over tor
// on private, straight on fast (services.go). a var so tests can point it at a stand-in.
var handleBase = "https://relay.kryfo.app"

// lowercase, digits and underscore, 3-20. no unicode: a handle that can be
// spelled two ways is a handle someone can impersonate.
var handleOK = regexp.MustCompile(`^[a-z0-9_]{3,20}$`)

// the texts the registry verifies (server/handle, claimMsgV2 and
// releaseMsgV2). the invite goes in as its hash, so the message stays short
// and still names exactly one invite.
func handleClaimMsg(h, invite string, ts int64) string {
	sum := sha256.Sum256([]byte(invite))
	return fmt.Sprintf("kryfo-handle-claim-v2:%s:%s:%d", h, hex.EncodeToString(sum[:]), ts)
}

func handleReleaseMsg(h string, ts int64) string {
	return fmt.Sprintf("kryfo-handle-release-v2:%s:%d", h, ts)
}

// a release signs its lock in (server/handle, releaseMsgV3)
func handleReleaseMsgV3(h string, ts int64, lock string) string {
	return fmt.Sprintf("kryfo-handle-release-v3:%s:%d:%s", h, ts, lock)
}

// the text whose signature locks a released handle for 30 days. ed25519
// signs it the same every time: the release sends its hash, a reclaim the
// signature itself, so the registry keeps nothing that names the key
func handleLockMsg(h string) string { return "kryfo-handle-lock-v1:" + h }

func handleLockSig(priv ed25519.PrivateKey, h string) []byte {
	return ed25519.Sign(priv, []byte(handleLockMsg(h)))
}

// [back]: a handle this key let go in the last 30 days, taken back by
// showing the lock's signature
func handleClaimBody(priv ed25519.PrivateKey, h, invite, bio string, ts int64, back bool) []byte {
	sig := ed25519.Sign(priv, []byte(handleClaimMsg(h, invite, ts)))
	m := map[string]string{
		"handle": h,
		"invite": invite,
		"bio":    bio,
		"ts":     fmt.Sprint(ts),
		"v":      "2",
		"pubkey": hex.EncodeToString(priv.Public().(ed25519.PublicKey)),
		"sig":    hex.EncodeToString(sig),
	}
	if back {
		m["unlock"] = hex.EncodeToString(handleLockSig(priv, h))
	}
	body, _ := json.Marshal(m)
	return body
}

func handleReleaseBody(priv ed25519.PrivateKey, h string, ts int64) []byte {
	sum := sha256.Sum256(handleLockSig(priv, h))
	lock := hex.EncodeToString(sum[:])
	sig := ed25519.Sign(priv, []byte(handleReleaseMsgV3(h, ts, lock)))
	body, _ := json.Marshal(map[string]string{
		"handle": h,
		"ts":     fmt.Sprint(ts),
		"v":      "2",
		"lock":   lock,
		"pubkey": hex.EncodeToString(priv.Public().(ed25519.PublicKey)),
		"sig":    hex.EncodeToString(sig),
	})
	return body
}

func handleKey() ed25519.PrivateKey {
	return edKeyCopy()
}

// the own handle's lane, apart from people search and the circuits that
// carry the contacts: over tor on private, straight on fast. a tor still
// starting is waited for inside the call's bound. a var so the tests can
// stand in for it
var handleHTTP = func() (*http.Client, error) {
	ctx, cancel := context.WithTimeout(context.Background(), handleWait)
	defer cancel()
	return ownHandleClient(ctx)
}

// a cold circuit can take most of a minute to answer. one bound for the
// whole call, from before the client is fetched: building it can wait on
// tor's locks. the app waits a little longer than this (app/engine.dart,
// registryWait). a var for the tests
var handleWait = 60 * time.Second

// the most of a registry answer read. a v4 invite is about 2.7k characters
// and an answer may come to carry one, with its json around it
const handleReplyMax = 16 << 10

// the lane's client, or the call's own deadline if that comes first. a
// client still being built is kept for the next call
func handleClient(ctx context.Context) (*http.Client, error) {
	type got struct {
		c   *http.Client
		err error
	}
	ch := make(chan got, 1)
	go func() {
		c, err := handleHTTP()
		ch <- got{c, err}
	}()
	select {
	case g := <-ch:
		return g.c, g.err
	case <-ctx.Done():
		return nil, ctx.Err()
	}
}

// the waits before a call that got no answer goes again: three tries in
// all, each on a new circuit, all inside handleWait. a var for the tests
var handleBackoff = []time.Duration{2 * time.Second, 5 * time.Second}

// tor carries: the registry is reached over it on private. a call there
// that got no answer while it does not says so. a var for the tests
var handleTorUp = torCarriesNow

// the own handle's lane takes a new socks name, so its next streams take a
// new circuit and a new exit. a var for the tests
var handleNewCircuit = func() {
	// taken before dropLane, which forgets the client without closing it;
	// its sockets close once no lock is held
	cachedNostrClientMu.Lock()
	old := cachedNostrClients["tor:"+laneOwnHandle]
	cachedNostrClientMu.Unlock()
	dropLane(laneOwnHandle)
	if old != nil {
		old.CloseIdleConnections()
	}
}

// the answer the app gets for a call that got none: tor not carrying is
// named, since the registry was never asked. "no answer" tells the app a
// claim may have landed all the same
func handleNoAnswer(err error) string {
	if modeNeedsTor() && !handleTorUp() {
		return "error: no tor"
	}
	return "error: no answer: " + err.Error()
}

// one registry call inside ctx, on the client [clientOf] gives. a try that
// got no answer goes again after its wait on a new circuit ([renew]), and
// so does a gateway's 502 or 504. a post only when none of it went out: the
// registry may have taken one whose answer was lost. a busy registry is
// never asked again at once
func handleDo(ctx context.Context, clientOf func(context.Context) (*http.Client, error),
	renew func(), mk func() (*http.Request, error), post bool) (*http.Response, error) {
	for i := 0; ; i++ {
		client, err := clientOf(ctx)
		if err != nil {
			return nil, err
		}
		req, err := mk()
		if err != nil {
			return nil, err
		}
		var sent atomic.Bool
		trace := &httptrace.ClientTrace{WroteRequest: func(w httptrace.WroteRequestInfo) {
			if w.Err == nil {
				sent.Store(true)
			}
		}}
		resp, err := client.Do(req.WithContext(httptrace.WithClientTrace(ctx, trace)))
		again := false
		if err != nil {
			again = !post || !sent.Load()
		} else if resp.StatusCode == http.StatusBadGateway || resp.StatusCode == http.StatusGatewayTimeout {
			again = !post
		}
		if !again || i >= len(handleBackoff) || ctx.Err() != nil {
			return resp, err
		}
		if resp != nil {
			resp.Body.Close()
		}
		t := time.NewTimer(handleBackoff[i])
		select {
		case <-ctx.Done():
			t.Stop()
			if err == nil {
				err = fmt.Errorf("status %d", resp.StatusCode)
			}
			return nil, err
		case <-t.C:
		}
		if renew != nil {
			renew()
		}
	}
}

// is this handle free? returns "free", "taken", or an error string.
//
//export HaloHandleCheck
func HaloHandleCheck(cHandle *C.char) *C.char {
	return C.CString(handleCheck(goStr(cHandle)))
}

func handleCheck(raw string) string {
	return handleCheckOn(raw, handleClient, func() { handleNewCircuit() })
}

// the check on the client [clientOf] gives, [renew] making it a new circuit:
// the registry's lane, or the decoy's own (quiet.go)
func handleCheckOn(raw string, clientOf func(context.Context) (*http.Client, error), renew func()) string {
	h := strings.ToLower(strings.TrimSpace(raw))
	if !handleOK.MatchString(h) {
		return "error: 3-20 characters, letters numbers underscore"
	}
	ctx, cancel := context.WithTimeout(context.Background(), handleWait)
	defer cancel()
	body, _ := json.Marshal(map[string]string{"h": h})
	// a read: asked again whether or not it went out
	resp, err := handleDo(ctx, clientOf, renew, func() (*http.Request, error) {
		req, err := http.NewRequest("POST", handleBase+"/handle/check", bytes.NewReader(body))
		if err != nil {
			return nil, err
		}
		req.Header.Set("Content-Type", "application/json")
		req.Header.Set("User-Agent", "")
		return req, nil
	}, false)
	if err != nil {
		return handleNoAnswer(err)
	}
	defer resp.Body.Close()
	// the registry's limits are for everyone together, and it says so in
	// plain text
	if resp.StatusCode == http.StatusTooManyRequests {
		return "error: busy"
	}
	b, _ := io.ReadAll(io.LimitReader(resp.Body, handleReplyMax))
	var out struct {
		Free bool `json:"free"`
	}
	if resp.StatusCode != http.StatusOK || json.Unmarshal(b, &out) != nil {
		return "error: bad answer from the registry"
	}
	if out.Free {
		return "free"
	}
	return "taken"
}

// claim a handle for an invite, or point a held one at a new invite. signed
// with the identity key, over the handle, the invite and the time.
//
//export HaloHandleClaim
func HaloHandleClaim(cHandle *C.char, cInvite *C.char, cBio *C.char) *C.char {
	return C.CString(handleClaim(goStr(cHandle), goStr(cInvite), goStr(cBio)))
}

// take back a handle this key let go in the last 30 days: a claim that
// shows the lock's signature
//
//export HaloHandleReclaim
func HaloHandleReclaim(cHandle *C.char, cInvite *C.char, cBio *C.char) *C.char {
	return C.CString(handleClaimAs(goStr(cHandle), goStr(cInvite), goStr(cBio), true))
}

func handleClaim(raw, invite, bio string) string {
	return handleClaimAs(raw, invite, bio, false)
}

func handleClaimAs(raw, invite, bio string, back bool) string {
	h := strings.ToLower(strings.TrimSpace(raw))
	if !handleOK.MatchString(h) {
		return "error: 3-20 characters, letters numbers underscore"
	}
	if invite == "" {
		return "error: no invite to point at"
	}
	if len(bio) > 200 {
		bio = bio[:200]
	}
	priv := handleKey()
	if priv == nil {
		return "error: no identity yet"
	}
	body := handleClaimBody(priv, h, invite, bio, time.Now().Unix(), back)
	// the key goes before the network wait, not after it
	clear(priv)
	return handlePost("/handle/claim", body)
}

// give it back, signed with the same key over the handle and the time.
//
//export HaloHandleRelease
func HaloHandleRelease(cHandle *C.char) *C.char {
	return C.CString(handleRelease(goStr(cHandle)))
}

func handleRelease(raw string) string {
	h := strings.ToLower(strings.TrimSpace(raw))
	priv := handleKey()
	if priv == nil {
		return "error: no identity yet"
	}
	ts := time.Now().Unix()
	body := handleReleaseBody(priv, h, ts)
	plain := handleReleasePlainBody(priv, h, ts)
	clear(priv)
	r := handlePost("/handle/release", body)
	// a registry from before the lock reads the v3 text as another key's:
	// the plain release once more. it lets the name go with no lock, which
	// the app says without the 30 days or a way back
	if r != "error: not yours" {
		return r
	}
	if r = handlePost("/handle/release", plain); r == "ok" {
		return "ok nolock"
	}
	return r
}

// the release as registries before the lock take it: no lock, v2 text
func handleReleasePlainBody(priv ed25519.PrivateKey, h string, ts int64) []byte {
	sig := ed25519.Sign(priv, []byte(handleReleaseMsg(h, ts)))
	body, _ := json.Marshal(map[string]string{
		"handle": h,
		"ts":     fmt.Sprint(ts),
		"v":      "2",
		"pubkey": hex.EncodeToString(priv.Public().(ed25519.PublicKey)),
		"sig":    hex.EncodeToString(sig),
	})
	return body
}

// the registry's words never go further than here: the app gets one of a
// few fixed answers and says them in its own words
func handleRefusal(msg string) string {
	switch msg {
	case "that handle is taken", "that handle is not available":
		return "taken"
	case "not yours to release", "not yours to change":
		return "not yours"
	case "check the phone's clock":
		return "clock"
	case "slow down":
		return "busy"
	case "the registry is full":
		return "full"
	case "an older change":
		return "older"
	case "bad invite":
		return "bad invite"
	case "the invite is not yours":
		return "invite not yours"
	case "update the app":
		return "update"
	}
	return "refused"
}

func handlePost(path string, body []byte) string {
	if sendHeld.Load() {
		return "error: " + errSendHeld.Error()
	}
	ctx, cancel := context.WithTimeout(context.Background(), handleWait)
	defer cancel()
	resp, err := handleDo(ctx, handleClient, func() { handleNewCircuit() }, func() (*http.Request, error) {
		req, err := http.NewRequest("POST", handleBase+path, bytes.NewReader(body))
		if err != nil {
			return nil, err
		}
		req.Header.Set("Content-Type", "application/json")
		// nothing identifying in the headers: the body already says who we
		// are, and only because it has to.
		req.Header.Set("User-Agent", "")
		return req, nil
	}, true)
	if err != nil {
		return handleNoAnswer(err)
	}
	defer resp.Body.Close()
	b, _ := io.ReadAll(io.LimitReader(resp.Body, handleReplyMax))
	var out struct {
		OK  bool   `json:"ok"`
		Err string `json:"error"`
	}
	if json.Unmarshal(b, &out) != nil {
		if resp.StatusCode == http.StatusTooManyRequests {
			return "error: busy"
		}
		return "error: bad answer from the registry"
	}
	if !out.OK {
		return "error: " + handleRefusal(out.Err)
	}
	return "ok"
}

// the text an owner signs to list or unlist a handle. the registry builds
// the same one (server/handle, listingMsg).
func handleListingMsg(h string, listed bool, ts int64, name string) string {
	l := "0"
	if listed {
		l = "1"
	}
	return fmt.Sprintf("kryfo-handle-list-v1:%s:%s:%d:%s", h, l, ts, name)
}

// "1" lists the handle in the registry's search under name, "0" takes it
// out. claiming a handle never lists it. signed with the time so the
// registry takes each change once and in order.
//
//export HaloHandleListing
func HaloHandleListing(cHandle *C.char, cListed *C.char, cName *C.char) *C.char {
	h := strings.ToLower(strings.TrimSpace(goStr(cHandle)))
	if !handleOK.MatchString(h) {
		return C.CString("error: 3-20 characters, letters numbers underscore")
	}
	listed := goStr(cListed) == "1"
	name := ""
	if listed {
		r := []rune(strings.TrimSpace(goStr(cName)))
		if len(r) > 40 {
			r = r[:40]
		}
		name = string(r)
	}
	priv := handleKey()
	if priv == nil {
		return C.CString("error: no identity yet")
	}
	body := handleListingBody(priv, h, listed, name, time.Now().Unix())
	clear(priv)
	return C.CString(handlePost("/handle/listing", body))
}

// the request the registry takes (server/handle, listingHandler)
func handleListingBody(priv ed25519.PrivateKey, h string, listed bool, name string, ts int64) []byte {
	sig := ed25519.Sign(priv, []byte(handleListingMsg(h, listed, ts, name)))
	l := "0"
	if listed {
		l = "1"
	}
	body, _ := json.Marshal(map[string]string{
		"handle": h,
		"listed": l,
		"name":   name,
		"ts":     fmt.Sprint(ts),
		"pubkey": hex.EncodeToString(priv.Public().(ed25519.PublicKey)),
		"sig":    hex.EncodeToString(sig),
	})
	return body
}
