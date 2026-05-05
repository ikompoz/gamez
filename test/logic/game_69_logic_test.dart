import 'package:flutter_test/flutter_test.dart';

// Re-implemented logic from game_69_tangram/game_screen.dart

const int _tangramGrid = 8;

// Piece shapes as in the game.
const List<List<List<int>>> pieceShapes = [
  [
    [0, 0],
    [0, 1],
    [1, 0],
    [1, 1],
    [2, 0],
    [2, 1],
    [3, 0]
  ],
  [
    [0, 0],
    [0, 1],
    [1, 0]
  ],
  [
    [0, 0],
    [0, 1],
    [1, 1]
  ],
  [
    [0, 0],
    [0, 1],
    [0, 2],
    [1, 1]
  ],
  [
    [0, 0],
    [1, 0],
    [1, 1],
    [2, 1]
  ],
  [
    [0, 1],
    [1, 0],
    [1, 1],
    [2, 0]
  ],
  [
    [0, 0],
    [0, 1],
    [1, 0],
    [1, 1]
  ],
];

/// Returns true if [shape] can be placed at (row, col) on [board] of [size].
bool tangramCanPlace(
    List<List<int>> board, List<List<int>> shape, int row, int col, int size) {
  for (final cell in shape) {
    final nr = row + cell[0], nc = col + cell[1];
    if (nr >= size || nc >= size || board[nr][nc] != -1) return false;
  }
  return true;
}

/// Places [shape] at (row, col) on [board] assigning [pieceIdx].
void tangramPlace(List<List<int>> board, List<List<int>> shape, int row,
    int col, int pieceIdx) {
  for (final cell in shape) {
    board[row + cell[0]][col + cell[1]] = pieceIdx;
  }
}

/// Win check: all solution cells match board, and all pieces are placed.
bool tangramCheckWin(List<List<int>> board, List<List<int>> solution,
    List<bool> placed, int size) {
  for (int r = 0; r < size; r++) {
    for (int c = 0; c < size; c++) {
      if (solution[r][c] != -1 && board[r][c] != solution[r][c]) return false;
    }
  }
  if (placed.any((p) => !p)) return false;
  return true;
}

/// Returns the bounding box (maxRow, maxCol) of a shape.
List<int> tangramBoundingBox(List<List<int>> shape) {
  int maxR = 0, maxC = 0;
  for (final cell in shape) {
    if (cell[0] > maxR) maxR = cell[0];
    if (cell[1] > maxC) maxC = cell[1];
  }
  return [maxR, maxC];
}

void main() {
  group('Tangram – tangramCanPlace', () {
    test('shape fits at origin on empty board', () {
      final board = List.generate(8, (_) => List.filled(8, -1));
      expect(tangramCanPlace(board, pieceShapes[1], 0, 0, 8), isTrue);
    });

    test('shape out of bounds right fails', () {
      final board = List.generate(8, (_) => List.filled(8, -1));
      // pieceShapes[1] has max col offset 1, so placing at col=7 → col 8 OOB
      expect(tangramCanPlace(board, pieceShapes[1], 0, 7, 8), isFalse);
    });

    test('shape out of bounds bottom fails', () {
      final board = List.generate(8, (_) => List.filled(8, -1));
      // pieceShapes[4] has max row offset 2, placing at row=7 → row 9 OOB
      expect(tangramCanPlace(board, pieceShapes[4], 7, 0, 8), isFalse);
    });

    test('shape overlapping occupied cell fails', () {
      final board = List.generate(8, (_) => List.filled(8, -1));
      board[0][0] = 2;
      expect(tangramCanPlace(board, pieceShapes[1], 0, 0, 8), isFalse);
    });

    test('square piece fits in corner', () {
      final board = List.generate(8, (_) => List.filled(8, -1));
      expect(tangramCanPlace(board, pieceShapes[6], 6, 6, 8), isTrue);
    });
  });

  group('Tangram – tangramPlace', () {
    test('places piece cells with correct index', () {
      final board = List.generate(8, (_) => List.filled(8, -1));
      tangramPlace(board, pieceShapes[1], 0, 0, 3);
      expect(board[0][0], equals(3));
      expect(board[0][1], equals(3));
      expect(board[1][0], equals(3));
    });

    test('does not overwrite other cells', () {
      final board = List.generate(8, (_) => List.filled(8, -1));
      tangramPlace(board, pieceShapes[6], 0, 0, 5);
      expect(board[0][2], equals(-1)); // not part of square
    });
  });

  group('Tangram – tangramCheckWin', () {
    test('all solution cells matching with all placed returns true', () {
      final board = List.generate(8, (_) => List.filled(8, -1));
      final solution = List.generate(8, (_) => List.filled(8, -1));
      solution[0][0] = 0;
      board[0][0] = 0;
      final placed = [true, true, true, true, true, true, true];
      expect(tangramCheckWin(board, solution, placed, 8), isTrue);
    });

    test('solution cell mismatch returns false', () {
      final board = List.generate(8, (_) => List.filled(8, -1));
      final solution = List.generate(8, (_) => List.filled(8, -1));
      solution[0][0] = 1;
      board[0][0] = 2;
      final placed = List.filled(7, true);
      expect(tangramCheckWin(board, solution, placed, 8), isFalse);
    });

    test('unplaced piece returns false even with matching board', () {
      final board = List.generate(8, (_) => List.filled(8, -1));
      final solution = List.generate(8, (_) => List.filled(8, -1));
      final placed = [true, true, true, true, true, true, false];
      expect(tangramCheckWin(board, solution, placed, 8), isFalse);
    });

    test('empty solution with all placed returns true', () {
      final board = List.generate(8, (_) => List.filled(8, -1));
      final solution = List.generate(8, (_) => List.filled(8, -1));
      final placed = List.filled(7, true);
      expect(tangramCheckWin(board, solution, placed, 8), isTrue);
    });
  });

  group('Tangram – tangramBoundingBox', () {
    test('single cell shape has box [0,0]', () {
      expect(tangramBoundingBox([
        [0, 0]
      ]), equals([0, 0]));
    });

    test('square shape has box [1,1]', () {
      expect(tangramBoundingBox(pieceShapes[6]), equals([1, 1]));
    });

    test('S-shape has box [2,1]', () {
      expect(tangramBoundingBox(pieceShapes[4]), equals([2, 1]));
    });

    test('T-ish shape has box [1,2]', () {
      expect(tangramBoundingBox(pieceShapes[3]), equals([1, 2]));
    });
  });
}
