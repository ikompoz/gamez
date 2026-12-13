// Logic tests for Unblock Me's levels.
//
// The shipped screen had two levels on a 5×5 board and both began with
// blocks on top of one another — in the first, a vertical block lay
// across the target block itself. The sliding rules are the shared
// engine's, tested with game 76; these tests pin the thirty levels.
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/games/game_77_unblock_me/logic.dart';

TrafficGame _game(List<String> rows) =>
    TrafficGame(TrafficPuzzle.parse(rows, TrafficGoal.escape));

void main() {
  test('there are thirty levels, each needing exactly its par', () {
    expect(kUnblockLevels.length, 30);
    for (final (par, rows) in kUnblockLevels) {
      expect(_game(rows).solve()!.length, par, reason: rows.join('/'));
    }
  });

  test('pars never fall as the levels go on', () {
    final pars = kUnblockLevels.map((l) => l.$1).toList();
    for (var i = 1; i < pars.length; i++) {
      expect(pars[i], greaterThanOrEqualTo(pars[i - 1]));
    }
    expect(pars.first, lessThan(pars.last));
  });

  test('every level is different, and none is a Rush Hour level', () {
    final mine = kUnblockLevels.map((l) => l.$2.join()).toSet();
    expect(mine.length, 30);
    final rush = kRushHourLevels.map((l) => l.$2.join()).toSet();
    expect(mine.intersection(rush), isEmpty);
  });

  test('no level starts solved', () {
    for (final (_, rows) in kUnblockLevels) {
      expect(_game(rows).isSolved, isFalse);
    }
  });
}
