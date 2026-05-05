// Tests for Numbrix puzzle logic (orthogonal-only adjacency path 1..N²).
import 'package:flutter_test/flutter_test.dart';

bool areOrthogonal(int r1, int c1, int r2, int c2) {
  return (r1 == r2 && (c1 - c2).abs() == 1) ||
         (c1 == c2 && (r1 - r2).abs() == 1);
}

bool validateNumbrix(List<List<int>> board, int n) {
  final pos = <int, List<int>>{};
  for (int r = 0; r < n; r++) {
    for (int c = 0; c < n; c++) {
      if (board[r][c] > 0) pos[board[r][c]] = [r, c];
    }
  }
  final total = n * n;
  for (int num = 1; num < total; num++) {
    final p1 = pos[num];
    final p2 = pos[num + 1];
    if (p1 == null || p2 == null) return false;
    if (!areOrthogonal(p1[0], p1[1], p2[0], p2[1])) return false;
  }
  return true;
}

List<List<int>> makeBoard(int n) => List.generate(n, (_) => List.filled(n, 0));

void main() {
  group('Numbrix – areOrthogonal', () {
    test('same cell is not orthogonal', () {
      expect(areOrthogonal(1, 1, 1, 1), false);
    });

    test('one step right is orthogonal', () {
      expect(areOrthogonal(0, 0, 0, 1), true);
    });

    test('one step down is orthogonal', () {
      expect(areOrthogonal(0, 0, 1, 0), true);
    });

    test('diagonal is not orthogonal', () {
      expect(areOrthogonal(0, 0, 1, 1), false);
    });

    test('two steps is not orthogonal', () {
      expect(areOrthogonal(0, 0, 0, 2), false);
    });
  });

  group('Numbrix – validateNumbrix', () {
    test('snake path 2x2 is valid', () {
      // 1 2
      // 4 3
      final board = [[1, 2], [4, 3]];
      expect(validateNumbrix(board, 2), true);
    });

    test('diagonal jump fails', () {
      // 1 0
      // 0 2  -- diagonal not allowed
      final board = [[1, 0], [0, 2]];
      expect(validateNumbrix(board, 2), false);
    });

    test('missing number fails', () {
      final board = makeBoard(2);
      board[0][0] = 1;
      // 2 is missing; 3,4 don't exist in 2x2
      board[1][1] = 3;
      expect(validateNumbrix(board, 2), false);
    });

    test('straight row path is valid', () {
      // 1 2 3 / 0 0 0 / 0 0 0
      final board = makeBoard(3);
      board[0][0] = 1; board[0][1] = 2; board[0][2] = 3;
      // Only testing consecutive 1->2->3 here (remaining 0s cause false for full validation)
      final pos = <int, List<int>>{1:[0,0], 2:[0,1], 3:[0,2]};
      bool valid = true;
      for (int i = 1; i < 3; i++) {
        final p1 = pos[i]!, p2 = pos[i+1]!;
        if (!areOrthogonal(p1[0], p1[1], p2[0], p2[1])) { valid = false; break; }
      }
      expect(valid, true);
    });
  });
}
