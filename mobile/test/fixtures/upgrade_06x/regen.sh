#!/bin/bash
# makes every upgrade fixture again: regen.sh <scratch dir>. each released
# version is checked out there (detached), its engine and signal library
# built, and its own code writes its files (make_06x.sh); this tree writes
# 0.6.4's, and each older version is run on those (open_newer.sh). the
# backups of 0.6.1, 0.6.3 and 0.6.4 stay in the scratch dir: the first two
# are written by the same code as 0.6.2's, the last only feeds open_newer.
# go, cargo, protoc and flutter on PATH; a few GB free in the scratch dir
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
fx=$(cd "$here/.." && pwd)
repo=$(git -C "$here" rev-parse --show-toplevel)
mkdir -p "$1"
s=$(cd "$1" && pwd)
versions=("v0.5.3 0.5.3 053" "v0.6.0 0.6.0 060" "v0.6.1 0.6.1 061"
  "v0.6.2 0.6.2 062" "hotfix-0621 0.6.3 063")
for a in "${versions[@]}"; do
  set -- $a
  [ -d "$s/wt-$3" ] || git -C "$repo" worktree add --detach "$s/wt-$3" "$1"
  out="$fx/upgrade_$3"
  [ "$3" = 053 ] && out="$fx/upgrade_053x"
  UPGRADE_BUILD="$s/build-$3" "$here/make_06x.sh" "$s/wt-$3" "$2" "$out"
done
UPGRADE_BUILD="$s/build-064" "$here/make_06x.sh" "$repo" \
  "$(sed -n 's/^version: \([0-9.]*\)+.*/\1/p' "$repo/mobile/pubspec.yaml")" \
  "$fx/upgrade_064" 0.6.4
for a in "${versions[@]}"; do
  set -- $a
  UPGRADE_BUILD="$s/build-$3" "$here/open_newer.sh" "$s/wt-$3" "$2" \
    "$fx/upgrade_064" "$s/on_$3"
done
for v in 060 062; do
  rm -rf "$fx/upgrade_064/on_$v"
  mkdir -p "$fx/upgrade_064/on_$v"
  cp -r "$s/on_$v/back" "$s/on_$v/result.json" "$fx/upgrade_064/on_$v/"
done
for v in 061 063 064; do
  for b in everyday hidden; do
    mv "$fx/upgrade_$v/$b.backup" "$s/${v}_$b.backup"
  done
done
