// Tests for Hidato puzzle logic.
import 'package:flutter_test/flutter_test.dart';

bool areAdjacent8(int r1, int c1, int r2, int c2) {
  return (r1 - r2).abs() <= 1 && (c1 - c2).abs() <= 1 && !(r1 == r2 && c1 == c2);
}

// Validate Hidato: consecutive numbers must be diagonally/orthogonally adjacent.
bool validateHidato(List<List<int>> board, int maxNum, int n) {
  // Build position map
  final pos = <int, List<int>>{};
  for (int r = 0; r < n; r++) {
    for (int c = 0; c < n; c++) {
      if (board[r][c] > 0) pos[board[r][c]] = [r, c];
    }
  }
  for (int num = 1; num < maxNum; num++) {
    final p1 = pos[num];
    final p2 = pos[num + 1];
    if (p1 == null || p2 == null) return false;
    if (!areAdjacent8(p1[0], p1[1], p2[0], p2[1])) return false;
  }
  return true;
}

List<List<int>> makeBoard(int n) => List.generate(n, (_) => List.filled(n, 0));

void main() {
  group('Hidato – areAdjacent8', () {
    test('same cell is not adjacent', () {
      expect(areAdjacent8(1, 1, 1, 1), false);
    });

    test('orthogonally adjacent', () {
      expect(areAdjacent8(1, 1, 1, 2), true);
      expect(areAdjacent8(1, 1, 2, 1), true);
    });

    test('diagonally adjacent', () {
      expect(areAdjacent8(0, 0, 1, 1), true);
      expect(areAdjacent8(2, 2, 1, 1), true);
    });

    test('two steps away is not adjacent', () {
      expect(areAdjacent8(0, 0, 0, 2), false);
      expect(areAdjacent8(0, 0, 2, 2), false);
    });
  });

  group('Hidato – validateHidato', () {
    test('L-shaped path is valid', () {
      // 3x3 grid, path: (0,0)=1, (0,1)=2, (1,1)=3
      final board = makeBoard(3);
      board[0][0] = 1;
      board[0][1] = 2;
      board[1][1] = 3;
      expect(validateHidato(board, 3, 3), true);
    });

    test('non-adjacent consecutive fails', () {
      final board = makeBoard(3);
      board[0][0] = 1;
      board[2][2] = 2; // not adjacent to (0,0)
      expect(validateHidato(board, 2, 3), false);
    });

    test('diagonal step is valid', () {
      final board = makeBoard(3);
      board[0][0] = 1;
      board[1][1] = 2;
      board[2][2] = 3;
      expect(validateHidato(board, 3, 3), true);
    });

    test('missing number in path fails', () {
      final board = makeBoard(3);
      board[0][0] = 1;
      // 2 is missing
      board[1][1] = 3;
      expect(validateHidato(board, 3, 3), false);
    });
  });
}
