// Tests for N-Queens placement validity logic.
import 'package:flutter_test/flutter_test.dart';

bool isSafe(List<int?> queens, int row, int col) {
  for (int r = 0; r < queens.length; r++) {
    final c = queens[r];
    if (c == null) continue;
    if (c == col) return false; // same column
    if ((r - row).abs() == (c - col).abs()) return false; // diagonal
  }
  return true;
}

bool isSolved(List<int?> queens) {
  final n = queens.length;
  if (queens.any((c) => c == null)) return false;
  for (int r = 0; r < n; r++) {
    for (int r2 = r + 1; r2 < n; r2++) {
      final c1 = queens[r]!, c2 = queens[r2]!;
      if (c1 == c2) return false;
      if ((r - r2).abs() == (c1 - c2).abs()) return false;
    }
  }
  return true;
}

void main() {
  group('N-Queens – isSafe', () {
    test('empty board is safe for any placement', () {
      final queens = List<int?>.filled(4, null);
      expect(isSafe(queens, 0, 0), true);
      expect(isSafe(queens, 0, 3), true);
    });

    test('same column is not safe', () {
      final queens = <int?>[2, null, null, null];
      expect(isSafe(queens, 2, 2), false);
    });

    test('diagonal is not safe', () {
      final queens = <int?>[0, null, null, null];
      expect(isSafe(queens, 1, 1), false); // diagonal from (0,0)
      expect(isSafe(queens, 2, 2), false);
    });

    test('non-attacking position is safe', () {
      final queens = <int?>[1, 3, null, null];
      expect(isSafe(queens, 2, 0), true);
    });
  });

  group('N-Queens – isSolved', () {
    test('classic 4-queens solution is valid', () {
      // One solution: queens at cols [1,3,0,2]
      final queens = <int?>[1, 3, 0, 2];
      expect(isSolved(queens), true);
    });

    test('another 4-queens solution is valid', () {
      final queens = <int?>[2, 0, 3, 1];
      expect(isSolved(queens), true);
    });

    test('incomplete board is not solved', () {
      final queens = <int?>[1, 3, null, 2];
      expect(isSolved(queens), false);
    });

    test('attacking queens fails', () {
      final queens = <int?>[0, 0, 0, 0]; // all same column
      expect(isSolved(queens), false);
    });

    test('diagonal conflict fails', () {
      final queens = <int?>[0, 1, 2, 3]; // diagonal
      expect(isSolved(queens), false);
    });
  });
}
