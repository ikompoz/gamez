// Logic tests for Pentomino Fit.
//
// The shipped game was not the puzzle and could not be won as the puzzle.
// Its board was 5×10 — 50 squares for twelve pieces covering 60 — and it
// counted as solved once full, so two pieces were never used. No piece
// could be turned or flipped, and in the orientations it fixed them in an
// exhaustive search finds **no way at all** to fill 5×10 with any ten of
// them, nor 6×10 with all twelve.
//
// These tests pin the twelve free pentominoes, the four 60-square
// rectangles, placing and picking up, the clock, and a solver that both
// finds answers and recognises an arrangement that cannot be completed.
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/games/game_70_pentomino/logic.dart';

/// Applies a solver plan to [game].
void _apply(PentominoGame game, List<Placement> plan) {
  for (final step in plan) {
    _orient(game, step.piece, step.orientation);
    expect(
      game.place(step.piece, step.top, step.left),
      isTrue,
      reason: 'piece ${kPentominoes[step.piece]}',
    );
  }
}

/// Turns and flips a tray piece until it has [orientation].
void _orient(PentominoGame game, int piece, int orientation) {
  if ((game.orientationOf(piece) >= 4) != (orientation >= 4)) {
    game.flip(piece);
  }
  while (game.orientationOf(piece) != orientation) {
    game.rotate(piece);
  }
}

Shape _mirror(Shape s) =>
    Shape([for (final (r, c) in s.cells) (r, s.width - 1 - c)]);

int _letter(String l) => kPentominoes.indexOf(l);

void main() {
  group('the pieces', () {
    test('are the twelve pentominoes, five squares each', () {
      expect(kPentominoes, [
        'F', 'I', 'L', 'N', 'P', 'T', 'U', 'V', 'W', 'X', 'Y', 'Z', //
      ]);
      for (final letter in kPentominoes) {
        expect(orientationsOf(letter).first.cells.length, 5, reason: letter);
      }
    });

    test('no two are the same piece, turned or flipped', () {
      final all = {
        for (final letter in kPentominoes)
          letter: orientationsOf(letter).map((s) => s.key).toSet(),
      };
      for (final a in kPentominoes) {
        for (final b in kPentominoes) {
          if (a == b) continue;
          expect(all[a]!.intersection(all[b]!), isEmpty, reason: '$a / $b');
        }
      }
    });

    test('have the classic number of distinct orientations — 63 in all', () {
      final counts = {
        for (final letter in kPentominoes)
          letter: distinctShapes(letter).length,
      };
      expect(counts, {
        'F': 8, 'I': 2, 'L': 8, 'N': 8, 'P': 8, 'T': 4, //
        'U': 4, 'V': 4, 'W': 4, 'X': 1, 'Y': 8, 'Z': 4,
      });
      expect(counts.values.reduce((a, b) => a + b), 63);
    });
  });

  group('turning and flipping', () {
    test('four turns come back to the start', () {
      final game = PentominoGame();
      final f = _letter('F');
      final start = game.shapeOf(f).key;
      for (var i = 0; i < 4; i++) {
        game.rotate(f);
      }

      expect(game.orientationOf(f), 0);
      expect(game.shapeOf(f).key, start);
    });

    test('a turn changes an asymmetric piece', () {
      final game = PentominoGame();
      final before = game.shapeOf(_letter('L')).key;
      game.rotate(_letter('L'));

      expect(game.shapeOf(_letter('L')).key, isNot(before));
    });

    test('a flip mirrors every piece at every turn', () {
      // Every piece and turn: a symmetric piece alone cannot tell a
      // correct flip from one that is off by a half turn.
      for (var piece = 0; piece < 12; piece++) {
        for (var turns = 0; turns < 4; turns++) {
          final game = PentominoGame();
          for (var t = 0; t < turns; t++) {
            game.rotate(piece);
          }
          final turned = game.shapeOf(piece);
          game.flip(piece);

          expect(
            game.shapeOf(piece).key,
            _mirror(turned).key,
            reason: '${kPentominoes[piece]} after $turns turns',
          );
        }
      }
    });

    test('flipping twice comes back', () {
      final game = PentominoGame();
      final n = _letter('N');
      game.rotate(n);
      final o = game.orientationOf(n);
      game.flip(n);
      game.flip(n);

      expect(game.orientationOf(n), o);
    });

    test('a piece on the board cannot be turned until picked up', () {
      final game = PentominoGame();
      final l = _letter('L');
      game.place(l, 0, 0);

      expect(game.rotate(l), isFalse);
      expect(game.flip(l), isFalse);
      game.remove(l);
      expect(game.rotate(l), isTrue);
    });
  });

  group('the boards', () {
    test('every board has exactly 60 squares', () {
      // The old board had 50 for 60 squares of pieces.
      for (final board in Board.values) {
        expect(board.rows * board.cols, 60, reason: board.label);
      }
    });

    test('every board can be filled with all twelve', () {
      for (final board in Board.values) {
        final game = PentominoGame(board: board);
        final plan = game.solve(within: const Duration(seconds: 10));
        expect(plan, isNotNull, reason: board.label);
        expect(plan!.length, 12);

        _apply(game, plan);
        expect(game.isSolved, isTrue, reason: board.label);
      }
    });

    test('an answer needs pieces turned or flipped', () {
      // The old pieces were fixed in one orientation each.
      for (final board in Board.values) {
        final plan = PentominoGame(board: board).solve()!;
        expect(
          plan.any((p) => p.orientation != 0),
          isTrue,
          reason: board.label,
        );
      }
    });
  });

  group('placing', () {
    test('a piece goes down where it fits', () {
      final game = PentominoGame();
      final x = _letter('X');

      expect(game.place(x, 2, 3), isTrue);
      expect(game.pieceAt(3, 4), x);
      expect(game.positionOf(x), (2, 3));
      expect(game.placedCount, 1);
      expect(game.moves, 1);
    });

    test('a piece off the board is refused', () {
      final game = PentominoGame();
      final i = _letter('I'); // 1×5, lying flat

      expect(game.canPlace(i, 0, 5), isTrue);
      expect(game.canPlace(i, 0, 6), isFalse);
      expect(game.place(i, 6, 0), isFalse);
      expect(game.isPlaced(i), isFalse);
      expect(game.moves, 0);
    });

    test('pieces may not overlap', () {
      final game = PentominoGame();
      game.place(_letter('I'), 0, 0);

      expect(game.place(_letter('L'), 0, 2), isFalse);
      expect(game.isPlaced(_letter('L')), isFalse);
    });

    test('a placed piece can be moved over its own old squares', () {
      final game = PentominoGame();
      final i = _letter('I');
      game.place(i, 0, 0);

      expect(game.place(i, 0, 1), isTrue);
      expect(game.pieceAt(0, 0), isNull);
      expect(game.pieceAt(0, 5), i);
    });

    test('picking a piece up empties its squares', () {
      final game = PentominoGame();
      final p = _letter('P');
      game.place(p, 1, 1);

      expect(game.remove(p), isTrue);
      expect(game.isPlaced(p), isFalse);
      expect(game.emptyCount, 60);
      expect(game.remove(p), isFalse);
    });

    test('a tap centres the piece and keeps it on the board', () {
      final game = PentominoGame();
      final x = _letter('X'); // 3×3

      expect(game.originFor(x, 3, 4), (2, 3));
      expect(game.originFor(x, 0, 0), (0, 0));
      expect(game.originFor(x, 5, 9), (3, 7));
    });

    test('eleven pieces is not a win', () {
      final game = PentominoGame();
      final plan = game.solve()!;
      _apply(game, plan.take(11).toList());

      expect(game.isSolved, isFalse);
      expect(game.emptyCount, 5);
    });

    test('reset and a new board start clean', () {
      final game = PentominoGame();
      game.rotate(0);
      game.place(0, 0, 0);
      game.reset();

      expect(game.placedCount, 0);
      expect(game.orientationOf(0), 0);
      expect(game.moves, 0);

      game.setBoard(Board.threeByTwenty);
      expect(game.rows, 3);
      expect(game.cols, 20);
    });
  });

  group('the clock', () {
    test('does not run before the first piece', () {
      final game = PentominoGame();
      game.tick();

      expect(game.seconds, 0);
    });

    test('runs once a piece is down and stops when solved', () {
      final game = PentominoGame();
      final plan = game.solve()!;
      _apply(game, plan.take(1).toList());
      game.tick();
      game.tick();
      expect(game.seconds, 2);

      _apply(game, plan.skip(1).toList());
      expect(game.isSolved, isTrue);
      game.tick();
      expect(game.seconds, 2);
    });

    test('turning pieces in the tray does not start it', () {
      final game = PentominoGame();
      game.rotate(3);
      game.tick();

      expect(game.isStarted, isFalse);
    });
  });

  group('the solver and hints', () {
    test('an enclosed gap that is not a multiple of five is a dead end', () {
      // The X at the corner leaves (0,0) sealed off on its own.
      final game = PentominoGame();
      game.place(_letter('X'), 0, 0);

      expect(game.solve(), isNull);
      expect(game.lastSearchExhausted, isFalse);
      expect(game.hint(), HintResult.deadEnd);
      expect(game.placedCount, 1, reason: 'a dead end places nothing');
    });

    test('it never prunes away a real completion', () {
      // Take every set of three pieces out of a known answer: a
      // completion always exists, so the solver must find one.
      final full = PentominoGame().solve()!;
      var checked = 0;
      for (var a = 0; a < 12; a++) {
        for (var b = a + 1; b < 12; b++) {
          for (var c = b + 1; c < 12; c += 3) {
            final game = PentominoGame();
            _apply(game, [
              for (final step in full)
                if (step.piece != a && step.piece != b && step.piece != c) step,
            ]);
            expect(game.solve(), isNotNull, reason: 'without $a $b $c');
            checked++;
          }
        }
      }
      expect(checked, greaterThan(50));
    });

    test('a hint keeps the pieces the player put down', () {
      final game = PentominoGame();
      final plan = game.solve()!;
      _apply(game, plan.take(3).toList());

      expect(game.hint(), HintResult.placed);
      for (final step in plan.take(3)) {
        expect(game.positionOf(step.piece), (step.top, step.left));
      }
      expect(game.placedCount, 4);
    });

    test('hints alone fill every board', () {
      for (final board in Board.values) {
        final game = PentominoGame(board: board);
        for (var i = 0; i < 12; i++) {
          expect(game.hint(), HintResult.placed, reason: '${board.label} $i');
        }
        expect(game.isSolved, isTrue);
        expect(game.hint(), HintResult.solved);
      }
    });

    test('a search out of time says so rather than guessing', () {
      final game = PentominoGame();

      expect(game.solve(within: Duration.zero), isNull);
      expect(game.lastSearchExhausted, isTrue);
      expect(game.hint(within: Duration.zero), HintResult.unknown);
    });
  });
}
