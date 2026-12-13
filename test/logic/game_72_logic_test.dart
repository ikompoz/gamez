// Logic tests for Water Sort's level ladder.
//
// The shipped Water Sort was a copy of Color Sort with five colours and
// two spare tubes, a fresh random deal every time and no levels, though
// its brief was six to twelve colours over many levels. The pouring rules
// are the shared engine's, tested with game 71; these tests pin the
// ladder.
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/games/game_72_water_sort/logic.dart';

void main() {
  test('there are 28 levels, from six colours to twelve', () {
    expect(kWaterSortLevels.length, 28);
    expect(kWaterSortLevels.first.config.colors, 6);
    expect(kWaterSortLevels.last.config.colors, 12);
  });

  test('colours never fall as the levels rise', () {
    for (var i = 1; i < kWaterSortLevels.length; i++) {
      expect(
        kWaterSortLevels[i].config.colors,
        greaterThanOrEqualTo(kWaterSortLevels[i - 1].config.colors),
      );
    }
  });

  test('every level pours liquid in four-deep tubes with two spares', () {
    for (final level in kWaterSortLevels) {
      expect(level.config.mode, MoveMode.pour);
      expect(level.config.capacity, 4);
      expect(level.config.spareTubes, 2);
    }
  });

  test('each level has its own label, key and seed', () {
    expect(kWaterSortLevels.map((l) => l.key).toSet().length, 28);
    expect(kWaterSortLevels.map((l) => l.seed).toSet().length, 28);
    expect(kWaterSortLevels[8].label, 'Level 9');
  });

  test('a level is the same puzzle every time', () {
    for (final level in [kWaterSortLevels[0], kWaterSortLevels[27]]) {
      final a = SortGame(level.config, random: Random(level.seed));
      final b = SortGame(level.config, random: Random(level.seed));
      for (var t = 0; t < a.tubeCount; t++) {
        expect(a.tube(t), b.tube(t), reason: level.label);
      }
    }
  });

  test('every level can be solved', () {
    for (final level in kWaterSortLevels) {
      final game = SortGame(level.config, random: Random(level.seed));
      final plan = game.solve(within: const Duration(seconds: 10));
      expect(plan, isNotNull, reason: level.label);
      for (final (a, b) in plan!) {
        game.move(a, b);
      }
      expect(game.isSolved, isTrue, reason: level.label);
    }
  });

  test('levels of the same size are different puzzles', () {
    final seen = <String>{};
    for (final level in kWaterSortLevels.take(4)) {
      final game = SortGame(level.config, random: Random(level.seed));
      seen.add([for (var t = 0; t < game.tubeCount; t++) game.tube(t)].join());
    }
    expect(seen.length, 4);
  });
}
