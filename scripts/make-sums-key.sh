#!/bin/bash
# SPDX-License-Identifier: GPL-3.0-or-later
# makes the ed25519 key that signs a release's sum files (SHA256SUMS,
# -windows, -linux). the private half goes to the path given, under a
# passphrase, and never into a git tree. only the public half is printed:
# it goes into PinnedB64 in engine/sumsig/pin.go.
#
#   scripts/make-sums-key.sh <stick>/kryfo-sums.key
#   scripts/make-sums-key.sh --pubkey <stick>/kryfo-sums.key
#
# KRYFO_SUMS_KEY_PASS in the environment skips the passphrase prompt.
set -euo pipefail
command -v openssl >/dev/null || { echo "openssl is not installed" >&2; exit 2; }

pubkey() {
  openssl pkey -in "$1" -passin env:KRYFO_SUMS_KEY_PASS -pubout -outform DER |
    tail -c 32 | openssl base64 -A
  echo
}

if [ "${1:-}" = --pubkey ]; then
  [ -f "${2:-}" ] || { echo "usage: $0 --pubkey <key>" >&2; exit 2; }
  if grep -q ENCRYPTED "$2" && [ -z "${KRYFO_SUMS_KEY_PASS:-}" ]; then
    read -rsp "passphrase for $2: " KRYFO_SUMS_KEY_PASS; echo >&2
  fi
  export KRYFO_SUMS_KEY_PASS="${KRYFO_SUMS_KEY_PASS:-}"
  echo "public key (PinnedB64 in engine/sumsig/pin.go):" >&2
  pubkey "$2"
  exit 0
fi

KEY="${1:-}"
if [ -z "$KEY" ] || [ "$KEY" = -h ] || [ "$KEY" = --help ]; then
  echo "usage: $0 <path for the private key, outside any git tree>" >&2
  exit 2
fi
[ -e "$KEY" ] && { echo "$KEY exists already, it is not overwritten" >&2; exit 2; }
DIR=$(dirname "$KEY")
[ -d "$DIR" ] || { echo "no folder $DIR" >&2; exit 2; }
case "$(realpath "$DIR")/" in
  "$(realpath "${HOME:-/nonexistent}" 2>/dev/null || echo /nonexistent)"/*)
    echo "$DIR is in the home folder: make the key on its stick" >&2
    exit 2 ;;
esac
if git -C "$DIR" rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  echo "$DIR is inside a git tree: keep the key somewhere else" >&2
  exit 2
fi

if [ -z "${KRYFO_SUMS_KEY_PASS:-}" ]; then
  read -rsp "passphrase for the key: " a; echo >&2
  read -rsp "again: " b; echo >&2
  [ "$a" = "$b" ] || { echo "the two do not match" >&2; exit 2; }
  [ ${#a} -ge 12 ] || { echo "at least 12 characters" >&2; exit 2; }
  KRYFO_SUMS_KEY_PASS=$a
fi
export KRYFO_SUMS_KEY_PASS

umask 077
openssl genpkey -algorithm ed25519 -aes-256-cbc \
  -pass env:KRYFO_SUMS_KEY_PASS -out "$KEY"
echo "private key: $KEY (keep it offline, with a backup)" >&2
echo "public key (PinnedB64 in engine/sumsig/pin.go):" >&2
pubkey "$KEY"
