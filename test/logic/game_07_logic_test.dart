// Tests for Connect Four core logic (lowestEmpty, checkWin, isFull).
import 'package:flutter_test/flutter_test.dart';

const int _rows = 6;
const int _cols = 7;

int lowestEmpty(List<List<int>> board, int col) {
  for (int r = _rows - 1; r >= 0; r--) {
    if (board[r][col] == 0) return r;
  }
  return -1;
}

bool isFull(List<List<int>> board) {
  for (int c = 0; c < _cols; c++) {
    if (board[0][c] == 0) return false;
  }
  return true;
}

bool checkWin(List<List<int>> board, int row, int col, int player) {
  const dirs = [
    [0, 1], [1, 0], [1, 1], [1, -1]
  ];
  for (final d in dirs) {
    int count = 1;
    for (final sign in [-1, 1]) {
      int r = row + d[0] * sign, c = col + d[1] * sign;
      while (r >= 0 && r < _rows && c >= 0 && c < _cols && board[r][c] == player) {
        count++;
        r += d[0] * sign;
        c += d[1] * sign;
      }
    }
    if (count >= 4) return true;
  }
  return false;
}

List<List<int>> emptyBoard() =>
    List.generate(_rows, (_) => List.filled(_cols, 0));

void main() {
  group('Connect Four – lowestEmpty', () {
    test('returns bottom row on empty column', () {
      final board = emptyBoard();
      expect(lowestEmpty(board, 0), _rows - 1);
    });

    test('returns -1 when column is full', () {
      final board = emptyBoard();
      for (int r = 0; r < _rows; r++) { board[r][3] = 1; }
      expect(lowestEmpty(board, 3), -1);
    });

    test('returns correct row when partially filled', () {
      final board = emptyBoard();
      board[5][0] = 1;
      board[4][0] = 2;
      expect(lowestEmpty(board, 0), 3);
    });
  });

  group('Connect Four – checkWin', () {
    test('detects horizontal win', () {
      final board = emptyBoard();
      for (int c = 0; c < 4; c++) { board[5][c] = 1; }
      expect(checkWin(board, 5, 3, 1), true);
    });

    test('detects vertical win', () {
      final board = emptyBoard();
      for (int r = 2; r < 6; r++) { board[r][3] = 2; }
      expect(checkWin(board, 5, 3, 2), true);
    });

    test('detects diagonal win (down-right)', () {
      final board = emptyBoard();
      for (int i = 0; i < 4; i++) { board[i + 2][i] = 1; }
      expect(checkWin(board, 5, 3, 1), true);
    });

    test('no false positive with 3 in a row', () {
      final board = emptyBoard();
      for (int c = 0; c < 3; c++) { board[5][c] = 1; }
      expect(checkWin(board, 5, 2, 1), false);
    });

    test('no false positive across players', () {
      final board = emptyBoard();
      for (int c = 0; c < 3; c++) { board[5][c] = 1; }
      board[5][3] = 2;
      expect(checkWin(board, 5, 2, 1), false);
    });
  });

  group('Connect Four – isFull', () {
    test('empty board is not full', () {
      expect(isFull(emptyBoard()), false);
    });

    test('completely filled board is full', () {
      final board = List.generate(_rows, (_) => List.filled(_cols, 1));
      expect(isFull(board), true);
    });

    test('board with one empty top cell is not full', () {
      final board = List.generate(_rows, (_) => List.filled(_cols, 1));
      board[0][3] = 0;
      expect(isFull(board), false);
    });
  });
}
