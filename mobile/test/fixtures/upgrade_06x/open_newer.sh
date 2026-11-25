#!/bin/sh
# an older version on the files of this one: open_newer.sh <checkout>
# <version> <newer fixture> <out>, e.g. open_newer.sh ../kryfo-0.6.2 0.6.2
# ../upgrade_064 ../upgrade_064/on_062. its engine is built for this
# computer first (make_06x.sh's build folder is reused). writes result.json
# and back/, the databases as that version left them
set -eu
here=$(cd "$(dirname "$0")" && pwd)
co=$(cd "$1" && pwd)
version=$2
newer=$(cd "$3" && pwd)
mkdir -p "$4"
out=$(cd "$4" && pwd)
src="$co/mobile"
grep -q "^version: $version+" "$src/pubspec.yaml"
build=${UPGRADE_BUILD:-$co/build-upgrade}
mkdir -p "$build"
engine="$build/libhalo.so"
[ -f "$engine" ] || sh "$src/tool/host_engine.sh" "$co/engine" "$engine"
cp "$here/open_newer.dart" "$src/test/open_newer_test.dart"
trap 'rm -f "$src/test/open_newer_test.dart"' EXIT
cd "$src"
flutter pub get >/dev/null
NEWER="$newer" UPGRADE_OUT="$out" KRYFO_HOST_ENGINE="$engine" \
  flutter test test/open_newer_test.dart
