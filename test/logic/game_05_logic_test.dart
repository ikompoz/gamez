import 'package:flutter_test/flutter_test.dart';

// Re-implement core logic as top-level functions

const int kRows = 20;
const int kCols = 10;

/// Returns indices of full rows (every cell != -1).
List<int> fullRows(List<List<int>> board) {
  final full = <int>[];
  for (var r = 0; r < board.length; r++) {
    if (board[r].every((c) => c != -1)) full.add(r);
  }
  return full;
}

/// Clears full rows from the board (removes them and inserts empty rows at top).
/// Returns the number of lines cleared.
int clearLines(List<List<int>> board, int cols) {
  final full = fullRows(board);
  for (final r in full) {
    board.removeAt(r);
    board.insert(0, List.filled(cols, -1));
  }
  return full.length;
}

/// Score earned for clearing [count] lines at [level].
int scoreForLines(int count, int level) {
  const pts = [0, 100, 300, 500, 800];
  return pts[count.clamp(0, 4)] * level;
}

/// Returns true when a piece described by [cells] is valid on [board].
/// cells = list of (row, col) absolute positions.
bool isValid(List<(int, int)> cells, List<List<int>> board, int rows, int cols) {
  for (final (r, c) in cells) {
    if (r < 0 || r >= rows || c < 0 || c >= cols) return false;
    if (board[r][c] != -1) return false;
  }
  return true;
}

void main() {
  group('Tetris – fullRows', () {
    test('empty board has no full rows', () {
      final board = List.generate(kRows, (_) => List.filled(kCols, -1));
      expect(fullRows(board), isEmpty);
    });

    test('completely filled row detected', () {
      final board = List.generate(kRows, (_) => List.filled(kCols, -1));
      board[kRows - 1] = List.filled(kCols, 0); // bottom row full
      expect(fullRows(board), [kRows - 1]);
    });

    test('partially filled row not detected', () {
      final board = List.generate(kRows, (_) => List.filled(kCols, -1));
      board[kRows - 1][0] = -1; // one gap
      for (var c = 1; c < kCols; c++) {
        board[kRows - 1][c] = 0;
      }
      expect(fullRows(board), isEmpty);
    });

    test('multiple full rows all detected', () {
      final board = List.generate(kRows, (_) => List.filled(kCols, -1));
      board[kRows - 1] = List.filled(kCols, 1);
      board[kRows - 2] = List.filled(kCols, 2);
      final full = fullRows(board);
      expect(full, containsAll([kRows - 1, kRows - 2]));
      expect(full.length, 2);
    });
  });

  group('Tetris – clearLines', () {
    test('clearing one full row inserts empty row at top', () {
      final board = List.generate(kRows, (_) => List.filled(kCols, -1));
      board[kRows - 1] = List.filled(kCols, 3);
      final cleared = clearLines(board, kCols);
      expect(cleared, 1);
      expect(board.length, kRows);
      // top row should now be empty
      expect(board[0].every((c) => c == -1), true);
      // bottom row should no longer be all 3s
      expect(board[kRows - 1].every((c) => c == 3), false);
    });

    test('clearing two rows increases row count stays same', () {
      final board = List.generate(kRows, (_) => List.filled(kCols, -1));
      board[kRows - 1] = List.filled(kCols, 1);
      board[kRows - 2] = List.filled(kCols, 2);
      final cleared = clearLines(board, kCols);
      expect(cleared, 2);
      expect(board.length, kRows);
    });

    test('no full rows returns 0', () {
      final board = List.generate(kRows, (_) => List.filled(kCols, -1));
      expect(clearLines(board, kCols), 0);
    });
  });

  group('Tetris – scoreForLines', () {
    test('0 lines scores 0', () {
      expect(scoreForLines(0, 1), 0);
    });

    test('1 line at level 1 scores 100', () {
      expect(scoreForLines(1, 1), 100);
    });

    test('2 lines at level 1 scores 300', () {
      expect(scoreForLines(2, 1), 300);
    });

    test('4 lines (tetris) at level 1 scores 800', () {
      expect(scoreForLines(4, 1), 800);
    });

    test('level multiplier applied', () {
      expect(scoreForLines(1, 3), 300);
      expect(scoreForLines(4, 2), 1600);
    });
  });

  group('Tetris – isValid', () {
    test('cells within empty board are valid', () {
      final board = List.generate(kRows, (_) => List.filled(kCols, -1));
      final cells = [(0, 0), (0, 1), (0, 2), (0, 3)];
      expect(isValid(cells, board, kRows, kCols), true);
    });

    test('cells out of bounds left are invalid', () {
      final board = List.generate(kRows, (_) => List.filled(kCols, -1));
      final cells = [(0, -1), (0, 0)];
      expect(isValid(cells, board, kRows, kCols), false);
    });

    test('cells out of bounds right are invalid', () {
      final board = List.generate(kRows, (_) => List.filled(kCols, -1));
      final cells = [(0, kCols)];
      expect(isValid(cells, board, kRows, kCols), false);
    });

    test('cells out of bounds bottom are invalid', () {
      final board = List.generate(kRows, (_) => List.filled(kCols, -1));
      final cells = [(kRows, 5)];
      expect(isValid(cells, board, kRows, kCols), false);
    });

    test('cells overlapping locked block are invalid', () {
      final board = List.generate(kRows, (_) => List.filled(kCols, -1));
      board[5][5] = 2; // locked cell
      final cells = [(5, 5)];
      expect(isValid(cells, board, kRows, kCols), false);
    });

    test('cells above board (negative row) are invalid', () {
      final board = List.generate(kRows, (_) => List.filled(kCols, -1));
      final cells = [(-1, 5)];
      expect(isValid(cells, board, kRows, kCols), false);
    });
  });
}
