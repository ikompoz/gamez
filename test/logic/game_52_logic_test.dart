import 'package:flutter_test/flutter_test.dart';

// Star Battle logic helpers re-implemented as top-level functions.
// 8×8 grid, 2 stars per row/column/region. Stars cannot touch (incl. diagonally).

const int n = 8;
const int starsPerLine = 2;

/// Returns true if placing a star at (r,c) has no adjacent star in [grid].
bool noAdjacent(List<List<bool>> grid, int r, int c) {
  for (int dr = -1; dr <= 1; dr++) {
    for (int dc = -1; dc <= 1; dc++) {
      if (dr == 0 && dc == 0) continue;
      final nr = r + dr;
      final nc = c + dc;
      if (nr >= 0 && nr < n && nc >= 0 && nc < n && grid[nr][nc]) {
        return false;
      }
    }
  }
  return true;
}

/// Check win: board stars (value 1) must match solution booleans exactly.
bool checkWin(List<List<int>> board, List<List<bool>> solution) {
  for (int r = 0; r < n; r++) {
    for (int c = 0; c < n; c++) {
      if (solution[r][c] != (board[r][c] == 1)) return false;
    }
  }
  return true;
}

/// Count stars in a row of the board.
int starsInRow(List<List<int>> board, int row) =>
    board[row].where((v) => v == 1).length;

/// Count stars in a column of the board.
int starsInCol(List<List<int>> board, int col) =>
    board.map((row) => row[col]).where((v) => v == 1).length;

/// Validate that the solution has exactly [starsPerLine] stars in every row and col.
bool solutionIsValid(List<List<bool>> solution) {
  for (int i = 0; i < n; i++) {
    final rowCount = solution[i].where((v) => v).length;
    if (rowCount != starsPerLine) return false;
    final colCount = List.generate(n, (r) => solution[r][i]).where((v) => v).length;
    if (colCount != starsPerLine) return false;
  }
  // No two stars adjacent
  for (int r = 0; r < n; r++) {
    for (int c = 0; c < n; c++) {
      if (!solution[r][c]) continue;
      for (int dr = -1; dr <= 1; dr++) {
        for (int dc = -1; dc <= 1; dc++) {
          if (dr == 0 && dc == 0) continue;
          final nr = r + dr, nc = c + dc;
          if (nr >= 0 && nr < n && nc >= 0 && nc < n && solution[nr][nc]) {
            return false;
          }
        }
      }
    }
  }
  return true;
}

void main() {
  group('Star Battle – noAdjacent', () {
    test('empty grid: no adjacency constraint triggered', () {
      final grid = List.generate(n, (_) => List.filled(n, false));
      expect(noAdjacent(grid, 3, 3), isTrue);
    });

    test('star at (0,0) blocks (1,1) diagonally', () {
      final grid = List.generate(n, (_) => List.filled(n, false));
      grid[0][0] = true;
      expect(noAdjacent(grid, 1, 1), isFalse);
    });

    test('star at (3,3) blocks all 8 neighbours', () {
      final grid = List.generate(n, (_) => List.filled(n, false));
      grid[3][3] = true;
      for (int dr = -1; dr <= 1; dr++) {
        for (int dc = -1; dc <= 1; dc++) {
          if (dr == 0 && dc == 0) continue;
          expect(noAdjacent(grid, 3 + dr, 3 + dc), isFalse);
        }
      }
    });

    test('star at (0,0) does not block (0,2)', () {
      final grid = List.generate(n, (_) => List.filled(n, false));
      grid[0][0] = true;
      expect(noAdjacent(grid, 0, 2), isTrue);
    });

    test('star at corner (7,7) blocks (6,6)', () {
      final grid = List.generate(n, (_) => List.filled(n, false));
      grid[7][7] = true;
      expect(noAdjacent(grid, 6, 6), isFalse);
    });
  });

  group('Star Battle – checkWin', () {
    test('all zeros board does not win when solution has stars', () {
      final solution = List.generate(n, (_) => List.filled(n, false));
      solution[0][0] = true;
      final board = List.generate(n, (_) => List.filled(n, 0));
      expect(checkWin(board, solution), isFalse);
    });

    test('board matching empty solution wins', () {
      final solution = List.generate(n, (_) => List.filled(n, false));
      final board = List.generate(n, (_) => List.filled(n, 0));
      expect(checkWin(board, solution), isTrue);
    });

    test('board with star at correct position wins', () {
      final solution = List.generate(n, (_) => List.filled(n, false));
      solution[2][5] = true;
      final board = List.generate(n, (_) => List.filled(n, 0));
      board[2][5] = 1;
      expect(checkWin(board, solution), isTrue);
    });

    test('board with star at wrong position does not win', () {
      final solution = List.generate(n, (_) => List.filled(n, false));
      solution[2][5] = true;
      final board = List.generate(n, (_) => List.filled(n, 0));
      board[2][4] = 1; // wrong col
      expect(checkWin(board, solution), isFalse);
    });

    test('board with X mark (value 2) at star position does not win', () {
      final solution = List.generate(n, (_) => List.filled(n, false));
      solution[1][1] = true;
      final board = List.generate(n, (_) => List.filled(n, 0));
      board[1][1] = 2; // X not star
      expect(checkWin(board, solution), isFalse);
    });
  });

  group('Star Battle – starsInRow / starsInCol', () {
    test('no stars in empty board row', () {
      final board = List.generate(n, (_) => List.filled(n, 0));
      expect(starsInRow(board, 0), 0);
    });

    test('counts stars correctly in row', () {
      final board = List.generate(n, (_) => List.filled(n, 0));
      board[0][1] = 1;
      board[0][5] = 1;
      expect(starsInRow(board, 0), 2);
    });

    test('X marks are not counted as stars', () {
      final board = List.generate(n, (_) => List.filled(n, 0));
      board[3][3] = 2; // X
      expect(starsInRow(board, 3), 0);
    });

    test('counts stars correctly in column', () {
      final board = List.generate(n, (_) => List.filled(n, 0));
      board[2][4] = 1;
      board[6][4] = 1;
      expect(starsInCol(board, 4), 2);
    });

    test('column with no stars returns 0', () {
      final board = List.generate(n, (_) => List.filled(n, 0));
      expect(starsInCol(board, 7), 0);
    });
  });
}
