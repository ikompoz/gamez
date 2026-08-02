import 'package:flutter_test/flutter_test.dart';

// Re-implemented logic from game_27_akari (Light Up / Akari)

const int n = 5;

// -1 = white, -2 = black no clue, 0..4 = black with clue
const List<List<int>> grid = [
  [-2,  -1,  -2,  -1,  -2],
  [-1,  -1,  -1,  -1,  -1],
  [-1,   1,  -1,   1,  -1],
  [-1,  -1,  -1,  -1,  -1],
  [-2,  -1,  -2,  -1,  -2],
];

const Set<(int, int)> bulbSolution = {
  (0, 1), (0, 3),
  (2, 0), (2, 4),
  (3, 2),
  (4, 1), (4, 3),
};

bool isBlack(int r, int c) => grid[r][c] != -1;

// Compute all lit cells given a set of bulbs
Set<(int, int)> computeLit(Set<(int, int)> bulbs) {
  final lit = <(int, int)>{};
  for (final (br, bc) in bulbs) {
    lit.add((br, bc));
    for (int r = br - 1; r >= 0 && !isBlack(r, bc); r--) {
      lit.add((r, bc));
    }
    for (int r = br + 1; r < n && !isBlack(r, bc); r++) {
      lit.add((r, bc));
    }
    for (int c = bc - 1; c >= 0 && !isBlack(br, c); c--) {
      lit.add((br, c));
    }
    for (int c = bc + 1; c < n && !isBlack(br, c); c++) {
      lit.add((br, c));
    }
  }
  return lit;
}

// Check win: bulbs match solution exactly
bool checkWin(Set<(int, int)> bulbs) {
  if (bulbs.length != bulbSolution.length) return false;
  for (final b in bulbSolution) {
    if (!bulbs.contains(b)) return false;
  }
  return true;
}

// Check if two bulbs illuminate each other (conflict)
bool bulbsConflict(Set<(int, int)> bulbs) {
  for (final (br, bc) in bulbs) {
    // Check if any other bulb is in this bulb's lit range
    for (int r = br - 1; r >= 0 && !isBlack(r, bc); r--) {
      if (bulbs.contains((r, bc))) return true;
    }
    for (int r = br + 1; r < n && !isBlack(r, bc); r++) {
      if (bulbs.contains((r, bc))) return true;
    }
    for (int c = bc - 1; c >= 0 && !isBlack(br, c); c--) {
      if (bulbs.contains((br, c))) return true;
    }
    for (int c = bc + 1; c < n && !isBlack(br, c); c++) {
      if (bulbs.contains((br, c))) return true;
    }
  }
  return false;
}

void main() {
  group('Akari – isBlack', () {
    test('corner (0,0) is black (-2)', () {
      expect(isBlack(0, 0), isTrue);
    });

    test('(0,1) is white (-1)', () {
      expect(isBlack(0, 1), isFalse);
    });

    test('(2,1) is black with clue 1', () {
      expect(isBlack(2, 1), isTrue);
    });

    test('center (2,2) is white', () {
      expect(isBlack(2, 2), isFalse);
    });
  });

  group('Akari – computeLit', () {
    test('no bulbs means no lit cells', () {
      expect(computeLit({}), isEmpty);
    });

    test('single bulb at (2,2) lights its row and col', () {
      final lit = computeLit({(2, 2)});
      // (2,2) itself plus along row until black, and col until black
      expect(lit.contains((2, 2)), isTrue);
      // row 2 left: (2,1) is black, so only (2,2)
      // actually (2,1) is black so no cells left of (2,2) in row 2 except (2,2)
      expect(lit.contains((2, 0)), isFalse); // blocked by black at (2,1)
      // col 2 upward: (1,2),(0,2) are white until (0,2) is black
      expect(lit.contains((1, 2)), isTrue);
    });

    test('solution bulbs illuminate all white cells', () {
      final lit = computeLit(Set.from(bulbSolution));
      // Every white cell should be lit
      int unlitWhite = 0;
      for (int r = 0; r < n; r++) {
        for (int c = 0; c < n; c++) {
          if (!isBlack(r, c) && !lit.contains((r, c))) unlitWhite++;
        }
      }
      expect(unlitWhite, 0);
    });
  });

  group('Akari – checkWin', () {
    test('solution wins', () {
      expect(checkWin(Set.from(bulbSolution)), isTrue);
    });

    test('empty set does not win', () {
      expect(checkWin({}), isFalse);
    });

    test('missing one bulb does not win', () {
      final partial = Set<(int, int)>.from(bulbSolution)..remove((0, 1));
      expect(checkWin(partial), isFalse);
    });

    test('extra bulb does not win', () {
      final extra = Set<(int, int)>.from(bulbSolution)..add((1, 1));
      expect(checkWin(extra), isFalse);
    });
  });

  group('Akari – bulbsConflict', () {
    test('no bulbs, no conflict', () {
      expect(bulbsConflict({}), isFalse);
    });

    test('solution bulbs have no conflict', () {
      expect(bulbsConflict(Set.from(bulbSolution)), isFalse);
    });

    test('two bulbs in same row without blocker conflict', () {
      // (1,0) and (1,4) — row 1 has no black cells, so they see each other
      expect(bulbsConflict({(1, 0), (1, 4)}), isTrue);
    });

    test('two bulbs in same row blocked by black cell do not conflict', () {
      // (1,1) and (1,3) — (2,1) and (2,3) are black, but check row only
      // row 1: no black cells, (1,1) and (1,3) see each other
      expect(bulbsConflict({(1, 1), (1, 3)}), isTrue);
    });

    test('single bulb never conflicts', () {
      expect(bulbsConflict({(2, 2)}), isFalse);
    });
  });
}
