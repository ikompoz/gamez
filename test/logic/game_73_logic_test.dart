import 'package:flutter_test/flutter_test.dart';

// Re-implemented logic from game_73_ball_sort

const int tubeCapacity73 = 4;

int topRun73(List<int> tube) {
  if (tube.isEmpty) return 0;
  int count = 0;
  final top = tube.last;
  for (int i = tube.length - 1; i >= 0 && tube[i] == top; i--) {
    count++;
  }
  return count;
}

bool canPour73(List<int> src, List<int> dst) {
  if (src.isEmpty) return false;
  if (dst.length >= tubeCapacity73) return false;
  if (dst.isNotEmpty && dst.last != src.last) return false;
  return true;
}

void pour73(List<int> src, List<int> dst) {
  if (!canPour73(src, dst)) return;
  final run = topRun73(src);
  final space = tubeCapacity73 - dst.length;
  final amount = run < space ? run : space;
  for (int i = 0; i < amount; i++) {
    dst.add(src.removeLast());
  }
}

bool checkWin73(List<List<int>> tubes) {
  for (final tube in tubes) {
    if (tube.isEmpty) continue;
    if (tube.length != tubeCapacity73) return false;
    if (tube.toSet().length != 1) return false;
  }
  return true;
}

void main() {
  group('BallSort – topRun73', () {
    test('empty tube gives 0', () {
      expect(topRun73([]), 0);
    });

    test('single ball gives 1', () {
      expect(topRun73([0]), 1);
    });

    test('three same balls at top', () {
      expect(topRun73([1, 2, 3, 3, 3]), 3);
    });

    test('all four same gives 4', () {
      expect(topRun73([0, 0, 0, 0]), 4);
    });

    test('only top is different', () {
      expect(topRun73([2, 2, 2, 1]), 1);
    });
  });

  group('BallSort – canPour73', () {
    test('cannot pour from empty', () {
      expect(canPour73([], [0]), false);
    });

    test('cannot pour into full tube', () {
      expect(canPour73([2], [0, 1, 2, 3]), false);
    });

    test('cannot pour onto different ball', () {
      expect(canPour73([1, 3], [2]), false);
    });

    test('can pour onto same color', () {
      expect(canPour73([0, 1], [1, 1]), true);
    });

    test('can pour into empty tube', () {
      expect(canPour73([3, 3], []), true);
    });
  });

  group('BallSort – pour73', () {
    test('moves top run of balls', () {
      final src = [2, 0, 0];
      final dst = [0];
      pour73(src, dst);
      expect(dst, [0, 0, 0]);
      expect(src, [2]);
    });

    test('limited by space in destination', () {
      final src = [1, 1, 1];
      final dst = [1, 1, 1]; // 1 space left
      pour73(src, dst);
      expect(dst.length, 4);
      expect(src.length, 2);
    });

    test('does not move mismatched balls', () {
      final src = [3, 2];
      final dst = [1];
      pour73(src, dst);
      expect(dst, [1]);
      expect(src, [3, 2]);
    });

    test('pours all balls into empty tube', () {
      final src = [2, 2, 2, 2];
      final dst = <int>[];
      pour73(src, dst);
      expect(dst, [2, 2, 2, 2]);
      expect(src, isEmpty);
    });
  });

  group('BallSort – checkWin73', () {
    test('all sorted wins', () {
      expect(checkWin73([
        [0, 0, 0, 0], [1, 1, 1, 1], [2, 2, 2, 2], [3, 3, 3, 3], []
      ]), true);
    });

    test('partially filled tube loses', () {
      expect(checkWin73([[0, 0, 0], [1, 1, 1, 1], []]), false);
    });

    test('mixed-color full tube loses', () {
      expect(checkWin73([[0, 1, 2, 3], [0, 0, 0, 0]]), false);
    });

    test('only empty tubes vacuously wins', () {
      expect(checkWin73([[], []]), true);
    });

    test('one perfect tube and one empty wins', () {
      expect(checkWin73([[3, 3, 3, 3], []]), true);
    });
  });
}
