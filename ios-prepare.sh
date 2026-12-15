#!/usr/bin/env bash
# Runs on the cloned source before the iOS export (build-ios.sh calls it).
# The AdMob and Google Play Billing add-ons are for Android; AdMob's iOS exporter would add Google's ad SDK.
# This iPhone build has no ads and no purchases, so both editor plugins are switched off for the export.
set -euo pipefail
sed -i '' -E 's#^enabled=PackedStringArray\(.*\)$#enabled=PackedStringArray()#' game/project.godot
