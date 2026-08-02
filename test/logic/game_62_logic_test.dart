import 'package:flutter_test/flutter_test.dart';

// Re-implemented logic from game_62_yin_yang/game_screen.dart


bool yinYangIsConnected(List<List<int>> grid, int color, int n) {
  int sr = -1, sc = -1;
  int count = 0;
  for (int r = 0; r < n; r++) {
    for (int c = 0; c < n; c++) {
      if (grid[r][c] == color) {
        count++;
        if (sr == -1) {
          sr = r;
          sc = c;
        }
      }
    }
  }
  if (count == 0) return true;
  final visited = List.generate(n, (_) => List.filled(n, false));
  final queue = [
    [sr, sc]
  ];
  visited[sr][sc] = true;
  int found = 1;
  while (queue.isNotEmpty) {
    final cur = queue.removeLast();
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
          visited[nr][nc] ||
          grid[nr][nc] != color) {
        continue;
      }
      visited[nr][nc] = true;
      found++;
      queue.add([nr, nc]);
    }
  }
  return found == count;
}

bool yinYangNoTwoByTwo(List<List<int>> grid, int n) {
  for (int r = 0; r < n - 1; r++) {
    for (int c = 0; c < n - 1; c++) {
      final v = grid[r][c];
      if (v >= 0 &&
          grid[r + 1][c] == v &&
          grid[r][c + 1] == v &&
          grid[r + 1][c + 1] == v) {
        return false;
      }
    }
  }
  return true;
}

bool yinYangIsValid(List<List<int>> grid, int n) =>
    yinYangIsConnected(grid, 0, n) &&
    yinYangIsConnected(grid, 1, n) &&
    yinYangNoTwoByTwo(grid, n);

/// Cycles a cell: -1 → 0 → 1 → -1
int yinYangCycleCell(int cur) => cur == -1 ? 0 : cur == 0 ? 1 : -1;

void main() {
  group('YinYang – yinYangIsConnected', () {
    test('all same color in a line is connected', () {
      final grid = [
        [0, 0, 0],
        [1, 1, 1],
        [0, 0, 0]
      ];
      expect(yinYangIsConnected(grid, 1, 3), isTrue);
    });

    test('two disconnected white cells returns false', () {
      final grid = [
        [0, 1, 0],
        [1, 1, 1],
        [0, 1, 0]
      ];
      // white (0) at corners: (0,0),(0,2),(2,0),(2,2) - not connected
      expect(yinYangIsConnected(grid, 0, 3), isFalse);
    });

    test('no cells of color returns true', () {
      final grid = [
        [1, 1],
        [1, 1]
      ];
      expect(yinYangIsConnected(grid, 0, 2), isTrue);
    });

    test('single cell is connected', () {
      final grid = [
        [0, 1],
        [1, 1]
      ];
      expect(yinYangIsConnected(grid, 0, 2), isTrue);
    });

    test('connected L-shape white cells', () {
      final grid = [
        [0, 0, 1],
        [0, 1, 1],
        [1, 1, 1]
      ];
      expect(yinYangIsConnected(grid, 0, 3), isTrue);
    });
  });

  group('YinYang – yinYangNoTwoByTwo', () {
    test('checkerboard has no 2x2 block', () {
      final grid = [
        [0, 1, 0],
        [1, 0, 1],
        [0, 1, 0]
      ];
      expect(yinYangNoTwoByTwo(grid, 3), isTrue);
    });

    test('all-same 2x2 block returns false', () {
      final grid = [
        [0, 0, 1],
        [0, 0, 1],
        [1, 1, 1]
      ];
      expect(yinYangNoTwoByTwo(grid, 3), isFalse);
    });

    test('all black 2x2 returns false', () {
      final grid = [
        [1, 1],
        [1, 1]
      ];
      expect(yinYangNoTwoByTwo(grid, 2), isFalse);
    });

    test('mixed 2x2 is fine', () {
      final grid = [
        [1, 0],
        [0, 1]
      ];
      expect(yinYangNoTwoByTwo(grid, 2), isTrue);
    });

    test('negative values ignored in 2x2 check', () {
      final grid = [
        [-1, -1],
        [-1, -1]
      ];
      // v=-1, not >= 0, so no violation
      expect(yinYangNoTwoByTwo(grid, 2), isTrue);
    });
  });

  group('YinYang – yinYangCycleCell', () {
    test('-1 becomes 0', () {
      expect(yinYangCycleCell(-1), equals(0));
    });

    test('0 becomes 1', () {
      expect(yinYangCycleCell(0), equals(1));
    });

    test('1 becomes -1', () {
      expect(yinYangCycleCell(1), equals(-1));
    });
  });

  group('YinYang – yinYangIsValid', () {
    test('valid checkerboard 2x2 is not valid (colors disconnected)', () {
      final grid = [
        [0, 1],
        [1, 0]
      ];
      // Each color is disconnected diagonally → false
      expect(yinYangIsValid(grid, 2), isFalse);
    });

    test('valid connected grid with no 2x2 block passes', () {
      final grid = [
        [0, 0, 1],
        [1, 0, 1],
        [1, 1, 1]
      ];
      // 0: (0,0),(0,1),(1,1) connected; 1: (0,2),(1,0),(1,2),(2,0),(2,1),(2,2) connected
      // No 2x2 block (row1-2 col0-1: 1,0,1,1 not all same)
      expect(yinYangIsValid(grid, 3), isTrue);
    });

    test('grid with 2x2 block fails', () {
      final grid = [
        [1, 1, 0],
        [1, 1, 0],
        [0, 0, 0]
      ];
      expect(yinYangIsValid(grid, 3), isFalse);
    });
  });
}
