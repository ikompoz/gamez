// Tests for Binary Puzzle validation logic.
import 'package:flutter_test/flutter_test.dart';

// Rules: equal 0s and 1s per row/col, no 3+ consecutive same value,
// no two identical rows, no two identical cols.

bool noThreeConsecutive(List<int?> line) {
  for (int i = 0; i < line.length - 2; i++) {
    final a = line[i], b = line[i + 1], c = line[i + 2];
    if (a != null && a == b && b == c) return false;
  }
  return true;
}

bool isBalanced(List<int?> line) {
  final zeros = line.where((v) => v == 0).length;
  final ones = line.where((v) => v == 1).length;
  return zeros == ones;
}

bool noIdenticalRows(List<List<int?>> grid) {
  final complete = grid.where((r) => r.every((v) => v != null)).toList();
  for (int i = 0; i < complete.length; i++) {
    for (int j = i + 1; j < complete.length; j++) {
      if (_listsEqual(complete[i], complete[j])) return false;
    }
  }
  return true;
}

bool _listsEqual(List<int?> a, List<int?> b) {
  if (a.length != b.length) return false;
  for (int i = 0; i < a.length; i++) {
    if (a[i] != b[i]) return false;
  }
  return true;
}

void main() {
  group('Binary Puzzle – noThreeConsecutive', () {
    test('valid row passes', () {
      expect(noThreeConsecutive([0, 1, 0, 1, 1, 0]), true);
    });

    test('three consecutive zeros fails', () {
      expect(noThreeConsecutive([0, 0, 0, 1, 1, 0]), false);
    });

    test('three consecutive ones fails', () {
      expect(noThreeConsecutive([1, 0, 1, 1, 1, 0]), false);
    });

    test('only two consecutive is fine', () {
      expect(noThreeConsecutive([0, 0, 1, 1, 0, 0]), true);
    });

    test('nulls are ignored', () {
      expect(noThreeConsecutive([0, null, 0, null, 0]), true);
    });
  });

  group('Binary Puzzle – isBalanced', () {
    test('equal zeros and ones', () {
      expect(isBalanced([0, 1, 0, 1, 1, 0]), true);
    });

    test('more ones than zeros', () {
      expect(isBalanced([1, 1, 1, 0, 1, 0]), false);
    });

    test('partial row (nulls) not balanced count', () {
      // Only counts actual values
      expect(isBalanced([0, 1, null, null]), true);
    });
  });

  group('Binary Puzzle – noIdenticalRows', () {
    test('unique rows passes', () {
      final grid = [
        [0, 1, 0, 1],
        [1, 0, 1, 0],
        [0, 1, 1, 0],
        [1, 0, 0, 1],
      ];
      expect(noIdenticalRows(grid), true);
    });

    test('duplicate rows fails', () {
      final grid = [
        [0, 1, 0, 1],
        [1, 0, 1, 0],
        [0, 1, 0, 1],
        [1, 0, 0, 1],
      ];
      expect(noIdenticalRows(grid), false);
    });

    test('incomplete rows are skipped', () {
      final grid = [
        [0, 1, null, null],
        [0, 1, null, null],
      ];
      // Neither row is complete, so no duplicate check applies
      expect(noIdenticalRows(grid), true);
    });
  });
}
