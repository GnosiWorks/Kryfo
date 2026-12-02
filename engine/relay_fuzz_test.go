// SPDX-License-Identifier: GPL-3.0-or-later
package main

import (
	"bytes"
	"encoding/base64"
	"strings"
	"testing"
	"time"

	"fiatjaf.com/nostr"
	"github.com/mailru/easyjson"
	nostr2 "github.com/nbd-wtf/go-nostr"
	"github.com/nbd-wtf/go-nostr/nip44"
)

// what a relay sends, and what lands on our public addresses. a relay is
// anyone's to run and an address anyone's to write to

// one relay message, as the subscription reads it, then as take() turns
// an event into the wrap the unwraps read
func FuzzRelayMessage(f *testing.F) {
	me, _ := xidFromPrivHex(strings.Repeat("11", 32))
	peer, _ := xidFromPrivHex(strings.Repeat("22", 32))
	if gw, err := nip17WrapAs(peer, me.pub, "hello"); err == nil {
		f.Add(`["EVENT","s",` + gw.String() + `]`)
	}
	f.Add(`["EOSE","s"]`)
	f.Add(`["OK","` + strings.Repeat("a", 64) + `",false,"blocked: no"]`)
	f.Add(`["CLOSED","s","auth-required: x"]`)
	f.Add(`["NOTICE","\u0000"]`)
	f.Add(`["COUNT","s",{"count":-1}]`)
	f.Add(`["AUTH","challenge"]`)
	f.Add(`["EVENT","s",{"id":"","tags":[[],["p"],["p","x","y"]],"kind":1e99,"created_at":-1}]`)
	f.Fuzz(func(t *testing.T, msg string) {
		env, err := nostr.ParseMessage(msg)
		if err == nil {
			_ = env.String()
			if ee, ok := env.(*nostr.EventEnvelope); ok {
				ev := ee.Event
				if ev.CheckID() {
					_ = ev.VerifySignature()
				}
				_ = ev.Tags.Find("p")
				_ = pageEntry(ev)
				var gw nostr2.Event
				if easyjson.Unmarshal([]byte(ev.String()), &gw) == nil {
					_, _ = nip17UnwrapAs(me, peer.pub, gw)
				}
			}
		}
		// the older library some lanes still read with
		_ = nostr2.ParseMessage(msg)
	})
}

// a wrap to rcvPk in three depths: its outer ciphertext as given, a seal
// of anything wrapped well, or a well signed seal around anything
func strangerWrap(t *testing.T, rcvPk string, layer byte, data []byte, at nostr2.Timestamp) (nostr2.Event, string) {
	sk := strings.Repeat("33", 32)
	pk, _ := nostr2.GetPublicKey(sk)
	ck, err := nip44.GenerateConversationKey(rcvPk, sk)
	if err != nil {
		t.Skip()
	}
	enc := func(pt string) string {
		if pt == "" || len(pt) > nip44.MaxPlaintextSize {
			return pt
		}
		ct, err := nip44.Encrypt(pt, ck)
		if err != nil {
			return pt
		}
		return ct
	}
	gw := nostr2.Event{Kind: 1059, PubKey: pk, CreatedAt: at}
	switch layer % 3 {
	case 0:
		gw.Content = string(data)
	case 1:
		gw.Content = enc(string(data))
	case 2:
		seal := nostr2.Event{Kind: 13, CreatedAt: at, Content: enc(string(data)), Tags: nostr2.Tags{}}
		if err := seal.Sign(sk); err != nil {
			t.Skip()
		}
		gw.Content = enc(seal.String())
	}
	return gw, pk
}

func fuzzSeedsOfWrap(f *testing.F, honest nostr2.Event) {
	f.Add(byte(0), []byte(honest.Content))
	f.Add(byte(1), []byte(`{"kind":13,"content":"x","tags":[],"sig":"00"}`))
	f.Add(byte(1), []byte(`{"tags":[[[[[[]]]]]],"created_at":1e999,"kind":-1}`))
	f.Add(byte(2), []byte(`{"kind":14,"content":"hi","tags":[["p"]],"created_at":-9}`))
	f.Add(byte(2), []byte(`{"content":"𐏿\u0000","tags":null,"pubkey":"`+honest.PubKey+`"}`))
	// runs of one byte on every layer
	for _, b := range []byte{0, '\t', '\n', '\r', ' ', '=', 0x7f, 0xff} {
		for layer := byte(0); layer < 3; layer++ {
			for _, n := range []int{132, 200} {
				f.Add(layer, bytes.Repeat([]byte{b}, n))
			}
		}
	}
}

// a v4 chat's receive address and a linked device's opener address: a
// stranger's wrap never opens as the peer's
func FuzzUnwrapV4(f *testing.F) {
	me, _ := xidFromPrivHex(strings.Repeat("11", 32))
	peer, _ := xidFromPrivHex(strings.Repeat("22", 32))
	seed := bytes.Repeat([]byte{5}, 32)
	mine, theirs := phonePair(me, peer.pub, seed), phonePair(peer, me.pub, seed)
	honest, err := v4Wrap(theirs, "hello")
	if err != nil {
		f.Fatal(err)
	}
	fuzzSeedsOfWrap(f, honest)
	_, rcvPk, err := v4RcvAddress(mine)
	if err != nil {
		f.Fatal(err)
	}
	_, opnPk, err := devOpenerRcv(mine)
	if err != nil {
		f.Fatal(err)
	}
	f.Fuzz(func(t *testing.T, layer byte, data []byte) {
		gw, _ := strangerWrap(t, rcvPk, layer, data, honest.CreatedAt)
		if got, _, err := v4UnwrapStamped(mine, gw); err == nil {
			t.Fatalf("a stranger's wrap was taken: %q", got)
		}
		gw, _ = strangerWrap(t, opnPk, layer, data, honest.CreatedAt)
		if got, _, err := devOpenerUnwrapStamped(mine, gw); err == nil {
			t.Fatalf("a stranger's opener was taken: %q", got)
		}
	})
}

func TestUnwrapV4SeedOpens(t *testing.T) {
	me, _ := xidFromPrivHex(strings.Repeat("11", 32))
	peer, _ := xidFromPrivHex(strings.Repeat("22", 32))
	seed := bytes.Repeat([]byte{5}, 32)
	gw, _ := v4Wrap(phonePair(peer, me.pub, seed), "hello")
	if got, _, err := v4UnwrapStamped(phonePair(me, peer.pub, seed), gw); err != nil || got != "hello" {
		t.Fatalf("got %q, %v", got, err)
	}
	op, _ := devOpenerWrap(phonePair(peer, me.pub, seed), "hi")
	if got, _, err := devOpenerUnwrapStamped(phonePair(me, peer.pub, seed), op); err != nil || got != "hi" {
		t.Fatalf("opener: got %q, %v", got, err)
	}
}

// the first contact address takes anyone's seal by design: what comes out
// names the key that signed the seal, and a hello says so to the app
func FuzzUnwrapFirstContact(f *testing.F) {
	me, _ := xidFromPrivHex(strings.Repeat("11", 32))
	peer, _ := xidFromPrivHex(strings.Repeat("22", 32))
	fcSk, fcPk, err := nip17FirstContactKeysAs(me, 1)
	if err != nil {
		f.Fatal(err)
	}
	honest, err := nip17WrapFirstContactAs(peer, me.pub, fcPk, khl1B64+"AAAA")
	if err != nil {
		f.Fatal(err)
	}
	fuzzSeedsOfWrap(f, honest)
	f.Add(byte(2), []byte(`{"kind":14,"content":"`+khl1B64+`|x\n","tags":[]}`))
	f.Fuzz(func(t *testing.T, layer byte, data []byte) {
		gw, signer := strangerWrap(t, fcPk, layer, data, honest.CreatedAt)
		content, sealPk, _, err := nip17UnwrapFirstContactWithStamped(fcSk, gw)
		if err != nil {
			return
		}
		if sealPk != signer {
			t.Fatalf("opened as %s, signed by %s", sealPk, signer)
		}
		line := helloLine(content, sealPk)
		if strings.HasPrefix(content, khl1B64) && line != "khl:"+signer+"|"+content {
			t.Fatalf("a hello not named by its signer: %q", line)
		}
	})
}

// a pairing code's box: only a pairing message comes out of it
func FuzzPairBoxOpen(f *testing.F) {
	a, err := pairAddrOf("48", 2950000)
	if err != nil {
		f.Fatal(err)
	}
	honest, err := pairBoxEvent(a, []byte("KPO1xxxx"), time.Unix(1_800_000_000, 0))
	if err != nil {
		f.Fatal(err)
	}
	f.Add(byte(0), []byte(honest.Content))
	f.Add(byte(1), []byte(base64.StdEncoding.EncodeToString([]byte("KPO1"))))
	f.Add(byte(1), []byte("KPO1"))
	f.Add(byte(2), []byte(""))
	f.Fuzz(func(t *testing.T, how byte, data []byte) {
		ev := honest
		ev.Tags = nostr.Tags{{"p", a.pk}}
		switch how % 3 {
		case 0:
			ev.Content = string(data)
		case 1:
			if len(data) == 0 || len(data) > nip44.MaxPlaintextSize {
				return
			}
			ct, err := nip44.Encrypt(string(data), a.ck)
			if err != nil {
				return
			}
			ev.Content = ct
		case 2:
			ev.Tags = nostr.Tags{strings.Split(string(data), ",")}
		}
		m, _, ok := pairBoxOpen(ev, []pairAddr{a})
		if ok && len(m) < 4 {
			t.Fatalf("a message of %d bytes came out", len(m))
		}
	})
}

// a device link's rendezvous: only the link's own signed events open
func FuzzLinkEventOpen(f *testing.F) {
	var seed [32]byte
	copy(seed[:], bytes.Repeat([]byte{6}, 32))
	sk, pk, err := linkKeys(seed)
	if err != nil {
		f.Fatal(err)
	}
	honest, _, err := linkEvent(seed, []byte("KLA1 hello"), time.Unix(1_800_000_000, 0))
	if err != nil {
		f.Fatal(err)
	}
	f.Add(byte(0), []byte(honest.Content))
	f.Add(byte(1), []byte(base64.StdEncoding.EncodeToString([]byte("abcd"))))
	f.Add(byte(1), []byte("abc"))
	ck, _ := nip44.GenerateConversationKey(pk, sk)
	f.Fuzz(func(t *testing.T, how byte, data []byte) {
		ev := honest
		switch how % 2 {
		case 0:
			ev.Content = string(data)
		case 1:
			if len(data) == 0 || len(data) > nip44.MaxPlaintextSize {
				return
			}
			ct, err := nip44.Encrypt(string(data), ck)
			if err != nil {
				return
			}
			e2 := nostr2.Event{Kind: 1059, CreatedAt: nostr2.Timestamp(1_800_000_000), Content: ct, Tags: nostr2.Tags{{"p", pk}}}
			if e2.Sign(sk) != nil || easyjson.Unmarshal([]byte(e2.String()), &ev) != nil {
				return
			}
		}
		b, ok := linkEventOpen(seed, ev)
		if ok && len(b) < 4 {
			t.Fatalf("a link message of %d bytes", len(b))
		}
		if how%2 == 0 && ok && ev.Content != honest.Content {
			t.Fatal("an event whose signature no longer holds was opened")
		}
	})
}

// an odd wrap: every opener refuses it, none falls over
func TestOddWrapIsRefused(t *testing.T) {
	me, _ := xidFromPrivHex(strings.Repeat("11", 32))
	peer, _ := xidFromPrivHex(strings.Repeat("22", 32))
	p := phonePair(me, peer.pub, bytes.Repeat([]byte{5}, 32))
	fcSk, _, _ := nip17FirstContactKeysAs(me, 1)
	a, _ := pairAddrOf("48", 2950000)
	var seed [32]byte
	_, lpk, _ := linkKeys(seed)
	for _, junk := range []string{strings.Repeat("\r", 132), strings.Repeat("\n", 200), strings.Repeat("\r\n", 70)} {
		gw := nostr2.Event{Kind: 1059, PubKey: strings.Repeat("ab", 32), Content: junk}
		if _, _, err := v4UnwrapStamped(p, gw); err == nil {
			t.Fatal("v4 took it")
		}
		if _, _, err := devOpenerUnwrapStamped(p, gw); err == nil {
			t.Fatal("the opener address took it")
		}
		if _, err := nip17UnwrapAs(me, peer.pub, gw); err == nil {
			t.Fatal("nip17 took it")
		}
		if _, _, _, err := nip17UnwrapFirstContactWithStamped(fcSk, gw); err == nil {
			t.Fatal("first contact took it")
		}
		ev := nostr.Event{Content: junk, Tags: nostr.Tags{{"p", a.pk}}}
		if _, _, ok := pairBoxOpen(ev, []pairAddr{a}); ok {
			t.Fatal("a pair box took it")
		}
		lev := nostr.Event{Content: junk, Tags: nostr.Tags{{"p", lpk}}}
		if _, ok := linkEventOpen(seed, lev); ok {
			t.Fatal("a link took it")
		}
	}
}

// a well formed wrap to rcvPk around a well signed seal whose own content
// is junk: only the receive address is needed to write one
func sealOfJunk(t *testing.T, rcvPk, junk string) nostr2.Event {
	t.Helper()
	sk := strings.Repeat("33", 32)
	seal := nostr2.Event{Kind: 13, CreatedAt: nostr2.Timestamp(1_800_000_000), Content: junk, Tags: nostr2.Tags{}}
	if err := seal.Sign(sk); err != nil {
		t.Fatal(err)
	}
	wk := strings.Repeat("44", 32)
	ck, err := nip44.GenerateConversationKey(rcvPk, wk)
	if err != nil {
		t.Fatal(err)
	}
	ct, err := nip44.Encrypt(seal.String(), ck)
	if err != nil {
		t.Fatal(err)
	}
	gw := nostr2.Event{Kind: 1059, CreatedAt: seal.CreatedAt, Content: ct, Tags: nostr2.Tags{{"p", rcvPk}}}
	if err := gw.Sign(wk); err != nil {
		t.Fatal(err)
	}
	return gw
}

// the same one layer down, in the seal: every opener refuses it too
func TestOddSealIsRefused(t *testing.T) {
	me, _ := xidFromPrivHex(strings.Repeat("11", 32))
	peer, _ := xidFromPrivHex(strings.Repeat("22", 32))
	p := phonePair(me, peer.pub, bytes.Repeat([]byte{5}, 32))
	fcSk, fcPk, _ := nip17FirstContactKeysAs(me, 1)
	_, v4Pk, _ := v4RcvAddress(p)
	_, opnPk, _ := devOpenerRcv(p)
	_, nipPk, _ := nip17RcvAddressAs(me, peer.pub)
	for _, junk := range []string{strings.Repeat("\r", 132), strings.Repeat("\n", 200), strings.Repeat("\r\n", 70)} {
		if _, _, err := v4UnwrapStamped(p, sealOfJunk(t, v4Pk, junk)); err == nil {
			t.Fatal("v4 took it")
		}
		if _, _, err := devOpenerUnwrapStamped(p, sealOfJunk(t, opnPk, junk)); err == nil {
			t.Fatal("the opener address took it")
		}
		if _, err := nip17UnwrapAs(me, peer.pub, sealOfJunk(t, nipPk, junk)); err == nil {
			t.Fatal("nip17 took it")
		}
		if _, _, _, err := nip17UnwrapFirstContactWithStamped(fcSk, sealOfJunk(t, fcPk, junk)); err == nil {
			t.Fatal("first contact took it")
		}
	}
}

// a link event signed by the link's own key, so the opener gets as far as
// its content
func TestOddSignedLinkIsRefused(t *testing.T) {
	var seed [32]byte
	copy(seed[:], bytes.Repeat([]byte{6}, 32))
	sk, pk, err := linkKeys(seed)
	if err != nil {
		t.Fatal(err)
	}
	for _, junk := range []string{strings.Repeat("\n", 200), strings.Repeat("\r\n", 70)} {
		e2 := nostr2.Event{Kind: 1059, CreatedAt: nostr2.Timestamp(1_800_000_000), Content: junk, Tags: nostr2.Tags{{"p", pk}}}
		var ev nostr.Event
		if e2.Sign(sk) != nil || easyjson.Unmarshal([]byte(e2.String()), &ev) != nil {
			t.Fatal("no link event")
		}
		if !ev.CheckID() || !ev.VerifySignature() {
			t.Fatal("the link event does not check")
		}
		if _, ok := linkEventOpen(seed, ev); ok {
			t.Fatal("a link took it")
		}
	}
}

// an opener that falls over gives an error and nothing else
func TestUnwrapGuardedTakesAFall(t *testing.T) {
	out, err := unwrapGuarded(func() (string, error) {
		var b []byte
		return string(b[0:1]), nil
	})
	if err == nil || out != "" {
		t.Fatalf("got %q, %v", out, err)
	}
	out, err = unwrapGuarded(func() (string, error) { return "ok", nil })
	if err != nil || out != "ok" {
		t.Fatalf("got %q, %v", out, err)
	}
}
