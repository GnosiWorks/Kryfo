#!/bin/bash
# the relay load test (engine/loadtest_test.go): a local relay-live binary
# with its real limits and the engine's real runners, 500 and 2,000
# contacts. run it before every release, against the release's engine and
# relay. needs ~5 GB free memory and 20-40 minutes; prints one summary per
# size and exits 1 if any size is not green.
#
#   scripts/loadtest.sh                          this tree's engine and relay
#   scripts/loadtest.sh -e v0.6.1 -r v0.6.1      any git ref, each built in a
#                                                worktree of its own under /tmp
#   scripts/loadtest.sh -n 500 -l 300            one size, 300 ms on each read
#
# the test file comes from this tree, so an older engine is tested by the
# same test. results: -o dir (default /tmp/loadtest-<date>). a seeded store is
# kept in LT_CACHE (/tmp/lt-cache) for a day: the first run of a size seeds
# for a while (sqlite with sync=full), the next ones copy it.
set -u
here=$(cd "$(dirname "$0")/.." && pwd)
eng="" rel="" sizes="500,2000" lag=0 out="/tmp/loadtest-$(date -u +%Y%m%d-%H%M%S)"
while getopts "e:r:n:l:o:" o; do
  case $o in
    e) eng=$OPTARG ;; r) rel=$OPTARG ;; n) sizes=$OPTARG ;;
    l) lag=$OPTARG ;; o) out=$OPTARG ;; *) exit 2 ;;
  esac
done
export PATH=$HOME/go1.26.9/bin:$PATH GOTOOLCHAIN=local LT_CACHE=${LT_CACHE:-/tmp/lt-cache}
# KRYFO_LOCK: a wrapper the builds and tests run under, if any
lock="${KRYFO_LOCK:-}"
[ -n "$lock" ] && [ -x "$lock" ] || lock=""
mkdir -p "$out"
tmp=$(mktemp -d /tmp/loadtest-trees.XXXXXX)
trees=()
cleanup() {
  for w in "${trees[@]}"; do git -C "$here" worktree remove --force "$w" >/dev/null 2>&1; done
  rm -rf "$tmp"
}
trap cleanup EXIT

# a tree for a ref: this one for none, else a detached worktree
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
[ "$etree" = "$here" ] || cp "$here/engine/loadtest_test.go" "$etree/engine/"
# the release's turns and pace, which the unit tests' TestMain turns off
sh "$here/scripts/loadtest-prod.sh" "$etree"
trap 'rm -f "$etree/engine/loadtest_prod_test.go"; cleanup' EXIT

(cd "$rtree/relay-live" && ${lock:+$lock} env GOFLAGS= go build -o "$tmp/relay-live" .) || { echo "relay build failed"; exit 1; }

rc=0
for n in ${sizes//,/ }; do
  echo "== $n contacts"
  ( cd "$etree/engine" && ${lock:+$lock} env GOFLAGS=-mod=vendor LT_RELAY_BIN="$tmp/relay-live" LT_N="$n" \
      LT_LAG_MS="$lag" LT_OUT="$out/summary-$n.txt" \
      go test -tags loadtest -run TestLoadRelay -count=1 -v -timeout 90m . ) > "$out/test-$n.log" 2>&1
  r=$?
  if [ -s "$out/summary-$n.txt" ]; then cat "$out/summary-$n.txt"; else tail -n 30 "$out/test-$n.log"; fi
  if [ $r -ne 0 ]; then echo "== $n: NOT GREEN"; rc=1; else echo "== $n: green"; fi
done
echo "logs in $out"
exit $rc
