// Logic tests for Ball Sort.
//
// The shipped Ball Sort was Color Sort's code with circles drawn: it
// poured a colour's whole run at once, so it was not ball sort. The
// shared engine is tested with game 71; these tests pin what makes this
// game different — one ball per move — and its difficulties.
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/games/game_73_ball_sort/logic.dart';

void main() {
  test('every difficulty moves one ball at a time', () {
    for (final level in kBallSortLevels) {
      expect(level.config.mode, MoveMode.single, reason: level.label);
    }
  });

  test('one ball leaves a run of the same colour, not the whole run', () {
    final game = SortGame.fromTubes(kBallSortLevels.first.config, [
      [1, 0, 0, 0],
      [2, 2, 3, 3],
      [3, 1, 2, 1],
      [0, 0, 1, 2],
      [3],
      [],
    ]);

    expect(game.move(0, 5), isTrue);
    expect(game.tube(5), [0]);
    expect(game.tube(0), [1, 0, 0]);
  });

  test('the difficulties grow, and hard has a single spare', () {
    expect(kBallSortLevels.map((l) => l.config.colors), [4, 7, 7]);
    expect(kBallSortLevels.map((l) => l.config.spareTubes), [2, 2, 1]);
    expect(kBallSortLevels.map((l) => l.key).toSet().length, 3);
  });

  test('every deal can be solved one ball at a time', () {
    for (final level in kBallSortLevels) {
      for (var seed = 0; seed < 5; seed++) {
        final game = SortGame(level.config, random: Random(seed));
        final plan = game.solve();
        expect(plan, isNotNull, reason: '${level.label} seed $seed');
        for (final (a, b) in plan!) {
          expect(game.amount(a, b), 1);
          game.move(a, b);
        }
        expect(game.isSolved, isTrue);
      }
    }
  });

  test('moving balls takes more moves than pouring the same deal', () {
    var balls = 0, pours = 0;
    for (var seed = 0; seed < 10; seed++) {
      const colors = 6;
      final ballGame = SortGame(
        const SortConfig(colors: colors, mode: MoveMode.single),
        random: Random(seed),
      );
      final tubes = [
        for (var t = 0; t < ballGame.tubeCount; t++) ballGame.tube(t).toList(),
      ];
      final pourGame = SortGame.fromTubes(
        const SortConfig(colors: colors),
        tubes,
      );
      balls += ballGame.solve()!.length;
      pours += pourGame.solve()!.length;
    }
    expect(balls, greaterThan(pours));
  });
}
