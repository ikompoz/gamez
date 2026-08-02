#!/bin/bash
# Per-game verification gate for the Phase 2 migration.
#
# Runs everything that can catch a mistake in one game's migration, and
# nothing that cannot:
#
#   - that game's logic + widget tests (the work just done)
#   - all 100 smoke tests        (cross-game regressions: ~7s, not 60s)
#   - the logic-test guardrail   (stops a test reverting to a local copy)
#   - flutter analyze            (whole project)
#
# Deliberately skips the ~1300 remaining copy-tests in test/logic/. They are
# slow, they test duplicated code rather than the app, and they are deleted
# game by game as the migration proceeds. The full suite still runs at the
# end of each batch of ten — see tool/check_batch.sh.
#
# Usage: tool/check_game.sh 13
set -euo pipefail

if [ $# -ne 1 ]; then
  echo "usage: $0 <game-number, e.g. 13>" >&2
  exit 2
fi

# Accept 7 or 07; test files are zero-padded to two digits except game 100.
num="$1"
if [ "${#num}" -eq 1 ]; then
  num="0${num}"
fi

logic_test="test/logic/game_${num}_logic_test.dart"
widget_test="test/widgets/game_${num}_screen_test.dart"

targets=()
[ -f "$logic_test" ] && targets+=("$logic_test")
[ -f "$widget_test" ] && targets+=("$widget_test")

if [ ${#targets[@]} -eq 0 ]; then
  echo "No tests found for game $num" >&2
  exit 1
fi

echo "==> analyze"
flutter analyze

echo "==> game $num + smoke + guardrail"
flutter test \
  "${targets[@]}" \
  test/games_smoke_test.dart \
  test/logic_tests_import_real_code_test.dart

echo "OK: game $num"
