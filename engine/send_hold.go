// SPDX-License-Identifier: GPL-3.0-or-later
package main

// a linked computer that is not confirmed as linked, or that its phone
// removed, sends nothing: no wrap to a relay, no line to a door, no file
// to the service, nothing the engine sends again on its own (topup.go).
// the app holds its own sends too; this is what nothing in the app reaches

import "C"

import (
	"crypto/sha256"
	"errors"
	"fmt"
	"sync"
	"sync/atomic"
)

var sendHeld atomic.Bool

var errSendHeld = errors.New("held: not confirmed as linked")

// 1 holds every send from here on, 0 lets them go again
//
//export HaloSendHold
func HaloSendHold(on C.int) *C.char {
	sendHeld.Store(on != 0)
	return C.CString("ok")
}

// a linked computer that ends during its start check still tells its phone
// it left: one sealed message per process goes past the hold, to its own
// phone alone. the first cipher handed here is the one: the same bytes are
// taken again until a relay has them, any other is refused. the engine
// cannot read what is sealed; the app hands its last word alone

// the most a last word's padded cipher is: an opener on the second seal size
const lastWordMost = 8192

// the most wraps of it let past the hold, one per hand
const lastWordWraps = 64

var lastWord struct {
	sync.Mutex
	sum  [32]byte
	set  bool
	wrap map[string]bool
}

// [msg] is the one last word: the first one taken, or the same bytes again
func lastWordTake(msg string) bool {
	s := sha256.Sum256([]byte(msg))
	lastWord.Lock()
	defer lastWord.Unlock()
	if !lastWord.set {
		lastWord.sum, lastWord.set = s, true
	}
	return lastWord.sum == s && len(lastWord.wrap) < lastWordWraps
}

// the wrap [id] carries the last word: publishTo lets it past the hold
func lastWordWrap(id string) {
	lastWord.Lock()
	if lastWord.wrap == nil {
		lastWord.wrap = map[string]bool{}
	}
	lastWord.wrap[id] = true
	lastWord.Unlock()
}

// the wrap [id] goes while held: the last word's alone
func lastWordLets(id string) bool {
	lastWord.Lock()
	defer lastWord.Unlock()
	return lastWord.wrap[id]
}

// the last word, on the pair [peerArg] names: a seeded pair of this linked
// device with its own phone, nothing else. [how] "opener" sends it to the
// phone's opener address
//
//export HaloNostrSendLast
func HaloNostrSendLast(cIdent C.int, cPeer, cMsg, cHow *C.char) *C.char {
	return C.CString(nostrSendLast(identArg(cIdent), goStr(cPeer), goStr(cMsg), goStr(cHow) == "opener"))
}

func nostrSendLast(ident int, peerArg, msg string, opener bool) string {
	c, peerHex, err := pairArg(ident, peerArg)
	if err != nil {
		if errors.Is(err, errBadPeer) {
			return "error: bad peer pubkey"
		}
		return fmt.Sprintf("error: wrap: %v", err)
	}
	// device 1 of a contact is their phone: the key must be my own identity
	if !isLinked(ident) || c.dev == nil || c.seed == nil ||
		c.dev.their != phoneDevice || c.peer != c.dev.myIdent {
		return "error: a last word goes to my own phone alone"
	}
	if msg == "" || len(msg) > lastWordMost {
		return "error: not a last word"
	}
	if !lastWordTake(msg) {
		return "error: one last word"
	}
	lane := sendLane(c, peerHex, false)
	if opener {
		if c, err = c.openerOf(); err != nil {
			return fmt.Sprintf("error: wrap: %v", err)
		}
	}
	return nostrSendWrap(c, msg, lane, true)
}

// a linked computer whose start check cannot tell yet asks its own phone
// whether its list still names it: a few sealed asks per process go past
// the hold, to its own phone alone, each taken again until a relay has it.
// the phone drops anything from a device it removed, so an ask tells a
// removed computer nothing and reaches no one else

// the most asks let past the hold in one process
const checkAsksMost = 16

var checkAsks struct {
	sync.Mutex
	sums map[[32]byte]int
}

// [msg] is one of this process's asks: one taken before, or a new one
// while there is room, each with its own count of wraps
func checkAskTake(msg string) bool {
	s := sha256.Sum256([]byte(msg))
	checkAsks.Lock()
	defer checkAsks.Unlock()
	if checkAsks.sums == nil {
		checkAsks.sums = map[[32]byte]int{}
	}
	n, ok := checkAsks.sums[s]
	if !ok && len(checkAsks.sums) >= checkAsksMost {
		return false
	}
	if n >= lastWordWraps {
		return false
	}
	checkAsks.sums[s] = n + 1
	return true
}

// a start check's ask, on the pair [peerArg] names: a seeded pair of this
// linked device with its own phone, nothing else
//
//export HaloNostrSendAsk
func HaloNostrSendAsk(cIdent C.int, cPeer, cMsg, cHow *C.char) *C.char {
	return C.CString(nostrSendAsk(identArg(cIdent), goStr(cPeer), goStr(cMsg), goStr(cHow) == "opener"))
}

func nostrSendAsk(ident int, peerArg, msg string, opener bool) string {
	c, peerHex, err := pairArg(ident, peerArg)
	if err != nil {
		if errors.Is(err, errBadPeer) {
			return "error: bad peer pubkey"
		}
		return fmt.Sprintf("error: wrap: %v", err)
	}
	if !isLinked(ident) || c.dev == nil || c.seed == nil ||
		c.dev.their != phoneDevice || c.peer != c.dev.myIdent {
		return "error: an ask goes to my own phone alone"
	}
	if msg == "" || len(msg) > lastWordMost {
		return "error: not an ask"
	}
	if !checkAskTake(msg) {
		return "error: no more asks"
	}
	lane := sendLane(c, peerHex, false)
	if opener {
		if c, err = c.openerOf(); err != nil {
			return fmt.Sprintf("error: wrap: %v", err)
		}
	}
	return nostrSendWrap(c, msg, lane, true)
}
