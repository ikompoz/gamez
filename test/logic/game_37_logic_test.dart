// Tests for Gomoku win detection (5 in a row on a 15×15 board).
import 'package:flutter_test/flutter_test.dart';

const int _n = 15;

bool checkWin(List<List<int>> board, int row, int col, int player) {
  const dirs = [[0, 1], [1, 0], [1, 1], [1, -1]];
  for (final d in dirs) {
    int count = 1;
    for (final sign in [-1, 1]) {
      int r = row + d[0] * sign, c = col + d[1] * sign;
      while (r >= 0 && r < _n && c >= 0 && c < _n && board[r][c] == player) {
        count++;
        r += d[0] * sign;
        c += d[1] * sign;
      }
    }
    if (count >= 5) return true;
  }
  return false;
}

List<List<int>> emptyBoard() =>
    List.generate(_n, (_) => List.filled(_n, 0));

void main() {
  group('Gomoku – checkWin', () {
    test('5 in a row horizontally', () {
      final b = emptyBoard();
      for (int c = 3; c < 8; c++) { b[7][c] = 1; }
      expect(checkWin(b, 7, 7, 1), true);
    });

    test('5 in a column vertically', () {
      final b = emptyBoard();
      for (int r = 2; r < 7; r++) { b[r][5] = 2; }
      expect(checkWin(b, 6, 5, 2), true);
    });

    test('5 diagonally', () {
      final b = emptyBoard();
      for (int i = 0; i < 5; i++) { b[i][i] = 1; }
      expect(checkWin(b, 4, 4, 1), true);
    });

    test('only 4 in a row is not a win', () {
      final b = emptyBoard();
      for (int c = 0; c < 4; c++) { b[0][c] = 1; }
      expect(checkWin(b, 0, 3, 1), false);
    });

    test('interrupted row is not a win', () {
      final b = emptyBoard();
      for (int c = 0; c < 5; c++) { b[0][c] = 1; }
      b[0][2] = 2; // break the run
      expect(checkWin(b, 0, 4, 1), false);
    });

    test('no false positive for opponent pieces', () {
      final b = emptyBoard();
      for (int c = 0; c < 5; c++) { b[5][c] = 2; }
      expect(checkWin(b, 5, 4, 1), false);
    });
  });
}
