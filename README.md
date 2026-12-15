# Retro Arcade for iPhone

The iPhone build of Retro Arcade (Godot 4.7.2), exported from the game's source in [tgopinath/retro-arcade-studio](https://github.com/tgopinath/retro-arcade-studio). It's the same game as the Android app: portrait, with touch controls. All 10 games (Snake Evolution, Block Master, Brick Breaker, Retro Highway, Balloon Pop, Maze Runner, Mini Tank Battle, Circus Jump, Bomb Maze, Gold Escape) are in one app, the same as the Android APK. The Android ad and Play Billing add-ons don't run on iOS, so this build has no ads and no in-app purchases.

The Godot engine library for iOS is about 190 MB, which is over GitHub's file limit. So this repo keeps only the iOS export preset and a build script; the script generates the Xcode project from the source.

## Build
Needs Godot 4.7.2 with its export templates (iOS included) and Xcode.
```
./build-ios.sh            # export and build for iPhone (unsigned)
./build-ios.sh --sim      # build for the iOS Simulator
./build-ios.sh --export   # export only; then open xcode/RetroArcade.xcodeproj, pick your team and run it on a device
```
The source is pinned to commit `2389acdf4f37d2441ed6839b67f7ae6463e204e3`; pass `SOURCE_REF=main` to build the latest one.

Bundle id: `com.gopinath.retroarcade`
