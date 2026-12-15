// Tests for the real Towers of Hanoi logic in lib/games/game_46_towers_of_hanoi.
//
// Unusually for this migration the shipped move rule was correct: all 30
// disc pairs were judged right, and across 137 observed wins the target peg
// was never out of order. The defects were elsewhere — one shared best-score
// key across every disc count, only peg C accepted as a solution, and no
// undo or hint at all.
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/games/game_46_towers_of_hanoi/logic.dart';

/// Breadth-first shortest distance to any solved board, as ground truth for
/// the solver. Deliberately a different algorithm: two implementations
/// agreeing is what makes the check mean something.
int bfsShortest(List<int> position, int discs) {
  String key(List<int> p) => p.skip(1).join(',');
  bool solved(List<int> p) =>
      p.skip(1).every((x) => x == 1) || p.skip(1).every((x) => x == 2);

  if (solved(position)) return 0;
  final seen = <String>{key(position)};
  var frontier = [position];
  var distance = 0;

  while (frontier.isNotEmpty) {
    distance++;
    final next = <List<int>>[];
    for (final state in frontier) {
      final top = List.filled(3, 1 << 30);
      for (var d = 1; d <= discs; d++) {
        if (d < top[state[d]]) top[state[d]] = d;
      }
      for (var from = 0; from < 3; from++) {
        if (top[from] == 1 << 30) continue;
        for (var to = 0; to < 3; to++) {
          if (from == to || top[to] < top[from]) continue;
          final moved = List.of(state);
          moved[top[from]] = to;
          if (seen.add(key(moved))) {
            if (solved(moved)) return distance;
            next.add(moved);
          }
        }
      }
    }
    frontier = next;
  }
  return -1;
}

/// Every arrangement of [discs] discs across the three pegs.
Iterable<List<List<int>>> allPositions(int discs) sync* {
  final count = List.filled(discs, 3).fold(1, (a, b) => a * b);
  for (var code = 0; code < count; code++) {
    var c = code;
    final at = List.filled(discs + 1, 0);
    for (var d = 1; d <= discs; d++) {
      at[d] = c % 3;
      c ~/= 3;
    }
    final pegs = [<int>[], <int>[], <int>[]];
    for (var d = discs; d >= 1; d--) {
      pegs[at[d]].add(d);
    }
    yield pegs;
  }
}

/// The disc-to-peg mapping for a board, indexed by disc size.
List<int> positionOf(List<List<int>> pegs, int discs) {
  final at = List.filled(discs + 1, 0);
  for (var p = 0; p < 3; p++) {
    for (final disc in pegs[p]) {
      at[disc] = p;
    }
  }
  return at;
}

void main() {
  group('setup', () {
    test('stacks every disc on the first peg, largest at the bottom', () {
      final game = HanoiGame(discs: 5);

      expect(game.peg(0), [5, 4, 3, 2, 1]);
      expect(game.peg(1), isEmpty);
      expect(game.peg(2), isEmpty);
    });

    test('starts with no moves and nothing held', () {
      final game = HanoiGame(discs: 4);

      expect(game.moves, 0);
      expect(game.selected, isNull);
      expect(game.canUndo, isFalse);
      expect(game.isSolved, isFalse);
      expect(game.lastMove, isNull);
    });

    test('the optimum is two to the power N minus one', () {
      for (final discs in HanoiGame.discOptions) {
        expect(
          HanoiGame(discs: discs).optimalMoves,
          (1 << discs) - 1,
          reason: '$discs discs',
        );
      }
    });

    test('changing the disc count starts over', () {
      final game = HanoiGame(discs: 3);
      game.move(0, 2);
      expect(game.moves, 1);

      game.setDiscs(6);

      expect(game.discs, 6);
      expect(game.peg(0), [6, 5, 4, 3, 2, 1]);
      expect(game.moves, 0);
      expect(game.optimalMoves, 63);
      expect(game.canUndo, isFalse);
    });

    test('a new game resets a part-played board', () {
      final game = HanoiGame(discs: 4);
      game.move(0, 1);
      game.move(0, 2);

      game.newGame();

      expect(game.peg(0), [4, 3, 2, 1]);
      expect(game.moves, 0);
      expect(game.canUndo, isFalse);
    });
  });

  group('the stacking rule', () {
    test('a smaller disc goes onto a larger one', () {
      final game = HanoiGame.fromPegs([
        [3],
        [1],
        [],
      ]);

      expect(game.canMove(1, 0), isTrue);
    });

    test('a larger disc does not go onto a smaller one', () {
      final game = HanoiGame.fromPegs([
        [3],
        [1],
        [],
      ]);

      expect(game.canMove(0, 1), isFalse);
      expect(game.move(0, 1), isFalse);
      expect(game.peg(0), [3]);
    });

    test('any disc goes onto an empty peg', () {
      final game = HanoiGame.fromPegs([
        [3, 2, 1],
        [],
        [],
      ]);

      expect(game.canMove(0, 1), isTrue);
      expect(game.canMove(0, 2), isTrue);
    });

    test('judges every disc pair correctly', () {
      var wrong = 0;
      for (var moving = 1; moving <= 6; moving++) {
        for (var resting = 1; resting <= 6; resting++) {
          if (moving == resting) continue;
          final game = HanoiGame.fromPegs([
            [moving],
            [resting],
            [],
          ], discs: 6);
          if (game.canMove(0, 1) != (moving < resting)) wrong++;
        }
      }

      expect(wrong, 0);
    });

    test('an empty peg has nothing to move', () {
      final game = HanoiGame.fromPegs([
        [],
        [3, 2, 1],
        [],
      ]);

      expect(game.canMove(0, 1), isFalse);
      expect(game.move(0, 2), isFalse);
    });

    test('a peg cannot move onto itself', () {
      final game = HanoiGame.fromPegs([
        [3, 2, 1],
        [],
        [],
      ]);

      expect(game.canMove(0, 0), isFalse);
    });

    test('out-of-range pegs are refused', () {
      final game = HanoiGame(discs: 3);

      expect(game.canMove(-1, 1), isFalse);
      expect(game.canMove(0, 9), isFalse);
      expect(game.move(0, 9), isFalse);
    });
  });

  group('moving', () {
    test('a legal move transfers the top disc and counts once', () {
      final game = HanoiGame(discs: 3);

      expect(game.move(0, 2), isTrue);

      expect(game.peg(0), [3, 2]);
      expect(game.peg(2), [1]);
      expect(game.moves, 1);
    });

    test('an illegal move leaves the counter alone', () {
      final game = HanoiGame.fromPegs([
        [3],
        [1],
        [],
      ]);

      expect(game.move(0, 1), isFalse);
      expect(game.moves, 0);
    });

    test('the last move is reported', () {
      final game = HanoiGame(discs: 4);

      game.move(0, 1);

      expect(game.lastMove!.from, 0);
      expect(game.lastMove!.to, 1);
      expect(game.lastMove!.disc, 1, reason: 'the smallest disc is on top');
    });

    test('a peg is never out of order however it is played', () {
      // The invariant the whole rule exists to protect.
      final game = HanoiGame(discs: 4);
      var state = 7;

      for (var step = 0; step < 400; step++) {
        state = (state * 1103515245 + 12345) & 0x7fffffff;
        final from = state % 3;
        state = (state * 1103515245 + 12345) & 0x7fffffff;
        game.move(from, state % 3);

        for (var p = 0; p < HanoiGame.pegCount; p++) {
          final discs = game.peg(p);
          for (var i = 1; i < discs.length; i++) {
            expect(
              discs[i],
              lessThan(discs[i - 1]),
              reason: 'peg $p went out of order at step $step',
            );
          }
        }
      }
    });
  });

  group('solving', () {
    test('finishing on the last peg solves it', () {
      final game = HanoiGame.fromPegs([
        [],
        [],
        [3, 2, 1],
      ]);

      expect(game.isSolved, isTrue);
      expect(game.solvedPeg, 2);
    });

    test('finishing on the middle peg also solves it', () {
      // The shipped version accepted only peg C, so this legitimate
      // solution was ignored and the game never ended.
      final game = HanoiGame.fromPegs([
        [],
        [3, 2, 1],
        [],
      ]);

      expect(game.isSolved, isTrue);
      expect(game.solvedPeg, 1);
    });

    test('a full stack back on the starting peg is not a solution', () {
      final game = HanoiGame.fromPegs([
        [3, 2, 1],
        [],
        [],
      ]);

      expect(game.isSolved, isFalse);
      expect(game.solvedPeg, isNull);
    });

    test('a partial transfer is not solved', () {
      final game = HanoiGame.fromPegs([
        [3],
        [],
        [2, 1],
      ]);

      expect(game.isSolved, isFalse);
    });

    test('an optimal solve is perfect and wastes nothing', () {
      final game = HanoiGame(discs: 3);
      for (final move in game.solution()) {
        game.move(move.from, move.to);
      }

      expect(game.isSolved, isTrue);
      expect(game.moves, 7);
      expect(game.isPerfect, isTrue);
      expect(game.wastedMoves, 0);
    });

    test('a detour is counted as wasted', () {
      final game = HanoiGame(discs: 3);
      game.move(0, 1);
      game.move(1, 0); // straight back
      for (final move in game.solution()) {
        game.move(move.from, move.to);
      }

      expect(game.isSolved, isTrue);
      expect(game.moves, 9);
      expect(game.wastedMoves, 2);
      expect(game.isPerfect, isFalse);
    });
  });

  group('undo', () {
    test('puts the disc back and takes the move off the count', () {
      // Undo has to be free, otherwise nobody chasing the optimal count
      // would ever press it.
      final game = HanoiGame(discs: 3);
      game.move(0, 2);
      expect(game.moves, 1);

      expect(game.undo(), isTrue);

      expect(game.peg(0), [3, 2, 1]);
      expect(game.peg(2), isEmpty);
      expect(game.moves, 0);
    });

    test('does nothing on a fresh board', () {
      final game = HanoiGame(discs: 3);

      expect(game.canUndo, isFalse);
      expect(game.undo(), isFalse);
    });

    test('unwinds a whole game back to the start', () {
      final game = HanoiGame(discs: 4);
      for (final move in game.solution()) {
        game.move(move.from, move.to);
      }
      expect(game.isSolved, isTrue);

      while (game.undo()) {}

      expect(game.peg(0), [4, 3, 2, 1]);
      expect(game.peg(1), isEmpty);
      expect(game.peg(2), isEmpty);
      expect(game.moves, 0);
    });

    test('an illegal move does not become undoable', () {
      final game = HanoiGame.fromPegs([
        [3],
        [1],
        [],
      ]);

      game.move(0, 1);

      expect(game.canUndo, isFalse);
    });
  });

  group('tapping', () {
    test('the first tap picks a peg up', () {
      final game = HanoiGame(discs: 3);

      expect(game.tap(0), isFalse, reason: 'nothing moved yet');
      expect(game.selected, 0);
    });

    test('tapping an empty peg picks up nothing', () {
      final game = HanoiGame(discs: 3);

      game.tap(1);

      expect(game.selected, isNull);
    });

    test('tapping the held peg puts it down', () {
      final game = HanoiGame(discs: 3);

      game.tap(0);
      game.tap(0);

      expect(game.selected, isNull);
    });

    test('a second tap makes the move', () {
      final game = HanoiGame(discs: 3);

      game.tap(0);
      expect(game.tap(2), isTrue);

      expect(game.peg(2), [1]);
      expect(game.selected, isNull);
    });

    test('tapping an illegal target picks that peg up instead', () {
      final game = HanoiGame(discs: 3);
      game.move(0, 2); // disc 1 to peg C

      game.tap(0); // hold peg A, top disc 2
      game.tap(2); // peg C holds disc 1 — cannot take a 2

      expect(game.selected, 2, reason: 'the tap became a new pick-up');
      expect(game.peg(2), [1], reason: 'nothing moved');
    });

    test('an out-of-range tap does nothing', () {
      final game = HanoiGame(discs: 3);

      expect(game.tap(9), isFalse);
      expect(game.selected, isNull);
    });

    test('clearSelection drops what is held', () {
      final game = HanoiGame(discs: 3);
      game.tap(0);

      game.clearSelection();

      expect(game.selected, isNull);
    });
  });

  group('hints', () {
    test('the opening solution is exactly the optimum', () {
      for (final discs in HanoiGame.discOptions) {
        final game = HanoiGame(discs: discs);
        expect(
          game.solution().length,
          game.optimalMoves,
          reason: '$discs discs',
        );
      }
    });

    test('a solved board offers no hint', () {
      final game = HanoiGame.fromPegs([
        [],
        [],
        [3, 2, 1],
      ]);

      expect(game.hint(), isNull);
      expect(game.solution(), isEmpty);
      expect(game.movesRemaining, 0);
    });

    test('the hint is the first move of the solution', () {
      final game = HanoiGame(discs: 4);
      game.move(0, 2);
      game.move(0, 1);

      expect(game.hint()!.from, game.solution().first.from);
      expect(game.hint()!.to, game.solution().first.to);
    });

    test('the hint is always legal', () {
      final game = HanoiGame(discs: 5);
      var state = 3;

      for (var step = 0; step < 200; step++) {
        if (game.isSolved) break;
        final hint = game.hint();
        expect(hint, isNotNull, reason: 'step $step');
        expect(
          game.canMove(hint!.from, hint.to),
          isTrue,
          reason: 'step $step suggested an illegal move',
        );

        state = (state * 1103515245 + 12345) & 0x7fffffff;
        if (state % 4 == 0) {
          // Wander occasionally so the hint is asked from odd positions.
          state = (state * 1103515245 + 12345) & 0x7fffffff;
          final from = state % 3;
          state = (state * 1103515245 + 12345) & 0x7fffffff;
          game.move(from, state % 3);
        } else {
          game.move(hint.from, hint.to);
        }
      }
    });

    test('following hints always finishes the puzzle', () {
      for (final discs in [3, 4, 5]) {
        final game = HanoiGame(discs: discs);
        var steps = 0;
        while (!game.isSolved && steps < 1000) {
          final hint = game.hint()!;
          game.move(hint.from, hint.to);
          steps++;
        }

        expect(game.isSolved, isTrue, reason: '$discs discs');
        expect(
          game.moves,
          game.optimalMoves,
          reason: '$discs discs should take the optimal route',
        );
      }
    });

    test('the solver matches breadth-first search from every position', () {
      // The important one. A generalised Hanoi recursion is easy to get
      // subtly wrong, so it is checked against a different algorithm over
      // every reachable arrangement rather than a handful of fixtures.
      for (final discs in [3, 4, 5]) {
        var checked = 0;
        for (final pegs in allPositions(discs)) {
          final game = HanoiGame.fromPegs(pegs, discs: discs);
          if (game.isSolved) continue;
          checked++;

          final solution = game.solution();
          final replay = HanoiGame.fromPegs(pegs, discs: discs);
          for (final move in solution) {
            expect(
              replay.move(move.from, move.to),
              isTrue,
              reason: '$discs discs: illegal move in the solution',
            );
          }

          expect(
            replay.isSolved,
            isTrue,
            reason: '$discs discs: the solution did not finish',
          );
          expect(
            solution.length,
            bfsShortest(positionOf(pegs, discs), discs),
            reason: '$discs discs: not the shortest route',
          );
        }
        expect(checked, greaterThan(20), reason: '$discs discs');
      }
    });

    test('picking the peg holding the most discs would be slower', () {
      // Recording why solution() tries both targets. Peg B already holds a
      // disc and peg C is empty, yet finishing on the empty peg is the
      // shorter route — so "build on whichever peg is fullest" is wrong.
      final game = HanoiGame.fromPegs([
        [3, 1],
        [2],
        [],
      ]);

      expect(game.peg(1).length, greaterThan(game.peg(2).length));
      expect(game.solution().length, 5);
      expect(
        game.solution().last.to,
        2,
        reason: 'the empty peg finishes sooner here',
      );
    });

    test('movesRemaining falls as the puzzle is played', () {
      final game = HanoiGame(discs: 4);
      var previous = game.movesRemaining;
      expect(previous, 15);

      for (var step = 0; step < 15; step++) {
        final hint = game.hint()!;
        game.move(hint.from, hint.to);
        expect(game.movesRemaining, previous - 1, reason: 'step $step');
        previous = game.movesRemaining;
      }

      expect(game.movesRemaining, 0);
      expect(game.isSolved, isTrue);
    });
  });

  group('move descriptions', () {
    test('pegs are named A, B and C', () {
      expect(HanoiMove.pegName(0), 'A');
      expect(HanoiMove.pegName(1), 'B');
      expect(HanoiMove.pegName(2), 'C');
    });

    test('a move reads as a disc and a direction', () {
      const move = HanoiMove(from: 0, to: 2, disc: 3);

      expect(move.toString(), 'disc 3: A→C');
    });
  });
}
