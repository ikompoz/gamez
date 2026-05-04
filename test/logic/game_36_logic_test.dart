// Tests for Tic-Tac-Toe win detection and draw logic.
import 'package:flutter_test/flutter_test.dart';

// board: 9 cells, 0=empty, 1=X, 2=O
int? checkWinner(List<int> board) {
  const lines = [
    [0, 1, 2], [3, 4, 5], [6, 7, 8], // rows
    [0, 3, 6], [1, 4, 7], [2, 5, 8], // cols
    [0, 4, 8], [2, 4, 6],             // diagonals
  ];
  for (final line in lines) {
    final a = board[line[0]], b = board[line[1]], c = board[line[2]];
    if (a != 0 && a == b && b == c) return a;
  }
  return null;
}

bool isDraw(List<int> board) =>
    checkWinner(board) == null && !board.contains(0);

void main() {
  group('Tic-Tac-Toe – checkWinner', () {
    test('no winner on empty board', () {
      expect(checkWinner(List.filled(9, 0)), isNull);
    });

    test('detects row win for X', () {
      final board = [1, 1, 1, 0, 0, 0, 0, 0, 0];
      expect(checkWinner(board), 1);
    });

    test('detects column win for O', () {
      final board = [2, 0, 0, 2, 0, 0, 2, 0, 0];
      expect(checkWinner(board), 2);
    });

    test('detects diagonal win for X', () {
      final board = [1, 0, 0, 0, 1, 0, 0, 0, 1];
      expect(checkWinner(board), 1);
    });

    test('detects anti-diagonal win for O', () {
      final board = [0, 0, 2, 0, 2, 0, 2, 0, 0];
      expect(checkWinner(board), 2);
    });

    test('no winner when only 2 in a row', () {
      final board = [1, 1, 0, 0, 0, 0, 0, 0, 0];
      expect(checkWinner(board), isNull);
    });
  });

  group('Tic-Tac-Toe – isDraw', () {
    test('full board with no winner is a draw', () {
      // X O X / O X O / O X O
      final board = [1, 2, 1, 2, 1, 2, 2, 1, 2];
      expect(isDraw(board), true);
    });

    test('board with winner is not a draw', () {
      final board = [1, 1, 1, 2, 2, 0, 0, 0, 0];
      expect(isDraw(board), false);
    });

    test('incomplete board is not a draw', () {
      expect(isDraw(List.filled(9, 0)), false);
    });
  });
}
