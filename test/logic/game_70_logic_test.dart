import 'package:flutter_test/flutter_test.dart';

// Re-implemented logic from game_70_pentomino/game_screen.dart

const int _pentoRows = 5;
const int _pentoCols = 10;

// Subset of pentomino shapes used in the game.
const Map<String, List<List<int>>> pentominoes = {
  'F': [
    [0, 1],
    [0, 2],
    [1, 0],
    [1, 1],
    [2, 1]
  ],
  'I': [
    [0, 0],
    [1, 0],
    [2, 0],
    [3, 0],
    [4, 0]
  ],
  'L': [
    [0, 0],
    [1, 0],
    [2, 0],
    [3, 0],
    [3, 1]
  ],
  'P': [
    [0, 0],
    [0, 1],
    [1, 0],
    [1, 1],
    [2, 0]
  ],
  'T': [
    [0, 0],
    [0, 1],
    [0, 2],
    [1, 1],
    [2, 1]
  ],
  'X': [
    [0, 1],
    [1, 0],
    [1, 1],
    [1, 2],
    [2, 1]
  ],
};

/// Returns true if [shape] can be placed at (row, col) on [board].
bool pentoCanPlace(List<List<int>> board, List<List<int>> shape, int row,
    int col, int rows, int cols) {
  for (final cell in shape) {
    final r = row + cell[0], c = col + cell[1];
    if (r < 0 || r >= rows || c < 0 || c >= cols) return false;
    if (board[r][c] != -1) return false;
  }
  return true;
}

/// Places [shape] at (row, col) on [board] with [pieceIdx].
void pentoPlace(List<List<int>> board, List<List<int>> shape, int row, int col,
    int pieceIdx) {
  for (final cell in shape) {
    board[row + cell[0]][col + cell[1]] = pieceIdx;
  }
}

/// Removes all cells with [pieceIdx] from [board].
void pentoRemove(List<List<int>> board, int pieceIdx, int rows, int cols) {
  for (int r = 0; r < rows; r++) {
    for (int c = 0; c < cols; c++) {
      if (board[r][c] == pieceIdx) board[r][c] = -1;
    }
  }
}

/// Win check: every cell in the board is filled (no -1).
bool pentoCheckWin(List<List<int>> board, int rows, int cols) {
  for (int r = 0; r < rows; r++) {
    for (int c = 0; c < cols; c++) {
      if (board[r][c] == -1) return false;
    }
  }
  return true;
}

/// Returns the size (number of cells) of a pentomino shape.
int pentoShapeSize(List<List<int>> shape) => shape.length;

void main() {
  group('Pentomino – pentoCanPlace', () {
    test('I-piece fits vertically at (0,0)', () {
      final board = List.generate(5, (_) => List.filled(10, -1));
      expect(pentoCanPlace(board, pentominoes['I']!, 0, 0, 5, 10), isTrue);
    });

    test('I-piece out of bounds at (1,0)', () {
      final board = List.generate(5, (_) => List.filled(10, -1));
      // I goes rows 0-4; at row=1 → row 5 OOB
      expect(pentoCanPlace(board, pentominoes['I']!, 1, 0, 5, 10), isFalse);
    });

    test('T-piece fits at (0,0)', () {
      final board = List.generate(5, (_) => List.filled(10, -1));
      expect(pentoCanPlace(board, pentominoes['T']!, 0, 0, 5, 10), isTrue);
    });

    test('T-piece blocked by occupied cell', () {
      final board = List.generate(5, (_) => List.filled(10, -1));
      board[0][1] = 3;
      expect(pentoCanPlace(board, pentominoes['T']!, 0, 0, 5, 10), isFalse);
    });

    test('X-piece fits in middle of board', () {
      final board = List.generate(5, (_) => List.filled(10, -1));
      expect(pentoCanPlace(board, pentominoes['X']!, 0, 4, 5, 10), isTrue);
    });

    test('piece out of bounds right fails', () {
      final board = List.generate(5, (_) => List.filled(10, -1));
      // T has max col 2; at col=9 → col 11 OOB
      expect(pentoCanPlace(board, pentominoes['T']!, 0, 9, 5, 10), isFalse);
    });
  });

  group('Pentomino – pentoPlace and pentoRemove', () {
    test('placed piece assigns correct index to cells', () {
      final board = List.generate(5, (_) => List.filled(10, -1));
      pentoPlace(board, pentominoes['P']!, 0, 0, 2);
      for (final cell in pentominoes['P']!) {
        expect(board[cell[0]][cell[1]], equals(2));
      }
    });

    test('remove clears all cells of piece', () {
      final board = List.generate(5, (_) => List.filled(10, -1));
      pentoPlace(board, pentominoes['P']!, 0, 0, 1);
      pentoRemove(board, 1, 5, 10);
      for (final cell in pentominoes['P']!) {
        expect(board[cell[0]][cell[1]], equals(-1));
      }
    });

    test('remove does not affect other pieces', () {
      final board = List.generate(5, (_) => List.filled(10, -1));
      pentoPlace(board, pentominoes['I']!, 0, 0, 0);
      pentoPlace(board, pentominoes['P']!, 0, 2, 1);
      pentoRemove(board, 0, 5, 10);
      // I piece cells cleared
      for (final cell in pentominoes['I']!) {
        expect(board[cell[0]][cell[1]], equals(-1));
      }
      // P piece cells intact
      for (final cell in pentominoes['P']!) {
        expect(board[cell[0]][cell[1] + 2], equals(1));
      }
    });
  });

  group('Pentomino – pentoCheckWin', () {
    test('fully filled 5x10 board wins', () {
      final board = List.generate(5, (_) => List.filled(10, 0));
      expect(pentoCheckWin(board, 5, 10), isTrue);
    });

    test('board with one empty cell does not win', () {
      final board = List.generate(5, (_) => List.filled(10, 0));
      board[4][9] = -1;
      expect(pentoCheckWin(board, 5, 10), isFalse);
    });

    test('empty board does not win', () {
      final board = List.generate(5, (_) => List.filled(10, -1));
      expect(pentoCheckWin(board, 5, 10), isFalse);
    });

    test('partial fill does not win', () {
      final board = List.generate(5, (_) => List.filled(10, -1));
      pentoPlace(board, pentominoes['I']!, 0, 0, 0);
      expect(pentoCheckWin(board, 5, 10), isFalse);
    });
  });

  group('Pentomino – pentoShapeSize', () {
    test('all pentomino shapes have 5 cells', () {
      for (final entry in pentominoes.entries) {
        expect(pentoShapeSize(entry.value), equals(5),
            reason: 'Piece ${entry.key} should have 5 cells');
      }
    });
  });
}
