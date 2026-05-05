import 'package:flutter_test/flutter_test.dart';

// Re-implemented logic from game_24_hitori

const int n = 4;

const List<List<int>> puzzle = [
  [1, 2, 3, 4],
  [3, 1, 2, 3],
  [2, 4, 1, 3],
  [4, 3, 2, 1],
];

// Valid Hitori solution: shade (1,3) and (3,2)
const Set<(int, int)> shadedSolution = {
  (1, 3),
  (3, 2),
};

// Check whether the current shaded set equals the solution exactly
bool checkWin(Set<(int, int)> shaded) {
  if (shaded.length != shadedSolution.length) return false;
  for (final cell in shadedSolution) {
    if (!shaded.contains(cell)) return false;
  }
  return true;
}

// Toggle a cell in the shaded set
Set<(int, int)> toggle(Set<(int, int)> shaded, int r, int c) {
  final key = (r, c);
  final next = Set<(int, int)>.from(shaded);
  if (next.contains(key)) {
    next.remove(key);
  } else {
    next.add(key);
  }
  return next;
}

// Validate: no two shaded cells touch orthogonally
bool shadedDontTouch(Set<(int, int)> shaded) {
  for (final (r, c) in shaded) {
    if (shaded.contains((r - 1, c))) return false;
    if (shaded.contains((r + 1, c))) return false;
    if (shaded.contains((r, c - 1))) return false;
    if (shaded.contains((r, c + 1))) return false;
  }
  return true;
}

// Validate: no number appears twice in any row (among unshaded cells)
bool noRowDuplicates(Set<(int, int)> shaded) {
  for (int r = 0; r < n; r++) {
    final seen = <int>{};
    for (int c = 0; c < n; c++) {
      if (!shaded.contains((r, c))) {
        final v = puzzle[r][c];
        if (!seen.add(v)) return false;
      }
    }
  }
  return true;
}

void main() {
  group('Hitori – checkWin', () {
    test('exact solution wins', () {
      expect(checkWin(Set.from(shadedSolution)), isTrue);
    });

    test('empty shaded set does not win', () {
      expect(checkWin({}), isFalse);
    });

    test('missing one cell does not win', () {
      final partial = Set<(int, int)>.from(shadedSolution)..remove((1, 3));
      expect(checkWin(partial), isFalse);
    });

    test('extra cell does not win', () {
      final extra = Set<(int, int)>.from(shadedSolution)..add((0, 2));
      expect(checkWin(extra), isFalse);
    });

    test('wrong cell does not win', () {
      final wrong = Set<(int, int)>.from(shadedSolution)
        ..remove((1, 3))
        ..add((0, 1));
      expect(checkWin(wrong), isFalse);
    });
  });

  group('Hitori – toggle', () {
    test('toggling an empty set adds the cell', () {
      expect(toggle({}, 0, 0), contains((0, 0)));
    });

    test('toggling an existing cell removes it', () {
      final shaded = <(int, int)>{(0, 0)};
      expect(toggle(shaded, 0, 0), isNot(contains((0, 0))));
    });

    test('toggle is idempotent when done twice', () {
      final start = <(int, int)>{};
      final after1 = toggle(start, 1, 1);
      final after2 = toggle(after1, 1, 1);
      expect(after2, equals(start));
    });

    test('toggling does not affect other cells', () {
      final shaded = <(int, int)>{(0, 0), (1, 1)};
      final result = toggle(shaded, 0, 0);
      expect(result.contains((1, 1)), isTrue);
    });
  });

  group('Hitori – shadedDontTouch', () {
    test('empty shaded set is valid', () {
      expect(shadedDontTouch({}), isTrue);
    });

    test('two touching cells fail', () {
      expect(shadedDontTouch({(0, 0), (0, 1)}), isFalse);
    });

    test('two non-touching cells pass', () {
      expect(shadedDontTouch({(0, 0), (0, 2)}), isTrue);
    });

    test('solution itself does not touch', () {
      expect(shadedDontTouch(Set.from(shadedSolution)), isTrue);
    });
  });

  group('Hitori – noRowDuplicates', () {
    test('no shading means puzzle row duplicates exist', () {
      // Row 1 has two 3s at col 0 and col 3 — fails without shading
      expect(noRowDuplicates({}), isFalse);
    });

    test('solution shading removes all row duplicates', () {
      expect(noRowDuplicates(Set.from(shadedSolution)), isTrue);
    });

    test('wrong shading may leave duplicates', () {
      final wrong = <(int, int)>{(0, 1)}; // does not fix any duplicate
      expect(noRowDuplicates(wrong), isFalse);
    });
  });
}
