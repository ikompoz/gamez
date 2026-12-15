#!/usr/bin/env bash
# Films the real app on an iOS simulator and renders store assets from it:
# App Store screenshots, an App Preview video, and a framed clip per scene.
#
#   tool/marketing/marketing.sh                  # every scene
#   tool/marketing/marketing.sh 02_2048          # one scene
#   tool/marketing/marketing.sh --no-render      # capture only
#   tool/marketing/marketing.sh --render-only    # re-render the last capture
#   tool/marketing/marketing.sh --ipad           # 13" iPad screenshots instead
#   tool/marketing/marketing.sh --list
#
# Frames land in build/marketing/frames/, finished assets in
# build/marketing/out/. Scenes are in integration_test/marketing/; headlines
# and colours are in tool/marketing/render.py, so changing copy is a re-render
# (seconds), not a re-shoot (minutes).
#
# Needs: Xcode with an "iPhone 17 Pro Max" simulator (its 1320x2868 screen is
# the App Store's 6.9" size), ffmpeg, and a python3 with Pillow. --ipad films
# on "iPad Pro 13-inch (M5)" (2064x2752, the 13" iPad size) into
# build/marketing/ipad/ and renders screenshots only.
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
cd "$ROOT"

IPAD=0
CAPTURE=1
RENDER=1
targets=()

while [[ $# -gt 0 ]]; do
  case "$1" in
    --list)
      find integration_test/marketing -name '*_test.dart' | sort |
        sed 's|.*/||; s|_test.dart||; s|^|  |'
      exit 0 ;;
    --no-render) RENDER=0; shift ;;
    --render-only) CAPTURE=0; shift ;;
    --ipad) IPAD=1; shift ;;
    -*) echo "Unknown option: $1" >&2; exit 2 ;;
    *)
      path="integration_test/marketing/$1_test.dart"
      [[ -f "$path" ]] || { echo "No such scene: $1 (try --list)" >&2; exit 2; }
      targets+=("$path"); shift ;;
  esac
done

if [[ "$IPAD" -eq 1 ]]; then
  DEVICE_NAME="${MARKETING_DEVICE:-iPad Pro 13-inch (M5)}"
  FRAMES="$ROOT/build/marketing/ipad/frames"
  RENDER_ARGS=(--ipad)
else
  DEVICE_NAME="${MARKETING_DEVICE:-iPhone 17 Pro Max}"
  FRAMES="$ROOT/build/marketing/frames"
  RENDER_ARGS=()
fi

# A python3 that has Pillow: Homebrew installs several, and not all have it.
PY=""
for p in python3 python3.14 python3.13 python3.12 /usr/bin/python3; do
  if command -v "$p" >/dev/null 2>&1 && "$p" -c 'import PIL' 2>/dev/null; then
    PY="$p"; break
  fi
done
if [[ "$RENDER" -eq 1 ]]; then
  command -v ffmpeg >/dev/null || { echo "ffmpeg not found: brew install ffmpeg" >&2; exit 2; }
  [[ -n "$PY" ]] || { echo "No python3 with Pillow: python3 -m pip install Pillow" >&2; exit 2; }
fi

if [[ "$CAPTURE" -eq 1 ]]; then
  # The simulator, by name, booted if it is not.
  udid="$(xcrun simctl list devices available -j | "${PY:-python3}" -c '
import json, sys
name = sys.argv[1]
for devs in json.load(sys.stdin)["devices"].values():
    for d in devs:
        if d["name"] == name:
            print(d["udid"]); sys.exit()
' "$DEVICE_NAME")"
  [[ -n "$udid" ]] || { echo "No simulator named '$DEVICE_NAME'." >&2; exit 2; }
  xcrun simctl boot "$udid" 2>/dev/null || true
  xcrun simctl bootstatus "$udid" -b >/dev/null
  # No status bar override: the capture is Flutter's own layer tree, which
  # never contains the system status bar.

  if [[ ${#targets[@]} -eq 0 ]]; then
    while IFS= read -r p; do targets+=("$p"); done \
      < <(find integration_test/marketing -name '*_test.dart' | sort)
  fi

  mkdir -p "$FRAMES"
  echo "Filming ${#targets[@]} scene(s) on $DEVICE_NAME ($udid)"
  status=0
  for path in "${targets[@]}"; do
    scene="$(basename "$path" _test.dart)"
    clip="${scene#[0-9][0-9]_}"
    echo "--- $scene"
    # Clear this clip's old take first, so a failed scene shows as missing
    # rather than leaving the previous take to be rendered as if new.
    rm -f "$FRAMES/$clip.rgba" "$FRAMES/${clip}_still.png" "$FRAMES/${clip}_frames.json"
    flutter test "$path" -d "$udid" --dart-define="MARKETING_OUT=$FRAMES" 2>&1 |
      grep -E -A6 '^[0-9]{2}:[0-9]{2} \+|EXCEPTION CAUGHT|error:|FAILED' |
      grep -vE '^(--|#[0-9]|<asynchronous|\(elided)' || true
    if [[ ! -f "$FRAMES/${clip}_frames.json" ]]; then
      echo "FAILED: $scene captured nothing" >&2
      status=1
    fi
  done
  [[ $status -eq 0 ]] || { echo "Some scenes failed; not rendering." >&2; exit 1; }
fi

if [[ "$RENDER" -eq 1 ]]; then
  "$PY" tool/marketing/render.py ${RENDER_ARGS[@]+"${RENDER_ARGS[@]}"}
fi
