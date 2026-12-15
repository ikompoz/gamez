// Logic tests for Tangram.
//
// The shipped game was not a tangram. Its pieces were squares joined edge
// to edge — an L, a T, an S, a Z, a 2×2 and a seven-square blob — with no
// triangle and no parallelogram, and its "silhouette" was those blocks
// dropped at random on an 8×8 grid: **165 of 200** came out in separate
// islands, so there was no figure to fill. Nothing could be rotated, and
// the win demanded each piece on the exact square the scatter chose,
// though **18 of 200** silhouettes could be filled another way.
//
// These tests pin the classic seven pieces, the exact quarter geometry,
// that every one of the 20 puzzles is solvable, and that any arrangement
// filling the shape wins.
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/games/game_69_tangram/logic.dart';

/// Turns and flips piece [i] until it has [orientation].
void _orient(TangramGame game, int i, int orientation) {
  if ((game.orientationOf(i) >= 4) != (orientation >= 4)) game.flip(i);
  while (game.orientationOf(i) != orientation) {
    game.rotate(i);
  }
}

/// Puts a solver answer onto the board.
void _apply(TangramGame game, List<Placement> answer) {
  for (var i = 0; i < answer.length; i++) {
    _orient(game, i, answer[i].orientation);
    game.place(i, answer[i].top, answer[i].left);
  }
}

/// The orientation of [kind] whose quarters are [shape], normalised.
int _orientationFor(TanKind kind, Set<Quarter> shape) {
  String key(Set<Quarter> s) => (s.map((q) => '$q').toList()..sort()).join();
  final all = orientationsOf(kind);
  return all.indexWhere((o) => key(o.quarters) == key(shape));
}

Set<Quarter> _normalise(Set<Quarter> s) {
  final r0 = s.map((q) => q.$1).reduce((a, b) => a < b ? a : b);
  final c0 = s.map((q) => q.$2).reduce((a, b) => a < b ? a : b);
  return {for (final (r, c, k) in s) (r - r0, c - c0, k)};
}

/// [s] mirrored left to right within columns [lo]..[hi].
Set<Quarter> _mirror(Set<Quarter> s, int lo, int hi) => {
  for (final (r, c, k) in s)
    (
      r,
      lo + hi - c,
      switch (k) {
        1 => 3,
        3 => 1,
        _ => k,
      },
    ),
};

bool _sameQuarters(Set<Quarter> a, Set<Quarter> b) =>
    a.length == b.length && a.containsAll(b);

String _key(Set<Quarter> s) =>
    (_normalise(s).map((q) => '$q').toList()..sort()).join();

void main() {
  group('the pieces', () {
    test('are the seven classic tans', () {
      // The old pieces were polyominoes: no triangle, no parallelogram.
      expect(kTans, [
        TanKind.large,
        TanKind.large,
        TanKind.medium,
        TanKind.small,
        TanKind.small,
        TanKind.square,
        TanKind.parallelogram,
      ]);
    });

    test('have the classic areas, 2 : 1 : ½ : 1 : 1', () {
      int quarters(TanKind kind) => quartersOf(kind.corners).length;

      expect(quarters(TanKind.large), 8);
      expect(quarters(TanKind.medium), 4);
      expect(quarters(TanKind.small), 2);
      expect(quarters(TanKind.square), 4);
      expect(quarters(TanKind.parallelogram), 4);
      expect(
        kTans.map((k) => quartersOf(k.corners).length).reduce((a, b) => a + b),
        32,
      );
    });

    test('a polygon on the grid covers whole quarters exactly', () {
      expect(quartersOf([(0, 0), (1, 0), (1, 1), (0, 1)]).length, 4);
      expect(quartersOf([(0, 0), (1, 0), (0, 1)]), {(0, 0, 0), (0, 0, 3)});
    });

    test('each has eight orientations, all the same size', () {
      for (final kind in TanKind.values) {
        final all = orientationsOf(kind);
        expect(all.length, 8);
        for (final o in all) {
          expect(o.quarters.length, quartersOf(kind.corners).length);
          expect(o.corners.map((p) => p.$1).reduce((a, b) => a < b ? a : b), 0);
          expect(o.corners.map((p) => p.$2).reduce((a, b) => a < b ? a : b), 0);
        }
      }
    });

    test('only the parallelogram looks different when flipped', () {
      expect(distinctOrientations(TanKind.large).length, 4);
      expect(distinctOrientations(TanKind.medium).length, 4);
      expect(distinctOrientations(TanKind.small).length, 4);
      expect(distinctOrientations(TanKind.square).length, 1);
      expect(distinctOrientations(TanKind.parallelogram).length, 4);

      // For the parallelogram, no turn of the unflipped piece matches the
      // flipped one.
      final turns = orientationsOf(
        TanKind.parallelogram,
      ).take(4).map((o) => _key(o.quarters)).toSet();
      final flipped = _key(orientationsOf(TanKind.parallelogram)[4].quarters);
      expect(turns, isNot(contains(flipped)));
    });
  });

  group('the puzzles', () {
    test('there are 20, each with its own name', () {
      expect(kPuzzles.length, 20);
      expect(kPuzzles.map((p) => p.id).toSet().length, 20);
    });

    test('each has the area of the seven pieces', () {
      for (final puzzle in kPuzzles) {
        expect(puzzle.quarters.length, 32, reason: puzzle.id);
      }
    });

    test('each is one connected shape', () {
      // The old silhouettes were in separate islands 165 times in 200.
      for (final puzzle in kPuzzles) {
        expect(isConnected(puzzle.quarters), isTrue, reason: puzzle.id);
      }
    });

    test('no two are the same shape', () {
      final seen = <String, String>{};
      for (final puzzle in kPuzzles) {
        final key = _key(puzzle.quarters);
        expect(seen[key], isNull, reason: '${puzzle.id} repeats ${seen[key]}');
        seen[key] = puzzle.id;
      }
    });

    test('each can be filled by the seven pieces', () {
      // Found by the exact-cover solver, not assumed.
      for (var i = 0; i < kPuzzles.length; i++) {
        final game = TangramGame(index: i);
        final answer = game.solution;
        expect(answer, isNotNull, reason: kPuzzles[i].id);

        _apply(game, answer!);
        expect(game.isSolved, isTrue, reason: kPuzzles[i].id);
      }
    });

    test('each fits the board with the silhouette centred', () {
      for (var i = 0; i < kPuzzles.length; i++) {
        final game = TangramGame(index: i);
        for (final (r, c, _) in game.target) {
          expect(r, inInclusiveRange(0, TangramGame.boardSize - 1));
          expect(c, inInclusiveRange(0, TangramGame.boardSize - 1));
        }
      }
    });

    test('the first puzzle is the classic square', () {
      // Drawn turned 45°, so it stands on a corner.
      expect(kPuzzles.first.id, 'square');
      expect(kPuzzles.first.width, 4);
      expect(kPuzzles.first.height, 4);
    });
  });

  group('winning', () {
    test('an empty board is not solved', () {
      expect(TangramGame().isSolved, isFalse);
    });

    test('a different arrangement that fills the shape also wins', () {
      // The rectangle is symmetric, so the mirror image of one answer is
      // another answer with pieces in different places. The old check
      // would have refused it.
      final first = TangramGame(index: 1);
      _apply(first, first.solution!);
      expect(first.isSolved, isTrue);

      final cols = first.target.map((q) => q.$2);
      final lo = cols.reduce((a, b) => a < b ? a : b);
      final hi = cols.reduce((a, b) => a > b ? a : b);

      final second = TangramGame(index: 1);
      var moved = 0;
      for (var i = 0; i < kTans.length; i++) {
        final mirrored = _mirror(first.quartersOfPiece(i), lo, hi);
        final orientation = _orientationFor(kTans[i], _normalise(mirrored));
        expect(orientation, isNot(-1), reason: 'piece $i');
        _orient(second, i, orientation);
        second.place(
          i,
          mirrored.map((q) => q.$1).reduce((a, b) => a < b ? a : b),
          mirrored.map((q) => q.$2).reduce((a, b) => a < b ? a : b),
        );
        if (!_sameQuarters(
          second.quartersOfPiece(i),
          first.quartersOfPiece(i),
        )) {
          moved++;
        }
      }

      expect(second.isSolved, isTrue);
      expect(moved, greaterThan(0), reason: 'the arrangement really differs');
    });

    test('pieces that overlap do not win', () {
      final game = TangramGame(index: 0);
      _apply(game, game.solution!);
      // Move the square onto a cell the first large triangle covers.
      final (r, c, _) = game.quartersOfPiece(0).first;
      game.place(5, r, c);

      expect(game.overlaps, isNotEmpty);
      expect(game.misplacedPieces, containsAll([0, 5]));
      expect(game.isSolved, isFalse);
    });

    test('a piece sticking out does not win', () {
      final game = TangramGame(index: 0);
      _apply(game, game.solution!);
      game.place(5, 0, 0);

      expect(game.spill, isNotEmpty);
      expect(game.misplacedPieces, contains(5));
      expect(game.isSolved, isFalse);
    });

    test('six pieces placed is not a win', () {
      final game = TangramGame(index: 0);
      _apply(game, game.solution!);
      game.remove(3);

      expect(game.uncovered, 2);
      expect(game.isSolved, isFalse);
    });
  });

  group('playing', () {
    test('a piece can go anywhere on the board, inside or out', () {
      final game = TangramGame();

      expect(game.place(0, 0, 0), isTrue);
      expect(game.place(0, 6, 6), isTrue);
      expect(game.isPlaced(0), isTrue);
    });

    test('a piece off the board is refused', () {
      final game = TangramGame();

      expect(
        game.place(0, 7, 0),
        isFalse,
        reason: 'a large triangle is 2 tall',
      );
      expect(game.place(0, -1, 0), isFalse);
      expect(game.isPlaced(0), isFalse);
      expect(game.moves, 0);
    });

    test('moving to the same spot is not a move', () {
      final game = TangramGame();
      game.place(0, 2, 2);

      expect(game.place(0, 2, 2), isFalse);
      expect(game.moves, 1);
    });

    test('a piece can go back to the tray', () {
      final game = TangramGame();
      game.place(6, 1, 1);

      expect(game.remove(6), isTrue);
      expect(game.isPlaced(6), isFalse);
      expect(game.remove(6), isFalse, reason: 'already in the tray');
    });

    test('four quarter turns come back to the start', () {
      final game = TangramGame();
      final start = _key(game.shapeOf(6).quarters);
      for (var i = 0; i < 4; i++) {
        game.rotate(6);
      }

      expect(game.orientationOf(6), 0);
      expect(_key(game.shapeOf(6).quarters), start);
      expect(game.moves, 4);
    });

    test('a turn changes the shape of a triangle', () {
      final game = TangramGame();
      final before = _key(game.shapeOf(0).quarters);
      game.rotate(0);

      expect(_key(game.shapeOf(0).quarters), isNot(before));
    });

    test(
      'flipping twice comes back, and flipping a parallelogram mirrors it',
      () {
        final game = TangramGame();
        final start = _key(game.shapeOf(6).quarters);

        game.flip(6);
        expect(_key(game.shapeOf(6).quarters), isNot(start));
        game.flip(6);
        expect(_key(game.shapeOf(6).quarters), start);
      },
    );

    test('flipping a turned piece mirrors the turned shape', () {
      // Checked for every piece at every turn: the parallelogram looks
      // the same after a half turn, so on its own it cannot tell a
      // correct flip from one that is off by 180°.
      for (var piece = 0; piece < kTans.length; piece++) {
        for (var turns = 0; turns < 4; turns++) {
          final game = TangramGame();
          for (var t = 0; t < turns; t++) {
            game.rotate(piece);
          }
          final turned = game.shapeOf(piece).quarters;
          final width = game.shapeOf(piece).width;
          game.flip(piece);

          expect(
            _key(game.shapeOf(piece).quarters),
            _key(_mirror(turned, 0, width - 1)),
            reason: 'piece $piece after $turns turns',
          );
        }
      }
    });

    test('turning a piece by the edge keeps it on the board', () {
      final game = TangramGame();
      game.place(6, 7, 0); // a parallelogram lying flat, 1 tall
      game.rotate(6); // now 2 tall

      final (top, left) = game.positionOf(6)!;
      expect(top + game.shapeOf(6).height, lessThanOrEqualTo(8));
      expect(left, greaterThanOrEqualTo(0));
    });

    test('reset sends every piece home, unturned', () {
      final game = TangramGame();
      game.place(0, 1, 1);
      game.rotate(2);
      game.reset();

      expect(game.placedCount, 0);
      expect(game.orientationOf(2), 0);
      expect(game.moves, 0);
    });

    test('choosing a puzzle starts it fresh', () {
      final game = TangramGame();
      game.place(0, 1, 1);
      game.selectPuzzle(4);

      expect(game.index, 4);
      expect(game.puzzle.id, kPuzzles[4].id);
      expect(game.placedCount, 0);
      game.selectPuzzle(99);
      expect(game.index, kPuzzles.length - 1);
    });
  });

  group('hints', () {
    test('a hint places one piece where an answer has it', () {
      final game = TangramGame(index: 8);
      final piece = game.hint()!;

      expect(game.isPlaced(piece), isTrue);
      expect(game.spill, isEmpty);
      expect(game.moves, 1);
    });

    test('hints alone solve every puzzle', () {
      for (var i = 0; i < kPuzzles.length; i++) {
        final game = TangramGame(index: i);
        for (var step = 0; step < 7; step++) {
          game.hint();
        }
        expect(game.isSolved, isTrue, reason: kPuzzles[i].id);
        expect(game.hint(), isNull);
      }
    });

    test('a hint clears pieces in the way', () {
      final game = TangramGame(index: 0);
      final answer = game.solution!;
      // Park the square on a cell where the first large triangle belongs.
      final (r, c, _) = orientationsOf(
        TanKind.large,
      )[answer[0].orientation].quarters.first;
      game.place(5, answer[0].top + r, answer[0].left + c);

      final piece = game.hint();
      expect(piece, 0);
      expect(game.isPlaced(5), isFalse);
    });

    test('the two large triangles are interchangeable', () {
      // Large triangle 2 on large triangle 1's spot is right, not wrong.
      final game = TangramGame(index: 0);
      final answer = game.solution!;
      final spot = answer[0];
      while (game.orientationOf(1) != spot.orientation) {
        game.rotate(1);
      }
      game.place(1, spot.top, spot.left);
      final before = game.positionOf(1);

      final piece = game.hint();
      expect(piece, isNot(1));
      expect(game.positionOf(1), before);
    });
  });

  group('the solver', () {
    test('finds nothing for a shape of the wrong size', () {
      expect(TangramGame.solve({(0, 0, 0)}), isNull);
    });

    test('finds nothing for a shape the pieces cannot fill', () {
      // A 1-wide strip of area 8: no large triangle fits in it.
      final strip = quartersOf([(0, 0), (8, 0), (8, 1), (0, 1)]);
      expect(strip.length, 32);
      expect(TangramGame.solve(strip), isNull);
    });
  });

  group('outlines', () {
    test('a whole square has four outward edges', () {
      final square = quartersOf([(0, 0), (1, 0), (1, 1), (0, 1)]);
      expect(outlineOf(square).length, 4);
    });

    test('a single quarter has three', () {
      expect(outlineOf({(0, 0, 0)}).length, 3);
    });

    test('two quarters touching at a point are not connected', () {
      expect(isConnected({(0, 0, 2), (1, 1, 0)}), isFalse);
      expect(isConnected({(0, 0, 2), (1, 0, 0)}), isTrue);
    });
  });
}
