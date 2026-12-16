#!/usr/bin/env bash
# Copyright (c) 2026 Samvel Poghosyan. All rights reserved.
#
# Signed App Store build of the iOS app, uploaded to TestFlight.
#
#   APP_STORE_CONNECT_ISSUER_ID=<uuid> ./scripts/release_ios.sh
#
# Options:
#   --check, -c   run `flutter analyze` and `flutter test` first (or RUN_CHECKS=1)
#   --no-clean    reuse the previous build output (not for store uploads)
#   --no-upload   build and sign the .ipa only; no issuer ID needed
#
# Environment:
#   APP_STORE_CONNECT_ISSUER_ID  App Store Connect > Users and Access >
#                                Integrations > Team Keys (Issuer ID); when
#                                unset, read from .keystore/apple/issuer_id
#                                (git-ignored, one line)
#   APP_STORE_CONNECT_KEY_ID     default 37BFMF5Z59 (the team key, shared with
#                                quizl, coursor and thinkletz); its
#                                AuthKey_<id>.p8 must be in ~/private_keys,
#                                ~/.private_keys or
#                                ~/.appstoreconnect/private_keys
#   BUILD_NUMBER                 overrides the +build of pubspec.yaml's version
#
# The unsigned build-then-Archive-in-Xcode path is ./scripts/build_release.sh ios.
set -euo pipefail

# Signing is automatic, as in ios/Runner.xcodeproj (team FK2628GZBX): this
# Mac's Xcode must be signed in to an account of that team with a distribution
# certificate, exactly as for Product > Archive. Nothing installs a profile or
# edits project.pbxproj.
#
# dSYMs, which also cover the Dart AOT frames, are uploaded to Crashlytics by
# the "Upload Crashlytics dSYMs" run-script phase while `flutter build ipa`
# archives, and to Apple with the upload (uploadSymbols below). The Dart
# .symbols are kept per version under build/symbols/ios for
# `flutter symbolize`; see scripts/build_release.sh.

REPO_ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$REPO_ROOT"

usage() {
  awk 'NR > 2 && /^#/ { sub(/^# ?/, ""); print; next } NR > 2 { exit }' "$0"
}
log() { echo "==> $*"; }
die() { echo "==> ERROR: $*" >&2; exit 1; }

RUN_CHECKS="${RUN_CHECKS:-0}"
CLEAN=1
UPLOAD=1
for arg in "$@"; do
  case "$arg" in
    -c|--check) RUN_CHECKS=1 ;;
    --no-clean) CLEAN=0 ;;
    --no-upload) UPLOAD=0 ;;
    -h|--help) usage; exit 0 ;;
    *) echo "Unknown option: $arg" >&2; usage >&2; exit 2 ;;
  esac
done

TEAM_ID="FK2628GZBX"
BUNDLE_ID="com.ikompoz.gamez"
KEY_ID="${APP_STORE_CONNECT_KEY_ID:-37BFMF5Z59}"
VERSION=$(grep -E '^version:' pubspec.yaml | awk '{print $2}')
SYMBOLS_DIR="build/symbols/ios/$VERSION"

# Preflight: everything the upload needs is checked before a long build, not
# after it.
if [[ "$UPLOAD" == "1" ]]; then
  ISSUER_ID="${APP_STORE_CONNECT_ISSUER_ID:-}"
  if [[ -z "$ISSUER_ID" && -f .keystore/apple/issuer_id ]]; then
    ISSUER_ID="$(tr -d '[:space:]' < .keystore/apple/issuer_id)"
  fi
  [[ -n "$ISSUER_ID" ]] || die "set APP_STORE_CONNECT_ISSUER_ID or put it in .keystore/apple/issuer_id (or pass --no-upload)."
  KEY_FILE=""
  for dir in "$HOME/private_keys" "$HOME/.private_keys" "$HOME/.appstoreconnect/private_keys"; do
    if [[ -f "$dir/AuthKey_$KEY_ID.p8" ]]; then KEY_FILE="$dir/AuthKey_$KEY_ID.p8"; break; fi
  done
  [[ -n "$KEY_FILE" ]] || die "AuthKey_$KEY_ID.p8 not found in ~/private_keys, ~/.private_keys or ~/.appstoreconnect/private_keys (altool only looks there)."
fi

if [[ -n "$(git status --porcelain 2>/dev/null)" ]]; then
  log "WARNING: uncommitted changes; this build will not match any commit."
fi

BUILD_ARGS=()
if [[ -n "${BUILD_NUMBER:-}" ]]; then
  BUILD_ARGS+=(--build-number="$BUILD_NUMBER")
  log "Building $BUNDLE_ID $VERSION with build number $BUILD_NUMBER"
else
  log "Building $BUNDLE_ID $VERSION"
fi

if [[ "$RUN_CHECKS" == "1" ]]; then
  log "Running flutter analyze and flutter test"
  flutter analyze
  flutter test
fi

if [[ "$CLEAN" == "1" ]]; then
  # Also removes build/ios/ipa, so the .ipa found below is this build's.
  log "Cleaning iOS build output"
  ./scripts/clean_build.sh --ios --no-pub-get
  rm -rf "$SYMBOLS_DIR"
fi

log "Installing Flutter dependencies"
./scripts/pub-get.sh
mkdir -p "$SYMBOLS_DIR"

EXPORT_DIR="$(mktemp -d)"
trap 'rm -rf "$EXPORT_DIR"' EXIT
EXPORT_OPTIONS="$EXPORT_DIR/ExportOptions.plist"
cat > "$EXPORT_OPTIONS" <<EOF
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
  <key>method</key>
  <string>app-store-connect</string>
  <key>destination</key>
  <string>export</string>
  <key>signingStyle</key>
  <string>automatic</string>
  <key>teamID</key>
  <string>$TEAM_ID</string>
  <key>uploadSymbols</key>
  <true/>
  <key>manageAppVersionAndBuildNumber</key>
  <false/>
</dict>
</plist>
EOF

# Swift package resolution can fail when a tool injects GIT_CONFIG_*
# variables into the environment (some agent harnesses do): build without them.
log "Building the signed .ipa"
env -u GIT_CONFIG_COUNT -u GIT_CONFIG_KEY_0 -u GIT_CONFIG_VALUE_0 \
  flutter build ipa --release \
  --obfuscate --split-debug-info="$SYMBOLS_DIR" \
  --export-options-plist="$EXPORT_OPTIONS" \
  ${BUILD_ARGS[@]+"${BUILD_ARGS[@]}"}

# Leave the tree ready for a manual Archive too: the build regenerated the
# Swift package at iOS 13.0.
./scripts/patch_ios_deployment_target.sh

if ! ls "$SYMBOLS_DIR"/*.symbols >/dev/null 2>&1; then
  log "WARNING: no Dart .symbols in $SYMBOLS_DIR (AOT skipped as up to date?)."
  log "         Crashlytics still gets the dSYMs; re-run without --no-clean to keep them."
fi

# Resolve the file here: a quoted "build/ios/ipa/*.ipa" is not expanded by
# the shell and would reach altool as a literal path.
IPA="$(ls -t build/ios/ipa/*.ipa 2>/dev/null | head -1 || true)"
[[ -n "$IPA" ]] || die "no .ipa under build/ios/ipa; see the flutter output above."
log "Built $IPA"

if [[ "$UPLOAD" == "0" ]]; then
  log "Done (--no-upload). Upload later with Transporter, or re-run without --no-upload."
  exit 0
fi

log "Uploading to TestFlight (key $KEY_ID)"
xcrun altool --upload-package "$IPA" \
  --api-key "$KEY_ID" \
  --api-issuer "$ISSUER_ID"

log "Done. Uploaded $VERSION to TestFlight; it appears there after Apple's processing."
log "Dart symbols kept in $SYMBOLS_DIR."
