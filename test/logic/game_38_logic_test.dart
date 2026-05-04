// Tests for Reversi (Othello) flip and valid-move logic.
import 'package:flutter_test/flutter_test.dart';

const int _n = 8;

// board: 0=empty, 1=black, 2=white
List<List<int>> emptyBoard() =>
    List.generate(_n, (_) => List.filled(_n, 0));

List<List<int>> startBoard() {
  final b = emptyBoard();
  b[3][3] = 2; b[3][4] = 1;
  b[4][3] = 1; b[4][4] = 2;
  return b;
}

int opponent(int player) => player == 1 ? 2 : 1;

// Returns list of flipped cells when player places at (r,c), or empty if invalid.
List<(int, int)> flippedCells(List<List<int>> board, int r, int c, int player) {
  if (board[r][c] != 0) return [];
  final opp = opponent(player);
  final flipped = <(int, int)>[];
  const dirs = [[-1,-1],[-1,0],[-1,1],[0,-1],[0,1],[1,-1],[1,0],[1,1]];
  for (final d in dirs) {
    final line = <(int, int)>[];
    int nr = r + d[0], nc = c + d[1];
    while (nr >= 0 && nr < _n && nc >= 0 && nc < _n && board[nr][nc] == opp) {
      line.add((nr, nc));
      nr += d[0]; nc += d[1];
    }
    if (line.isNotEmpty && nr >= 0 && nr < _n && nc >= 0 && nc < _n && board[nr][nc] == player) {
      flipped.addAll(line);
    }
  }
  return flipped;
}

bool isValidMove(List<List<int>> board, int r, int c, int player) =>
    flippedCells(board, r, c, player).isNotEmpty;

void main() {
  group('Reversi – startBoard', () {
    test('has 4 discs at start', () {
      final b = startBoard();
      int count = 0;
      for (final row in b) {
        for (final cell in row) {
          if (cell != 0) count++;
        }
      }
      expect(count, 4);
    });
  });

  group('Reversi – flippedCells', () {
    test('black can flip one white disc at start', () {
      final b = startBoard();
      // Black at (2,3) flips white at (3,3)
      final flipped = flippedCells(b, 2, 3, 1);
      expect(flipped, contains((3, 3)));
      expect(flipped.length, 1);
    });

    test('returns empty for occupied cell', () {
      final b = startBoard();
      expect(flippedCells(b, 3, 3, 1), isEmpty);
    });

    test('returns empty for move with no sandwiched discs', () {
      final b = startBoard();
      expect(flippedCells(b, 0, 0, 1), isEmpty);
    });
  });

  group('Reversi – isValidMove', () {
    test('valid black opening moves', () {
      final b = startBoard();
      expect(isValidMove(b, 2, 3, 1), true);
      expect(isValidMove(b, 3, 2, 1), true);
      expect(isValidMove(b, 4, 5, 1), true);
      expect(isValidMove(b, 5, 4, 1), true);
    });

    test('corners are not valid at start', () {
      final b = startBoard();
      expect(isValidMove(b, 0, 0, 1), false);
      expect(isValidMove(b, 7, 7, 1), false);
    });
  });
}
