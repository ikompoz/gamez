import 'package:flutter_test/flutter_test.dart';

// Re-implemented logic from game_65_creek/game_screen.dart

bool creekIsConnected(List<List<int>> grid, int value, int n) {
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

/// Counts how many of the 4 cells adjacent to corner (r, c) in [grid] are shaded (value 1).
/// Cells are at (r+dr, c+dc) for dr,dc in {-1, 0}.
int creekCornerCount(List<List<int>> board, int r, int c, int n) {
  int count = 0;
  for (final dr in [-1, 0]) {
    for (final dc in [-1, 0]) {
      final cr = r + dr, cc = c + dc;
      if (cr >= 0 && cr < n && cc >= 0 && cc < n && board[cr][cc] == 1) count++;
    }
  }
  return count;
}

/// Returns true if [board] satisfies all given corner clues and the unshaded cells are connected.
bool creekCheckWin(
    List<List<int>> board, List<List<int>> clues, int n) {
  // All cells must be assigned (no -1)
  for (int r = 0; r < n; r++) {
    for (int c = 0; c < n; c++) {
      if (board[r][c] == -1) return false;
    }
  }
  // Check clues
  for (int r = 0; r <= n; r++) {
    for (int c = 0; c <= n; c++) {
      if (clues[r][c] == -1) continue;
      if (creekCornerCount(board, r, c, n) != clues[r][c]) return false;
    }
  }
  // Unshaded (0) cells must be connected
  return creekIsConnected(board, 0, n);
}

/// Cycles cell state: -1 → 1 (shaded) → 0 (unshaded) → -1
int creekCycleCell(int cur) => cur == -1 ? 1 : cur == 1 ? 0 : -1;

void main() {
  group('Creek – creekIsConnected', () {
    test('empty grid with no target cells is connected', () {
      final grid = [
        [1, 1],
        [1, 1]
      ];
      expect(creekIsConnected(grid, 0, 2), isTrue);
    });

    test('all target cells connected in a row', () {
      final grid = [
        [0, 0, 0],
        [1, 1, 1],
        [1, 1, 1]
      ];
      expect(creekIsConnected(grid, 0, 3), isTrue);
    });

    test('disconnected target cells return false', () {
      final grid = [
        [0, 1, 0],
        [1, 1, 1],
        [0, 1, 0]
      ];
      // 0 at (0,0), (0,2), (2,0), (2,2) — disconnected
      expect(creekIsConnected(grid, 0, 3), isFalse);
    });

    test('single unshaded cell is connected', () {
      final grid = [
        [1, 0],
        [1, 1]
      ];
      expect(creekIsConnected(grid, 0, 2), isTrue);
    });

    test('L-shaped unshaded region is connected', () {
      final grid = [
        [0, 0, 1],
        [0, 1, 1],
        [1, 1, 1]
      ];
      expect(creekIsConnected(grid, 0, 3), isTrue);
    });
  });

  group('Creek – creekCornerCount', () {
    test('corner (0,0) sees only cell (0,0) via dr=0,dc=0 when in bounds', () {
      // dr=-1 → r=-1 out, dc=-1 → c=-1 out; only dr=0,dc=0 → (0,0)
      final board = [
        [1, 0],
        [0, 0]
      ];
      expect(creekCornerCount(board, 0, 0, 2), equals(1));
    });

    test('interior corner counts adjacent shaded cells', () {
      final board = [
        [1, 1],
        [1, 0]
      ];
      // corner (1,1): cells (0,0),(0,1),(1,0),(1,1) = shaded: (0,0),(0,1),(1,0)=3
      expect(creekCornerCount(board, 1, 1, 2), equals(3));
    });

    test('corner with all 4 adjacent shaded returns 4', () {
      final board = [
        [1, 1],
        [1, 1]
      ];
      expect(creekCornerCount(board, 1, 1, 2), equals(4));
    });

    test('corner with no adjacent shaded returns 0', () {
      final board = [
        [0, 0],
        [0, 0]
      ];
      expect(creekCornerCount(board, 1, 1, 2), equals(0));
    });
  });

  group('Creek – creekCycleCell', () {
    test('-1 becomes 1 (shaded)', () {
      expect(creekCycleCell(-1), equals(1));
    });

    test('1 becomes 0 (unshaded)', () {
      expect(creekCycleCell(1), equals(0));
    });

    test('0 becomes -1 (empty)', () {
      expect(creekCycleCell(0), equals(-1));
    });
  });

  group('Creek – creekCheckWin', () {
    test('incomplete board returns false', () {
      final board = [
        [-1, 0],
        [0, 0]
      ];
      final clues = List.generate(3, (_) => List.filled(3, -1));
      expect(creekCheckWin(board, clues, 2), isFalse);
    });

    test('clue violated returns false', () {
      final board = [
        [1, 0],
        [0, 0]
      ];
      final clues = List.generate(3, (_) => List.filled(3, -1));
      clues[1][1] = 4; // expects 4 shaded but only 1
      expect(creekCheckWin(board, clues, 2), isFalse);
    });

    test('valid board with satisfied clues passes', () {
      final board = [
        [1, 0, 0],
        [0, 0, 0],
        [0, 0, 0]
      ];
      final clues = List.generate(4, (_) => List.filled(4, -1));
      clues[1][1] = 1; // corner(1,1): cells (0,0)=1,(0,1)=0,(1,0)=0,(1,1)=0 → 1
      expect(creekCheckWin(board, clues, 3), isTrue);
    });

    test('disconnected unshaded cells fails even with valid clues', () {
      final board = [
        [0, 1, 0],
        [1, 1, 1],
        [0, 1, 0]
      ];
      final clues = List.generate(4, (_) => List.filled(4, -1));
      expect(creekCheckWin(board, clues, 3), isFalse);
    });
  });
}
