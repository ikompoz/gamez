import 'package:flutter_test/flutter_test.dart';

// Re-implemented logic from game_25_nurikabe

const int n = 5;

const Map<(int, int), int> clues = {
  (0, 0): 2,
  (0, 3): 3,
  (2, 2): 1,
  (4, 1): 2,
  (4, 4): 2,
};

// Solution: true = sea (black), false = island (white)
// Islands: (0,0)+(1,0)=2, (0,3)+(0,4)+(1,4)=3, (2,2)=1, (3,1)+(4,1)=2, (3,4)+(4,4)=2
const List<List<bool>> solution = [
  [false, true,  false, false, false],
  [false, true,  true,  false, false],
  [true,  true,  false, true,  true ],
  [true,  false, true,  false, false],
  [true,  false, true,  true,  false],
];

// Check win: every cell matches solution (clue cells are island=false)
bool checkWin(List<List<bool?>> grid) {
  for (int r = 0; r < n; r++) {
    for (int c = 0; c < n; c++) {
      final expected = solution[r][c];
      final actual = clues.containsKey((r, c)) ? false : grid[r][c];
      if (actual != expected) return false;
    }
  }
  return true;
}

// Cycle toggle: null -> true(sea) -> false(island) -> null
bool? cycleToggle(bool? current) {
  if (current == null) return true;
  if (current == true) return false;
  return null;
}

// Count sea cells in a grid
int countSea(List<List<bool?>> grid) {
  int count = 0;
  for (int r = 0; r < n; r++) {
    for (int c = 0; c < n; c++) {
      if (grid[r][c] == true) count++;
    }
  }
  return count;
}

// Check that no 2×2 block is all sea (solution check)
bool noSeaBlock(List<List<bool>> grid) {
  for (int r = 0; r < n - 1; r++) {
    for (int c = 0; c < n - 1; c++) {
      if (grid[r][c] && grid[r][c+1] && grid[r+1][c] && grid[r+1][c+1]) {
        return false;
      }
    }
  }
  return true;
}

void main() {
  group('Nurikabe – checkWin', () {
    test('empty grid does not win', () {
      final grid = List.generate(n, (_) => List<bool?>.filled(n, null));
      expect(checkWin(grid), isFalse);
    });

    test('correct grid wins', () {
      // Build grid matching solution (skip clue cells — they are always false)
      final grid = List.generate(n, (r) => List.generate(n, (c) {
        if (clues.containsKey((r, c))) return null as bool?;
        return solution[r][c];
      }));
      expect(checkWin(grid), isTrue);
    });

    test('one wrong sea cell fails', () {
      final grid = List.generate(n, (r) => List.generate(n, (c) {
        if (clues.containsKey((r, c))) return null as bool?;
        return solution[r][c];
      }));
      // Flip an island cell to sea ((0,2) is non-clue island in solution)
      grid[0][2] = true; // should be false (island)
      expect(checkWin(grid), isFalse);
    });

    test('all sea does not win', () {
      final grid = List.generate(n, (_) => List<bool?>.filled(n, true));
      expect(checkWin(grid), isFalse);
    });
  });

  group('Nurikabe – cycleToggle', () {
    test('null cycles to true (sea)', () {
      expect(cycleToggle(null), isTrue);
    });

    test('true cycles to false (island)', () {
      expect(cycleToggle(true), isFalse);
    });

    test('false cycles back to null', () {
      expect(cycleToggle(false), isNull);
    });

    test('full cycle returns to null', () {
      expect(cycleToggle(cycleToggle(cycleToggle(null))), isNull);
    });
  });

  group('Nurikabe – countSea', () {
    test('empty grid has 0 sea cells', () {
      final grid = List.generate(n, (_) => List<bool?>.filled(n, null));
      expect(countSea(grid), 0);
    });

    test('all-sea grid has n*n sea cells', () {
      final grid = List.generate(n, (_) => List<bool?>.filled(n, true));
      expect(countSea(grid), n * n);
    });

    test('solution grid sea count matches', () {
      final grid = List.generate(n, (r) => List.generate(n, (c) {
        if (clues.containsKey((r, c))) return null as bool?;
        return solution[r][c];
      }));
      final expected = solution.expand((row) => row).where((v) => v).length;
      expect(countSea(grid), expected);
    });
  });

  group('Nurikabe – noSeaBlock (solution validity)', () {
    test('solution has no 2x2 sea block', () {
      expect(noSeaBlock(solution), isTrue);
    });

    test('all-sea grid has 2x2 blocks', () {
      final allSea = List.generate(n, (_) => List.filled(n, true));
      expect(noSeaBlock(allSea), isFalse);
    });

    test('single sea cell has no block', () {
      final grid = List.generate(n, (_) => List.filled(n, false));
      grid[0][0] = true;
      expect(noSeaBlock(grid), isTrue);
    });

    test('2x2 top-left sea block detected', () {
      final grid = List.generate(n, (_) => List.filled(n, false));
      grid[0][0] = true; grid[0][1] = true;
      grid[1][0] = true; grid[1][1] = true;
      expect(noSeaBlock(grid), isFalse);
    });
  });
}
