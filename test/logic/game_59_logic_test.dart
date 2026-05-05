// Tests for Calcudoku (KenKen) logic.
import 'package:flutter_test/flutter_test.dart';

bool canPlace(List<List<int>> g, int r, int c, int v, int n) {
  for (int i = 0; i < n; i++) {
    if (g[r][i] == v || g[i][c] == v) return false;
  }
  return true;
}

int? computeTarget(List<int> vals, String op) {
  switch (op) {
    case '+': return vals.reduce((a, b) => a + b);
    case '*': return vals.reduce((a, b) => a * b);
    case '-':
      if (vals.length != 2) return null;
      return (vals[0] - vals[1]).abs();
    case '/':
      if (vals.length != 2) return null;
      final a = vals[0] > vals[1] ? vals[0] : vals[1];
      final b = vals[0] > vals[1] ? vals[1] : vals[0];
      if (b == 0 || a % b != 0) return null;
      return a ~/ b;
    default: return null;
  }
}

bool cageSatisfied(List<int> vals, int target, String op) {
  final result = computeTarget(vals, op);
  return result == target;
}

void main() {
  group('Calcudoku – canPlace', () {
    test('can place in empty grid', () {
      final g = List.generate(4, (_) => List.filled(4, 0));
      expect(canPlace(g, 0, 0, 1, 4), true);
    });

    test('blocked by row conflict', () {
      final g = List.generate(4, (_) => List.filled(4, 0));
      g[2][3] = 3;
      expect(canPlace(g, 2, 0, 3, 4), false);
    });

    test('blocked by column conflict', () {
      final g = List.generate(4, (_) => List.filled(4, 0));
      g[3][1] = 2;
      expect(canPlace(g, 0, 1, 2, 4), false);
    });
  });

  group('Calcudoku – computeTarget', () {
    test('addition', () {
      expect(computeTarget([2, 3, 4], '+'), 9);
    });

    test('multiplication', () {
      expect(computeTarget([2, 3], '*'), 6);
    });

    test('subtraction (absolute)', () {
      expect(computeTarget([5, 2], '-'), 3);
      expect(computeTarget([2, 5], '-'), 3);
    });

    test('division', () {
      expect(computeTarget([6, 2], '/'), 3);
      expect(computeTarget([2, 6], '/'), 3);
    });

    test('division with non-divisible returns null', () {
      expect(computeTarget([5, 2], '/'), null);
    });

    test('subtraction with more than 2 values returns null', () {
      expect(computeTarget([1, 2, 3], '-'), null);
    });
  });

  group('Calcudoku – cageSatisfied', () {
    test('sum cage satisfied', () {
      expect(cageSatisfied([3, 4], 7, '+'), true);
    });

    test('sum cage not satisfied', () {
      expect(cageSatisfied([3, 4], 8, '+'), false);
    });

    test('product cage satisfied', () {
      expect(cageSatisfied([2, 3], 6, '*'), true);
    });

    test('division cage satisfied', () {
      expect(cageSatisfied([4, 2], 2, '/'), true);
    });
  });
}
