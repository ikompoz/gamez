import 'package:flutter_test/flutter_test.dart';

// Re-implemented logic from game_68_block_puzzle/game_screen.dart


/// Returns true if [piece] can be placed at (row, col) on [grid].
bool blockCanPlace(
    List<List<int>> grid, List<List<int>> piece, int row, int col, int size) {
  for (int r = 0; r < piece.length; r++) {
    for (int c = 0; c < piece[r].length; c++) {
      if (piece[r][c] == 0) continue;
      final gr = row + r, gc = col + c;
      if (gr < 0 || gr >= size || gc < 0 || gc >= size) return false;
      if (grid[gr][gc] != 0) return false;
    }
  }
  return true;
}

/// Places [piece] at (row, col) on [grid] (mutates grid).
void blockPlace(
    List<List<int>> grid, List<List<int>> piece, int row, int col) {
  for (int r = 0; r < piece.length; r++) {
    for (int c = 0; c < piece[r].length; c++) {
      if (piece[r][c] == 1) grid[row + r][col + c] = 1;
    }
  }
}

/// Clears complete rows and columns, returns points scored.
int blockClearLines(List<List<int>> grid, int size) {
  final rowsToClear = <int>[];
  final colsToClear = <int>[];
  for (int r = 0; r < size; r++) {
    if (grid[r].every((v) => v == 1)) rowsToClear.add(r);
  }
  for (int c = 0; c < size; c++) {
    if (List.generate(size, (r) => grid[r][c]).every((v) => v == 1)) {
      colsToClear.add(c);
    }
  }
  for (final r in rowsToClear) {
    for (int c = 0; c < size; c++) {
      grid[r][c] = 0;
    }
  }
  for (final c in colsToClear) {
    for (int r = 0; r < size; r++) {
      grid[r][c] = 0;
    }
  }
  return rowsToClear.length * size + colsToClear.length * size;
}

/// Returns true if any piece in [pieces] (non-null) can be placed somewhere on grid.
bool blockAnyPieceFits(
    List<List<int>> grid, List<List<List<int>>?> pieces, int size) {
  for (final piece in pieces) {
    if (piece == null) continue;
    for (int r = 0; r < size; r++) {
      for (int c = 0; c < size; c++) {
        if (blockCanPlace(grid, piece, r, c, size)) return true;
      }
    }
  }
  return false;
}

void main() {
  group('BlockPuzzle – blockCanPlace', () {
    test('single cell piece fits on empty grid', () {
      final grid = List.generate(8, (_) => List.filled(8, 0));
      final piece = [
        [1]
      ];
      expect(blockCanPlace(grid, piece, 0, 0, 8), isTrue);
    });

    test('piece out of bounds bottom returns false', () {
      final grid = List.generate(8, (_) => List.filled(8, 0));
      final piece = [
        [1],
        [1],
        [1]
      ];
      expect(blockCanPlace(grid, piece, 7, 0, 8), isFalse);
    });

    test('piece out of bounds right returns false', () {
      final grid = List.generate(8, (_) => List.filled(8, 0));
      final piece = [
        [1, 1, 1, 1]
      ];
      expect(blockCanPlace(grid, piece, 0, 6, 8), isFalse);
    });

    test('piece overlapping filled cell returns false', () {
      final grid = List.generate(8, (_) => List.filled(8, 0));
      grid[0][0] = 1;
      final piece = [
        [1, 1]
      ];
      expect(blockCanPlace(grid, piece, 0, 0, 8), isFalse);
    });

    test('piece with zeros in shape can overlap filled cells at zero positions',
        () {
      final grid = List.generate(8, (_) => List.filled(8, 0));
      grid[0][0] = 1;
      // piece: [[0,1]] — zero at (0,0), one at (0,1)
      final piece = [
        [0, 1]
      ];
      expect(blockCanPlace(grid, piece, 0, 0, 8), isTrue);
    });

    test('horizontal 3-piece fits at end of row', () {
      final grid = List.generate(8, (_) => List.filled(8, 0));
      final piece = [
        [1, 1, 1]
      ];
      expect(blockCanPlace(grid, piece, 0, 5, 8), isTrue);
    });
  });

  group('BlockPuzzle – blockClearLines', () {
    test('no full lines scores 0', () {
      final grid = List.generate(8, (_) => List.filled(8, 0));
      expect(blockClearLines(grid, 8), equals(0));
    });

    test('one full row scores 8', () {
      final grid = List.generate(8, (_) => List.filled(8, 0));
      for (int c = 0; c < 8; c++) {
        grid[3][c] = 1;
      }
      final score = blockClearLines(grid, 8);
      expect(score, equals(8));
      // Row should be cleared
      expect(grid[3].every((v) => v == 0), isTrue);
    });

    test('one full column scores 8', () {
      final grid = List.generate(8, (_) => List.filled(8, 0));
      for (int r = 0; r < 8; r++) {
        grid[r][2] = 1;
      }
      final score = blockClearLines(grid, 8);
      expect(score, equals(8));
      for (int r = 0; r < 8; r++) {
        expect(grid[r][2], equals(0));
      }
    });

    test('one full row and one full column scores 16', () {
      final grid = List.generate(8, (_) => List.filled(8, 0));
      for (int c = 0; c < 8; c++) {
        grid[0][c] = 1;
      }
      for (int r = 0; r < 8; r++) {
        grid[r][0] = 1;
      }
      final score = blockClearLines(grid, 8);
      expect(score, equals(16));
    });

    test('partial row does not score', () {
      final grid = List.generate(8, (_) => List.filled(8, 0));
      for (int c = 0; c < 7; c++) {
        grid[0][c] = 1; // one cell short
      }
      expect(blockClearLines(grid, 8), equals(0));
    });
  });

  group('BlockPuzzle – blockAnyPieceFits', () {
    test('single piece fits on empty grid', () {
      final grid = List.generate(8, (_) => List.filled(8, 0));
      final pieces = [
        [
          [1, 1]
        ]
      ];
      expect(blockAnyPieceFits(grid, pieces, 8), isTrue);
    });

    test('null piece is skipped', () {
      final grid = List.generate(8, (_) => List.filled(8, 1)); // full grid
      final pieces = <List<List<int>>?>[null, null];
      // No non-null pieces → returns false
      expect(blockAnyPieceFits(grid, pieces, 8), isFalse);
    });

    test('piece does not fit on full grid', () {
      final grid = List.generate(8, (_) => List.filled(8, 1));
      final pieces = [
        [
          [1]
        ]
      ];
      expect(blockAnyPieceFits(grid, pieces, 8), isFalse);
    });

    test('large piece does not fit in tight space', () {
      final grid = List.generate(8, (_) => List.filled(8, 1));
      // Only leave (7,7) empty
      grid[7][7] = 0;
      final pieces = [
        [
          [1, 1, 1, 1]
        ]
      ];
      expect(blockAnyPieceFits(grid, pieces, 8), isFalse);
    });
  });
}
