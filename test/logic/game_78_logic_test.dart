// Logic tests for Parking Jam.
//
// The shipped screen had nothing to solve: every car lay flat, alone in
// its row, and could drive straight out — both levels took exactly one
// move per car. Cars also left only to the right. The clear-the-lot rules
// are the shared engine's, tested with game 76; these tests pin what
// makes this a puzzle, and the twenty levels.
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/games/game_78_parking_jam/logic.dart';

TrafficGame _game(List<String> rows) =>
    TrafficGame(TrafficPuzzle.parse(rows, TrafficGoal.clearAll));

void main() {
  test('the shipped levels took one move per car', () {
    // Its first level, redrawn with each car facing right.
    final shipped = _game(const [
      'Aa....',
      '...BBb',
      '.Cc...',
      'DDd...',
      '..Ee..',
      '....Ff',
    ]);

    expect(shipped.solve()!.length, shipped.vehicleCount);
  });

  test('there are twenty levels, each needing exactly its par', () {
    expect(kParkingLevels.length, 20);
    for (final (par, rows) in kParkingLevels) {
      expect(_game(rows).solve()!.length, par, reason: rows.join('/'));
    }
  });

  test('every level needs at least one car to back up', () {
    for (final (par, rows) in kParkingLevels) {
      expect(
        par,
        greaterThan(_game(rows).vehicleCount),
        reason: rows.join('/'),
      );
    }
  });

  test('back-ups needed never fall as the levels go on', () {
    final extra = [
      for (final (par, rows) in kParkingLevels) par - _game(rows).vehicleCount,
    ];
    for (var i = 1; i < extra.length; i++) {
      expect(extra[i], greaterThanOrEqualTo(extra[i - 1]));
    }
    expect(extra.last, greaterThan(extra.first));
  });

  test('cars face every way, not just right', () {
    final facings = <(bool, int)>{};
    for (final (_, rows) in kParkingLevels) {
      final game = _game(rows);
      for (var i = 0; i < game.vehicleCount; i++) {
        final v = game.vehicle(i)!;
        facings.add((v.horizontal, v.facing));
      }
    }
    expect(facings, {(true, 1), (true, -1), (false, 1), (false, -1)});
  });

  test('every level is different', () {
    expect(kParkingLevels.map((l) => l.$2.join()).toSet().length, 20);
  });
}
