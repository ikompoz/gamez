import 'package:flutter_test/flutter_test.dart';

// --- Re-implemented logic ---

// Convert (row, col) to algebraic square notation.
// Row 0 = rank 8, col 0 = file 'a'.
String toSq(int r, int c) {
  return '${String.fromCharCode('a'.codeUnitAt(0) + c)}${8 - r}';
}

// Convert algebraic square notation to (row, col).
(int, int) fromSq(String sq) {
  final c = sq.codeUnitAt(0) - 'a'.codeUnitAt(0);
  final r = 8 - int.parse(sq[1]);
  return (r, c);
}

// Check if a move matches the puzzle solution.
bool isSolutionMove(String from, String to, String solution) {
  return '$from$to' == solution;
}

// Execute a move on a board (mutates a copy); returns the new board.
List<List<String>> executeMove(List<List<String>> board, String from, String to) {
  final newBoard = board.map((r) => List<String>.from(r)).toList();
  final (fr, fc) = fromSq(from);
  final (tr, tc) = fromSq(to);
  newBoard[tr][tc] = newBoard[fr][fc];
  newBoard[fr][fc] = '.';
  return newBoard;
}

// Determine whether a piece at (r,c) is a white piece (uppercase, not '.').
bool isWhitePiece(String piece) {
  return piece != '.' && piece == piece.toUpperCase();
}

void main() {
  group('Chess Puzzles – toSq', () {
    test('row 0 col 0 → a8', () => expect(toSq(0, 0), 'a8'));
    test('row 7 col 0 → a1', () => expect(toSq(7, 0), 'a1'));
    test('row 7 col 4 → e1', () => expect(toSq(7, 4), 'e1'));
    test('row 0 col 7 → h8', () => expect(toSq(0, 7), 'h8'));
    test('row 4 col 3 → d4', () => expect(toSq(4, 3), 'd4'));
  });

  group('Chess Puzzles – fromSq', () {
    test('a8 → (0,0)', () => expect(fromSq('a8'), (0, 0)));
    test('a1 → (7,0)', () => expect(fromSq('a1'), (7, 0)));
    test('e1 → (7,4)', () => expect(fromSq('e1'), (7, 4)));
    test('h8 → (0,7)', () => expect(fromSq('h8'), (0, 7)));
    test('e8 → (0,4)', () => expect(fromSq('e8'), (0, 4)));

    test('toSq and fromSq are inverses', () {
      for (int r = 0; r < 8; r++) {
        for (int c = 0; c < 8; c++) {
          expect(fromSq(toSq(r, c)), (r, c));
        }
      }
    });
  });

  group('Chess Puzzles – isSolutionMove', () {
    test('correct move matches', () {
      expect(isSolutionMove('e1', 'e8', 'e1e8'), true);
    });

    test('wrong destination is incorrect', () {
      expect(isSolutionMove('e1', 'e7', 'e1e8'), false);
    });

    test('wrong source is incorrect', () {
      expect(isSolutionMove('d1', 'e8', 'e1e8'), false);
    });

    test('reverse move is incorrect', () {
      expect(isSolutionMove('e8', 'e1', 'e1e8'), false);
    });

    test('g1a7 queen strike matches', () {
      expect(isSolutionMove('g1', 'a7', 'g1a7'), true);
    });
  });

  group('Chess Puzzles – executeMove', () {
    // Simple 2-row board for testing
    final simpleBoard = [
      ['R', '.', '.', '.', '.', '.', '.', '.'],
      ['.', '.', '.', '.', '.', '.', '.', '.'],
      ['.', '.', '.', '.', '.', '.', '.', '.'],
      ['.', '.', '.', '.', '.', '.', '.', '.'],
      ['.', '.', '.', '.', '.', '.', '.', '.'],
      ['.', '.', '.', '.', '.', '.', '.', '.'],
      ['.', '.', '.', '.', '.', '.', '.', '.'],
      ['.', '.', '.', '.', '.', '.', '.', '.'],
    ];

    test('rook at a8 moves to a1: piece appears at destination', () {
      final result = executeMove(simpleBoard, 'a8', 'a1');
      expect(result[7][0], 'R');
    });

    test('rook at a8 moves to a1: source is empty', () {
      final result = executeMove(simpleBoard, 'a8', 'a1');
      expect(result[0][0], '.');
    });

    test('original board is not mutated', () {
      executeMove(simpleBoard, 'a8', 'a1');
      expect(simpleBoard[0][0], 'R');
    });

    test('capturing piece: destination piece replaced', () {
      final board = simpleBoard.map((r) => List<String>.from(r)).toList();
      board[7][0] = 'k'; // black king at a1
      final result = executeMove(board, 'a8', 'a1');
      expect(result[7][0], 'R'); // rook replaces king
    });
  });

  group('Chess Puzzles – isWhitePiece', () {
    test('R is white', () => expect(isWhitePiece('R'), true));
    test('Q is white', () => expect(isWhitePiece('Q'), true));
    test('K is white', () => expect(isWhitePiece('K'), true));
    test('r is black (not white)', () => expect(isWhitePiece('r'), false));
    test('k is black (not white)', () => expect(isWhitePiece('k'), false));
    test('. is not a white piece', () => expect(isWhitePiece('.'), false));
  });
}
