import 'package:flutter_test/flutter_test.dart';

// Re-implemented logic from game_28_tents

const int n = 5;

const List<List<bool>> trees = [
  [false, true,  false, false, false],
  [false, false, false, true,  false],
  [true,  false, false, false, false],
  [false, false, true,  false, false],
  [false, false, false, false, true ],
];

const Set<(int, int)> solution = {(0, 0), (0, 3), (2, 2), (3, 0), (4, 3)};
const List<int> rowCounts = [2, 0, 1, 1, 1];
const List<int> colCounts = [2, 0, 1, 2, 0];

// Check win: tents match solution exactly
bool checkWin(Set<(int, int)> tents) {
  if (tents.length != solution.length) return false;
  for (final t in solution) {
    if (!tents.contains(t)) return false;
  }
  return true;
}

// Count tents per row
List<int> tentRowCounts(Set<(int, int)> tents) {
  final counts = List.filled(n, 0);
  for (final (r, _) in tents) {
    counts[r]++;
  }
  return counts;
}

// Count tents per col
List<int> tentColCounts(Set<(int, int)> tents) {
  final counts = List.filled(n, 0);
  for (final (_, c) in tents) {
    counts[c]++;
  }
  return counts;
}

// Check row and col counts match expected
bool countsMatch(Set<(int, int)> tents) {
  final rc = tentRowCounts(tents);
  final cc = tentColCounts(tents);
  for (int i = 0; i < n; i++) {
    if (rc[i] != rowCounts[i]) return false;
    if (cc[i] != colCounts[i]) return false;
  }
  return true;
}

// Check tents do not touch each other (including diagonally)
bool tentsNotTouching(Set<(int, int)> tents) {
  final list = tents.toList();
  for (int i = 0; i < list.length; i++) {
    for (int j = i + 1; j < list.length; j++) {
      final dr = (list[i].$1 - list[j].$1).abs();
      final dc = (list[i].$2 - list[j].$2).abs();
      if (dr <= 1 && dc <= 1) return false;
    }
  }
  return true;
}

void main() {
  group('Tents – checkWin', () {
    test('solution tents win', () {
      expect(checkWin(Set.from(solution)), isTrue);
    });

    test('empty set does not win', () {
      expect(checkWin({}), isFalse);
    });

    test('missing one tent does not win', () {
      final partial = Set<(int, int)>.from(solution)..remove((0, 0));
      expect(checkWin(partial), isFalse);
    });

    test('extra tent does not win', () {
      final extra = Set<(int, int)>.from(solution)..add((1, 1));
      expect(checkWin(extra), isFalse);
    });

    test('wrong position does not win', () {
      final wrong = Set<(int, int)>.from(solution)
        ..remove((0, 0))
        ..add((0, 2));
      expect(checkWin(wrong), isFalse);
    });
  });

  group('Tents – tentRowCounts', () {
    test('empty tents all zeros', () {
      expect(tentRowCounts({}), equals([0, 0, 0, 0, 0]));
    });

    test('solution gives correct row counts', () {
      expect(tentRowCounts(Set.from(solution)), equals(rowCounts));
    });

    test('one tent at row 3', () {
      final counts = tentRowCounts({(3, 0)});
      expect(counts[3], 1);
      expect(counts.where((v) => v > 0).length, 1);
    });
  });

  group('Tents – tentColCounts', () {
    test('empty tents all zeros', () {
      expect(tentColCounts({}), equals([0, 0, 0, 0, 0]));
    });

    test('solution gives correct col counts', () {
      expect(tentColCounts(Set.from(solution)), equals(colCounts));
    });
  });

  group('Tents – tentsNotTouching', () {
    test('empty set is valid', () {
      expect(tentsNotTouching({}), isTrue);
    });

    test('solution tents do not touch', () {
      expect(tentsNotTouching(Set.from(solution)), isTrue);
    });

    test('two adjacent tents touch', () {
      expect(tentsNotTouching({(0, 0), (0, 1)}), isFalse);
    });

    test('two diagonally adjacent tents touch', () {
      expect(tentsNotTouching({(0, 0), (1, 1)}), isFalse);
    });

    test('two tents 2 apart do not touch', () {
      expect(tentsNotTouching({(0, 0), (0, 2)}), isTrue);
    });
  });
}
