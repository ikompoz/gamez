import 'package:flutter_test/flutter_test.dart';

// Re-implemented logic from game_63_dominosa/game_screen.dart

/// Returns max assigned id currently in the [domino] grid.
int dominosaNextId(List<List<int>> domino, int rows, int cols) {
  int maxId = -1;
  for (int r = 0; r < rows; r++) {
    for (int c = 0; c < cols; c++) {
      if (domino[r][c] > maxId) maxId = domino[r][c];
    }
  }
  return maxId + 1;
}

/// Returns true if [r1,c1] and [r2,c2] are orthogonally adjacent.
bool dominosaAreAdjacent(int r1, int c1, int r2, int c2) {
  return (r1 == r2 && (c1 - c2).abs() == 1) ||
      (c1 == c2 && (r1 - r2).abs() == 1);
}

/// Checks win: every cell assigned, each domino group has exactly 2 cells,
/// and all (min,max) value-pairs are unique.
bool dominosaCheckWin(
    List<List<int>> domino, List<List<int>> grid, int rows, int cols) {
  // All cells assigned
  for (int r = 0; r < rows; r++) {
    for (int c = 0; c < cols; c++) {
      if (domino[r][c] == -1) return false;
    }
  }
  // Group cells by domino id
  final groups = <int, List<List<int>>>{};
  for (int r = 0; r < rows; r++) {
    for (int c = 0; c < cols; c++) {
      groups.putIfAbsent(domino[r][c], () => []).add([r, c]);
    }
  }
  final used = <String>{};
  for (final cells in groups.values) {
    if (cells.length != 2) return false;
    final a = grid[cells[0][0]][cells[0][1]];
    final b = grid[cells[1][0]][cells[1][1]];
    final lo = a < b ? a : b;
    final hi = a < b ? b : a;
    final key = '$lo,$hi';
    if (used.contains(key)) return false;
    used.add(key);
  }
  return true;
}

/// Builds a list of all domino pairs (a,b) with a<=b, 0<=a<=b<=maxVal.
List<List<int>> dominosaBuildDominoes(int maxVal) {
  final result = <List<int>>[];
  for (int a = 0; a <= maxVal; a++) {
    for (int b = a; b <= maxVal; b++) {
      result.add([a, b]);
    }
  }
  return result;
}

void main() {
  group('Dominosa – dominosaBuildDominoes', () {
    test('maxVal=0 produces one domino [0,0]', () {
      final d = dominosaBuildDominoes(0);
      expect(d.length, equals(1));
      expect(d[0], equals([0, 0]));
    });

    test('maxVal=1 produces 3 dominoes', () {
      final d = dominosaBuildDominoes(1);
      expect(d.length, equals(3));
    });

    test('maxVal=4 produces 15 dominoes', () {
      final d = dominosaBuildDominoes(4);
      expect(d.length, equals(15));
    });

    test('all pairs have a <= b', () {
      final d = dominosaBuildDominoes(3);
      for (final pair in d) {
        expect(pair[0] <= pair[1], isTrue);
      }
    });

    test('maxVal=2 produces 6 dominoes', () {
      final d = dominosaBuildDominoes(2);
      expect(d.length, equals(6));
    });
  });

  group('Dominosa – dominosaNextId', () {
    test('all -1 returns 0', () {
      final domino = [
        [-1, -1],
        [-1, -1]
      ];
      expect(dominosaNextId(domino, 2, 2), equals(0));
    });

    test('max id 2 returns 3', () {
      final domino = [
        [0, 1],
        [2, 1]
      ];
      expect(dominosaNextId(domino, 2, 2), equals(3));
    });

    test('single cell with id 5 returns 6', () {
      final domino = [
        [5]
      ];
      expect(dominosaNextId(domino, 1, 1), equals(6));
    });
  });

  group('Dominosa – dominosaAreAdjacent', () {
    test('same row, adjacent cols is adjacent', () {
      expect(dominosaAreAdjacent(0, 0, 0, 1), isTrue);
    });

    test('same col, adjacent rows is adjacent', () {
      expect(dominosaAreAdjacent(1, 2, 2, 2), isTrue);
    });

    test('diagonal is not adjacent', () {
      expect(dominosaAreAdjacent(0, 0, 1, 1), isFalse);
    });

    test('same cell is not adjacent', () {
      expect(dominosaAreAdjacent(2, 3, 2, 3), isFalse);
    });

    test('two cols apart is not adjacent', () {
      expect(dominosaAreAdjacent(0, 0, 0, 2), isFalse);
    });
  });

  group('Dominosa – dominosaCheckWin', () {
    test('all unassigned returns false', () {
      final domino = [
        [-1, -1],
        [-1, -1]
      ];
      final grid = [
        [0, 1],
        [1, 0]
      ];
      expect(dominosaCheckWin(domino, grid, 2, 2), isFalse);
    });

    test('valid solution with unique pairs returns true', () {
      // 2x2 grid: domino 0 covers (0,0)+(0,1), domino 1 covers (1,0)+(1,1)
      final domino = [
        [0, 0],
        [1, 1]
      ];
      final grid = [
        [0, 1],
        [2, 3]
      ];
      expect(dominosaCheckWin(domino, grid, 2, 2), isTrue);
    });

    test('duplicate value pair returns false', () {
      final domino = [
        [0, 0],
        [1, 1]
      ];
      final grid = [
        [1, 2],
        [1, 2]
      ];
      // Both dominos have key "1,2"
      expect(dominosaCheckWin(domino, grid, 2, 2), isFalse);
    });

    test('group with 3 cells returns false', () {
      final domino = [
        [0, 0, 1],
        [0, 1, 1]
      ];
      final grid = [
        [0, 1, 2],
        [3, 4, 5]
      ];
      expect(dominosaCheckWin(domino, grid, 2, 3), isFalse);
    });
  });
}
