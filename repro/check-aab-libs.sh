#!/bin/bash
# fails when the play bundle lacks a native library the foss apks carry.
# every lib/<abi>/*.so of each apk must be at base/lib/<abi>/ in the aab,
# and every abi of the apks must be there at all.
#
#   repro/check-aab-libs.sh app-release.aab app-arm64-v8a-release.apk ...
set -euo pipefail

if [ $# -lt 2 ]; then
  echo "usage: $0 <bundle.aab> <foss.apk>..." >&2
  exit 2
fi
AAB=$1
shift

libs() { unzip -Z1 "$1" | { grep -E "^$2[^/]+/[^/]+\.so$" || true; } | sed "s#^$2##" | sort -u; }

have=$(libs "$AAB" base/lib/)
[ -n "$have" ] || echo "$AAB: no native libraries at all" >&2

missing=0
for apk in "$@"; do
  want=$(libs "$apk" lib/)
  [ -n "$want" ] || { echo "$apk: no native libraries, not a foss apk?" >&2; exit 2; }
  while read -r so; do
    if ! grep -qxF "$so" <<<"$have"; then
      echo "missing in the bundle: $so (in $(basename "$apk"))"
      missing=$((missing + 1))
    fi
  done <<<"$want"
done

if [ "$missing" -gt 0 ]; then
  echo "FAIL: $missing native libraries of the foss apks are not in $(basename "$AAB")" >&2
  exit 1
fi
echo "ok: every native library of the foss apks is in $(basename "$AAB")"
