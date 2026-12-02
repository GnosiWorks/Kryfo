#!/bin/bash
# runs go-libtor's own generator (build/wrap.go --nobuild) on the module
# go.mod pins plus vendor-patches/go-libtor.patch, with the tor commit of
# the committed lock.json, and compares what it writes with the committed
# tor sources and wrappers. passes when the only differences are the known
# ones below. needs docker and the network (it clones zlib, libevent,
# openssl and tor). usage: wrap-check.sh [--keep]
set -euo pipefail
HERE=$(cd "$(dirname "$0")" && pwd)
ROOT=$(cd "$HERE/.." && pwd)
LIBTOR="$ROOT/engine/vendor/github.com/alexballas/go-libtor"
IMAGE=debian:bookworm-20250630-slim
KEEP=0
[ "${1:-}" = "--keep" ] && KEEP=1

VER=$(awk '$1 == "#" && $2 == "github.com/alexballas/go-libtor" {print $3}' "$ROOT/engine/vendor/modules.txt")
GO_VERSION=$(awk '/^ENV GO_VERSION=/ {sub(/.*=/, ""); print}' "$HERE/Dockerfile")
GO_SHA256=$(awk '/^ENV GO_SHA256=/ {sub(/.*=/, ""); print}' "$HERE/Dockerfile")
[ -n "$VER" ] && [ -n "$GO_VERSION" ] && [ -n "$GO_SHA256" ] || { echo "no go-libtor or go pin" >&2; exit 1; }

WORK=$(mktemp -d)
mkdir -p "$HERE/cache/wrap"
cleanup() { [ "$KEEP" = 1 ] && echo "tree kept in $WORK" || rm -rf "$WORK"; }
trap cleanup EXIT

# in the container: go, the module as go.mod pins it, our patch, the
# committed lock.json, then the generator. the tree is handed back to the
# caller's uid
docker run --rm -i --ulimit nofile=65536:65536 \
  -e GO_VERSION="$GO_VERSION" -e GO_SHA256="$GO_SHA256" -e VER="$VER" \
  -e OWNER="$(id -u):$(id -g)" \
  -v "$ROOT/engine/vendor-patches:/patches:ro" \
  -v "$LIBTOR/lock.json:/lock.json:ro" \
  -v "$HERE/cache/wrap:/cache" \
  -v "$WORK:/w" \
  "$IMAGE" bash -s <<'IN'
set -euo pipefail
trap 'chown -R "$OWNER" /w /cache' EXIT
apt-get update -qq >/dev/null
apt-get install -y -qq git ca-certificates curl patch \
  autoconf automake libtool make gcc pkg-config perl \
  libssl-dev libevent-dev zlib1g-dev >/dev/null
[ -f /cache/go.tgz ] && echo "$GO_SHA256  /cache/go.tgz" | sha256sum -c --quiet - 2>/dev/null ||
  curl -fsSL "https://go.dev/dl/go${GO_VERSION}.linux-amd64.tar.gz" -o /cache/go.tgz
echo "$GO_SHA256  /cache/go.tgz" | sha256sum -c --quiet -
tar -C /usr/local -xzf /cache/go.tgz
export PATH=/usr/local/go/bin:$PATH GOTOOLCHAIN=local GOFLAGS=-mod=mod \
  GOPATH=/tmp/gopath GOCACHE=/tmp/gocache
mkdir -p /tmp/m && cd /tmp/m && go mod init wrapcheck >/dev/null 2>&1
dir=$(go mod download -json "github.com/alexballas/go-libtor@$VER" | sed -n 's/^\t"Dir": "\(.*\)",$/\1/p')
cp -r "$dir/." /w/go-libtor && chmod -R u+w /w/go-libtor
cd /w/go-libtor
patch -s -p1 < /patches/go-libtor.patch
cp /lock.json lock.json
# the libevent wrappers are written afresh, so their count shows what the
# generator found
rm -f libtor/linux_libevent_*.go
go run build/wrap.go --nobuild > /w/wrap.log 2>&1 || { tail -n 40 /w/wrap.log; exit 1; }
IN

GEN="$WORK/go-libtor"
echo "libevent wrappers: $(ls "$GEN/libtor" | grep -c '^linux_libevent_')"

# the scope: tor's sources and config, every wrapper, the lock
diffs() {
  local p
  for p in linux/tor tor_config libtor libtor.go lock.json; do
    diff -rq "$GEN/$p" "$LIBTOR/$p" || true
  done | sed -e "s#$GEN/##g" -e "s#$LIBTOR/##g" \
    -e 's#^Files \(.*\) and .* differ$#differ \1#' \
    -e "s#^Only in \(.*\): \(.*\)\$#only-in \1/\2#" | sort |
  while read -r what f; do
    # the two libtor.go templates import cretz/bine, the module ships
    # alexballas/bine: any other change in them is a difference
    if [ "$what" = differ ] && { [ "$f" = libtor.go ] || [ "$f" = libtor/libtor.go ]; } &&
      sed 's#"github.com/cretz/bine/process"#"github.com/alexballas/bine/process"#' "$GEN/$f" |
      cmp -s - "$LIBTOR/$f"; then
      echo "bine-import $f"
    else
      echo "$what $f"
    fi
  done
}
# byteorder.h keeps go-libtor's _le64toh guard, micro-revision.i is set by
# hand (the generator copies go-libtor's), and the generator writes a
# strlcpy wrapper the module does not ship
known="bine-import libtor.go
bine-import libtor/libtor.go
differ linux/tor/src/ext/byteorder.h
differ tor_config/micro-revision.i
only-in libtor/linux_libevent_strlcpy.go"
got=$(diffs)
printf '%s\n' "$got"
if [ "$got" = "$known" ]; then
  echo PASS
else
  echo "FAIL: expected only"
  printf '%s\n' "$known"
  exit 1
fi
