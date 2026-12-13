// Logic tests for Hi-Q.
//
// The shipped Hi-Q could not be won: it emptied the centre of the 37-hole
// French board and asked for the last peg in the centre, which the parity
// invariant rules out. Its brief asked for a diamond board, which it did
// not use. The jumping rules are the shared engine's, tested with game
// 74; these tests pin the impossibility and the new patterns.
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/games/game_75_hi_q/logic.dart';

void main() {
  test('the shipped puzzle was impossible', () {
    // 37-hole French board, centre empty, finish in the centre.
    final shipped = PegGame(
      const PegBoard(
        name: 'French',
        layout: [
          '..ooo..', '.ooooo.', 'ooooooo', 'ooooooo', 'ooooooo', //
          '.ooooo.', '..ooo..',
        ],
        startEmpty: [(3, 3)],
        finish: (3, 3),
      ),
    );

    expect(shipped.holeCount, 37);
    expect(shipped.parityAllows, isFalse);
    expect(shipped.solve(), isNull);
    expect(
      shipped.lastSearchExhausted,
      isFalse,
      reason: 'proved, not timed out',
    );
  });

  test('every pattern is on the 41-hole diamond', () {
    for (final board in kHiQPatterns) {
      final game = PegGame(board);
      expect(game.holeCount, 41, reason: board.name);
      expect(board.finish, kDiamondCentre);
    }
  });

  test('every pattern can be finished in the centre', () {
    for (final board in kHiQPatterns) {
      final game = PegGame(board);
      final plan = game.solve();
      expect(plan, isNotNull, reason: board.name);
      for (final j in plan!) {
        expect(game.jump(j.$1, j.$3), isTrue);
      }
      expect(game.isSolved, isTrue, reason: board.name);
    }
  });

  test('patterns grow and differ, with names of their own', () {
    final counts = [for (final b in kHiQPatterns) PegGame(b).pegCount];
    for (var i = 1; i < counts.length; i++) {
      expect(counts[i], greaterThanOrEqualTo(counts[i - 1]));
    }
    expect(counts.first, 6);
    expect(counts.last, 25);
    expect(kHiQPatterns.map((b) => b.name).toSet().length, kHiQPatterns.length);
    final starts = {
      for (final b in kHiQPatterns)
        (b.startPegs!.toList()
              ..sort((a, c) => a.$1 != c.$1 ? a.$1 - c.$1 : a.$2 - c.$2))
            .join(),
    };
    expect(starts.length, kHiQPatterns.length);
  });

  test('every pattern is symmetric left to right', () {
    for (final board in kHiQPatterns) {
      final pegs = board.startPegs!.toSet();
      for (final (r, c) in pegs) {
        expect(pegs, contains((r, 8 - c)), reason: board.name);
      }
    }
  });

  test('no pattern starts with the centre already finished', () {
    for (final board in kHiQPatterns) {
      expect(PegGame(board).isSolved, isFalse, reason: board.name);
    }
  });
}
