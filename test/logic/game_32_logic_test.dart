// Tests for Magic Square validation logic.
import 'package:flutter_test/flutter_test.dart';

int? magicSum(List<List<int>> grid) {
  // Returns the magic constant if grid is a valid magic square, else null.
  final n = grid.length;
  final target = grid[0].fold(0, (s, v) => s + v);

  // Check rows
  for (final row in grid) {
    if (row.fold(0, (s, v) => s + v) != target) return null;
  }
  // Check columns
  for (int c = 0; c < n; c++) {
    int sum = 0;
    for (int r = 0; r < n; r++) {
      sum += grid[r][c];
    }
    if (sum != target) return null;
  }
  // Check main diagonal
  int d1 = 0;
  for (int i = 0; i < n; i++) {
    d1 += grid[i][i];
  }
  if (d1 != target) return null;
  // Check anti-diagonal
  int d2 = 0;
  for (int i = 0; i < n; i++) {
    d2 += grid[i][n - 1 - i];
  }
  if (d2 != target) return null;

  return target;
}

bool usesDistinctValues(List<List<int>> grid) {
  final seen = <int>{};
  for (final row in grid) {
    for (final v in row) {
      if (!seen.add(v)) return false;
    }
  }
  return true;
}

void main() {
  group('Magic Square – magicSum', () {
    test('classic 3×3 magic square returns 15', () {
      final grid = [
        [2, 7, 6],
        [9, 5, 1],
        [4, 3, 8],
      ];
      expect(magicSum(grid), 15);
    });

    test('another valid 3×3 returns 15', () {
      final grid = [
        [8, 1, 6],
        [3, 5, 7],
        [4, 9, 2],
      ];
      expect(magicSum(grid), 15);
    });

    test('invalid grid returns null', () {
      final grid = [
        [1, 2, 3],
        [4, 5, 6],
        [7, 8, 9],
      ];
      expect(magicSum(grid), isNull);
    });

    test('grid with wrong diagonal returns null', () {
      final grid = [
        [2, 7, 6],
        [9, 5, 1],
        [4, 8, 3], // swapped last row to break diagonal
      ];
      expect(magicSum(grid), isNull);
    });
  });

  group('Magic Square – usesDistinctValues', () {
    test('magic square uses distinct values', () {
      final grid = [
        [2, 7, 6],
        [9, 5, 1],
        [4, 3, 8],
      ];
      expect(usesDistinctValues(grid), true);
    });

    test('grid with duplicate returns false', () {
      final grid = [
        [1, 1, 3],
        [4, 5, 6],
        [7, 8, 9],
      ];
      expect(usesDistinctValues(grid), false);
    });
  });
}
