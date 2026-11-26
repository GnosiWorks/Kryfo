// SPDX-License-Identifier: GPL-3.0-or-later
package main

// nip17 gift-wrap layer. each message publishes under a fresh ephemeral key
// with a jittered timestamp, sealed to a per-conversation receive address.
// addresses share nothing across conversations and only the two peers can
// derive them, so a relay cannot link a thread or tie both sides together.
// stock nip-17 puts your one real pubkey on every wrap.

import (
	"crypto/rand"
	"encoding/hex"
	"errors"
	"fmt"
	"math/big"
	"strings"
	"time"

	nostr2 "github.com/nbd-wtf/go-nostr"
	"github.com/nbd-wtf/go-nostr/nip44"
	"github.com/nbd-wtf/go-nostr/nip59"
	"golang.org/x/crypto/curve25519"
)

const (
	nip17SndInfo = "halo-nip17-snd-v1:"
	nip17RcvInfo = "halo-nip17-rcv-v1:"
)

// one x25519 identity: one of the app's (identities.go), or a burner
// room's own, so the room's addresses share nothing with the rest. every
// form below takes the identity it runs on: there is no default one
type xid struct {
	priv, pub [32]byte
}

var errNoIdentity = errors.New("no identity loaded")

func xidFromPrivHex(h string) (xid, error) {
	b, err := hex.DecodeString(h)
	if err != nil || len(b) != 32 {
		return xid{}, fmt.Errorf("bad x25519 private key")
	}
	var id xid
	copy(id.priv[:], b)
	curve25519.ScalarBaseMult(&id.pub, &id.priv)
	return id, nil
}

// derive the secp keypair for one role (send or receive) in one conversation.
// both peers can compute both roles from their shared secret; nobody else
// can compute either, and nothing links two conversations.
func nip17DeriveRoleAs(me xid, peer [32]byte, info, ownerXPubHex string) (sk, pk string, err error) {
	shared, err := curve25519.X25519(me.priv[:], peer[:])
	if err != nil {
		return "", "", err
	}
	cid := nostrConversationID(me.pub, peer)
	for ctr := 0; ctr < 4; ctr++ {
		seed := nostrHkdf(shared, cid, []byte(fmt.Sprintf("%s%s:%d", info, ownerXPubHex, ctr)), 32)
		sk = hex.EncodeToString(seed)
		if pk, err = nostr2.GetPublicKey(sk); err == nil {
			return sk, pk, nil
		}
	}
	return "", "", fmt.Errorf("nip17 derive failed")
}

// my receive address for this peer. the subscription filters on its pubkey.
func nip17RcvAddressAs(me xid, peer [32]byte) (sk, pk string, err error) {
	return nip17DeriveRoleAs(me, peer, nip17RcvInfo, hex.EncodeToString(me.pub[:]))
}

// wrap msg for the peer: rumor -> seal (signed with our per-convo sender
// key) -> gift wrap (fresh throwaway key + jittered timestamp, done inside
// nip59). returns the wrap ready to publish.
func nip17WrapAs(me xid, peer [32]byte, msg string) (nostr2.Event, error) {
	sndSk, sndPk, err := nip17DeriveRoleAs(me, peer, nip17SndInfo, hex.EncodeToString(me.pub[:]))
	if err != nil {
		return nostr2.Event{}, err
	}
	_, rcvPk, err := nip17DeriveRoleAs(me, peer, nip17RcvInfo, hex.EncodeToString(peer[:]))
	if err != nil {
		return nostr2.Event{}, err
	}

	rumor := nostr2.Event{
		Kind:      14,
		CreatedAt: nostr2.Now(),
		PubKey:    sndPk,
		Content:   msg,
		Tags:      nostr2.Tags{{"p", rcvPk}},
	}
	ck, err := nip44.GenerateConversationKey(rcvPk, sndSk)
	if err != nil {
		return nostr2.Event{}, err
	}
	exp := wrapExpiry(time.Now())
	return giftWrapKept(rumor, rcvPk,
		func(pt string) (string, error) { return nip44.Encrypt(pt, ck) },
		func(e *nostr2.Event) error { return e.Sign(sndSk) },
		func(e *nostr2.Event) { e.Tags = append(e.Tags, nostr2.Tag{"expiration", exp}) },
	)
}

const (
	// relays keep a wrap at least this long
	wrapKeep = 14 * 24 * time.Hour
	// on top of that, so the tag does not give away the send second
	wrapKeepSpread = 24 * time.Hour
)

// a wrap's expiration tag: two weeks plus a random part of a day
func wrapExpiry(now time.Time) string {
	extra := int64(0)
	if n, err := rand.Int(rand.Reader, big.NewInt(int64(wrapKeepSpread/time.Second)+1)); err == nil {
		extra = n.Int64()
	}
	return fmt.Sprintf("%d", now.Add(wrapKeep).Unix()+extra)
}

// unwrap a gift wrap from this peer. anything not sealed by the peer's
// derived sender key is dropped.
func nip17UnwrapAs(me xid, peer [32]byte, gw nostr2.Event) (string, error) {
	content, _, err := nip17UnwrapAsStamped(me, peer, gw)
	return content, err
}

// with the stamp the sender's rumor carries
func nip17UnwrapAsStamped(me xid, peer [32]byte, gw nostr2.Event) (string, nostr2.Timestamp, error) {
	rcvSk, rcvPk, err := nip17RcvAddressAs(me, peer)
	if err != nil {
		return "", 0, err
	}
	rumor, err := nip59.GiftUnwrap(gw, func(otherPk, ct string) (string, error) {
		k, err := nip44.GenerateConversationKey(otherPk, rcvSk)
		if err != nil {
			return "", err
		}
		return nip44Open(ct, k)
	})
	if err != nil {
		return "", 0, err
	}
	_, wantSnd, err := nip17DeriveRoleAs(me, peer, nip17SndInfo, hex.EncodeToString(peer[:]))
	if err != nil {
		return "", 0, err
	}
	if rumor.PubKey != wantSnd {
		return "", 0, coverOrRefuse(me, rcvPk, rumor.PubKey)
	}
	return rumor.Content, rumor.CreatedAt, nil
}

var errNotSealed = errors.New("not a sealed message")

// nip44.Decrypt on bytes from anyone. the library counts the text before
// it decodes it, and base64 skips line breaks, so text of breaks alone
// decodes to nothing it then indexes. every opener goes through here
func nip44Open(ct string, k [32]byte) (string, error) {
	if strings.ContainsAny(ct, "\r\n") {
		return "", errNotSealed
	}
	return nip44.Decrypt(ct, k)
}

// an opener that falls over on what came is the same as one that refuses it
func unwrapGuarded[T any](open func() (T, error)) (out T, err error) {
	defer func() {
		if p := recover(); p != nil {
			var zero T
			out, err = zero, fmt.Errorf("unwrap: %v", p)
		}
	}()
	return open()
}
