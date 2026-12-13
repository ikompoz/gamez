// Logic tests for N-Queens.
//
// The shipped game had the rules right but offered sizes 6–8 of the
// brief's 4–8 and never showed a solution count. These tests drive the
// real module: the known answer counts, attacks, and hints that extend
// the queens already down.
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/games/game_86_queens_puzzle/logic.dart';

void main() {
  test('each size has its known number of answers', () {
    expect(
      {for (final n in kQueenSizes) n: allSolutions(n).length},
      {4: 2, 5: 10, 6: 4, 7: 40, 8: 92},
    );
  });

  test('every answer really has no queen attacking another', () {
    for (final n in kQueenSizes) {
      for (final s in allSolutions(n)) {
        final queens = [for (var r = 0; r < n; r++) (r, s[r])];
        for (final a in queens) {
          for (final b in queens) {
            expect(attacks(a, b), isFalse);
          }
        }
      }
    }
  });

  test('queens attack along rows, columns and diagonals only', () {
    expect(attacks((0, 0), (0, 5)), isTrue);
    expect(attacks((0, 0), (5, 0)), isTrue);
    expect(attacks((1, 1), (4, 4)), isTrue);
    expect(attacks((1, 4), (4, 1)), isTrue);
    expect(attacks((0, 0), (1, 2)), isFalse, reason: 'a knight\'s move');
    expect(attacks((2, 2), (2, 2)), isFalse, reason: 'not itself');
  });

  group('playing', () {
    test('a tap places a queen and a second takes it away', () {
      final game = QueensGame(5);
      game.toggle(2, 3);
      expect(game.hasQueen(2, 3), isTrue);
      game.toggle(2, 3);
      expect(game.hasQueen(2, 3), isFalse);
      expect(game.moves, 2);
    });

    test('attacking queens are flagged, and so are attacked squares', () {
      final game = QueensGame(5)
        ..toggle(0, 0)
        ..toggle(3, 3);

      expect(game.conflicts, {(0, 0), (3, 3)});
      expect(game.isAttacked(0, 4), isTrue);
      expect(game.isAttacked(1, 2), isFalse);
      expect(game.isAttacked(0, 0), isFalse, reason: 'a queen\'s own square');
    });

    test('N safe queens solve it and give its key', () {
      final game = QueensGame(4);
      for (final (r, c) in const [(0, 1), (1, 3), (2, 0), (3, 2)]) {
        game.toggle(r, c);
      }

      expect(game.isSolved, isTrue);
      expect(game.solutionKey, '1,3,0,2');
    });

    test('too few queens, or one attacked, is not solved', () {
      final game = QueensGame(4)
        ..toggle(0, 1)
        ..toggle(1, 3)
        ..toggle(2, 0);
      expect(game.isSolved, isFalse);
      game.toggle(3, 3);
      expect(game.isSolved, isFalse);
      expect(game.solutionKey, isNull);
    });
  });

  group('hints', () {
    test('a hint extends the queens already down', () {
      final game = QueensGame(8)..toggle(0, 0);
      final placed = game.hint()!;

      expect(game.hasQueen(placed.$1, placed.$2), isTrue);
      expect(game.hasQueen(0, 0), isTrue);
      expect(game.canComplete, isTrue);
    });

    test('hints alone finish the board', () {
      final game = QueensGame(6);
      for (var i = 0; i < 6; i++) {
        game.hint();
      }
      expect(game.isSolved, isTrue);
    });

    test('a hint steers towards an answer not yet found', () {
      final first = allSolutions(4).first.join(',');
      final game = QueensGame(4);
      for (var i = 0; i < 4; i++) {
        game.hint(avoid: {first});
      }
      expect(game.solutionKey, isNot(first));
    });

    test('no hint when the queens down are in no answer', () {
      // On a 4×4, a corner queen is in no answer at all.
      final game = QueensGame(4)..toggle(0, 0);

      expect(game.canComplete, isFalse);
      expect(game.hint(), isNull);
    });
  });
}
