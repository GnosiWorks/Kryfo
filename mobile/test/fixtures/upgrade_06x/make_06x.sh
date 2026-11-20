#!/bin/sh
# makes one 0.6.x fixture from a checkout of that version:
# make_06x.sh <checkout> <version> <out> [label], e.g. make_06x.sh
# ../kryfo-0.6.2 0.6.2 ../upgrade_062. label: for a tree whose pubspec
# still names the version before it (this one: 0.6.2 ... 0.6.4). the
# checkout's own engine and signal library are built for this computer
# first, so the pin table and the backups are what that version makes.
# go, cargo and protoc on PATH
set -eu
here=$(cd "$(dirname "$0")" && pwd)
co=$(cd "$1" && pwd)
version=$2
mkdir -p "$3"
out=$(cd "$3" && pwd)
src="$co/mobile"
grep -q "^version: $version+" "$src/pubspec.yaml"
build=${UPGRADE_BUILD:-$co/build-upgrade}
mkdir -p "$build"
engine="$build/libhalo.so"
[ -f "$engine" ] || sh "$src/tool/host_engine.sh" "$co/engine" "$engine"
gen=make_06x
[ "$version" = 0.5.3 ] && gen=make_053x
shim="$build/libkryfo_signal.so"
if [ "$gen" = make_06x ] && [ ! -f "$shim" ]; then
  (cd "$src/native/kryfo_signal" && cargo build --locked --release --target-dir "$build/cargo")
  cp "$build/cargo/release/libkryfo_signal.so" "$shim"
fi
more=more_none
[ "${4:-}" = 0.6.4 ] && more=more_064
cp "$here/$gen.dart" "$src/test/make_06x_test.dart"
cp "$here/$more.dart" "$src/test/make_06x_more.dart"
# a backup reads the identity's keys the start loaded: the one hook the
# generator needs, appended to the checkout for this run only
trap 'rm -f "$src/test/make_06x_test.dart" "$src/test/make_06x_more.dart"' EXIT
if [ "$gen" = make_06x ]; then
  ident="$src/lib/app/state_identity.dart"
  cp "$ident" "$build/state_identity.dart.orig"
  trap 'cp "$build/state_identity.dart.orig" "$ident"; rm -f "$src/test/make_06x_test.dart" "$src/test/make_06x_more.dart"' EXIT
  cat >> "$ident" <<'HOOK'

extension UpgradeFixtureKeys on AppState {
  set mainKeysForFixture(({String ed, String x}) k) => _mainKeys = k;
}
HOOK
fi
rm -rf "$out/docs"
cd "$src"
flutter pub get >/dev/null
UPGRADE_PHOTO="$here/../photo_512.jpg" UPGRADE_OUT="$out" UPGRADE_VERSION="${4:-$version}" KRYFO_HOST_ENGINE="$engine" \
  KRYFO_SIGNAL_LIB="$shim" flutter test test/make_06x_test.dart
git -C "$co" rev-parse HEAD > "$out/made_from"
