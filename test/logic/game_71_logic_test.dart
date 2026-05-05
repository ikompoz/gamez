import 'package:flutter_test/flutter_test.dart';

// Re-implemented logic from game_71_color_sort

const int tubeCapacity = 4;

/// Returns the count of matching top elements in a tube (top run).
int topRun(List<int> tube) {
  if (tube.isEmpty) return 0;
  int count = 0;
  final top = tube.last;
  for (int i = tube.length - 1; i >= 0 && tube[i] == top; i--) {
    count++;
  }
  return count;
}

/// Returns true if pouring from [src] to [dst] is valid.
bool canPour(List<int> src, List<int> dst) {
  if (src.isEmpty) return false;
  if (dst.length >= tubeCapacity) return false;
  if (dst.isNotEmpty && dst.last != src.last) return false;
  return true;
}

/// Performs a pour from [src] into [dst], mutating both lists.
void pour(List<int> src, List<int> dst) {
  if (!canPour(src, dst)) return;
  final run = topRun(src);
  final space = tubeCapacity - dst.length;
  final amount = run < space ? run : space;
  for (int i = 0; i < amount; i++) {
    dst.add(src.removeLast());
  }
}

/// Returns true when all non-empty tubes are full and single-colored.
bool checkWin(List<List<int>> tubes) {
  for (final tube in tubes) {
    if (tube.isEmpty) continue;
    if (tube.length != tubeCapacity) return false;
    if (tube.toSet().length != 1) return false;
  }
  return true;
}

void main() {
  group('ColorSort – topRun', () {
    test('empty tube returns 0', () {
      expect(topRun([]), 0);
    });

    test('single element returns 1', () {
      expect(topRun([2]), 1);
    });

    test('all same returns full length', () {
      expect(topRun([1, 1, 1, 1]), 4);
    });

    test('mixed: top run of 2', () {
      expect(topRun([0, 1, 2, 2]), 2);
    });

    test('only top differs', () {
      expect(topRun([3, 3, 3, 0]), 1);
    });
  });

  group('ColorSort – canPour', () {
    test('cannot pour from empty tube', () {
      expect(canPour([], [1, 1]), false);
    });

    test('cannot pour into full tube', () {
      expect(canPour([1], [0, 0, 0, 0]), false);
    });

    test('cannot pour mismatched colors', () {
      expect(canPour([1, 2], [3]), false);
    });

    test('can pour into empty tube', () {
      expect(canPour([1, 2], []), true);
    });

    test('can pour matching top color', () {
      expect(canPour([0, 2], [2, 2]), true);
    });

    test('can pour when dst has space and top colors match', () {
      // src top=1, dst top=1, dst.length=3 < 4 → can pour
      expect(canPour([1, 1], [2, 1, 1]), true);
    });

    test('cannot pour when dst is full', () {
      expect(canPour([1], [1, 1, 1, 1]), false);
    });
  });

  group('ColorSort – pour', () {
    test('pours matching top into empty tube', () {
      final src = [0, 1, 1];
      final dst = <int>[];
      pour(src, dst);
      expect(dst, [1, 1]);
      expect(src, [0]);
    });

    test('pours limited by dst space', () {
      final src = [2, 2, 2];
      final dst = [2, 2, 2]; // only 1 space left
      pour(src, dst);
      expect(dst.length, 4);
      expect(src.length, 2);
    });

    test('does not pour mismatched colors', () {
      final src = [1, 2];
      final dst = [3];
      pour(src, dst);
      expect(dst, [3]);
      expect(src, [1, 2]);
    });

    test('does not pour into full tube', () {
      final src = [1, 1];
      final dst = [1, 1, 1, 1];
      pour(src, dst);
      expect(src, [1, 1]);
    });
  });

  group('ColorSort – checkWin', () {
    test('all sorted single-color tubes wins', () {
      final tubes = [
        [0, 0, 0, 0],
        [1, 1, 1, 1],
        [2, 2, 2, 2],
        [3, 3, 3, 3],
        <int>[],
      ];
      expect(checkWin(tubes), true);
    });

    test('mixed tube does not win', () {
      final tubes = [
        [0, 1, 0, 0],
        [1, 1, 1, 1],
        <int>[],
      ];
      expect(checkWin(tubes), false);
    });

    test('partially filled tube does not win', () {
      final tubes = [
        [0, 0, 0],
        [1, 1, 1, 1],
        <int>[],
      ];
      expect(checkWin(tubes), false);
    });

    test('empty tubes only vacuously wins (no non-empty tube fails)', () {
      expect(checkWin([[], []]), true);
    });

    test('single full sorted tube with empty tube wins', () {
      expect(checkWin([[2, 2, 2, 2], []]), true);
    });
  });
}
