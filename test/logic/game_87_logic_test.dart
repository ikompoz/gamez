// Tests for Knight's Tour logic.
import 'package:flutter_test/flutter_test.dart';

const _n = 6;

const knightMoves = [
  [-2, -1], [-2, 1], [-1, -2], [-1, 2],
  [1, -2], [1, 2], [2, -1], [2, 1],
];

bool isValidMove(List<List<int>> board, int r, int c) {
  return r >= 0 && r < _n && c >= 0 && c < _n && board[r][c] == -1;
}

bool canReach(int fromR, int fromC, int toR, int toC) {
  for (final m in knightMoves) {
    if (fromR + m[0] == toR && fromC + m[1] == toC) return true;
  }
  return false;
}

List<List<int>> validMoves(List<List<int>> board, int r, int c) {
  final moves = <List<int>>[];
  for (final m in knightMoves) {
    final nr = r + m[0], nc = c + m[1];
    if (isValidMove(board, nr, nc)) moves.add([nr, nc]);
  }
  return moves;
}

List<List<int>> emptyBoard() => List.generate(_n, (_) => List.filled(_n, -1));

void main() {
  group('KnightTour – canReach', () {
    test('L-shape up-right is valid', () {
      expect(canReach(4, 4, 2, 5), true);
    });

    test('L-shape down-left is valid', () {
      expect(canReach(2, 2, 4, 1), true);
    });

    test('one step right is not a knight move', () {
      expect(canReach(0, 0, 0, 1), false);
    });

    test('two steps diagonal is not a knight move', () {
      expect(canReach(0, 0, 2, 2), false);
    });

    test('all 8 knight moves are reachable', () {
      int count = 0;
      for (final m in knightMoves) {
        if (canReach(3, 3, 3 + m[0], 3 + m[1])) count++;
      }
      expect(count, 8);
    });
  });

  group('KnightTour – isValidMove', () {
    test('unvisited cell in bounds is valid', () {
      final board = emptyBoard();
      expect(isValidMove(board, 2, 3), true);
    });

    test('already visited cell is invalid', () {
      final board = emptyBoard();
      board[1][1] = 0;
      expect(isValidMove(board, 1, 1), false);
    });

    test('out-of-bounds cell is invalid', () {
      final board = emptyBoard();
      expect(isValidMove(board, -1, 0), false);
      expect(isValidMove(board, 0, _n), false);
    });
  });

  group('KnightTour – validMoves', () {
    test('corner cell has 2 moves on empty board', () {
      final board = emptyBoard();
      expect(validMoves(board, 0, 0).length, 2);
    });

    test('central cell has 8 moves on empty board', () {
      final board = emptyBoard();
      expect(validMoves(board, 3, 3).length, 8);
    });

    test('no valid moves when all neighbours visited', () {
      final board = List.generate(_n, (_) => List.filled(_n, 0));
      // All cells visited - no valid moves anywhere
      expect(validMoves(board, 3, 3).length, 0);
    });
  });

  group('KnightTour – win condition', () {
    test('tour complete when all cells visited', () {
      final board = List.generate(_n, (r) => List.generate(_n, (c) => r * _n + c));
      final allVisited = board.every((row) => row.every((v) => v >= 0));
      expect(allVisited, true);
    });
  });
}
