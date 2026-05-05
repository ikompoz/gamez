import 'package:flutter_test/flutter_test.dart';

// Re-implemented logic from game_72_water_sort

const int tubeCapacity72 = 4;

int topRun72(List<int> tube) {
  if (tube.isEmpty) return 0;
  int count = 0;
  final top = tube.last;
  for (int i = tube.length - 1; i >= 0 && tube[i] == top; i--) {
    count++;
  }
  return count;
}

bool canPour72(List<int> src, List<int> dst) {
  if (src.isEmpty) return false;
  if (dst.length >= tubeCapacity72) return false;
  if (dst.isNotEmpty && dst.last != src.last) return false;
  return true;
}

void pour72(List<int> src, List<int> dst) {
  if (!canPour72(src, dst)) return;
  final run = topRun72(src);
  final space = tubeCapacity72 - dst.length;
  final amount = run < space ? run : space;
  for (int i = 0; i < amount; i++) {
    dst.add(src.removeLast());
  }
}

bool checkWin72(List<List<int>> tubes) {
  for (final tube in tubes) {
    if (tube.isEmpty) continue;
    if (tube.length != tubeCapacity72) return false;
    if (tube.toSet().length != 1) return false;
  }
  return true;
}

void main() {
  group('WaterSort – topRun72', () {
    test('empty tube returns 0', () {
      expect(topRun72([]), 0);
    });

    test('single element returns 1', () {
      expect(topRun72([3]), 1);
    });

    test('all same color returns 4', () {
      expect(topRun72([2, 2, 2, 2]), 4);
    });

    test('top run of 3 at the top', () {
      expect(topRun72([0, 4, 4, 4]), 3);
    });

    test('only one at top differs', () {
      expect(topRun72([1, 1, 1, 0]), 1);
    });

    test('alternating returns 1', () {
      expect(topRun72([0, 1, 0, 1]), 1);
    });
  });

  group('WaterSort – canPour72', () {
    test('empty source not allowed', () {
      expect(canPour72([], [1]), false);
    });

    test('full destination not allowed', () {
      expect(canPour72([1], [0, 1, 2, 3]), false);
    });

    test('color mismatch not allowed', () {
      expect(canPour72([2, 3], [1]), false);
    });

    test('pour into empty is allowed', () {
      expect(canPour72([4, 4], []), true);
    });

    test('matching top allowed', () {
      expect(canPour72([1, 2, 2], [2]), true);
    });
  });

  group('WaterSort – pour72', () {
    test('pours entire run when space available', () {
      final src = [0, 3, 3, 3];
      final dst = <int>[];
      pour72(src, dst);
      expect(dst, [3, 3, 3]);
      expect(src, [0]);
    });

    test('pours limited by capacity', () {
      final src = [1, 1, 1, 1];
      final dst = [1, 1, 1]; // space = 1
      pour72(src, dst);
      expect(dst.length, 4);
      expect(src.length, 3);
    });

    test('no pour on mismatch', () {
      final src = [0, 0];
      final dst = [1];
      pour72(src, dst);
      expect(dst, [1]);
    });

    test('pours into empty', () {
      final src = [2, 2];
      final dst = <int>[];
      pour72(src, dst);
      expect(dst, [2, 2]);
    });
  });

  group('WaterSort – checkWin72', () {
    test('5 colors sorted with 2 empty tubes wins', () {
      final tubes = [
        [0, 0, 0, 0],
        [1, 1, 1, 1],
        [2, 2, 2, 2],
        [3, 3, 3, 3],
        [4, 4, 4, 4],
        <int>[],
        <int>[],
      ];
      expect(checkWin72(tubes), true);
    });

    test('one tube partially filled does not win', () {
      final tubes = [
        [0, 0, 0],
        [1, 1, 1, 1],
        <int>[],
      ];
      expect(checkWin72(tubes), false);
    });

    test('mixed colors does not win', () {
      final tubes = [
        [0, 1, 2, 3],
        [1, 1, 1, 1],
        <int>[],
      ];
      expect(checkWin72(tubes), false);
    });

    test('all empty vacuously wins', () {
      expect(checkWin72([[], []]), true);
    });
  });
}
