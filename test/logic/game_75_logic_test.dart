import 'package:flutter_test/flutter_test.dart';

// Re-implemented logic from game_75_hi_q

const List<List<bool>> validCells75 = [
  [false, false, true, true, true, false, false],
  [false, true, true, true, true, true, false],
  [true, true, true, true, true, true, true],
  [true, true, true, true, true, true, true],
  [true, true, true, true, true, true, true],
  [false, true, true, true, true, true, false],
  [false, false, true, true, true, false, false],
];

List<List<int>> newBoard75() {
  final board = List.generate(7, (r) =>
      List.generate(7, (c) => validCells75[r][c] ? 1 : -1));
  board[3][3] = 0;
  return board;
}

int pegCount75(List<List<int>> board) {
  int count = 0;
  for (final row in board) {
    for (final cell in row) {
      if (cell == 1) count++;
    }
  }
  return count;
}

bool isValidJump75(List<List<int>> board, int fr, int fc, int tr, int tc) {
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

bool doJump75(List<List<int>> board, int fr, int fc, int tr, int tc) {
  if (!isValidJump75(board, fr, fc, tr, tc)) return false;
  final mr = fr + (tr - fr) ~/ 2;
  final mc = fc + (tc - fc) ~/ 2;
  board[fr][fc] = 0;
  board[mr][mc] = 0;
  board[tr][tc] = 1;
  return true;
}

bool checkWin75(List<List<int>> board, int pegCount) {
  return pegCount == 1 && board[3][3] == 1;
}

void main() {
  group('HiQ – board setup', () {
    test('initial board center is empty', () {
      final board = newBoard75();
      expect(board[3][3], 0);
    });

    test('corner cells are invalid (-1)', () {
      final board = newBoard75();
      expect(board[0][0], -1);
      expect(board[0][1], -1);
      expect(board[6][6], -1);
    });

    test('initial peg count is 36', () {
      // Hi-Q board has 37 valid cells minus 1 (center empty) = 36
      expect(pegCount75(newBoard75()), 36);
    });

    test('valid non-corner cells have pegs', () {
      final board = newBoard75();
      expect(board[1][1], 1);
      expect(board[2][0], 1);
    });
  });

  group('HiQ – isValidJump75', () {
    test('valid downward jump through center gap', () {
      final board = newBoard75();
      expect(isValidJump75(board, 1, 3, 3, 3), true);
    });

    test('invalid: no peg at middle', () {
      final board = newBoard75();
      board[2][3] = 0;
      expect(isValidJump75(board, 1, 3, 3, 3), false);
    });

    test('invalid: destination not empty', () {
      final board = newBoard75();
      board[3][3] = 1;
      expect(isValidJump75(board, 1, 3, 3, 3), false);
    });

    test('invalid: one step only', () {
      final board = newBoard75();
      expect(isValidJump75(board, 2, 3, 3, 3), false);
    });

    test('valid horizontal jump', () {
      final board = newBoard75();
      board[3][2] = 0;
      expect(isValidJump75(board, 3, 0, 3, 2), true);
    });
  });

  group('HiQ – doJump75 & checkWin75', () {
    test('jump removes middle peg and places at destination', () {
      final board = newBoard75();
      doJump75(board, 1, 3, 3, 3);
      expect(board[1][3], 0);
      expect(board[2][3], 0);
      expect(board[3][3], 1);
    });

    test('peg count decreases by 1 after each jump', () {
      final board = newBoard75();
      final before = pegCount75(board);
      doJump75(board, 1, 3, 3, 3);
      expect(pegCount75(board), before - 1);
    });

    test('win: 1 peg at center', () {
      final board = List.generate(7, (r) =>
          List.generate(7, (c) => validCells75[r][c] ? 0 : -1));
      board[3][3] = 1;
      expect(checkWin75(board, 1), true);
    });

    test('no win: 1 peg but not at center', () {
      final board = List.generate(7, (r) =>
          List.generate(7, (c) => validCells75[r][c] ? 0 : -1));
      board[2][2] = 1;
      expect(checkWin75(board, 1), false);
    });

    test('no win: multiple pegs remaining', () {
      expect(checkWin75(newBoard75(), 36), false);
    });
  });
}
