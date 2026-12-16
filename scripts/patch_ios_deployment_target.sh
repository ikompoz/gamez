#!/bin/bash
# Copyright (c) 2026 Samvel Poghosyan. All rights reserved.
#
# Raises the Flutter-generated Swift package manifest from iOS 13.0 to 15.0.
#
# `flutter pub get` (and `flutter build ios`) can regenerate
#   ios/Flutter/ephemeral/Packages/FlutterGeneratedPluginSwiftPackage/Package.swift
# with .iOS("13.0"), the Flutter SDK's default, while ios/Runner.xcodeproj
# targets iOS 15.0. Xcode-driven builds (Product > Archive) never regenerate
# the file, so a plugin that needs 15.0 fails there with "requires minimum
# platform version 15.0" until it is patched. Safe to run any number of times.
set -euo pipefail

cd "$(dirname "$0")/.."

PACKAGE_SWIFT="ios/Flutter/ephemeral/Packages/FlutterGeneratedPluginSwiftPackage/Package.swift"

if [[ ! -f "$PACKAGE_SWIFT" ]]; then
  echo "patch_ios_deployment_target: $PACKAGE_SWIFT not found, skipping"
  exit 0
fi

sed -i '' 's/\.iOS("13\.0")/.iOS("15.0")/g' "$PACKAGE_SWIFT"
echo "patch_ios_deployment_target: $PACKAGE_SWIFT requires iOS 15.0"
