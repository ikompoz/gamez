// Tests for Suguru puzzle logic.
import 'package:flutter_test/flutter_test.dart';

// No two adjacent cells (including diagonally) may share the same digit.
bool noAdjacentSame(List<List<int>> sol, int r, int c, int v, int n) {
  for (int dr = -1; dr <= 1; dr++) {
    for (int dc = -1; dc <= 1; dc++) {
      if (dr == 0 && dc == 0) continue;
      final nr = r + dr, nc = c + dc;
      if (nr >= 0 && nr < n && nc >= 0 && nc < n && sol[nr][nc] == v) return false;
    }
  }
  return true;
}

// Each region of size K must contain exactly 1..K with no repeats.
bool regionValid(List<int> vals, int size) {
  if (vals.length != size) return false;
  final sorted = List.of(vals)..sort();
  for (int i = 0; i < size; i++) {
    if (sorted[i] != i + 1) return false;
  }
  return true;
}

bool boardComplete(List<List<int>> board, List<List<int>> solution, int n) {
  for (int r = 0; r < n; r++) {
    for (int c = 0; c < n; c++) {
      if (board[r][c] != solution[r][c]) return false;
    }
  }
  return true;
}

void main() {
  group('Suguru – noAdjacentSame', () {
    test('empty grid always passes', () {
      final sol = List.generate(4, (_) => List.filled(4, 0));
      expect(noAdjacentSame(sol, 1, 1, 3, 4), true);
    });

    test('diagonal neighbour with same value blocks placement', () {
      final sol = List.generate(3, (_) => List.filled(3, 0));
      sol[0][0] = 2;
      expect(noAdjacentSame(sol, 1, 1, 2, 3), false);
    });

    test('orthogonal neighbour with same value blocks', () {
      final sol = List.generate(3, (_) => List.filled(3, 0));
      sol[1][0] = 1;
      expect(noAdjacentSame(sol, 1, 1, 1, 3), false);
    });

    test('non-adjacent same value is fine', () {
      final sol = List.generate(4, (_) => List.filled(4, 0));
      sol[0][0] = 2;
      expect(noAdjacentSame(sol, 3, 3, 2, 4), true);
    });
  });

  group('Suguru – regionValid', () {
    test('region of size 3 with [1,2,3] is valid', () {
      expect(regionValid([3, 1, 2], 3), true);
    });

    test('region with repeat is invalid', () {
      expect(regionValid([1, 1, 2], 3), false);
    });

    test('region with wrong numbers is invalid', () {
      expect(regionValid([0, 1, 2], 3), false);
    });

    test('size 1 region with [1] is valid', () {
      expect(regionValid([1], 1), true);
    });

    test('size mismatch is invalid', () {
      expect(regionValid([1, 2], 3), false);
    });
  });

  group('Suguru – boardComplete', () {
    test('matching boards complete', () {
      final sol = [[1, 2], [2, 1]];
      expect(boardComplete([[1, 2], [2, 1]], sol, 2), true);
    });

    test('partial board not complete', () {
      final sol = [[1, 2], [2, 1]];
      expect(boardComplete([[1, 0], [2, 1]], sol, 2), false);
    });
  });
}
