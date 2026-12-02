#!/bin/bash
# checks check-play-engine.sh on hand-made bundles: a play engine passes,
# a foss engine, a mixed bundle and a bundle without an engine fail.
#   repro/check-play-engine-test.sh
set -uo pipefail
cd "$(dirname "$0")"
W=$(mktemp -d)
trap 'rm -rf "$W"' EXIT
pass=0
failed=0
ok() { echo "ok: $1"; pass=$((pass + 1)); }
bad() { echo "FAIL: $1"; failed=$((failed + 1)); }

# a bundle with the given engine bytes for each abi
mk() {
  local name=$1
  shift
  rm -rf "$W/b"
  mkdir -p "$W/b/base/manifest"
  echo m >"$W/b/base/manifest/AndroidManifest.xml"
  while [ $# -gt 0 ]; do
    mkdir -p "$W/b/base/lib/$1"
    printf '%s' "$2" >"$W/b/base/lib/$1/libhalo.so"
    shift 2
  done
  (cd "$W/b" && zip -q -r "$W/$name.aab" .)
}

PLAY='ELF go main.HaloShareWords shareserve.Words4 error: not in this build'
FOSS='ELF go github.com/halo/engine/shareserve.(*Server).ServeHTTP github.com/halo/engine/apkcheck.Verify app-universal-release.apk'

mk play arm64-v8a "$PLAY" armeabi-v7a "$PLAY" x86_64 "$PLAY"
bash check-play-engine.sh "$W/play.aab" >/dev/null 2>&1 && ok "the play engine passes" || bad "the play engine passes"

mk foss arm64-v8a "$FOSS" armeabi-v7a "$FOSS" x86_64 "$FOSS"
bash check-play-engine.sh "$W/foss.aab" >/dev/null 2>&1 && bad "a foss engine fails" || ok "a foss engine fails"

mk mixed arm64-v8a "$PLAY" armeabi-v7a "$FOSS" x86_64 "$PLAY"
bash check-play-engine.sh "$W/mixed.aab" >/dev/null 2>&1 && bad "one foss abi fails" || ok "one foss abi fails"

# a foss engine that happens to carry the stub text still fails on the names
mk both arm64-v8a "$FOSS not in this build"
bash check-play-engine.sh "$W/both.aab" >/dev/null 2>&1 && bad "share names fail with stubs" || ok "share names fail with stubs"

# the computer's self-update in a phone engine fails too
mk upd arm64-v8a "$PLAY main.pcUpdateSwap"
bash check-play-engine.sh "$W/upd.aab" >/dev/null 2>&1 && bad "updater names fail" || ok "updater names fail"

mk plain arm64-v8a 'ELF go main.HaloShareWords'
bash check-play-engine.sh "$W/plain.aab" >/dev/null 2>&1 && bad "an engine without the stubs fails" || ok "an engine without the stubs fails"

mk none
bash check-play-engine.sh "$W/none.aab" >/dev/null 2>&1
[ $? -eq 2 ] && ok "a bundle without an engine is refused" || bad "a bundle without an engine is refused"

echo "$pass ok, $failed failed"
[ "$failed" -eq 0 ]
