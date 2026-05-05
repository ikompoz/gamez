import 'package:flutter_test/flutter_test.dart';

// Re-implemented logic from game_20_word_search

const int gridSize = 10;

// Compute the set of cell indices on a straight horizontal or vertical line
// between startIdx and endIdx. Returns {startIdx} for diagonal input.
Set<int> cellsOnLine(int startIdx, int endIdx) {
  final sr = startIdx ~/ gridSize;
  final sc = startIdx % gridSize;
  final er = endIdx ~/ gridSize;
  final ec = endIdx % gridSize;
  final dr = er - sr;
  final dc = ec - sc;
  const isDiag = false;
  if (!isDiag && dr != 0 && dc != 0) return {startIdx};
  final steps = dr.abs() > dc.abs() ? dr.abs() : dc.abs();
  if (steps == 0) return {startIdx};
  final stepR = steps == 0 ? 0 : dr ~/ steps;
  final stepC = steps == 0 ? 0 : dc ~/ steps;
  final cells = <int>{};
  for (int i = 0; i <= steps; i++) {
    cells.add((sr + stepR * i) * gridSize + (sc + stepC * i));
  }
  return cells;
}

// Format seconds as MM:SS
String fmtTime(int s) =>
    '${(s ~/ 60).toString().padLeft(2, '0')}:${(s % 60).toString().padLeft(2, '0')}';

// Check whether a selection matches a word (forward or reverse)
bool selectionMatchesWord(Set<int> selected, List<List<String>> grid, String word) {
  final str = selected.map((c) => grid[c ~/ gridSize][c % gridSize]).join();
  final rev = str.split('').reversed.join();
  return str == word || rev == word;
}

// Check win: all words found
bool allWordsFound(List<bool> wordFound) => wordFound.every((f) => f);

void main() {
  group('WordSearch – cellsOnLine', () {
    test('single cell returns set with that cell', () {
      expect(cellsOnLine(0, 0), {0});
    });

    test('horizontal line left-to-right', () {
      // row 0, col 0 to col 3
      expect(cellsOnLine(0, 3), {0, 1, 2, 3});
    });

    test('horizontal line right-to-left', () {
      expect(cellsOnLine(3, 0), {0, 1, 2, 3});
    });

    test('vertical line top-to-bottom', () {
      // col 0, row 0 to row 2  => indices 0, 10, 20
      expect(cellsOnLine(0, 20), {0, 10, 20});
    });

    test('diagonal returns only start cell', () {
      // row 0 col 0 -> row 1 col 1 = idx 11: diagonal, should return {0}
      expect(cellsOnLine(0, 11), {0});
    });

    test('same row different columns gives correct count', () {
      // row 1 col 0 (idx 10) to row 1 col 4 (idx 14)
      expect(cellsOnLine(10, 14), {10, 11, 12, 13, 14});
    });
  });

  group('WordSearch – fmtTime', () {
    test('zero seconds', () {
      expect(fmtTime(0), '00:00');
    });

    test('59 seconds', () {
      expect(fmtTime(59), '00:59');
    });

    test('exactly one minute', () {
      expect(fmtTime(60), '01:00');
    });

    test('90 seconds', () {
      expect(fmtTime(90), '01:30');
    });

    test('large value', () {
      expect(fmtTime(3661), '61:01');
    });
  });

  group('WordSearch – selectionMatchesWord', () {
    // Build a small mock grid for testing
    final grid = List.generate(gridSize, (_) => List.filled(gridSize, ''));
    // Place "CAT" at row 0, cols 0-2
    grid[0][0] = 'C';
    grid[0][1] = 'A';
    grid[0][2] = 'T';

    test('forward match', () {
      expect(selectionMatchesWord({0, 1, 2}, grid, 'CAT'), isTrue);
    });

    test('reverse match', () {
      expect(selectionMatchesWord({2, 1, 0}, grid, 'CAT'), isTrue);
    });

    test('no match', () {
      expect(selectionMatchesWord({0, 1, 2}, grid, 'DOG'), isFalse);
    });

    test('partial match is false', () {
      expect(selectionMatchesWord({0, 1}, grid, 'CAT'), isFalse);
    });
  });

  group('WordSearch – allWordsFound', () {
    test('empty list is true', () {
      expect(allWordsFound([]), isTrue);
    });

    test('all true returns true', () {
      expect(allWordsFound([true, true, true]), isTrue);
    });

    test('one false returns false', () {
      expect(allWordsFound([true, false, true]), isFalse);
    });

    test('all false returns false', () {
      expect(allWordsFound([false, false]), isFalse);
    });
  });
}
