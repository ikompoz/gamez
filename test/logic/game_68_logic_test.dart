// Logic tests for Block Puzzle.
//
// The shipped game gave the player no say in where a piece went: tapping
// it in the tray put it at the first position that fitted, scanning from
// the top-left, so the only decision in the game was the order of three
// taps. It also played on 8×8 rather than the specified 10×10, scored
// nothing for placing a piece, and offered L, J, S, Z and T in a single
// orientation each although pieces cannot be rotated.
//
// These tests drive the real module: free placement anywhere, rows and
// columns clearing together, scoring, dealing, and the end of the game.
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/games/game_68_block_puzzle/logic.dart';

Piece _p(List<String> rows) => Piece.parse(0, rows);

final _single = _p(['#']);
final _bar5 = _p(['#####']);
final _square3 = _p(['###', '###', '###']);
final _corner = _p(['##', '#.']);

const _empty = [
  '..........',
  '..........',
  '..........',
  '..........',
  '..........',
  '..........',
  '..........',
  '..........',
  '..........',
  '..........',
];

List<String> _withRow(int row, String text) =>
    [for (var r = 0; r < 10; r++) r == row ? text : _empty[r]];

/// A piece turned a quarter clockwise.
Piece _rotate(Piece piece) => Piece(piece.family, [
      for (final (r, c) in piece.cells) (c, piece.height - 1 - r),
    ]);

String _key(Piece piece) => piece.rows.join('/');

void main() {
  group('pieces', () {
    test('a piece knows its size and extent', () {
      final piece = _p(['.#.', '###']);

      expect(piece.size, 4);
      expect(piece.width, 3);
      expect(piece.height, 2);
      expect(piece.rows, ['.#.', '###']);
    });

    test('every catalogue piece starts at its top-left corner', () {
      for (final family in kFamilies) {
        for (final piece in family) {
          expect(piece.cells.map((c) => c.$1).reduce(min), 0);
          expect(piece.cells.map((c) => c.$2).reduce(min), 0);
        }
      }
    });

    test('no shape appears twice in the catalogue', () {
      final seen = <String>{};
      for (final family in kFamilies) {
        for (final piece in family) {
          expect(seen.add(_key(piece)), isTrue, reason: '$piece twice');
        }
      }
    });

    test('every shape is offered in every rotation', () {
      // Pieces cannot be turned, so a shape offered one way only can
      // never fill a gap of the other orientations. The old catalogue
      // had L, J, S, Z and T one way each.
      for (final family in kFamilies) {
        final keys = family.map(_key).toSet();
        for (final piece in family) {
          var turned = piece;
          for (var quarter = 1; quarter < 4; quarter++) {
            turned = _rotate(turned);
            expect(keys, contains(_key(turned)),
                reason: '$piece turned $quarter× is missing');
          }
        }
      }
    });

    test('a family is drawn as often as any other', () {
      // L/J has eight orientations and the square one; drawing by family
      // first keeps the square from becoming eight times rarer.
      final game = BlockPuzzleGame(random: Random(1));
      final counts = List.filled(kFamilies.length, 0);
      for (var deal = 0; deal < 2000; deal++) {
        game.reset();
        for (final piece in game.hand) {
          counts[piece!.family]++;
        }
      }
      final expected = 6000 / kFamilies.length;
      for (final count in counts) {
        expect(count, closeTo(expected, expected * 0.25));
      }
    });

    test('every piece fits in a 5×5 tray slot', () {
      for (final family in kFamilies) {
        for (final piece in family) {
          expect(piece.width, lessThanOrEqualTo(5));
          expect(piece.height, lessThanOrEqualTo(5));
        }
      }
    });
  });

  group('placing', () {
    test('a piece can go anywhere it fits', () {
      // The headline defect: the old screen chose the position itself.
      for (final (row, col) in const [(0, 0), (4, 7), (9, 9)]) {
        final game = BlockPuzzleGame.fromRows(_empty, hand: [_single]);

        expect(game.place(0, row, col), isNotNull);
        expect(game.isFilled(row, col), isTrue);
        expect(game.filledCount, 1);
      }
    });

    test('a piece off the board is refused', () {
      final game = BlockPuzzleGame.fromRows(_empty, hand: [_bar5]);

      expect(game.canPlace(_bar5, 0, 6), isFalse);
      expect(game.canPlace(_bar5, 0, 5), isTrue);
      expect(game.canPlace(_bar5, -1, 0), isFalse);
      expect(game.canPlace(_bar5, 10, 0), isFalse);
    });

    test('a piece over a filled square is refused', () {
      final game = BlockPuzzleGame.fromRows(
        _withRow(0, '#.........'),
        hand: [_square3],
      );

      expect(game.canPlace(_square3, 0, 0), isFalse);
      expect(game.canPlace(_square3, 0, 1), isTrue);
    });

    test('the gaps in a shape may sit over filled squares', () {
      final game = BlockPuzzleGame.fromRows(
        [
          '..........',
          '.#........',
          ..._empty.skip(2),
        ],
        hand: [_corner],
      );

      expect(game.canPlace(_corner, 0, 0), isTrue);
    });

    test('a refused placement changes nothing', () {
      final game = BlockPuzzleGame.fromRows(
        _withRow(0, '#.........'),
        hand: [_square3, _single, null],
      );

      expect(game.place(0, 0, 0), isNull);
      expect(game.score, 0);
      expect(game.filledCount, 1);
      expect(game.pieceAt(0), isNotNull);
    });

    test('an empty slot or a slot out of range places nothing', () {
      final game = BlockPuzzleGame.fromRows(_empty, hand: [null, _single]);

      expect(game.place(0, 0, 0), isNull);
      expect(game.place(3, 0, 0), isNull);
      expect(game.place(-1, 0, 0), isNull);
    });

    test('a placed piece leaves the hand and keeps its colour', () {
      final piece = kFamilies[5].first;
      final game = BlockPuzzleGame.fromRows(_empty, hand: [piece, _single]);
      game.place(0, 2, 3);

      expect(game.pieceAt(0), isNull);
      expect(game.cellAt(2, 3), piece.family + 1);
    });
  });

  group('clearing and scoring', () {
    test('each square placed scores a point', () {
      final game =
          BlockPuzzleGame.fromRows(_empty, hand: [_square3, _single]);
      final result = game.place(0, 0, 0)!;

      expect(result.points, 9);
      expect(game.score, 9);
    });

    test('a full row clears and scores 10 more', () {
      final game = BlockPuzzleGame.fromRows(
        _withRow(4, '#########.'),
        hand: [_single, _single],
      );
      final result = game.place(0, 4, 9)!;

      expect(result.rowsCleared, [4]);
      expect(result.points, 1 + 10);
      expect(game.filledCount, 0);
      expect(game.lines, 1);
    });

    test('a full column clears', () {
      final rows = [
        for (var r = 0; r < 10; r++) r == 9 ? '..........' : '...#......',
      ];
      final game = BlockPuzzleGame.fromRows(rows, hand: [_single, _single]);
      final result = game.place(0, 9, 3)!;

      expect(result.colsCleared, [3]);
      expect(game.filledCount, 0);
    });

    test('a row and a column clear together and score as two lines', () {
      // The square at their crossing belongs to both, so both must be
      // found before either is emptied.
      final game = BlockPuzzleGame.fromRows(
        [
          '#########.',
          for (var r = 1; r < 10; r++) '.........#',
        ],
        hand: [_single, _single],
      );
      final result = game.place(0, 0, 9)!;

      expect(result.rowsCleared, [0]);
      expect(result.colsCleared, [9]);
      expect(result.points, 1 + BlockPuzzleGame.lineBonus(2));
      expect(game.lines, 2);
      expect(game.filledCount, 0);
    });

    test('several lines at once are worth more than one at a time', () {
      expect(BlockPuzzleGame.lineBonus(0), 0);
      expect(BlockPuzzleGame.lineBonus(1), 10);
      expect(BlockPuzzleGame.lineBonus(2), 30);
      expect(BlockPuzzleGame.lineBonus(3), 60);
      expect(BlockPuzzleGame.lineBonus(4), 100);
    });

    test('a partly filled row stays', () {
      final game = BlockPuzzleGame.fromRows(
        _withRow(4, '########..'),
        hand: [_single, _single],
      );
      final result = game.place(0, 4, 9)!;

      expect(result.linesCleared, 0);
      expect(game.filledCount, 9);
    });
  });

  group('dealing', () {
    test('a new game deals three pieces onto an empty board', () {
      final game = BlockPuzzleGame(random: Random(2));

      expect(game.hand.where((p) => p != null).length, 3);
      expect(game.filledCount, 0);
      expect(game.score, 0);
      expect(game.isGameOver, isFalse);
    });

    test('a new hand comes only once all three are placed', () {
      final game = BlockPuzzleGame(random: Random(3));
      final first = game.hand;

      game.place(0, 0, 0);
      expect(game.pieceAt(0), isNull);
      expect(game.pieceAt(1), same(first[1]));

      game.place(1, 5, 0);
      expect(game.pieceAt(2), same(first[2]));

      game.place(2, 0, 5);
      expect(game.hand.every((p) => p != null), isTrue);
    });

    test('the same seed deals the same pieces', () {
      final a = BlockPuzzleGame(random: Random(4));
      final b = BlockPuzzleGame(random: Random(4));

      expect(a.hand.map((p) => '$p'), b.hand.map((p) => '$p'));
    });

    test('a hand with nothing playable is redrawn', () {
      // Only single squares fit here. A hand of three big pieces would
      // end the game the moment it arrived, which no play could prevent.
      final rows = [
        for (var r = 0; r < 10; r++)
          [for (var c = 0; c < 10; c++) (r + c).isEven ? '#' : '.'].join(),
      ];
      for (var seed = 0; seed < 20; seed++) {
        final game = BlockPuzzleGame.fromRows(
          rows,
          hand: [_single],
          random: Random(seed),
        );
        game.place(0, 0, 1);

        expect(game.anyPieceFits, isTrue, reason: 'seed $seed');
        expect(game.isGameOver, isFalse);
      }
    });

    test('without redraws such a hand can end the game', () {
      // Confirms the test above is exercising the redraw.
      final rows = [
        for (var r = 0; r < 10; r++)
          [for (var c = 0; c < 10; c++) (r + c).isEven ? '#' : '.'].join(),
      ];
      var ended = 0;
      for (var seed = 0; seed < 20; seed++) {
        final game = BlockPuzzleGame.fromRows(
          rows,
          hand: [_single],
          random: Random(seed),
          redraws: 0,
        );
        game.place(0, 0, 1);
        if (game.isGameOver) ended++;
      }

      expect(ended, greaterThan(0));
    });
  });

  group('the end of the game', () {
    test('the game ends when nothing in the hand fits', () {
      final rows = [
        for (var r = 0; r < 10; r++)
          [for (var c = 0; c < 10; c++) (r + c).isEven ? '#' : '.'].join(),
      ];
      final game = BlockPuzzleGame.fromRows(rows, hand: [_square3, _bar5]);

      expect(game.isGameOver, isTrue);
    });

    test('a piece that still fits keeps the game going', () {
      final rows = [
        for (var r = 0; r < 10; r++)
          [for (var c = 0; c < 10; c++) (r + c).isEven ? '#' : '.'].join(),
      ];
      final game =
          BlockPuzzleGame.fromRows(rows, hand: [_square3, _single, _bar5]);

      expect(game.isGameOver, isFalse);
      game.place(1, 0, 1);
      expect(game.isGameOver, isTrue, reason: 'only the big pieces are left');
    });

    test('nothing can be placed once the game is over', () {
      final rows = [
        for (var r = 0; r < 10; r++)
          [for (var c = 0; c < 10; c++) (r + c).isEven ? '#' : '.'].join(),
      ];
      final game = BlockPuzzleGame.fromRows(rows, hand: [_square3]);

      expect(game.place(0, 0, 0), isNull);
    });

    test('a whole game played at random ends, and its score adds up', () {
      for (var seed = 0; seed < 10; seed++) {
        final random = Random(seed);
        final game = BlockPuzzleGame(random: Random(seed));
        var points = 0;
        var cells = 0;
        var cleared = 0;
        var moves = 0;
        while (!game.isGameOver && moves < 1000) {
          final options = <(int, int, int)>[];
          for (var i = 0; i < 3; i++) {
            final piece = game.pieceAt(i);
            if (piece == null) continue;
            for (var r = 0; r < 10; r++) {
              for (var c = 0; c < 10; c++) {
                if (game.canPlace(piece, r, c)) options.add((i, r, c));
              }
            }
          }
          final (i, r, c) = options[random.nextInt(options.length)];
          final result = game.place(i, r, c)!;
          points += result.points;
          cells += result.cellsPlaced;
          cleared += result.linesCleared;
          moves++;
        }

        expect(game.isGameOver, isTrue, reason: 'seed $seed');
        expect(game.score, points);
        expect(game.lines, cleared);
        expect(game.piecesPlaced, moves);
        expect(game.filledCount, lessThanOrEqualTo(cells));
      }
    });

    test('reset starts over', () {
      final game = BlockPuzzleGame(random: Random(5));
      game.place(0, 0, 0);
      game.reset();

      expect(game.score, 0);
      expect(game.lines, 0);
      expect(game.piecesPlaced, 0);
      expect(game.filledCount, 0);
      expect(game.hand.every((p) => p != null), isTrue);
    });
  });

  group('aiming', () {
    test('a tap centres the piece on the square tapped', () {
      expect(BlockPuzzleGame.originFor(_square3, 5, 5), (4, 4));
      expect(BlockPuzzleGame.originFor(_single, 5, 5), (5, 5));
      expect(BlockPuzzleGame.originFor(_bar5, 5, 5), (5, 3));
    });

    test('near an edge the piece is pushed back onto the board', () {
      expect(BlockPuzzleGame.originFor(_square3, 0, 0), (0, 0));
      expect(BlockPuzzleGame.originFor(_square3, 9, 9), (7, 7));
      expect(BlockPuzzleGame.originFor(_bar5, 2, 9), (2, 5));
    });

    test('aiming at a placed piece\'s middle finds its corner again', () {
      for (final family in kFamilies) {
        for (final piece in family) {
          final (top, left) = (3, 2);
          final aim = (
            top + (piece.height - 1) ~/ 2,
            left + (piece.width - 1) ~/ 2,
          );
          expect(BlockPuzzleGame.originFor(piece, aim.$1, aim.$2),
              (top, left),
              reason: '$piece');
        }
      }
    });
  });

  group('fixtures', () {
    test('a board must be 10×10', () {
      expect(
        () => BlockPuzzleGame.fromRows(const ['..'], hand: [null]),
        throwsArgumentError,
      );
    });

    test('a fixture board reads filled squares', () {
      final game = BlockPuzzleGame.fromRows(
        _withRow(2, '#.#.......'),
        hand: [_single],
      );

      expect(game.isFilled(2, 0), isTrue);
      expect(game.isFilled(2, 1), isFalse);
      expect(game.filledCount, 2);
    });
  });
}
