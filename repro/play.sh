#!/bin/bash
# builds the play bundle from this checkout with every native library the
# foss apks carry: the engine, the signal shim, translation and voice. the
# play flavor is not in the repro container, so this runs on the host.
# signing is gradle's: key.properties if present, else the debug key, or
# none with HALO_UNSIGNED=1.
#
#   repro/play.sh [foss.apk...]
#
# with the foss apks of the same tag given, the bundle is checked against
# them (check-aab-libs.sh) and the build fails on any library missing.
# every bundle is checked for install permissions and share code
# (check-play-bundle.sh).
set -euo pipefail
# the apks as given, before the cd
APKS=()
for a in "$@"; do APKS+=("$(realpath "$a")"); done
cd "$(dirname "$0")/.."
SRC=$(pwd)
JNI="$SRC/mobile/android/app/src/main/jniLibs"

echo "== play engine (all three archs, no app-file server or download)"
# the play engine goes where gradle reads it; the foss engine that was
# there is kept aside and put back after, so a later foss build stays foss
KEEP=$(mktemp -d)
for abi in arm64-v8a armeabi-v7a x86_64; do
  if [ -f "$JNI/$abi/libhalo.so" ]; then
    mkdir -p "$KEEP/$abi"
    mv "$JNI/$abi/libhalo.so" "$KEEP/$abi/"
  fi
done
restore() {
  for abi in arm64-v8a armeabi-v7a x86_64; do
    rm -f "$JNI/$abi/libhalo.so"
    [ -f "$KEEP/$abi/libhalo.so" ] && mv "$KEEP/$abi/libhalo.so" "$JNI/$abi/"
  done
  rm -rf "$KEEP"
}
trap restore EXIT
(
  cd engine
  # raise to the hard limit, a fixed number above it fails quietly
  ulimit -n "$(ulimit -Hn)" 2>/dev/null || true
  HALO_FULL=1 HALO_PLAY=1 bash build.sh
)

echo "== shim (all three abis)"
bash mobile/native/kryfo_signal/build-android.sh

echo "== translation library (all three abis)"
KT_JNI_LIBS_DIR="$JNI" bash engine/translate/native/build.sh

echo "== voice library (all three abis)"
KV_JNI_LIBS_DIR="$JNI" bash engine/voice/native/build.sh

for abi in arm64-v8a armeabi-v7a x86_64; do
  for so in libhalo libkryfo_signal libkryfo_translate libkryfo_voice; do
    [ -s "$JNI/$abi/$so.so" ] || { echo "no $abi/$so.so in jniLibs" >&2; exit 1; }
  done
done

echo "== bundle"
cd mobile
flutter pub get --enforce-lockfile
flutter build appbundle --release --flavor play
AAB=build/app/outputs/bundle/playRelease/app-play-release.aab
sha256sum "$AAB"

echo "== no install permission, no share code"
bash "$SRC/repro/check-play-bundle.sh" "$AAB"

if [ ${#APKS[@]} -gt 0 ]; then
  echo "== against the foss apks"
  bash "$SRC/repro/check-aab-libs.sh" "$AAB" "${APKS[@]}"
fi

echo "== the play engine has no app-file server or download"
bash "$SRC/repro/check-play-engine.sh" "$SRC/mobile/$AAB"
