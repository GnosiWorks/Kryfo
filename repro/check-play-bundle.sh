#!/bin/bash
# fails when the finished play bundle could hand out or install app files:
# its manifest asks for no install, uninstall or wi-fi permission, and its
# dex holds none of share kryfo offline's code. play.sh runs it on every
# bundle; libraries' own copies of the apk type are not ours to judge, so
# the dex is checked for names only our share code uses.
#
#   repro/check-play-bundle.sh app-play-release.aab
set -euo pipefail

if [ $# -ne 1 ] || [ ! -f "$1" ]; then
  echo "usage: $0 <bundle.aab>" >&2
  exit 2
fi
AAB=$1
W=$(mktemp -d)
trap 'rm -rf "$W"' EXIT

unzip -q -o "$AAB" 'base/manifest/AndroidManifest.xml' -d "$W" 2>/dev/null || true
MANIFEST="$W/base/manifest/AndroidManifest.xml"
[ -s "$MANIFEST" ] || { echo "$AAB: no base manifest, not a bundle?" >&2; exit 2; }
unzip -q -o "$AAB" 'base/dex/*.dex' -d "$W" 2>/dev/null || true
ls "$W"/base/dex/*.dex >/dev/null 2>&1 || { echo "$AAB: no dex" >&2; exit 2; }

fail=0
# the manifest is aapt2's protobuf: its strings are plain utf-8
for perm in REQUEST_INSTALL_PACKAGES REQUEST_DELETE_PACKAGES NEARBY_WIFI_DEVICES \
  CHANGE_WIFI_STATE ACCESS_WIFI_STATE; do
  if grep -aq "android.permission.$perm" "$MANIFEST"; then
    echo "the manifest asks for $perm"
    fail=1
  fi
done

# what only the share code names: its channels, the small wi-fi, the
# hotspot's broadcasts, the share folder and the usb note
for mark in kryfo/share_offline kryfo/app_file startLocalOnlyHotspot \
  LocalOnlyHotspotCallback android.net.conn.TETHER_STATE_CHANGED localOnlyArray \
  wifi_ap_interface_name share_apk README-CHECK.txt app/kryfo/ShareOffline; do
  if cat "$W"/base/dex/*.dex | grep -aqF "$mark"; then
    echo "the dex holds share code: $mark"
    fail=1
  fi
done

if [ "$fail" -ne 0 ]; then
  echo "FAIL: $(basename "$AAB") can hand out or install app files" >&2
  exit 1
fi
echo "ok: $(basename "$AAB") asks for no install permission and holds no share code"
