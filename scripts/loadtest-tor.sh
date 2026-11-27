#!/bin/bash
# the tor load test (engine/loadtest_tor_test.go): private, a tor stand-in
# whose guard jams, the real relay-live behind it, 500 and 2,000 contacts.
# same use as scripts/loadtest.sh:
#
#   scripts/loadtest-tor.sh                     this tree's engine and relay
#   scripts/loadtest-tor.sh -e hotfix-0611      another engine, same test
#   scripts/loadtest-tor.sh -n 500 -j 60        one size, the jam's seconds
#   LT_GROUP=500 LT_SOAK=60 scripts/loadtest-tor.sh -n 1000
#                                               the hour: a group, then a soak
set -u
here=$(cd "$(dirname "$0")/.." && pwd)
eng="" rel="" sizes="500,2000" jam=60 out="/tmp/loadtest-tor-$(date -u +%Y%m%d-%H%M%S)"
while getopts "e:r:n:j:o:" o; do
  case $o in
    e) eng=$OPTARG ;; r) rel=$OPTARG ;; n) sizes=$OPTARG ;;
    j) jam=$OPTARG ;; o) out=$OPTARG ;; *) exit 2 ;;
  esac
done
export PATH=$HOME/go1.26.9/bin:/usr/bin:/bin GOTOOLCHAIN=local LT_CACHE=${LT_CACHE:-/tmp/lt-cache}
# KRYFO_LOCK: a wrapper the builds and tests run under, if any
lock="${KRYFO_LOCK:-}"
[ -n "$lock" ] && [ -x "$lock" ] || lock=""
# LT_ALONE=1: both test lanes held, no other suite on the box. our relays
# have a box each; two suites beside the stand-in relays on one disk stall
# their saves for seconds
locks=/tmp/kryfo-locks
if [ "${LT_ALONE:-0}" = 1 ] && [ -d "$locks" ]; then
  lock="flock -o $locks/build.lock flock -o $locks/test2.lock"
elif [ "${LT_ALONE:-0}" = lane ] && [ -d "$locks" ]; then
  # one lane, as before: another suite may run beside it
  lock="flock -o $locks/build.lock"
fi
mkdir -p "$out"
tmp=$(mktemp -d /tmp/loadtest-trees.XXXXXX)
trees=()
cleanup() {
  for w in "${trees[@]}"; do git -C "$here" worktree remove --force "$w" >/dev/null 2>&1; done
  rm -rf "$tmp"
}
trap cleanup EXIT
tree_of() {
  if [ -z "$1" ]; then echo "$here"; return; fi
  local w="$tmp/$(echo "$1" | tr '/' '_')-$2"
  git -C "$here" worktree add --detach "$w" "$1" >/dev/null 2>&1 || { echo "no ref $1" >&2; exit 2; }
  trees+=("$w")
  echo "$w"
}
etree=$(tree_of "$eng" engine) || exit 2
rtree=$(tree_of "$rel" relay) || exit 2
echo "engine: ${eng:-this tree} ($(git -C "$etree" rev-parse --short HEAD))" | tee "$out/what.txt"
echo "relay:  ${rel:-this tree} ($(git -C "$rtree" rev-parse --short HEAD))" | tee -a "$out/what.txt"
if [ "$etree" != "$here" ]; then
  cp "$here/engine/loadtest_test.go" "$here/engine/loadtest_tor_test.go" "$etree/engine/"
fi
sh "$here/scripts/loadtest-prod.sh" "$etree"
trap 'rm -f "$etree/engine/loadtest_prod_test.go"; cleanup' EXIT
(cd "$rtree/relay-live" && ${lock:+$lock} env GOFLAGS= go build -o "$tmp/relay-live" .) || { echo "relay build failed"; exit 1; }
rc=0
for n in ${sizes//,/ }; do
  echo "== $n contacts"
  ( cd "$etree/engine" && ulimit -n 65536 2>/dev/null; ${lock:+$lock} env GOFLAGS=-mod=vendor LT_RELAY_BIN="$tmp/relay-live" LT_N="$n" \
      LT_JAM_S="$jam" LT_OUT="$out/summary-$n.txt" LT_GROUP="${LT_GROUP:-0}" LT_SOAK="${LT_SOAK:-0}" \
      LT_SEND_P95_MS="${LT_SEND_P95_MS:-0}" LT_POST_EVERY="${LT_POST_EVERY:-5}" \
      go test -tags loadtest -run TestLoadTor -count=1 -v -timeout $(( 90 + ${LT_SOAK:-0} ))m . ) > "$out/test-$n.log" 2>&1
  r=$?
  if [ -s "$out/summary-$n.txt" ]; then cat "$out/summary-$n.txt"; else tail -n 30 "$out/test-$n.log"; fi
  if grep -q '^VOID' "$out/summary-$n.txt" 2>/dev/null; then echo "== $n: VOID (the stand-in lagged), run again"; rc=1
  elif [ $r -ne 0 ]; then echo "== $n: NOT GREEN"; rc=1; else echo "== $n: green"; fi
done
echo "logs in $out"
exit $rc
