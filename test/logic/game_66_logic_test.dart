import 'package:flutter_test/flutter_test.dart';

// Re-implemented logic from game_66_mochikoro/game_screen.dart

bool mochikIsConnected(List<List<int>> grid, int value, int n) {
  int sr = -1, sc = -1, count = 0;
  for (int r = 0; r < n; r++) {
    for (int c = 0; c < n; c++) {
      if (grid[r][c] == value) {
        count++;
        if (sr == -1) {
          sr = r;
          sc = c;
        }
      }
    }
  }
  if (count == 0) return true;
  final vis = List.generate(n, (_) => List.filled(n, false));
  final q = [
    [sr, sc]
  ];
  vis[sr][sc] = true;
  int found = 1;
  while (q.isNotEmpty) {
    final cur = q.removeLast();
    for (final d in const [
      [-1, 0],
      [1, 0],
      [0, -1],
      [0, 1]
    ]) {
      final nr = cur[0] + d[0], nc = cur[1] + d[1];
      if (nr < 0 ||
          nr >= n ||
          nc < 0 ||
          nc >= n ||
          vis[nr][nc] ||
          grid[nr][nc] != value) {
        continue;
      }
      vis[nr][nc] = true;
      found++;
      q.add([nr, nc]);
    }
  }
  return found == count;
}

/// Returns true if no 2×2 block of all shaded (1) cells exists.
bool mochikNoTwoByTwoShaded(List<List<int>> board, int n) {
  for (int r = 0; r < n - 1; r++) {
    for (int c = 0; c < n - 1; c++) {
      if (board[r][c] == 1 &&
          board[r + 1][c] == 1 &&
          board[r][c + 1] == 1 &&
          board[r + 1][c + 1] == 1) {
        return false;
      }
    }
  }
  return true;
}

/// Returns true if [board] matches [solution] for all cells.
bool mochikBoardMatchesSolution(
    List<List<int>> board, List<List<int>> solution, int n) {
  for (int r = 0; r < n; r++) {
    for (int c = 0; c < n; c++) {
      if (board[r][c] != solution[r][c]) return false;
    }
  }
  return true;
}

/// Full win check: board fully assigned, matches solution,
/// shaded cells connected, no 2×2 shaded block.
bool mochikCheckWin(
    List<List<int>> board, List<List<int>> solution, int n) {
  for (int r = 0; r < n; r++) {
    for (int c = 0; c < n; c++) {
      if (board[r][c] == -1) return false;
    }
  }
  if (!mochikIsConnected(board, 1, n)) return false;
  if (!mochikNoTwoByTwoShaded(board, n)) return false;
  return mochikBoardMatchesSolution(board, solution, n);
}

/// Cycles cell: -1 → 1 (shaded) → 0 (white) → -1
int mochikCycleCell(int cur) => cur == -1 ? 1 : cur == 1 ? 0 : -1;

void main() {
  group('Mochikoro – mochikIsConnected', () {
    test('no shaded cells is trivially connected', () {
      final grid = [
        [0, 0],
        [0, 0]
      ];
      expect(mochikIsConnected(grid, 1, 2), isTrue);
    });

    test('all shaded connected in 2x2', () {
      final grid = [
        [1, 1],
        [1, 1]
      ];
      expect(mochikIsConnected(grid, 1, 2), isTrue);
    });

    test('two isolated shaded cells are not connected', () {
      final grid = [
        [1, 0, 1],
        [0, 0, 0],
        [0, 0, 0]
      ];
      expect(mochikIsConnected(grid, 1, 3), isFalse);
    });

    test('L-shaped shaded region is connected', () {
      final grid = [
        [1, 0, 0],
        [1, 0, 0],
        [1, 1, 0]
      ];
      expect(mochikIsConnected(grid, 1, 3), isTrue);
    });

    test('single shaded cell is connected', () {
      final grid = [
        [0, 1],
        [0, 0]
      ];
      expect(mochikIsConnected(grid, 1, 2), isTrue);
    });
  });

  group('Mochikoro – mochikNoTwoByTwoShaded', () {
    test('all white has no 2x2 shaded block', () {
      final board = [
        [0, 0, 0],
        [0, 0, 0],
        [0, 0, 0]
      ];
      expect(mochikNoTwoByTwoShaded(board, 3), isTrue);
    });

    test('2x2 block of shaded returns false', () {
      final board = [
        [1, 1, 0],
        [1, 1, 0],
        [0, 0, 0]
      ];
      expect(mochikNoTwoByTwoShaded(board, 3), isFalse);
    });

    test('diagonal shaded cells do not form 2x2', () {
      final board = [
        [1, 0, 1],
        [0, 1, 0],
        [1, 0, 1]
      ];
      expect(mochikNoTwoByTwoShaded(board, 3), isTrue);
    });

    test('3 of 4 in 2x2 block is fine', () {
      final board = [
        [1, 1],
        [1, 0]
      ];
      expect(mochikNoTwoByTwoShaded(board, 2), isTrue);
    });
  });

  group('Mochikoro – mochikCycleCell', () {
    test('-1 becomes 1', () {
      expect(mochikCycleCell(-1), equals(1));
    });

    test('1 becomes 0', () {
      expect(mochikCycleCell(1), equals(0));
    });

    test('0 becomes -1', () {
      expect(mochikCycleCell(0), equals(-1));
    });
  });

  group('Mochikoro – mochikCheckWin', () {
    test('incomplete board returns false', () {
      final board = [
        [-1, 1],
        [1, 1]
      ];
      final solution = [
        [0, 1],
        [1, 1]
      ];
      expect(mochikCheckWin(board, solution, 2), isFalse);
    });

    test('board not matching solution returns false', () {
      final board = [
        [0, 1],
        [1, 0]
      ];
      final solution = [
        [1, 1],
        [1, 0]
      ];
      expect(mochikCheckWin(board, solution, 2), isFalse);
    });

    test('valid matching board with connected shaded passes', () {
      final board = [
        [1, 1, 0],
        [0, 1, 0],
        [0, 0, 0]
      ];
      final solution = [
        [1, 1, 0],
        [0, 1, 0],
        [0, 0, 0]
      ];
      expect(mochikCheckWin(board, solution, 3), isTrue);
    });

    test('board with 2x2 shaded block fails even if matching solution', () {
      final board = [
        [1, 1, 0],
        [1, 1, 0],
        [0, 0, 0]
      ];
      final solution = [
        [1, 1, 0],
        [1, 1, 0],
        [0, 0, 0]
      ];
      expect(mochikCheckWin(board, solution, 3), isFalse);
    });
  });
}
