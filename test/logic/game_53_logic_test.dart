// Tests for Thermometers puzzle logic.
import 'package:flutter_test/flutter_test.dart';

// Thermometer: cells ordered bulb→tip; fill[i] cells from bulb.
class Thermo {
  final List<(int, int)> cells;
  Thermo(this.cells);
}

// Check if the current fill matches the solution fill for all thermos.
bool checkWin(List<int> fill, List<int> solFill) {
  if (fill.length != solFill.length) return false;
  for (int i = 0; i < fill.length; i++) {
    if (fill[i] != solFill[i]) return false;
  }
  return true;
}

// Compute row/col clue from thermos and their solution fills.
List<int> computeRowClues(List<Thermo> thermos, List<int> solFill, int n) {
  final clues = List.filled(n, 0);
  for (int i = 0; i < thermos.length; i++) {
    for (int j = 0; j < solFill[i]; j++) {
      clues[thermos[i].cells[j].$1]++;
    }
  }
  return clues;
}

List<int> computeColClues(List<Thermo> thermos, List<int> solFill, int n) {
  final clues = List.filled(n, 0);
  for (int i = 0; i < thermos.length; i++) {
    for (int j = 0; j < solFill[i]; j++) {
      clues[thermos[i].cells[j].$2]++;
    }
  }
  return clues;
}

// Cycle fill: (fill + 1) % (maxLen + 1)
int nextFill(int current, int maxLen) => (current + 1) % (maxLen + 1);

void main() {
  group('Thermometers – checkWin', () {
    test('all fill match solution returns true', () {
      expect(checkWin([2, 0, 3], [2, 0, 3]), true);
    });

    test('one mismatch returns false', () {
      expect(checkWin([2, 1, 3], [2, 0, 3]), false);
    });

    test('empty lists return true', () {
      expect(checkWin([], []), true);
    });
  });

  group('Thermometers – computeRowClues', () {
    test('horizontal thermo fills row clue', () {
      // Thermo along row 0: cells (0,0),(0,1),(0,2)
      final t = Thermo([(0, 0), (0, 1), (0, 2)]);
      final clues = computeRowClues([t], [2], 3);
      expect(clues[0], 2); // 2 cells in row 0
      expect(clues[1], 0);
    });

    test('zero fill contributes nothing', () {
      final t = Thermo([(1, 0), (1, 1)]);
      final clues = computeRowClues([t], [0], 3);
      expect(clues[1], 0);
    });
  });

  group('Thermometers – computeColClues', () {
    test('vertical thermo fills col clue', () {
      final t = Thermo([(0, 2), (1, 2), (2, 2)]);
      final clues = computeColClues([t], [3], 3);
      expect(clues[2], 3);
    });
  });

  group('Thermometers – nextFill', () {
    test('cycles from 0 to max', () {
      expect(nextFill(0, 3), 1);
      expect(nextFill(3, 3), 0);
    });

    test('intermediate values increment', () {
      expect(nextFill(1, 4), 2);
      expect(nextFill(4, 4), 0);
    });
  });
}
