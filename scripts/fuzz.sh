#!/bin/bash
# SPDX-License-Identifier: GPL-3.0-or-later
# runs every fuzz harness for a fixed time, one at a time: the engine's go
# fuzz targets, the signal shim's frame and call fuzz, the app's wire and
# media fuzz. a target's own time is in the list; FUZZ_SCALE multiplies
# them all (0.05 for a quick look). FUZZ_LOCK names a lock file each run
# waits for, FUZZ_PARALLEL caps go's workers, FUZZ_LOG a folder for logs.
#
#   scripts/fuzz.sh [go|rust|dart|all] [name filter]
set -uo pipefail
cd "$(dirname "$0")/.."
root="$PWD"
what="${1:-all}"
only="${2:-}"
scale="${FUZZ_SCALE:-1}"
par="${FUZZ_PARALLEL:-4}"
log="${FUZZ_LOG:-$(mktemp -d)}"
mkdir -p "$log"
locked() { if [ -n "${FUZZ_LOCK:-}" ]; then flock -o "$FUZZ_LOCK" "$@"; else "$@"; fi; }
secs() { awk -v s="$1" -v k="$scale" 'BEGIN { v = int(s * k); print (v < 5 ? 5 : v) }'; }
fails=0
note() { echo "$(date +%H:%M:%S) $*" | tee -a "$log/summary.txt"; }

# package target seconds. the first block guards what comes from strangers
go_targets="
. FuzzDoorConn 600
. FuzzHistDoorTake 600
. FuzzHistAnswer 600
. FuzzRelayMessage 600
. FuzzUnwrapV4 600
. FuzzUnwrapFirstContact 600
. FuzzUnwrap 600
. FuzzServiceAnswers 600
. FuzzBridgeLine 600
. FuzzDropUploadAnswers 600
. FuzzDoorLine 300
. FuzzPairBoxOpen 300
. FuzzLinkEventOpen 300
./agefile FuzzBegin 300
./devices FuzzParseOfferText 120
./devices FuzzAccept 120
./devices FuzzReveal 120
./devices FuzzWelcome 120
./devices FuzzHistoryHead 120
./devices FuzzHistoryText 120
./devices FuzzHistoryTake 120
./devices FuzzHistoryResume 120
./devices FuzzHistoryTally 120
./devices FuzzParseList 120
./devices FuzzParseBundle 120
./devices FuzzKnown 120
./devices FuzzOpenLinkAfter 120
./pake FuzzParse 120
./qrread FuzzRead 120
./opus FuzzDecode 120
./opus FuzzPackets 120
"

run_go() {
	echo "$go_targets" | while read -r pkg t s; do
		[ -z "$t" ] && continue
		[ -n "$only" ] && [[ "$t" != *"$only"* ]] && continue
		n=$(secs "$s")
		note "go $t ${n}s"
		(cd "$root/engine" && GOTOOLCHAIN=local GOFLAGS=-mod=vendor locked \
			go test "$pkg" -run '^$' -fuzz "^$t\$" -fuzztime "${n}s" -parallel "$par" \
			>"$log/go-$t.log" 2>&1)
		rc=$?
		tail -n 3 "$log/go-$t.log" | sed 's/^/    /' | tee -a "$log/summary.txt"
		[ $rc -ne 0 ] && { note "FAIL go $t"; echo 1 >>"$log/.fails"; }
	done
}

run_rust() {
	for t in fuzz_frames:600 fuzz_signal_calls:300 fuzz_frames_signed_by_another_key:5; do
		name="${t%%:*}"
		[ -n "$only" ] && [[ "$name" != *"$only"* ]] && continue
		n=$(secs "${t##*:}")
		note "rust $name ${n}s"
		(cd "$root/mobile/native/kryfo_signal" && KRYFO_FUZZ_SECS="$n" locked \
			cargo test --offline --lib "tests_fuzz::$name" -- --exact --nocapture \
			>"$log/rust-$name.log" 2>&1)
		rc=$?
		grep -aE "rounds|test result|panicked" "$log/rust-$name.log" | sed 's/^/    /' | tee -a "$log/summary.txt"
		[ $rc -ne 0 ] && { note "FAIL rust $name"; echo 1 >>"$log/.fails"; }
	done
}

run_dart() {
	for f in wire media; do
		[ -n "$only" ] && [[ "$f" != *"$only"* ]] && continue
		n=$(secs 300)
		note "dart $f ${n}s per test"
		(cd "$root/mobile" && KRYFO_FUZZ_SECS="$n" locked \
			flutter test "test/fuzz/${f}_fuzz_test.dart" -r expanded \
			>"$log/dart-$f.log" 2>&1)
		rc=$?
		grep -aE "rounds|All tests|Some tests|\[E\]" "$log/dart-$f.log" | sed 's/^/    /' | tee -a "$log/summary.txt"
		[ $rc -ne 0 ] && { note "FAIL dart $f"; echo 1 >>"$log/.fails"; }
	done
}

case "$what" in
go) run_go ;;
rust) run_rust ;;
dart) run_dart ;;
all) run_go; run_rust; run_dart ;;
*) echo "usage: $0 [go|rust|dart|all] [name filter]"; exit 2 ;;
esac
[ -f "$log/.fails" ] && fails=$(wc -l <"$log/.fails")
note "done, $fails failed, logs in $log"
[ "$fails" -eq 0 ]
