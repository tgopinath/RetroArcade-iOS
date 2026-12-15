#!/usr/bin/env bash
# Builds Retro Arcade for iPhone from the Godot source in tgopinath/retro-arcade-studio.
#   ./build-ios.sh            export the Xcode project and build it for iPhone (unsigned, arm64)
#   ./build-ios.sh --sim      build for the iOS Simulator instead
#   ./build-ios.sh --export   only export the Xcode project (open xcode/RetroArcade.xcodeproj to sign and run)
# Needs Godot 4.7.2 with its export templates (iOS included) and Xcode. The Godot engine library
# (~190 MB) is too big for GitHub, so the Xcode project is generated here instead of being committed.
set -euo pipefail
cd "$(dirname "$0")"
GODOT="${GODOT:-$HOME/Applications/Godot.app/Contents/MacOS/Godot}"
[ -x "$GODOT" ] || GODOT=/Applications/Godot.app/Contents/MacOS/Godot
SOURCE_REPO="https://github.com/tgopinath/retro-arcade-studio.git"
SOURCE_REF="${SOURCE_REF:-2389acdf4f37d2441ed6839b67f7ae6463e204e3}"
MODE="${1:-}"

if [ ! -d game/.git ]; then git clone -q "$SOURCE_REPO" game; fi
git -C game fetch -q origin "$SOURCE_REF" && git -C game checkout -q -f --detach FETCH_HEAD

# Add the iOS preset (ios-export-preset.cfg) to the game's presets under the next free index.
if ! grep -q '^platform="iOS"' game/export_presets.cfg; then
  N=$(grep -c '^\[preset\.[0-9]*\]' game/export_presets.cfg)
  { echo; sed "s/__N__/$N/g" ios-export-preset.cfg; } >> game/export_presets.cfg
fi

if [ -x ./ios-prepare.sh ]; then ./ios-prepare.sh; fi

rm -rf xcode && mkdir -p xcode
"$GODOT" --headless --path game --import >/dev/null 2>&1 || true
"$GODOT" --headless --path game --export-release "iOS" "$PWD/xcode/RetroArcade.xcodeproj"
[ "$MODE" = "--export" ] && { echo "Exported: xcode/RetroArcade.xcodeproj"; exit 0; }

DEST='generic/platform=iOS'; [ "$MODE" = "--sim" ] && DEST='generic/platform=iOS Simulator'
xcodebuild -project xcode/RetroArcade.xcodeproj -scheme RetroArcade -configuration Release \
  -destination "$DEST" -derivedDataPath build CODE_SIGNING_ALLOWED=NO build
echo "Built: build/Build/Products/"
