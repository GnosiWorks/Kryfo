#!/bin/bash
# SPDX-License-Identifier: GPL-3.0-or-later
# prints the sums key the app pins (PinnedB64 in engine/sumsig/pin.go)
# and fails while it is empty or not 32 bytes of base64. repro/sums.sh
# asks it before it signs or checks.
#
#   scripts/check-sums-key.sh [pin.go]
set -euo pipefail
SRC="${1:-$(dirname "$0")/../engine/sumsig/pin.go}"
PIN=$(tr -d '\n' < "$SRC" |
  sed -n 's/.*const PinnedB64 *= *"\([A-Za-z0-9+\/=]*\)".*/\1/p')
if [ -z "$PIN" ]; then
  echo "the app pins no sums key yet: see RELEASING (sums key)" >&2
  exit 2
fi
if [ "$(printf '%s' "$PIN" | openssl base64 -d -A 2>/dev/null | wc -c)" -ne 32 ]; then
  echo "the pinned sums key is not 32 bytes: $PIN" >&2
  exit 2
fi
echo "$PIN"
