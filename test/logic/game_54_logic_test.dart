// Tests for Binairo (6×6 binary grid) validation logic.
import 'package:flutter_test/flutter_test.dart';

bool noThreeConsecutiveInLine(List<int?> line) {
  for (int i = 0; i < line.length - 2; i++) {
    final a = line[i], b = line[i + 1], c = line[i + 2];
    if (a != null && a == b && b == c) return false;
  }
  return true;
}

bool isBalanced(List<int?> line) {
  final zeros = line.where((v) => v == 0).length;
  final ones  = line.where((v) => v == 1).length;
  return zeros == ones;
}

bool noIdenticalCompletedLines(List<List<int?>> lines) {
  final complete = lines.where((l) => l.every((v) => v != null)).toList();
  for (int i = 0; i < complete.length; i++) {
    for (int j = i + 1; j < complete.length; j++) {
      if (_eq(complete[i], complete[j])) return false;
    }
  }
  return true;
}

bool _eq(List<int?> a, List<int?> b) {
  for (int i = 0; i < a.length; i++) {
    if (a[i] != b[i]) return false;
  }
  return true;
}

bool isSolved(List<List<int?>> grid) {
  final n = grid.length;
  for (int r = 0; r < n; r++) {
    if (!noThreeConsecutiveInLine(grid[r])) return false;
    if (!isBalanced(grid[r])) return false;
  }
  final cols = List.generate(n, (c) => List.generate(n, (r) => grid[r][c]));
  for (final col in cols) {
    if (!noThreeConsecutiveInLine(col)) return false;
    if (!isBalanced(col)) return false;
  }
  if (!noIdenticalCompletedLines(grid)) return false;
  if (!noIdenticalCompletedLines(cols)) return false;
  return true;
}

void main() {
  group('Binairo – noThreeConsecutiveInLine', () {
    test('valid alternating row', () {
      expect(noThreeConsecutiveInLine([0, 1, 0, 1, 0, 1]), true);
    });

    test('three zeros fails', () {
      expect(noThreeConsecutiveInLine([0, 0, 0, 1, 1, 0]), false);
    });

    test('three ones fails', () {
      expect(noThreeConsecutiveInLine([1, 0, 1, 1, 1, 0]), false);
    });

    test('nulls are ignored', () {
      expect(noThreeConsecutiveInLine([null, null, 1, 1, 0, 0]), true);
    });
  });

  group('Binairo – isBalanced', () {
    test('3 zeros 3 ones passes', () {
      expect(isBalanced([0, 1, 0, 1, 1, 0]), true);
    });

    test('unequal fails', () {
      expect(isBalanced([0, 0, 0, 1, 1, 0]), false);
    });
  });

  group('Binairo – isSolved', () {
    test('valid complete 6×6 grid', () {
      // Rows: each has 3 zeros + 3 ones, no three consecutive same.
      // Columns: each has 3 zeros + 3 ones, no three consecutive same.
      // No two identical rows or columns.
      final grid = <List<int?>>[
        [1, 1, 0, 1, 0, 0],
        [1, 0, 1, 1, 0, 0],
        [0, 1, 0, 0, 1, 1],
        [1, 1, 0, 0, 1, 0],
        [0, 0, 1, 1, 0, 1],
        [0, 0, 1, 0, 1, 1],
      ];
      expect(isSolved(grid), true);
    });

    test('grid with three consecutive fails', () {
      final grid = <List<int?>>[
        [0, 0, 0, 1, 1, 0],
        [1, 1, 0, 1, 0, 0],
        [0, 0, 1, 0, 1, 1],
        [1, 0, 1, 1, 0, 0],
        [0, 1, 1, 0, 0, 1],
        [1, 0, 0, 1, 1, 0],
      ];
      expect(isSolved(grid), false);
    });
  });
}
