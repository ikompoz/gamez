import 'package:flutter_test/flutter_test.dart';

// Re-implemented logic from game_21_crossword (Mini Crossword)

const int size = 5;

const List<List<String>> solution = [
  ['T', 'I', 'G', 'E', 'R'],
  ['I', 'N', 'L', 'E', 'T'],
  ['G', 'L', 'O', 'O', 'M'],
  ['E', 'B', 'E', 'R', 'B'],
  ['R', 'E', 'L', 'A', 'Y'],
];

const List<List<bool>> black = [
  [false, false, false, false, false],
  [false, false, false, false, false],
  [false, false, false, false, false],
  [false, false, false, false, false],
  [false, false, false, false, false],
];

// Count errors: filled non-black cells that don't match solution
int countErrors(List<List<String>> grid) {
  int errs = 0;
  for (int r = 0; r < size; r++) {
    for (int c = 0; c < size; c++) {
      if (!black[r][c] && grid[r][c].isNotEmpty && grid[r][c] != solution[r][c]) {
        errs++;
      }
    }
  }
  return errs;
}

// Check if puzzle is fully and correctly completed
bool isComplete(List<List<String>> grid) {
  for (int r = 0; r < size; r++) {
    for (int c = 0; c < size; c++) {
      if (!black[r][c] && grid[r][c] != solution[r][c]) return false;
    }
  }
  return true;
}

// Advance cursor in across direction
int advanceCol(int col) => col < size - 1 ? col + 1 : col;

// Retreat cursor in across direction
int retreatCol(int col) => col > 0 ? col - 1 : col;

// Advance cursor in down direction
int advanceRow(int row) => row < size - 1 ? row + 1 : row;

void main() {
  group('Crossword – countErrors', () {
    test('empty grid has zero errors', () {
      final grid = List.generate(size, (_) => List.filled(size, ''));
      expect(countErrors(grid), 0);
    });

    test('correct solution has zero errors', () {
      final grid = solution.map((r) => List<String>.from(r)).toList();
      expect(countErrors(grid), 0);
    });

    test('one wrong letter gives one error', () {
      final grid = solution.map((r) => List<String>.from(r)).toList();
      grid[0][0] = 'X'; // should be 'T'
      expect(countErrors(grid), 1);
    });

    test('multiple wrong letters counted correctly', () {
      final grid = solution.map((r) => List<String>.from(r)).toList();
      grid[0][0] = 'X';
      grid[1][1] = 'Z';
      expect(countErrors(grid), 2);
    });

    test('empty cell does not count as error', () {
      final grid = List.generate(size, (_) => List.filled(size, ''));
      grid[0][0] = 'X'; // one wrong
      expect(countErrors(grid), 1);
    });
  });

  group('Crossword – isComplete', () {
    test('empty grid is not complete', () {
      final grid = List.generate(size, (_) => List.filled(size, ''));
      expect(isComplete(grid), isFalse);
    });

    test('correct grid is complete', () {
      final grid = solution.map((r) => List<String>.from(r)).toList();
      expect(isComplete(grid), isTrue);
    });

    test('one wrong cell is not complete', () {
      final grid = solution.map((r) => List<String>.from(r)).toList();
      grid[4][4] = 'X'; // should be 'Y'
      expect(isComplete(grid), isFalse);
    });

    test('partially filled is not complete', () {
      final grid = List.generate(size, (_) => List.filled(size, ''));
      expect(isComplete(grid), isFalse);
    });
  });

  group('Crossword – cursor advance/retreat', () {
    test('advance col from 0 goes to 1', () {
      expect(advanceCol(0), 1);
    });

    test('advance col at last position stays', () {
      expect(advanceCol(size - 1), size - 1);
    });

    test('retreat col from 1 goes to 0', () {
      expect(retreatCol(1), 0);
    });

    test('retreat col at 0 stays at 0', () {
      expect(retreatCol(0), 0);
    });

    test('advance row from 0 goes to 1', () {
      expect(advanceRow(0), 1);
    });

    test('advance row at last position stays', () {
      expect(advanceRow(size - 1), size - 1);
    });
  });
}
