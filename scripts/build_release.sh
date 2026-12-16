#!/usr/bin/env bash
# Copyright (c) 2026 Samvel Poghosyan. All rights reserved.
#
# Store-release build with Dart obfuscation.
#
#   ./scripts/build_release.sh appbundle   # Play Store upload artifact (default)
#   ./scripts/build_release.sh apk         # sideload/test artifact
#   ./scripts/build_release.sh ios         # App Store artifact (no codesign here)
#
# appbundle needs android/key.properties (the upload key; git-ignored), or
# Gradle stops: an unsigned bundle would only be rejected by Play after the
# upload. apk without it signs with the debug key.
#
# The ios target stops at an UNSIGNED build: sign and upload by opening
# ios/Runner.xcworkspace and doing Product > Archive. For the signed .ipa ->
# TestFlight path use scripts/release_ios.sh instead.
#
# Obfuscation makes Dart stack traces unreadable without the per-build symbol
# files. Gamez has no crash reporter, so they are only kept locally, per
# platform and version, for `flutter symbolize` of a trace a player or a
# store console reports:
#   flutter symbolize -i trace.txt -d build/symbols/android/<version>/app.android-arm64.symbols
set -euo pipefail

cd "$(dirname "$0")/.."

TARGET="${1:-appbundle}"

# Validate before anything is echoed about building.
case "$TARGET" in
  appbundle|apk|ios) ;;
  *)
    echo "Usage: ./scripts/build_release.sh [appbundle|apk|ios]"
    exit 2
    ;;
esac

VERSION=$(grep -E '^version:' pubspec.yaml | awk '{print $2}')

# Per platform: --split-debug-info only writes its own arch files, so a shared
# folder would mix both platforms' symbols. Per version, so the symbols of a
# released build survive later builds.
case "$TARGET" in
  ios) SYMBOLS_DIR="build/symbols/ios/$VERSION" ;;
  *)   SYMBOLS_DIR="build/symbols/android/$VERSION" ;;
esac

echo "[release] Building $TARGET for version $VERSION"
mkdir -p "$SYMBOLS_DIR"

# Do not wipe $SYMBOLS_DIR first: the .symbols files are not tracked outputs
# of Flutter's AOT step, so a build that finds AOT up to date (appbundle right
# after apk) never rewrites them, and an emptied folder would stay empty.

# Fails loudly on an empty symbols folder: without them the obfuscated Dart
# frames of a released build can never be read.
require_dart_symbols() {
  if ! ls "$SYMBOLS_DIR"/*.symbols >/dev/null 2>&1; then
    echo "[release] ERROR: no .symbols files in $SYMBOLS_DIR."
    echo "          Flutter skipped AOT as up to date, so nothing was written."
    echo "          Re-run after a clean build to regenerate them:"
    echo "            ./scripts/clean_build.sh --all && ./scripts/build_release.sh $TARGET"
    return 1
  fi
}

case "$TARGET" in
  appbundle|apk)
    flutter build "$TARGET" --release \
      --obfuscate --split-debug-info="$SYMBOLS_DIR"
    require_dart_symbols
    ;;
  ios)
    flutter build ios --release --no-codesign \
      --obfuscate --split-debug-info="$SYMBOLS_DIR"
    require_dart_symbols

    # Keep the generated Swift package at the app's iOS 15.0 so an Xcode
    # Archive right after this build does not fail.
    ./scripts/patch_ios_deployment_target.sh

    echo "[release] NOTE: this build is UNSIGNED. Archive and sign in Xcode:"
    echo "            open ios/Runner.xcworkspace   # then Product > Archive"
    echo "[release] For the signed .ipa -> TestFlight path instead:"
    echo "            ./scripts/release_ios.sh"
    ;;
esac

echo "[release] Done. Dart symbols of $VERSION are in $SYMBOLS_DIR."
