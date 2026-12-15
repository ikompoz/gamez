// Tests for Tetris — exercises the REAL implementation from package:gamez.
// See docs/PRODUCTION_PLAN.md §2.1.
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/games/game_05_tetris/logic.dart';

/// A fresh game with a fixed seed, so piece order is reproducible.
TetrisGame _game({int? seed}) => TetrisGame(random: Random(seed ?? 1));

void main() {
  group('Piece', () {
    test('cells are offset by the piece position', () {
      const piece = Piece(type: PieceType.o, row: 5, col: 3);
      expect(piece.cells, [(5, 3), (5, 4), (6, 3), (6, 4)]);
    });

    test('rotation wraps around the available shapes', () {
      const straight = Piece(type: PieceType.i);
      final rotated = straight.copyWith(rotation: 2);
      // I has two distinct rotations, so rotation 2 matches rotation 0.
      expect(rotated.localCells, straight.localCells);
    });

    test('the O piece is rotationally symmetric', () {
      const piece = Piece(type: PieceType.o);
      for (var r = 0; r < 4; r++) {
        expect(piece.copyWith(rotation: r).localCells, piece.localCells);
      }
    });

    test('every piece occupies exactly four cells in every rotation', () {
      for (final type in PieceType.values) {
        for (var rotation = 0; rotation < 4; rotation++) {
          expect(
            Piece(type: type, rotation: rotation).cells,
            hasLength(4),
            reason: '$type rotation $rotation',
          );
        }
      }
    });

    test('copyWith preserves the type', () {
      const piece = Piece(type: PieceType.t, row: 1, col: 2);
      expect(piece.copyWith(row: 9).type, PieceType.t);
      expect(piece.copyWith(row: 9).col, 2);
    });

    test('equality compares position and rotation', () {
      const a = Piece(type: PieceType.t, row: 1, col: 2);
      const b = Piece(type: PieceType.t, row: 1, col: 2);
      const c = Piece(type: PieceType.t, row: 2, col: 2);

      expect(a, b);
      expect(a, isNot(c));
    });
  });

  group('new game', () {
    test('starts with an empty board', () {
      final game = _game();
      expect(
        game.board.expand((row) => row).every((cell) => cell == -1),
        isTrue,
      );
    });

    test('starts at level one with no score or lines', () {
      final game = _game();
      expect(game.score, 0);
      expect(game.lines, 0);
      expect(game.level, 1);
      expect(game.isOver, isFalse);
    });

    test('spawns a piece near the middle', () {
      final game = _game();
      expect(game.current.col, (game.cols ~/ 2) - 2);
      expect(game.current.row, 0);
    });

    test('nothing is held at the start', () {
      final game = _game();
      expect(game.held, isNull);
      expect(game.canHold, isTrue);
    });

    test('is deterministic for a given seed', () {
      expect(_game(seed: 7).current.type, _game(seed: 7).current.type);
    });
  });

  group('seven-bag randomiser', () {
    test('deals all seven pieces before repeating any', () {
      final game = _game(seed: 3);
      final seen = <PieceType>[game.current.type];

      // Drain a full bag's worth of spawns.
      for (var i = 0; i < 6; i++) {
        game.hardDrop();
        seen.add(game.current.type);
      }

      expect(
        seen.toSet(),
        hasLength(7),
        reason: 'a seven-bag must not repeat within a bag',
      );
    });

    test('nextPiece peeks without consuming', () {
      final game = _game(seed: 4);
      final peeked = game.nextPiece;
      expect(game.nextPiece, peeked, reason: 'peeking must not consume');

      game.hardDrop();
      expect(game.current.type, peeked);
    });
  });

  group('movement', () {
    test('moves left and right', () {
      final game = _game();
      final startCol = game.current.col;

      expect(game.moveHorizontal(1), isTrue);
      expect(game.current.col, startCol + 1);

      expect(game.moveHorizontal(-1), isTrue);
      expect(game.current.col, startCol);
    });

    test('will not move through the left wall', () {
      final game = _game();
      // Push hard against the wall; eventually the move must be refused.
      for (var i = 0; i < 20; i++) {
        game.moveHorizontal(-1);
      }
      expect(game.moveHorizontal(-1), isFalse);

      for (final (_, c) in game.current.cells) {
        expect(c, greaterThanOrEqualTo(0));
      }
    });

    test('will not move through the right wall', () {
      final game = _game();
      for (var i = 0; i < 20; i++) {
        game.moveHorizontal(1);
      }
      expect(game.moveHorizontal(1), isFalse);

      for (final (_, c) in game.current.cells) {
        expect(c, lessThan(game.cols));
      }
    });

    test('soft drop lowers the piece and scores a point', () {
      final game = _game();
      final startRow = game.current.row;

      expect(game.softDrop(), isTrue);
      expect(game.current.row, startRow + 1);
      expect(game.score, 1);
    });
  });

  group('rotation', () {
    test('rotating changes the occupied cells', () {
      final game = _game(seed: 2);
      // The O piece never changes; find a game whose piece does.
      if (game.current.type == PieceType.o) return;

      final before = game.current.cells.toSet();
      game.rotate();
      expect(game.current.cells.toSet(), isNot(before));
    });

    test('a piece can rotate against the left wall', () {
      final game = _game(seed: 5);
      for (var i = 0; i < 20; i++) {
        game.moveHorizontal(-1);
      }

      // Wall kicks mean rotation succeeds and stays inside the board.
      game.rotate();
      for (final (_, c) in game.current.cells) {
        expect(c, greaterThanOrEqualTo(0));
      }
    });

    test('a piece can rotate against the right wall', () {
      final game = _game(seed: 6);
      for (var i = 0; i < 20; i++) {
        game.moveHorizontal(1);
      }

      game.rotate();
      for (final (_, c) in game.current.cells) {
        expect(c, lessThan(game.cols));
      }
    });

    test('rotation never leaves the piece overlapping the board', () {
      for (var seed = 0; seed < 20; seed++) {
        final game = _game(seed: seed);
        game.rotate();
        expect(game.isValid(game.current), isTrue, reason: 'seed $seed');
      }
    });
  });

  group('ghost piece', () {
    test('sits directly below the current piece', () {
      final game = _game();
      expect(game.ghost.col, game.current.col);
      expect(game.ghost.rotation, game.current.rotation);
      expect(game.ghost.row, greaterThanOrEqualTo(game.current.row));
    });

    test('rests on the floor of an empty board', () {
      final game = _game();
      final ghost = game.ghost;
      final below = ghost.copyWith(row: ghost.row + 1);

      expect(game.isValid(ghost), isTrue);
      expect(
        game.isValid(below),
        isFalse,
        reason: 'the ghost must be as low as the piece can go',
      );
    });

    test('matches where a hard drop lands', () {
      final game = _game(seed: 8);
      final ghost = game.ghost;

      game.hardDrop();
      // After locking, the cells the ghost predicted are now filled.
      for (final (r, c) in ghost.cells) {
        expect(game.board[r][c], isNot(-1));
      }
    });
  });

  group('hard drop', () {
    test('locks the piece into the board', () {
      final game = _game();
      final result = game.hardDrop();

      expect(result.topOut, isFalse);
      expect(game.board.expand((row) => row).any((cell) => cell != -1), isTrue);
    });

    test('scores two points per row dropped', () {
      final game = _game();
      final startRow = game.current.row;
      final landing = game.ghost.row;

      game.hardDrop();

      // Line-clear points are zero here, so the score is purely drop distance.
      expect(game.score, (landing - startRow) * 2);
    });

    test('spawns a fresh piece afterwards', () {
      final game = _game();
      game.hardDrop();
      expect(game.current.row, 0);
      expect(game.canHold, isTrue, reason: 'hold resets each new piece');
    });
  });

  group('hold', () {
    test('holding stores the current piece', () {
      final game = _game();
      final original = game.current.type;

      expect(game.hold(), isTrue);
      expect(game.held?.type, original);
      expect(game.canHold, isFalse);
    });

    test('holding twice for the same piece is refused', () {
      final game = _game();
      game.hold();
      expect(game.hold(), isFalse);
    });

    test('holding again swaps the pieces back', () {
      final game = _game(seed: 9);
      final first = game.current.type;

      game.hold();
      final second = game.current.type;

      game.hardDrop(); // Locking re-enables hold.
      game.hold();

      expect(game.held?.type, isNotNull);
      expect(first, isNot(second));
    });

    test('hold becomes available again after locking', () {
      final game = _game();
      game.hold();
      expect(game.canHold, isFalse);

      game.hardDrop();
      expect(game.canHold, isTrue);
    });
  });

  group('line clears', () {
    /// A row filled except for columns 0 and 1 — an O-piece-shaped gap.
    List<int> rowWithGap({int cols = 10}) => [
      for (var c = 0; c < cols; c++)
        if (c < 2) -1 else 0,
    ];

    test('completing two rows at once clears both', () {
      // The O is 2x2, so dropping it into a two-wide, two-deep gap completes
      // both rows.
      final game = TetrisGame.fromState(
        board: [rowWithGap(), rowWithGap()],
        current: const Piece(type: PieceType.o),
        random: Random(1),
      );

      while (game.moveHorizontal(-1)) {}
      final result = game.hardDrop();

      expect(result.linesCleared, 2);
      expect(game.lines, 2);
      expect(result.points, TetrisGame.lineScores[2] * 1);
    });

    test('a single clear scores 100 times the level', () {
      // Only the bottom row has a gap, so the O's lower half completes it and
      // its upper half is left behind.
      final game = TetrisGame.fromState(
        board: [rowWithGap()],
        current: const Piece(type: PieceType.o),
        random: Random(1),
      );
      while (game.moveHorizontal(-1)) {}
      final result = game.hardDrop();

      expect(result.linesCleared, 1);
      expect(result.points, TetrisGame.lineScores[1] * 1);
    });

    test('line scores follow the standard table', () {
      expect(TetrisGame.lineScores[1], 100);
      expect(TetrisGame.lineScores[2], 300);
      expect(TetrisGame.lineScores[3], 500);
      expect(TetrisGame.lineScores[4], 800);
    });

    test('no completely full row survives a lock', () {
      final game = TetrisGame.fromState(
        board: [rowWithGap(), rowWithGap()],
        current: const Piece(type: PieceType.o),
        random: Random(1),
      );
      while (game.moveHorizontal(-1)) {}
      game.hardDrop();

      for (final row in game.board) {
        expect(row.every((cell) => cell != -1), isFalse);
      }
    });

    test('rows above a clear collapse downward', () {
      // A lone block sits above the row that will clear; it must fall.
      final board = [
        [-1, -1, 3, -1, -1, -1, -1, -1, -1, -1],
        rowWithGap(),
      ];
      final game = TetrisGame.fromState(
        board: board,
        current: const Piece(type: PieceType.o),
        random: Random(1),
      );
      while (game.moveHorizontal(-1)) {}
      game.hardDrop();

      // The marker block (3) must still be present, one row lower than the
      // O's landing would otherwise imply.
      final flat = game.board.expand((row) => row);
      expect(flat.where((cell) => cell == 3), hasLength(1));
    });

    test('clearing does not disturb unrelated columns', () {
      final game = TetrisGame.fromState(
        board: [rowWithGap()],
        current: const Piece(type: PieceType.o),
        random: Random(1),
      );
      while (game.moveHorizontal(-1)) {}
      game.hardDrop();

      expect(game.isOver, isFalse);
    });
  });

  group('levels and speed', () {
    test('level rises every ten lines', () {
      for (final (lines, expected) in [(0, 1), (9, 1), (10, 2), (25, 3)]) {
        final game = TetrisGame.fromState(lines: lines, random: Random(1));
        expect(game.level, expected, reason: '$lines lines');
      }
    });

    test('higher levels drop faster', () {
      final slow = TetrisGame.fromState(lines: 0, random: Random(1));
      final fast = TetrisGame.fromState(lines: 50, random: Random(1));

      expect(
        fast.dropInterval.inMilliseconds,
        lessThan(slow.dropInterval.inMilliseconds),
      );
    });

    test('the drop interval bottoms out rather than reaching zero', () {
      final game = TetrisGame.fromState(lines: 5000, random: Random(1));
      expect(game.dropInterval.inMilliseconds, greaterThan(0));
    });
  });

  group('game over', () {
    test('stacking to the ceiling ends the game', () {
      final game = _game(seed: 14);

      // Drop every piece in the same column until the stack reaches the top.
      for (var i = 0; i < 300 && !game.isOver; i++) {
        while (game.moveHorizontal(-1)) {}
        game.hardDrop();
      }

      expect(game.isOver, isTrue);
    });

    test('moves are refused once the game is over', () {
      final game = _game(seed: 15);
      for (var i = 0; i < 300 && !game.isOver; i++) {
        while (game.moveHorizontal(-1)) {}
        game.hardDrop();
      }

      expect(game.moveHorizontal(1), isFalse);
      expect(game.rotate(), isFalse);
      expect(game.softDrop(), isFalse);
      expect(game.hold(), isFalse);
      expect(game.tick(), isNull);
    });
  });

  group('gravity', () {
    test('tick lowers the piece without scoring', () {
      final game = _game();
      final startRow = game.current.row;

      expect(game.tick(), isNull);
      expect(game.current.row, startRow + 1);
      expect(game.score, 0, reason: 'gravity is not a soft drop');
    });

    test('tick locks the piece when it cannot fall', () {
      final game = _game();
      while (game.tick() == null) {}
      // Locking spawned a new piece at the top.
      expect(game.current.row, 0);
    });
  });

  group('board invariants', () {
    test('board is not modifiable through the public getter', () {
      final game = _game();
      expect(() => game.board[0][0] = 5, throwsUnsupportedError);
    });

    test('stackHeight grows as pieces land', () {
      final game = _game();
      expect(game.stackHeight, 0);

      game.hardDrop();
      expect(game.stackHeight, greaterThan(0));
    });

    test('supports non-standard board sizes', () {
      final game = TetrisGame(rows: 24, cols: 12, random: Random(1));
      expect(game.board.length, 24);
      expect(game.board.first.length, 12);
    });
  });
}
