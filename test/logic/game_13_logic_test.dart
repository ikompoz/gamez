import 'package:flutter_test/flutter_test.dart';

// ---------------------------------------------------------------------------
// Re-implemented core logic from game_13_flow_free
// ---------------------------------------------------------------------------

/// Returns true when cells [a] and [b] are orthogonally adjacent.
bool adjacent(List<int> a, List<int> b) {
  return (a[0] == b[0] && (a[1] - b[1]).abs() == 1) ||
      (a[1] == b[1] && (a[0] - b[0]).abs() == 1);
}

/// Returns the color index of the endpoint at (r, c) for the given puzzle,
/// or null if there is no endpoint there.
/// puzzle is a flat list of [row, col] pairs: index i*2 = start, i*2+1 = end.
int? dotColorAt(List<List<int>> puzzle, int numColors, int r, int c) {
  for (int i = 0; i < numColors; i++) {
    final start = puzzle[i * 2];
    final end = puzzle[i * 2 + 1];
    if ((start[0] == r && start[1] == c) || (end[0] == r && end[1] == c)) {
      return i;
    }
  }
  return null;
}

/// Checks win condition: all paths have >= 2 cells AND every grid cell is
/// filled (non-null). Returns true when won.
bool checkWin(
  int gridSize,
  int numColors,
  List<List<int?>> cellColor,
  List<List<List<int>>> paths,
) {
  for (int i = 0; i < numColors; i++) {
    if (paths[i].length < 2) return false;
  }
  for (int r = 0; r < gridSize; r++) {
    for (int c = 0; c < gridSize; c++) {
      if (cellColor[r][c] == null) return false;
    }
  }
  return true;
}

/// Updates best score: returns newScore when bestScore is 0 or newScore <
/// bestScore, otherwise returns bestScore unchanged.
int updateBest(int bestScore, int newScore) {
  if (bestScore == 0 || newScore < bestScore) return newScore;
  return bestScore;
}

// ---------------------------------------------------------------------------
void main() {
  // -------------------------------------------------------------------------
  group('FlowFree – adjacent', () {
    test('same row, columns differ by 1 → true', () {
      expect(adjacent([0, 0], [0, 1]), isTrue);
    });

    test('same column, rows differ by 1 → true', () {
      expect(adjacent([2, 3], [3, 3]), isTrue);
    });

    test('diagonal → false', () {
      expect(adjacent([0, 0], [1, 1]), isFalse);
    });

    test('same cell → false', () {
      expect(adjacent([1, 1], [1, 1]), isFalse);
    });

    test('columns differ by 2 → false', () {
      expect(adjacent([0, 0], [0, 2]), isFalse);
    });

    test('rows differ by 2 → false', () {
      expect(adjacent([0, 0], [2, 0]), isFalse);
    });
  });

  // -------------------------------------------------------------------------
  group('FlowFree – dotColorAt', () {
    // Puzzle: color 0 at (0,0)↔(0,5), color 1 at (1,0)↔(3,4)
    final puzzle = [
      [0, 0], [0, 5],
      [1, 0], [3, 4],
    ];

    test('start of color 0 returns 0', () {
      expect(dotColorAt(puzzle, 2, 0, 0), equals(0));
    });

    test('end of color 0 returns 0', () {
      expect(dotColorAt(puzzle, 2, 0, 5), equals(0));
    });

    test('start of color 1 returns 1', () {
      expect(dotColorAt(puzzle, 2, 1, 0), equals(1));
    });

    test('non-endpoint cell returns null', () {
      expect(dotColorAt(puzzle, 2, 2, 2), isNull);
    });

    test('end of color 1 returns 1', () {
      expect(dotColorAt(puzzle, 2, 3, 4), equals(1));
    });
  });

  // -------------------------------------------------------------------------
  group('FlowFree – checkWin', () {
    const gridSize = 2;
    const numColors = 2;

    List<List<int?>> fullGrid() => [
          [0, 1],
          [0, 1],
        ];

    List<List<int?>> partialGrid() => [
          [0, null],
          [0, 1],
        ];

    test('all paths ≥ 2 cells and grid full → true', () {
      final paths = [
        [[0, 0], [1, 0]],
        [[0, 1], [1, 1]],
      ];
      expect(checkWin(gridSize, numColors, fullGrid(), paths), isTrue);
    });

    test('one path has 1 cell → false', () {
      final paths = [
        [[0, 0]],
        [[0, 1], [1, 1]],
      ];
      expect(checkWin(gridSize, numColors, fullGrid(), paths), isFalse);
    });

    test('one path is empty → false', () {
      final paths = [
        <List<int>>[],
        [[0, 1], [1, 1]],
      ];
      expect(checkWin(gridSize, numColors, fullGrid(), paths), isFalse);
    });

    test('grid has null cell → false even if all paths filled', () {
      final paths = [
        [[0, 0], [1, 0]],
        [[0, 1], [1, 1]],
      ];
      expect(checkWin(gridSize, numColors, partialGrid(), paths), isFalse);
    });
  });

  // -------------------------------------------------------------------------
  group('FlowFree – updateBest', () {
    test('bestScore 0 (unset) → adopt new score', () {
      expect(updateBest(0, 7), equals(7));
    });

    test('new score lower → replace', () {
      expect(updateBest(10, 7), equals(7));
    });

    test('new score higher → keep old', () {
      expect(updateBest(5, 8), equals(5));
    });

    test('new score equal → keep old', () {
      expect(updateBest(5, 5), equals(5));
    });

    test('large improvement', () {
      expect(updateBest(100, 3), equals(3));
    });
  });
}
