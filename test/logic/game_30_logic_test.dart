import 'package:flutter_test/flutter_test.dart';

// --- Re-implemented logic ---

const int n = 4;

// The fixed solution grid
const List<List<int>> solution = [
  [2, 1, 4, 3],
  [3, 4, 1, 2],
  [4, 3, 2, 1],
  [1, 2, 3, 4],
];

// Returns true when the grid exactly matches the solution.
bool checkWin(List<List<int?>> grid) {
  for (int r = 0; r < n; r++) {
    for (int c = 0; c < n; c++) {
      if (grid[r][c] != solution[r][c]) return false;
    }
  }
  return true;
}

// Returns true when a value is wrong (non-null and does not match solution).
bool isCellWrong(int? value, int row, int col) {
  return value != null && value != solution[row][col];
}

// Returns the top-left cell of a cage: lowest row, then leftmost col in that row.
(int, int) cageTopLeft(List<(int, int)> cells) {
  final minR = cells.map((e) => e.$1).reduce((a, b) => a < b ? a : b);
  final topCells = cells.where((e) => e.$1 == minR).toList();
  final minC = topCells.map((e) => e.$2).reduce((a, b) => a < b ? a : b);
  return (minR, minC);
}

// Validates that each row contains digits 1-4 with no repeats (ignores nulls).
bool rowValid(List<int?> row) {
  final seen = <int>{};
  for (final v in row) {
    if (v == null) continue;
    if (seen.contains(v)) return false;
    seen.add(v);
  }
  return true;
}

void main() {
  group('KenKen – checkWin', () {
    test('empty grid is not a win', () {
      final grid = List.generate(n, (_) => List<int?>.filled(n, null));
      expect(checkWin(grid), false);
    });

    test('exactly correct grid is a win', () {
      final grid = solution.map((r) => r.map<int?>((v) => v).toList()).toList();
      expect(checkWin(grid), true);
    });

    test('one wrong cell is not a win', () {
      final grid = solution.map((r) => r.map<int?>((v) => v).toList()).toList();
      grid[0][0] = 99;
      expect(checkWin(grid), false);
    });

    test('null cell is not a win', () {
      final grid = solution.map((r) => r.map<int?>((v) => v).toList()).toList();
      grid[2][3] = null;
      expect(checkWin(grid), false);
    });

    test('all rows wrong is not a win', () {
      final grid = List.generate(n, (_) => List<int?>.filled(n, 1));
      expect(checkWin(grid), false);
    });
  });

  group('KenKen – isCellWrong', () {
    test('null value is never wrong', () {
      expect(isCellWrong(null, 0, 0), false);
    });

    test('correct value is not wrong', () {
      // solution[0][0] == 2
      expect(isCellWrong(2, 0, 0), false);
    });

    test('incorrect non-null value is wrong', () {
      // solution[0][0] == 2, so 3 is wrong
      expect(isCellWrong(3, 0, 0), true);
    });

    test('correct value at another position', () {
      // solution[3][3] == 4
      expect(isCellWrong(4, 3, 3), false);
    });

    test('wrong value at last cell', () {
      expect(isCellWrong(1, 3, 3), true);
    });
  });

  group('KenKen – cageTopLeft', () {
    test('single-cell cage returns that cell', () {
      expect(cageTopLeft([(1, 1)]), (1, 1));
    });

    test('vertical cage: top cell is top-left', () {
      // (0,2) and (1,2) → top-left is (0,2)
      expect(cageTopLeft([(0, 2), (1, 2)]), (0, 2));
    });

    test('horizontal cage: leftmost is top-left', () {
      // (3,0) and (3,1) → top-left is (3,0)
      expect(cageTopLeft([(3, 0), (3, 1)]), (3, 0));
    });

    test('multi-row cage picks smallest row then smallest col', () {
      // (1,0) and (2,0) → (1,0)
      expect(cageTopLeft([(2, 0), (1, 0)]), (1, 0));
    });

    test('two cells same row returns leftmost', () {
      expect(cageTopLeft([(2, 1), (2, 2)]), (2, 1));
    });
  });

  group('KenKen – rowValid', () {
    test('empty row is valid', () {
      expect(rowValid([null, null, null, null]), true);
    });

    test('all four distinct digits is valid', () {
      expect(rowValid([1, 2, 3, 4]), true);
    });

    test('duplicate digit is invalid', () {
      expect(rowValid([1, 2, 2, 4]), false);
    });

    test('row with nulls and no repeats is valid', () {
      expect(rowValid([1, null, 3, null]), true);
    });

    test('row with null and repeated non-null is invalid', () {
      expect(rowValid([1, null, 1, null]), false);
    });
  });
}
