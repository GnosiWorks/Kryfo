#!/bin/bash
# fails when the finished play bundle's engine could hand out or fetch app
# files: every base/lib/<abi>/libhalo.so must be the play build (-tags
# play), with no app-file server, apk check or release download in it.
# play.sh runs it on every bundle. go keeps package and function names in
# a stripped library, so the names are what is looked for.
#
#   repro/check-play-engine.sh app-play-release.aab
set -euo pipefail

if [ $# -ne 1 ] || [ ! -f "$1" ]; then
  echo "usage: $0 <bundle.aab>" >&2
  exit 2
fi
AAB=$1
W=$(mktemp -d)
trap 'rm -rf "$W"' EXIT

unzip -q -o "$AAB" 'base/lib/*/libhalo.so' -d "$W" 2>/dev/null || true
libs=("$W"/base/lib/*/libhalo.so)
[ -f "${libs[0]}" ] || { echo "$AAB: no engine library, not a bundle?" >&2; exit 2; }

fail=0
for so in "${libs[@]}"; do
  abi=$(basename "$(dirname "$so")")
  # the server, the checker and the download; the 4 words may stay
  for mark in halo/engine/apkcheck shareserve.Start 'shareserve.(*Server)' \
    main.shareFetch main.shareCheckApk main.shareOwnSum app-universal-release.apk \
    application/vnd.android.package-archive SHA256SUMS-windows \
    main.pcUpdateSwap main.pcUpdateRun main.pcUntar; do
    if grep -aqF "$mark" "$so"; then
      echo "$abi/libhalo.so holds share code: $mark"
      fail=1
    fi
  done
  # the stubs are there, so this is the play build and not an empty file
  if ! grep -aqF "not in this build" "$so"; then
    echo "$abi/libhalo.so is not the play engine"
    fail=1
  fi
done

if [ "$fail" -ne 0 ]; then
  echo "FAIL: the engine in $(basename "$AAB") can hand out or fetch app files" >&2
  exit 1
fi
echo "ok: the engine in $(basename "$AAB") is the play build, with no share code"
