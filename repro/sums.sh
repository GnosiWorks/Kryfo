#!/bin/sh
# the release's sum files, in the folder that holds the release files:
#   repro/sums.sh <dir> <version>          writes them
#   repro/sums.sh --check <dir> <version>  checks the files against them
# SHA256SUMS: the four apks and the shim's source tarball, all required.
# SHA256SUMS-windows: the windows installer when it is there, and the zip if
# there is one too.
# SHA256SUMS-linux: the linux tarball, when it is there.
# with KRYFO_SUMS_KEY set (the sums key's path; KRYFO_SUMS_KEY_PASS its
# passphrase, asked when unset) each one gets a .sig beside it: base64 of
# an ed25519 signature over "kryfo-sums-v1", its name and the version,
# a line each, then its lines (engine/sumsig). the key must be the one the
# app pins. --check checks the .sig files too once a key is pinned.
# KRYFO_SUMS_PUB stands in for the pinned key, for tests only.
set -eu

here=$(cd "$(dirname "$0")" && pwd)

# the pinned key, or nothing while there is none
pinned() {
  if [ -n "${KRYFO_SUMS_PUB:-}" ]; then echo "$KRYFO_SUMS_PUB"; return; fi
  "$here/../scripts/check-sums-key.sh" 2>/dev/null || true
}

# the bytes the key signs for sums file $1 of version $2
message() { printf 'kryfo-sums-v1\n%s\n%s\n' "$1" "$2"; cat "$1"; }

# a pem public key from the 32 raw bytes in base64
pubpem() {
  { printf '\060\052\060\005\006\003\053\145\160\003\041\000'
    printf '%s' "$1" | openssl base64 -d -A; } >"$2.der"
  openssl pkey -pubin -inform DER -in "$2.der" -out "$2"
  rm -f "$2.der"
}

# sums file $1 of version $2 checked against its .sig under key $3
sigok() {
  w=$(mktemp -d)
  message "$1" "$2" >"$w/msg"
  openssl base64 -d -A <"$1.sig" >"$w/sig" 2>/dev/null || { rm -rf "$w"; return 1; }
  pubpem "$3" "$w/pub.pem"
  r=0
  openssl pkeyutl -verify -pubin -inkey "$w/pub.pem" -rawin -in "$w/msg" \
    -sigfile "$w/sig" >/dev/null 2>&1 || r=1
  rm -rf "$w"
  return $r
}

CHECK=
[ "${1:-}" = --check ] && { CHECK=1; shift; }
[ $# -eq 2 ] || { echo "usage: $0 [--check] <dir> <version>" >&2; exit 2; }
dir=$1
v=$2
case "$v" in
  *-rc*) echo "a candidate is never published, no sums for $v" >&2; exit 2 ;;
  [0-9]*.[0-9]*.[0-9]*) ;;
  *) echo "not a version: $v" >&2; exit 2 ;;
esac
cd "$dir"

apks="app-arm64-v8a-release.apk app-armeabi-v7a-release.apk app-universal-release.apk app-x86_64-release.apk"
src="libkryfo_signal-$v-source.tar.gz"
exe="kryfo-$v-windows-x64-setup.exe"
zip="kryfo-$v-windows-x64.zip"

for f in $apks $src; do
  [ -f "$f" ] || { echo "missing $f in $dir" >&2; exit 1; }
done
for f in *-rc.apk *-rc.tar.gz; do
  [ -e "$f" ] && { echo "a candidate file is in $dir: $f" >&2; exit 1; }
done

# the zip is optional, the installer is not
win=
[ -f "$exe" ] && win=$exe
[ -f "$zip" ] && { [ -n "$win" ] || { echo "missing $exe in $dir" >&2; exit 1; }; win="$win $zip"; }

# the linux beta can carry -beta in its name, one file at most
lin=$(ls kryfo-"$v"-linux-x64.tar.gz kryfo-"$v"-beta-linux-x64.tar.gz 2>/dev/null || true)
[ "$(echo "$lin" | grep -c .)" -le 1 ] || { echo "more than one linux tarball in $dir" >&2; exit 1; }

if [ -n "$CHECK" ]; then
  sha256sum --strict -c SHA256SUMS
  [ -z "$win" ] || sha256sum --strict -c SHA256SUMS-windows
  [ -z "$lin" ] || sha256sum --strict -c SHA256SUMS-linux
  pub=$(pinned)
  if [ -n "$pub" ]; then
    for s in SHA256SUMS SHA256SUMS-windows SHA256SUMS-linux; do
      [ -f "$s" ] || continue
      [ -f "$s.sig" ] || { echo "$s is not signed" >&2; exit 1; }
      sigok "$s" "$v" "$pub" || { echo "$s.sig does not verify under the pinned key" >&2; exit 1; }
      echo "$s.sig: OK"
    done
  else
    echo "no sums key pinned: signatures not checked" >&2
  fi
  exit 0
fi

rm -f SHA256SUMS SHA256SUMS-windows SHA256SUMS-linux
rm -f SHA256SUMS.sig SHA256SUMS-windows.sig SHA256SUMS-linux.sig
# shellcheck disable=SC2086
sha256sum $apks $src >SHA256SUMS
# shellcheck disable=SC2086
[ -z "$win" ] || sha256sum $win >SHA256SUMS-windows
[ -z "$lin" ] || sha256sum "$lin" >SHA256SUMS-linux
for s in SHA256SUMS SHA256SUMS-windows SHA256SUMS-linux; do
  [ -f "$s" ] || continue
  echo "== $dir/$s"
  cat "$s"
done

if [ -z "${KRYFO_SUMS_KEY:-}" ]; then
  # once the app pins a key, sums without signatures are no release
  if [ -n "$(pinned)" ]; then
    echo "the app pins a sums key: give KRYFO_SUMS_KEY to sign these" >&2
    exit 2
  fi
  echo "not signed: no KRYFO_SUMS_KEY" >&2
  exit 0
fi
[ -f "$KRYFO_SUMS_KEY" ] || { echo "no sums key at $KRYFO_SUMS_KEY" >&2; exit 2; }
# the key lives on its offline stick: one in the home folder was copied off it
keyreal=$(realpath "$KRYFO_SUMS_KEY")
homereal=$(realpath "${HOME:-/nonexistent}" 2>/dev/null || echo /nonexistent)
case "$keyreal" in
  "$homereal"/*) echo "the sums key is in the home folder ($keyreal): sign from its stick" >&2; exit 2 ;;
esac
if git -C "$(dirname "$keyreal")" rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  echo "the sums key is inside a git tree ($keyreal): sign from its stick" >&2
  exit 2
fi
pub=$(pinned)
[ -n "$pub" ] || { echo "the app pins no sums key: nothing signed" >&2; exit 2; }
if grep -q ENCRYPTED "$KRYFO_SUMS_KEY" && [ -z "${KRYFO_SUMS_KEY_PASS:-}" ]; then
  printf 'passphrase for %s: ' "$KRYFO_SUMS_KEY" >&2
  stty -echo 2>/dev/null || true
  read -r KRYFO_SUMS_KEY_PASS
  stty echo 2>/dev/null || true
  echo >&2
fi
export KRYFO_SUMS_KEY_PASS="${KRYFO_SUMS_KEY_PASS:-}"
have=$(openssl pkey -in "$KRYFO_SUMS_KEY" -passin env:KRYFO_SUMS_KEY_PASS -pubout -outform DER |
  tail -c 32 | openssl base64 -A)
[ "$have" = "$pub" ] || { echo "this key ($have) is not the one the app pins ($pub): nothing signed" >&2; exit 2; }
for s in SHA256SUMS SHA256SUMS-windows SHA256SUMS-linux; do
  [ -f "$s" ] || continue
  w=$(mktemp -d)
  message "$s" "$v" >"$w/msg"
  openssl pkeyutl -sign -inkey "$KRYFO_SUMS_KEY" -passin env:KRYFO_SUMS_KEY_PASS \
    -rawin -in "$w/msg" -out "$w/sig"
  [ "$(wc -c <"$w/sig")" -eq 64 ] || { rm -rf "$w"; echo "not an ed25519 signature" >&2; exit 2; }
  { openssl base64 -A <"$w/sig"; echo; } >"$s.sig"
  rm -rf "$w"
  sigok "$s" "$v" "$pub" || { echo "$s.sig does not verify" >&2; exit 2; }
  echo "== $dir/$s.sig"
done
