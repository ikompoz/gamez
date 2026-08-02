#!/bin/bash
# End-of-batch verification: the complete suite, nothing skipped.
#
# Run after every ten migrated games. This is the gate that must be green
# before a batch is considered done — tool/check_game.sh is the fast inner
# loop, this is the slow outer one.
set -euo pipefail

echo "==> analyze (whole project)"
flutter analyze

echo "==> full test suite"
flutter test

echo "OK: batch verified"
