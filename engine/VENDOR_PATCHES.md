# Patched dependencies

vendor/ is rebuilt with `./vendor.sh`, never with a bare `go mod vendor`.
go mod vendor copies go package dirs only, while go-libtor, sonic, base64x
and golang-asm compile c and asm from the dirs next to them, and it knows
nothing of the patches below. vendor.sh copies those modules whole from the
module cache, drops what the repo does not keep and applies
`vendor-patches/go-libtor.patch` and `vendor-patches/anet.patch`. after it,
`git status` shows only what the go.mod change meant. go's build cache
doesn't track the c headers, so build with `HALO_FULL=1 ./build.sh` after
any change there.

## go-libtor: 32-bit headers

go-libtor v1.0.8 ships tor 0.4.9.12 and openssl 3.6.3. six headers under
`vendor/github.com/alexballas/go-libtor/` differ from it or are added, all in
vendor-patches/go-libtor.patch. without them the 32-bit engine builds fine
but never connects.

### openssl: bignum word size

`openssl_config/openssl/configuration.h` and
`linux/openssl/include/openssl/configuration.h`.

upstream hard-codes `SIXTY_FOUR_BIT_LONG`. on armeabi-v7a `unsigned long` is
four bytes, so every bignum operation is wrong. the patch defines
`THIRTY_TWO_BIT` when `ARCH_ANDROID32`, `ARCH_LINUX32` or `ARCH_WINDOWS32` is
set (go-libtor sets these in `libtor/libtor_preamble.go`), like go-libtor's own
`openssl_config/crypto/bn_conf.h`.

### libevent: generated config

`linux/libevent/include/event2/event-config.h` was generated on a 64-bit box
(eight-byte `long`, `size_t`, `time_t`, `pthread_t` and pointers), and it wins
over go-libtor's per-target configs, which are not on the include path.

the generated file is kept as `event-config.64.h`, `event-config.32.h` has the
five sizes set to 4 and `_FILE_OFFSET_BITS 64`, and `event-config.h` switches
on the same `ARCH_*32` defines. both leave `EVENT__HAVE_EPOLL_PWAIT2` unset,
as does `builddeps/libevent/usr/local/include/event2/event-config.h`: bionic
has no epoll_pwait2 below api 35.

### check

    cd engine
    HALO_FULL=1 ./build.sh

on a 32-bit phone, settings > transport: tor leaves "starting" and reaches
100%.

reported upstream to alexballas/go-libtor.

## go-libtor: tor 0.4.9.17

go-libtor v1.0.8 ships tor 0.4.9.12. `vendor-patches/tor.patch` moves its
tor to tor-0.4.9.17 (a00b3e0bd288e9ae8eada8af2258a3002dfab6ff, the signed
tag's commit), and vendor.sh applies it after go-libtor.patch. it changes
`linux/tor/src/**`, the version strings in `tor_config/orconfig.*.h`,
`tor_config/micro-revision.i`, the tor line of `lock.json` and the readme's
table. openssl, libevent, zlib and every `libtor/*.go` wrapper stay as
v1.0.8 has them: no tor source file was added or removed between the two
tags, so the wrappers are the same.

the tor sources are the tag's own, as go-libtor's `build/wrap.go
--nobuild` produces them from that `lock.json`, with one difference:
`src/ext/byteorder.h` keeps go-libtor's `#ifndef _le64toh` guard. go-libtor's
`SYS_SECCOMP` guard in `src/lib/sandbox/sandbox.h` is dropped, 0.4.9.14 and
later fix the same thing upstream. `APPROX_RELEASE_DATE` stays at go-libtor's
2021-10-28.

to redo it for a newer tor, or drop it once go-libtor ships one:

    git -C tor checkout tor-0.4.9.x
    # copy tor/LICENSE and tor/src/{app,core,ext,feature,lib,trunnel} files
    # that go-libtor vendors over a copy of the module, keep byteorder.h,
    # set the version strings, then diff -ruN against the module

## go-libtor: the generator

go-libtor.patch also changes one line of `build/wrap.go`, which is never
compiled into the engine. after its `make install` of libevent the
generator lists libevent's objects with `make --dry-run libevent.la`, and
that lists them only when make finds something stale, which depends on
whether configure wrote `config.h` and `stamp-h1` in the same mtime tick.
when it did, the list is empty and the generator stops. the patch asks
`make --dry-run -W config.h libevent.la`, what a changed config.h would
rebuild, which lists every object every time.

`repro/wrap-check.sh` runs the generator on the module plus go-libtor.patch
with the committed lock.json and compares its tor sources and wrappers with
vendor/ (see repro/README.md).

go-libtor's process types come from its own copy of bine's process package
(github.com/alexballas/bine). tor_process.go hands them to cretz/bine, which
the engine uses, through `libtorCreator`.

## fiatjaf.com/nostr: a fork, not a hand patch

the relay library lives in `third_party/nostr` and go.mod points at it with
a `replace`, so `go mod vendor` copies it into vendor/ like any other module
and this one survives a re-vendor. it holds upstream's files for the two
packages the engine imports, tests left out, and upstream's go.mod. seven
files differ, the new lines marked `kryfo:`:

- `relay.go`: subscription ids are counted per connection. upstream numbers
  every REQ in the process from one counter, which lets a relay line up a
  phone's sockets, burner rooms included, by where the counter has got to.
- `relay.go`: `RelayOptions.PingInterval` and `PongTimeout`. zero keeps
  upstream's 19s and 800ms. the relay runners pass 90s and 20s in private
  mode (lanes.go): over tor a pong often takes longer than 800ms, and three
  late ones close the socket.
- `relay.go`: the ping runs on a goroutine of its own, and a ping whose
  pong is late while frames kept coming counts as answered. upstream waits
  for the pong inside the loop that takes frames off the read queue: a
  catch-up coming faster than it is handled fills the queue, the reader
  stops, the pong is never read, and three such pings close a socket on a
  perfect link (TestRelayPingSurvivesAFastCatchup).
- `relay.go`: `RelayOptions.ClosedHandler` hears every CLOSED's reason.
  a shared socket to our relay (relayhub.go) learns from it that the relay
  still keeps the old req budget and paces under that one.
- `relay.go`: `handleMessage` ends at most its own connection, whatever
  the frame, and the caller dials again.
- `relay.go`: a publish that sees its connection end clears the OK
  callbacks under their lock. upstream clears them without it, which races
  with other publishes on the same connection.
- `relay.go`: the connection and its closed flag are set and read under
  a lock, and a relay closed while it dials closes the new connection.
  upstream sets them while the goroutine that closes on the context may
  read them, and then leaves that connection open.
- `event.go`: the json string writers read eight bytes at a time through
  a byte slice, not a uintptr into the string, which `-race` refuses and
  which can be an unaligned load.
- `helpers.go`, `envelopes.go`, `relay.go`: length checks in the frame
  pre-parsers and the OK envelope.
- `signature.go`, `signature_libsecp256k1.go`: `VerifySignature` also
  requires the event's id field to be the id its body hashes to. the hash
  is computed once, as before.
- `subscription.go`: a CLOSED frame hands its reason over only while the
  channel has room, and without a goroutine of its own. upstream starts one
  per frame, and each waits until someone reads.
- `subscription.go`, `relay.go`: a subscription's events are queued in the
  order they were read and handed over by one goroutine at a time, and once
  the subscription has ended the rest is dropped. upstream starts a
  goroutine per event, so a later one can overtake an earlier one, and a
  catch-up page cut short could keep an older event and lose newer ones
  sent before it. `Events` is closed only while nothing is handing over, so
  nothing sends on it once it is closed.
- `subscription.go`: `dispatchEose` queues the EOSE behind the stored
  events, under the same lock, and the same goroutine hands it over on
  `EndOfStoredEvents`, which is unbuffered. an event after it waits until it
  is taken, so a reader taking either channel cannot take a live event for a
  stored one. an EOSE faked after `MaxWaitForEOSE` waits behind the stored
  events still queued too, where upstream drops them. a subscription that
  ends, or gets a CLOSED, drops what is still queued, the EOSE with it. a
  reader that wants events after the EOSE has to take it.

vendor/fiatjaf.com/nostr is a copy of it and has to stay one:

    diff -r third_party/nostr vendor/fiatjaf.com/nostr    # only go.mod

the change against upstream:

    go mod download fiatjaf.com/nostr@v0.0.0-20260508234157-a4c590d923ee
    up="$(go env GOMODCACHE)/fiatjaf.com/nostr@v0.0.0-20260508234157-a4c590d923ee"
    for f in relay.go event.go helpers.go envelopes.go signature.go signature_libsecp256k1.go subscription.go; do
        diff -u "$up/$f" "third_party/nostr/$f"
    done

to move to a newer upstream: save that diff as a patch, copy the new
version's go.mod and the non-test files of its root and `nip45/hyperloglog`
over `third_party/nostr`, apply the patch, put the new version in go.mod's
require and in the first line of vendor/modules.txt, and copy
`third_party/nostr` into `vendor/fiatjaf.com/nostr` without its go.mod. if
the new go.mod moves any dependency it is a full update: `./vendor.sh`.

the engine's embedded module list names the replacement,
`=> ./third_party/nostr`, the same on every machine.

## snowflake: a client-only fork without sqs

snowflake v2.14.1 (cd33fc638ac0) lives in `third_party/snowflake` and go.mod
points at it with a `replace`, like nostr above. it holds upstream's
LICENSE, go.mod, `client/lib` and the `common` packages it imports, tests
left out. it differs from upstream in:

- `client/lib/rendezvous_sqs.go` is gone, and the aws sdk with it. the
  broker is reached through cdn fronting only. upstream has no build tag
  for it.
- `client/lib/rendezvous.go`: a config that asks for sqs, or for no
  rendezvous at all, gets an error back instead of `log.Fatal`, which would
  end the app the engine runs in. marked `kryfo:`.
- `go.mod`: the aws and golang/mock requirements are dropped.
- a `log.go` in each package that logs gives it a `log` that writes to
  io.Discard, and those files no longer import the log package. the lines
  carry broker urls, fronts, stun servers and sdp.

vendor/gitlab.torproject.org/.../snowflake/v2 is a copy of it:

    diff -r third_party/snowflake vendor/gitlab.torproject.org/tpo/anti-censorship/pluggable-transports/snowflake/v2    # only go.mod

to move to a newer upstream: copy the new tag's LICENSE, go.mod and the
non-test files of the same packages over `third_party/snowflake`, delete
`rendezvous_sqs.go`, redo the edits above, then `./vendor.sh`.

## anet: no linkname into net

snowflake lists network interfaces on android through wlynxg/anet v0.0.5.
its `interface_android.go` refreshes net's and x/net's private ipv6 zone
caches through `go:linkname`, which go 1.23 and later refuse to link unless
the check is turned off for the whole build. `vendor-patches/anet.patch`
makes both caches anet's own, so the check stays on. net then does not
learn the zone names of ipv6 link-local addresses from anet. vendor.sh
applies the patch after go-libtor's.

    diff -u "$(go env GOMODCACHE)/github.com/wlynxg/anet@v0.0.5/interface_android.go" \
        vendor/github.com/wlynxg/anet/interface_android.go

to move to a newer anet: check its android file still linknames the same two
vars, redo the patch against it, then `./vendor.sh`.

## lyrebird

lyrebird-0.8.1, commit 0b10edbb61e0. its tags are not go semver tags, so
go.mod names the tag's commit as a pseudo-version. 0.9.0 asks for go
1.26.0 and is not taken in yet. the engine imports the obfs4,
webtunnel and meek_lite transports one by one, never `transports.Init()`.

lyrebird 0.8.1's own go.mod replaces utls with a temporary fork for the
chrome120 profile. go ignores replaces in dependencies, so the engine gets
utls v1.8.2 through snowflake, which dropped the same backport when it
moved to that utls.

### meek_lite: a recover and a way out

moat runs meek_lite inside the engine, where a panic in its worker
goroutine would end the app. `vendor-patches/meeklite.patch` puts a recover
in `ioWorker`, which then closes the conn and the read channel on every way
out, and makes the worker give up handing a reply to a reader once the conn
is closed, so a moat call that ends early leaves no goroutine behind. the
worker never closes the write channel: a write that came as it ended would
send on a closed channel. a write waits on the conn's close instead. vendor.sh
applies it after anet's.

    diff -u "$(go env GOMODCACHE)/gitlab.torproject.org/tpo/anti-censorship/pluggable-transports/lyrebird@<version>/transports/meeklite/meek.go" \
        vendor/gitlab.torproject.org/tpo/anti-censorship/pluggable-transports/lyrebird/transports/meeklite/meek.go

to move to a newer lyrebird: redo the patch against its `meek.go`.
