import 'package:flutter_test/flutter_test.dart';

// Re-implemented logic from game_74_peg_solitaire

// 0=empty, 1=peg, -1=invalid
const List<List<bool>> validCells74 = [
  [false, false, true, true, true, false, false],
  [false, false, true, true, true, false, false],
  [true, true, true, true, true, true, true],
  [true, true, true, true, true, true, true],
  [true, true, true, true, true, true, true],
  [false, false, true, true, true, false, false],
  [false, false, true, true, true, false, false],
];

List<List<int>> newBoard74() {
  final board = List.generate(7, (r) =>
      List.generate(7, (c) => validCells74[r][c] ? 1 : -1));
  board[3][3] = 0;
  return board;
}

/// Returns true if jumping from (fr,fc) to (tr,tc) is valid.
/// A valid jump: 2 steps orthogonally, peg in middle, destination empty.
bool isValidJump74(List<List<int>> board, int fr, int fc, int tr, int tc) {
  final dr = tr - fr;
  final dc = tc - fc;
  if (!((dr.abs() == 2 && dc == 0) || (dr == 0 && dc.abs() == 2))) {
    return false;
  }
  if (tr < 0 || tr >= 7 || tc < 0 || tc >= 7) return false;
  if (board[tr][tc] != 0) return false;
  final mr = fr + dr ~/ 2;
  final mc = fc + dc ~/ 2;
  return board[mr][mc] == 1;
}

/// Performs the jump, mutating board. Returns true if jump was executed.
bool doJump74(List<List<int>> board, int fr, int fc, int tr, int tc) {
  if (!isValidJump74(board, fr, fc, tr, tc)) return false;
  final mr = fr + (tr - fr) ~/ 2;
  final mc = fc + (tc - fc) ~/ 2;
  board[fr][fc] = 0;
  board[mr][mc] = 0;
  board[tr][tc] = 1;
  return true;
}

int pegCount74(List<List<int>> board) {
  int count = 0;
  for (final row in board) {
    for (final cell in row) {
      if (cell == 1) count++;
    }
  }
  return count;
}

bool checkWin74(List<List<int>> board, int pegCount) {
  return pegCount == 1 && board[3][3] == 1;
}

void main() {
  group('PegSolitaire – isValidJump74', () {
    test('valid downward jump from start', () {
      final board = newBoard74();
      // peg at (1,3), middle (2,3) has peg, dest (3,3) is empty
      expect(isValidJump74(board, 1, 3, 3, 3), true);
    });

    test('invalid: only 1 step', () {
      final board = newBoard74();
      expect(isValidJump74(board, 1, 3, 2, 3), false);
    });

    test('invalid: diagonal', () {
      final board = newBoard74();
      expect(isValidJump74(board, 1, 3, 3, 5), false);
    });

    test('invalid: middle cell is empty', () {
      final board = newBoard74();
      board[2][3] = 0;
      expect(isValidJump74(board, 1, 3, 3, 3), false);
    });

    test('invalid: destination occupied', () {
      final board = newBoard74();
      board[3][3] = 1; // re-fill center
      expect(isValidJump74(board, 1, 3, 3, 3), false);
    });

    test('valid horizontal jump', () {
      final board = newBoard74();
      // row 3: peg at (3,0), peg at (3,1), empty... make (3,2) empty
      board[3][2] = 0;
      expect(isValidJump74(board, 3, 0, 3, 2), true);
    });
  });

  group('PegSolitaire – doJump74', () {
    test('successful jump removes middle peg', () {
      final board = newBoard74();
      final result = doJump74(board, 1, 3, 3, 3);
      expect(result, true);
      expect(board[1][3], 0);
      expect(board[2][3], 0);
      expect(board[3][3], 1);
    });

    test('invalid jump does not mutate board', () {
      final board = newBoard74();
      final before = board[1][3];
      final result = doJump74(board, 1, 3, 2, 3); // only 1 step
      expect(result, false);
      expect(board[1][3], before);
    });
  });

  group('PegSolitaire – pegCount74', () {
    test('initial board has 32 pegs', () {
      expect(pegCount74(newBoard74()), 32);
    });

    test('after one jump has 31 pegs', () {
      final board = newBoard74();
      doJump74(board, 1, 3, 3, 3);
      expect(pegCount74(board), 31);
    });
  });

  group('PegSolitaire – checkWin74', () {
    test('1 peg at center wins', () {
      final board = List.generate(7, (r) =>
          List.generate(7, (c) => validCells74[r][c] ? 0 : -1));
      board[3][3] = 1;
      expect(checkWin74(board, 1), true);
    });

    test('1 peg not at center does not win', () {
      final board = List.generate(7, (r) =>
          List.generate(7, (c) => validCells74[r][c] ? 0 : -1));
      board[2][3] = 1;
      expect(checkWin74(board, 1), false);
    });

    test('more than 1 peg does not win even if center filled', () {
      final board = newBoard74();
      board[3][3] = 1;
      expect(checkWin74(board, 33), false);
    });

    test('initial board does not win (32 pegs)', () {
      expect(checkWin74(newBoard74(), 32), false);
    });
  });
}
