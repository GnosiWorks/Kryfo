#!/bin/sh
# check-play-bundle.sh on made-up bundles, and on a real one when there is
# one: repro/check-play-bundle-test.sh [real.aab]
set -u
here=$(cd "$(dirname "$0")" && pwd)
t=$(mktemp -d)
trap 'rm -rf "$t"' EXIT
fail=0
ok() { echo "ok   $1"; }
bad() { echo "FAIL $1"; fail=1; }
run() { "$here/check-play-bundle.sh" "$@" >"$t/log" 2>&1; }

# a bundle of a manifest and a dex holding the given strings
make() {
  out=$1 manifest=$2 dex=$3
  rm -rf "$t/b" && mkdir -p "$t/b/base/manifest" "$t/b/base/dex"
  printf '%s' "$manifest" >"$t/b/base/manifest/AndroidManifest.xml"
  printf 'dex\n%s' "$dex" >"$t/b/base/dex/classes.dex"
  (cd "$t/b" && zip -q -r "$out" base)
}

plain="android.permission.INTERNET android.permission.CAMERA"
# a library's own copy of the apk type and the install check stay allowed
libs="application/vnd.android.package-archive canRequestPackageInstalls Lapp/kryfo/MainActivity;"

make "$t/good.aab" "$plain" "$libs"
run "$t/good.aab" && ok "plain bundle" || bad "plain bundle"

make "$t/perm.aab" "$plain android.permission.REQUEST_INSTALL_PACKAGES" "$libs"
run "$t/perm.aab" && bad "install permission passes" || ok "install permission refused"

make "$t/wifi.aab" "$plain android.permission.NEARBY_WIFI_DEVICES" "$libs"
run "$t/wifi.aab" && bad "wi-fi permission passes" || ok "wi-fi permission refused"

make "$t/chan.aab" "$plain" "$libs kryfo/share_offline"
run "$t/chan.aab" && bad "share channel passes" || ok "share channel refused"

make "$t/plug.aab" "$plain" "$libs Lapp/kryfo/ShareOffline;"
run "$t/plug.aab" && bad "share plugin passes" || ok "share plugin refused"

make "$t/lohs.aab" "$plain" "$libs startLocalOnlyHotspot"
run "$t/lohs.aab" && bad "small wi-fi passes" || ok "small wi-fi refused"

printf 'not a zip' >"$t/junk.aab"
run "$t/junk.aab" && bad "junk passes" || ok "junk refused"

# a real bundle: the first argument or KRYFO_PLAY_AAB
real=${1:-${KRYFO_PLAY_AAB:-}}
if [ -n "$real" ] && [ -f "$real" ]; then
  run "$real" && ok "real bundle $(basename "$real")" || { cat "$t/log"; bad "real bundle $(basename "$real")"; }
else
  echo "skip real bundle: none here"
fi

exit $fail
