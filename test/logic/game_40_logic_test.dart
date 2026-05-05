import 'package:flutter_test/flutter_test.dart';

// ── Re-implemented logic ──────────────────────────────────────────────────────
// Piece values: 0=empty 1=red 2=black 3=red king 4=black king

bool isPlayer(int v) => v == 1 || v == 3;
bool isAI(int v) => v == 2 || v == 4;
bool isKing(int v) => v == 3 || v == 4;

class Move {
  final int fr, fc, tr, tc;
  final int? capR, capC;
  const Move(this.fr, this.fc, this.tr, this.tc, [this.capR, this.capC]);
}

List<(int, int)> moveDirs(int v) {
  if (v == 1) return [(-1, -1), (-1, 1)];
  if (v == 2) return [(1, -1), (1, 1)];
  return [(-1, -1), (-1, 1), (1, -1), (1, 1)]; // kings
}

List<Move> movesFor(List<List<int>> b, int r, int c) {
  final v = b[r][c];
  if (v == 0) return [];
  final dirs = moveDirs(v);
  final moves = <Move>[];
  final captures = <Move>[];
  for (final (dr, dc) in dirs) {
    final nr = r + dr, nc = c + dc;
    if (nr < 0 || nr > 7 || nc < 0 || nc > 7) continue;
    final nb = b[nr][nc];
    if (nb == 0) {
      moves.add(Move(r, c, nr, nc));
    } else {
      final isOpp = isPlayer(v) ? isAI(nb) : isPlayer(nb);
      if (isOpp) {
        final jr = nr + dr, jc = nc + dc;
        if (jr >= 0 && jr <= 7 && jc >= 0 && jc <= 7 && b[jr][jc] == 0) {
          captures.add(Move(r, c, jr, jc, nr, nc));
        }
      }
    }
  }
  return captures.isNotEmpty ? captures : moves;
}

List<List<int>> emptyBoard() =>
    List.generate(8, (_) => List.generate(8, (_) => 0));

void applyMove(List<List<int>> b, Move m) {
  final piece = b[m.fr][m.fc];
  b[m.tr][m.tc] = piece;
  b[m.fr][m.fc] = 0;
  if (m.capR != null) b[m.capR!][m.capC!] = 0;
  if (piece == 1 && m.tr == 0) b[m.tr][m.tc] = 3; // red king
  if (piece == 2 && m.tr == 7) b[m.tr][m.tc] = 4; // black king
}

List<Move> allMoves(List<List<int>> b, bool player) {
  final all = <Move>[];
  for (int r = 0; r < 8; r++) {
    for (int c = 0; c < 8; c++) {
      final v = b[r][c];
      if (player ? isPlayer(v) : isAI(v)) {
        all.addAll(movesFor(b, r, c));
      }
    }
  }
  final caps = all.where((m) => m.capR != null).toList();
  return caps.isNotEmpty ? caps : all;
}

// ── Tests ─────────────────────────────────────────────────────────────────────

void main() {
  group('Checkers – piece type helpers', () {
    test('isPlayer identifies red pieces', () {
      expect(isPlayer(1), isTrue);
      expect(isPlayer(3), isTrue);
      expect(isPlayer(2), isFalse);
      expect(isPlayer(4), isFalse);
      expect(isPlayer(0), isFalse);
    });

    test('isAI identifies black pieces', () {
      expect(isAI(2), isTrue);
      expect(isAI(4), isTrue);
      expect(isAI(1), isFalse);
      expect(isAI(3), isFalse);
    });

    test('isKing identifies king pieces', () {
      expect(isKing(3), isTrue);
      expect(isKing(4), isTrue);
      expect(isKing(1), isFalse);
      expect(isKing(2), isFalse);
    });
  });

  group('Checkers – moveDirs', () {
    test('red piece moves up (negative row)', () {
      final dirs = moveDirs(1);
      expect(dirs.every((d) => d.$1 == -1), isTrue);
      expect(dirs.length, 2);
    });

    test('black piece moves down (positive row)', () {
      final dirs = moveDirs(2);
      expect(dirs.every((d) => d.$1 == 1), isTrue);
      expect(dirs.length, 2);
    });

    test('kings move in all four diagonal directions', () {
      expect(moveDirs(3).length, 4);
      expect(moveDirs(4).length, 4);
    });
  });

  group('Checkers – movesFor', () {
    test('red piece in middle has two moves forward', () {
      final b = emptyBoard();
      b[4][3] = 1;
      final moves = movesFor(b, 4, 3);
      expect(moves.length, 2);
      expect(moves.every((m) => m.tr == 3), isTrue);
    });

    test('capture is mandatory: only captures returned when available', () {
      final b = emptyBoard();
      b[4][3] = 1; // red
      b[3][4] = 2; // black in capture path
      // landing square (2,5) must be empty (it is)
      final moves = movesFor(b, 4, 3);
      expect(moves.every((m) => m.capR != null), isTrue);
    });

    test('no moves for empty square', () {
      final b = emptyBoard();
      expect(movesFor(b, 3, 3), isEmpty);
    });

    test('piece blocked at board edge has fewer moves', () {
      final b = emptyBoard();
      b[1][0] = 1; // red near left edge — only one diagonal forward
      final moves = movesFor(b, 1, 0);
      expect(moves.length, 1);
      expect(moves.first.tc, 1);
    });

    test('king can move both forward and backward', () {
      final b = emptyBoard();
      b[4][3] = 3; // red king in centre
      final moves = movesFor(b, 4, 3);
      final rows = moves.map((m) => m.tr).toSet();
      expect(rows.contains(3), isTrue); // forward (up)
      expect(rows.contains(5), isTrue); // backward (down)
    });
  });

  group('Checkers – applyMove', () {
    test('piece moves to new square and source becomes empty', () {
      final b = emptyBoard();
      b[5][2] = 1;
      applyMove(b, Move(5, 2, 4, 3));
      expect(b[4][3], 1);
      expect(b[5][2], 0);
    });

    test('captured piece is removed from board', () {
      final b = emptyBoard();
      b[4][3] = 1;
      b[3][4] = 2;
      applyMove(b, Move(4, 3, 2, 5, 3, 4));
      expect(b[3][4], 0);
      expect(b[2][5], 1);
    });

    test('red piece promoted to king on row 0', () {
      final b = emptyBoard();
      b[1][2] = 1;
      applyMove(b, Move(1, 2, 0, 3));
      expect(b[0][3], 3);
    });

    test('black piece promoted to king on row 7', () {
      final b = emptyBoard();
      b[6][3] = 2;
      applyMove(b, Move(6, 3, 7, 4));
      expect(b[7][4], 4);
    });
  });

  group('Checkers – allMoves mandatory captures', () {
    test('when a capture exists, only captures are returned', () {
      final b = emptyBoard();
      b[5][2] = 1; // red
      b[5][6] = 1; // another red with no capture
      b[4][3] = 2; // capturable black; landing (3,4) clear
      final moves = allMoves(b, true);
      expect(moves.every((m) => m.capR != null), isTrue);
    });

    test('no moves when no pieces remain', () {
      final b = emptyBoard();
      expect(allMoves(b, true), isEmpty);
      expect(allMoves(b, false), isEmpty);
    });
  });
}
