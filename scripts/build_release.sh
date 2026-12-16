#!/usr/bin/env bash
# Copyright (c) 2026 Samvel Poghosyan. All rights reserved.
#
# Store-release build with Dart obfuscation + Crashlytics symbol upload.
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
# Obfuscation makes production Dart stack traces unreadable unless the
# per-build symbol files are kept AND uploaded to Crashlytics (Firebase
# project ikompoz-gamez). What makes production crashes readable, per
# platform:
#   Android
#     1. Dart symbols (--split-debug-info): uploaded here by the firebase CLI
#        (`crashlytics:symbols:upload`, which is Android/NDK-only).
#     2. The R8 mapping.txt: uploaded by the Crashlytics Gradle plugin
#        (android/app/build.gradle.kts, mappingFileUploadEnabled).
#   iOS
#     3. dSYMs: uploaded by the "Upload Crashlytics dSYMs" run-script phase in
#        ios/Runner.xcodeproj when you Archive. It covers the Dart AOT frames
#        too; the firebase CLI cannot upload iOS Dart symbols (it parses ELF,
#        not Mach-O; firebase-tools#5291), so those are kept locally for
#        `flutter symbolize` only.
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

# The Gamez Android app in Firebase project `ikompoz-gamez`.
ANDROID_APP_ID="1:507994058566:android:e6f7abe8f78dc7ece0ff47"

VERSION=$(grep -E '^version:' pubspec.yaml | awk '{print $2}')

# Dart symbols are kept per platform and per version. Platforms must not share
# a folder: --split-debug-info only writes its own arch files, so a shared one
# accumulates the other platform's, and `crashlytics:symbols:upload` uploads
# every file it finds (a Mach-O one makes it abort). Per version, so the
# symbols of a released build survive later builds for `flutter symbolize`.
case "$TARGET" in
  ios) SYMBOLS_DIR="build/symbols/ios/$VERSION" ;;
  *)   SYMBOLS_DIR="build/symbols/android/$VERSION" ;;
esac

echo "[release] Building $TARGET for version $VERSION"
mkdir -p "$SYMBOLS_DIR"

# Do not wipe $SYMBOLS_DIR first: the .symbols files are not tracked outputs
# of Flutter's AOT step, so a build that finds AOT up to date (appbundle right
# after apk) never rewrites them, and an emptied folder would stay empty.

# Fails loudly on an empty symbols folder: uploading nothing would leave the
# obfuscated Dart frames of production crashes unreadable.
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
    echo "[release] Uploading Dart symbols to Crashlytics (Android)..."
    firebase crashlytics:symbols:upload --app="$ANDROID_APP_ID" "$SYMBOLS_DIR"
    ;;
  ios)
    flutter build ios --release --no-codesign \
      --obfuscate --split-debug-info="$SYMBOLS_DIR"
    require_dart_symbols

    # Keep the generated Swift package at the app's iOS 15.0 so an Xcode
    # Archive right after this build does not fail.
    ./scripts/patch_ios_deployment_target.sh

    echo "[release] Kept iOS Dart symbols in $SYMBOLS_DIR (the firebase CLI"
    echo "          uploads Android/ELF symbols only; see firebase-tools#5291)."
    echo "[release] NOTE: this build is UNSIGNED. Archive and sign in Xcode:"
    echo "            open ios/Runner.xcworkspace   # then Product > Archive"
    echo "          The dSYMs upload from the \"Upload Crashlytics dSYMs\" phase"
    echo "          during Archive."
    echo "[release] For the signed .ipa -> TestFlight path instead:"
    echo "            ./scripts/release_ios.sh"
    ;;
esac

echo "[release] Done. Dart symbols of $VERSION are in $SYMBOLS_DIR."
