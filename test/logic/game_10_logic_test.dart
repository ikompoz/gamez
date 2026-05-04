// Tests for Lights Out toggle logic.
import 'package:flutter_test/flutter_test.dart';

const int _n = 5;

List<List<bool>> toggleCell(List<List<bool>> board, int row, int col) {
  final b = board.map((r) => List<bool>.from(r)).toList();
  const deltas = [[0, 0], [-1, 0], [1, 0], [0, -1], [0, 1]];
  for (final d in deltas) {
    final r = row + d[0], c = col + d[1];
    if (r >= 0 && r < _n && c >= 0 && c < _n) {
      b[r][c] = !b[r][c];
    }
  }
  return b;
}

bool allOff(List<List<bool>> board) {
  for (final row in board) {
    for (final cell in row) {
      if (cell) return false;
    }
  }
  return true;
}

void main() {
  group('Lights Out – toggleCell', () {
    test('toggles the tapped cell and its 4 neighbours', () {
      final board = List.generate(_n, (_) => List.filled(_n, false));
      final result = toggleCell(board, 2, 2);
      // Centre and its 4 neighbours should be on
      expect(result[2][2], true);
      expect(result[1][2], true);
      expect(result[3][2], true);
      expect(result[2][1], true);
      expect(result[2][3], true);
      // Corners should be unaffected
      expect(result[0][0], false);
      expect(result[4][4], false);
    });

    test('corner toggle only affects 3 cells', () {
      final board = List.generate(_n, (_) => List.filled(_n, false));
      final result = toggleCell(board, 0, 0);
      expect(result[0][0], true);
      expect(result[0][1], true);
      expect(result[1][0], true);
      // No out-of-bounds
      int onCount = 0;
      for (final row in result) {
        for (final cell in row) {
          if (cell) onCount++;
        }
      }
      expect(onCount, 3);
    });

    test('double toggle restores original state', () {
      final board = List.generate(_n, (_) => List.filled(_n, false));
      board[2][2] = true;
      final after1 = toggleCell(board, 1, 1);
      final after2 = toggleCell(after1, 1, 1);
      for (int r = 0; r < _n; r++) {
        for (int c = 0; c < _n; c++) {
          expect(after2[r][c], board[r][c]);
        }
      }
    });

    test('does not mutate the original board', () {
      final board = List.generate(_n, (_) => List.filled(_n, false));
      toggleCell(board, 2, 2);
      expect(board[2][2], false);
    });
  });

  group('Lights Out – allOff', () {
    test('all-false board returns true', () {
      final board = List.generate(_n, (_) => List.filled(_n, false));
      expect(allOff(board), true);
    });

    test('one light on returns false', () {
      final board = List.generate(_n, (_) => List.filled(_n, false));
      board[3][3] = true;
      expect(allOff(board), false);
    });
  });
}
