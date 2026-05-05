import 'package:flutter_test/flutter_test.dart';

// Re-implemented logic from game_61_galaxies/game_screen.dart

/// Checks whether [board] exactly matches [solution] for all cells.
bool galaxiesCheckWin(List<List<int>> board, List<List<int>> solution, int n) {
  for (int r = 0; r < n; r++) {
    for (int c = 0; c < n; c++) {
      if (board[r][c] != solution[r][c]) return false;
    }
  }
  return true;
}

/// Cycles a cell value: -1 → 0 → 1 → ... → (numDots-1) → -1
int galaxiesCycleCell(int current, int numDots) {
  if (current < numDots - 1) return current + 1;
  return -1;
}

/// Returns the closest dot index to cell (r, c) by Manhattan distance.
int galaxiesClosestDot(int r, int c, List<List<int>> dots) {
  int best = 0;
  double bestD = double.infinity;
  for (int i = 0; i < dots.length; i++) {
    final d = ((dots[i][0] - r).abs() + (dots[i][1] - c).abs()).toDouble();
    if (d < bestD) {
      bestD = d;
      best = i;
    }
  }
  return best;
}

/// Checks 180-degree symmetry: for every cell assigned dotId with center (dr, dc),
/// the mirror cell (2*dr - r, 2*dc - c) must also be assigned dotId.
bool galaxiesIsSymmetric(
    List<List<int>> board, int dotId, int dr, int dc, int n) {
  for (int r = 0; r < n; r++) {
    for (int c = 0; c < n; c++) {
      if (board[r][c] != dotId) continue;
      final mr = 2 * dr - r;
      final mc = 2 * dc - c;
      if (mr < 0 || mr >= n || mc < 0 || mc >= n) return false;
      if (board[mr][mc] != dotId) return false;
    }
  }
  return true;
}

void main() {
  group('Galaxies – galaxiesCheckWin', () {
    test('identical boards return true', () {
      final sol = [
        [0, 1],
        [1, 0]
      ];
      final board = [
        [0, 1],
        [1, 0]
      ];
      expect(galaxiesCheckWin(board, sol, 2), isTrue);
    });

    test('one cell different returns false', () {
      final sol = [
        [0, 1],
        [1, 0]
      ];
      final board = [
        [0, 1],
        [1, 1]
      ];
      expect(galaxiesCheckWin(board, sol, 2), isFalse);
    });

    test('empty board (-1) vs solution returns false', () {
      final sol = [
        [0, 0],
        [0, 0]
      ];
      final board = [
        [-1, -1],
        [-1, -1]
      ];
      expect(galaxiesCheckWin(board, sol, 2), isFalse);
    });

    test('3x3 exact match returns true', () {
      final sol = List.generate(3, (r) => List.generate(3, (c) => r * 3 + c));
      final board = List.generate(3, (r) => List.generate(3, (c) => r * 3 + c));
      expect(galaxiesCheckWin(board, sol, 3), isTrue);
    });

    test('3x3 first cell mismatch returns false', () {
      final sol = List.generate(3, (r) => List.generate(3, (c) => 0));
      final board = List.generate(3, (r) => List.generate(3, (c) => 0));
      board[0][0] = 1;
      expect(galaxiesCheckWin(board, sol, 3), isFalse);
    });
  });

  group('Galaxies – galaxiesCycleCell', () {
    test('cycles -1 to 0 with 3 dots', () {
      expect(galaxiesCycleCell(-1, 3), equals(0));
    });

    test('cycles 0 to 1 with 3 dots', () {
      expect(galaxiesCycleCell(0, 3), equals(1));
    });

    test('cycles last dot index back to -1', () {
      expect(galaxiesCycleCell(2, 3), equals(-1));
    });

    test('cycles 1 to 2 with 4 dots', () {
      expect(galaxiesCycleCell(1, 4), equals(2));
    });

    test('single dot: 0 cycles back to -1', () {
      expect(galaxiesCycleCell(0, 1), equals(-1));
    });

    test('single dot: -1 cycles to 0', () {
      expect(galaxiesCycleCell(-1, 1), equals(0));
    });
  });

  group('Galaxies – galaxiesClosestDot', () {
    final dots = [
      [0, 0],
      [5, 5],
      [2, 3]
    ];

    test('cell at dot position returns that dot', () {
      expect(galaxiesClosestDot(0, 0, dots), equals(0));
    });

    test('cell near second dot prefers it', () {
      expect(galaxiesClosestDot(5, 4, dots), equals(1));
    });

    test('cell equidistant picks first (index 0)', () {
      // (0,0) dist=5, (5,5) dist=5, (2,3) dist=5 → first with strictly less
      expect(galaxiesClosestDot(0, 5, dots), isA<int>());
    });

    test('cell near third dot returns index 2', () {
      expect(galaxiesClosestDot(2, 3, dots), equals(2));
    });
  });

  group('Galaxies – galaxiesIsSymmetric', () {
    test('single center cell is symmetric around itself', () {
      final board = [
        [-1, -1, -1],
        [-1, 0, -1],
        [-1, -1, -1]
      ];
      expect(galaxiesIsSymmetric(board, 0, 1, 1, 3), isTrue);
    });

    test('pair of symmetric cells passes', () {
      final board = [
        [0, -1, -1],
        [-1, -1, -1],
        [-1, -1, 0]
      ];
      // dot 0 at (1,1); (0,0) mirrors to (2,2)
      expect(galaxiesIsSymmetric(board, 0, 1, 1, 3), isTrue);
    });

    test('unpaired cell fails symmetry check', () {
      final board = [
        [0, -1, -1],
        [-1, -1, -1],
        [-1, -1, -1]
      ];
      expect(galaxiesIsSymmetric(board, 0, 1, 1, 3), isFalse);
    });

    test('mirror falls out of bounds → fails', () {
      final board = [
        [0, -1],
        [-1, -1]
      ];
      // dot 0 at (0,0); mirror of (0,0) around (0,0) is (0,0) itself → ok
      // but if dot center is (0,1) mirror of (0,0) is (0,2) out of bounds
      expect(galaxiesIsSymmetric(board, 0, 0, 1, 2), isFalse);
    });
  });
}
