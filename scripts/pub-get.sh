#!/bin/bash
# Copyright (c) 2026 Samvel Poghosyan. All rights reserved.
#
# Fetches Dart/Flutter dependencies, then repairs the iOS Swift package
# manifest. Use it instead of `flutter pub get`:
#
#   ./scripts/pub-get.sh            # any `flutter pub get` options pass through
#
# A plain `pub get` can regenerate the Flutter plugin package at iOS 13.0,
# below the Firebase packages' 15.0. `flutter build` and `flutter run` raise
# it again themselves, but an Xcode Archive does not. If a `pub get` slipped through
# another way (an IDE action), recover with:
#   ./scripts/patch_ios_deployment_target.sh
set -euo pipefail

cd "$(dirname "$0")/.."

flutter pub get "$@"
bash scripts/patch_ios_deployment_target.sh
