#!/bin/bash
# Copyright (c) 2026 Samvel Poghosyan. All rights reserved.
#
# A clean build without `flutter clean`.
#
# `flutter clean` deletes all of build/ and .dart_tool/, which here also holds
# things that are not caches: the marketing captures (build/marketing), the
# Crashlytics Dart symbols (build/symbols) and the Swift package checkouts (slow
# to fetch).
# This removes compiled output only.
#
#   scripts/clean_build.sh --all              # android + ios + macos (+ dart)
#   scripts/clean_build.sh --android          # one platform (+ dart)
#   scripts/clean_build.sh --dart             # only the Dart snapshots
#   scripts/clean_build.sh --ios --xcode      # also this repo's Xcode DerivedData
#   scripts/clean_build.sh --all --dry-run    # show, delete nothing
#   scripts/clean_build.sh --all --no-pub-get # skip scripts/pub-get.sh afterwards
#
# Never touched: ~/.gradle/caches, */SourcePackages, build/marketing, build/symbols.
set -euo pipefail

ROOT="${CLEAN_BUILD_ROOT:-$(cd "$(dirname "$0")/.." && pwd)}"

usage() {
  sed -n '4,19p' "$0" | sed 's/^# \{0,1\}//'
}

DART=0 ANDROID=0 IOS=0 MACOS=0 XCODE=0 DRY=0 PUBGET=1
for arg in "$@"; do
  case "$arg" in
    --dart) DART=1 ;;
    --android) ANDROID=1 ;;
    --ios) IOS=1 ;;
    --macos) MACOS=1 ;;
    --all) ANDROID=1 IOS=1 MACOS=1 ;;
    --xcode) XCODE=1 ;;
    --dry-run) DRY=1 ;;
    --no-pub-get) PUBGET=0 ;;
    -h|--help) usage; exit 0 ;;
    *) echo "Unknown option: $arg" >&2; usage >&2; exit 2 ;;
  esac
done

if (( !DART && !ANDROID && !IOS && !MACOS && !XCODE )); then
  usage >&2
  exit 2
fi
# Stale Dart is the commonest stale build, and it affects every platform.
if (( ANDROID || IOS || MACOS )); then DART=1; fi

cd "$ROOT"

removed=0
remove() {
  local path="$1"
  [[ -e "$path" ]] || return 0
  if (( DRY )); then
    echo "would remove  ${path#"$ROOT"/} ($(du -sh "$path" 2>/dev/null | cut -f1))"
  else
    echo "removing      ${path#"$ROOT"/}"
    rm -rf "$path"
  fi
  removed=$((removed + 1))
}

# Everything directly inside $1 except SourcePackages (the Firebase SDK
# checkouts: slow to fetch, and not what makes a build stale).
remove_all_but_packages() {
  local dir="$1"
  [[ -d "$dir" ]] || return 0
  local entry
  for entry in "$dir"/* "$dir"/.[!.]*; do
    [[ -e "$entry" ]] || continue
    [[ "$(basename "$entry")" == SourcePackages ]] && continue
    remove "$entry"
  done
}

if (( DART )); then
  remove "$ROOT/.dart_tool/flutter_build"
fi

if (( ANDROID )); then
  # Clearing outputs under a live daemon leaves it holding stale state.
  if [[ -x "$ROOT/android/gradlew" ]] && (( !DRY )); then
    (cd "$ROOT/android" && ./gradlew --stop >/dev/null 2>&1) || true
  fi
  remove "$ROOT/build/app"
  remove "$ROOT/android/.gradle"
  # Each Android plugin compiles into build/<plugin>, and a plugin bump can
  # leave one half compiled. The list comes from Flutter's own record, so a
  # new plugin needs no edit here.
  deps="$ROOT/.flutter-plugins-dependencies"
  if [[ -f "$deps" ]]; then
    while IFS= read -r plugin; do
      [[ -n "$plugin" ]] && remove "$ROOT/build/$plugin"
    done < <(python3 -I -c '
import json, sys
for p in json.load(open(sys.argv[1]))["plugins"].get("android", []):
    name = p.get("name", "")
    if name and "/" not in name and not name.startswith("."):
        print(name)
' "$deps")
  else
    echo "note: no .flutter-plugins-dependencies; plugin outputs left alone" >&2
  fi
fi

if (( IOS )); then remove_all_but_packages "$ROOT/build/ios"; fi
if (( MACOS )); then remove_all_but_packages "$ROOT/build/macos"; fi

if (( XCODE )); then
  # Every Flutter app's workspace is called Runner, so `Runner-*` also matches
  # other projects on this Mac. Only this repo's: each folder's info.plist
  # names the workspace it was built from. One that names none is left alone.
  for d in "${XCODE_DERIVED_DATA:-$HOME/Library/Developer/Xcode/DerivedData}"/Runner-*; do
    [[ -d "$d" ]] || continue
    ws=$(plutil -extract WorkspacePath raw "$d/info.plist" 2>/dev/null || true)
    case "$ws" in
      "$ROOT"/ios/*|"$ROOT"/macos/*) remove "$d" ;;
    esac
  done
fi

if (( DRY )); then
  echo "dry run: $removed path(s) would be removed"
  exit 0
fi
echo "removed $removed path(s)"

if (( PUBGET )); then
  bash "$ROOT/scripts/pub-get.sh"
fi
