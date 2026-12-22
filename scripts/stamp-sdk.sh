#!/usr/bin/env bash
# Records the SDK a binary was really built with. Run it before signing.
#
# SwiftPM's default build system (Xcode 27) stamps the deployment target, 14.0, as the SDK version.
# macOS goes by that number when it picks the look of windows and controls, so the app would
# silently fall back to the style of older systems.
set -euo pipefail
BIN="$1"
MINOS="$(vtool -show-build "$BIN" | awk '$1 == "minos" { print $2; exit }')"
SDK="$(xcrun --sdk macosx --show-sdk-version)"
vtool -set-build-version macos "$MINOS" "$SDK" -replace -output "$BIN.stamped" "$BIN" 2> >(grep -v 'code signature' >&2 || true)
chmod 755 "$BIN.stamped"
mv "$BIN.stamped" "$BIN"
