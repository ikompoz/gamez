// Tests for Mancala sow logic and win detection.
import 'package:flutter_test/flutter_test.dart';

// Standard Mancala (Kalah): 6 pits per player + 1 store each.
// pits[0..5] = player 1 pits, pits[6] = player 1 store
// pits[7..12] = player 2 pits, pits[13] = player 2 store
// Seeds start at 4 per pit.

List<int> initialBoard() => [4, 4, 4, 4, 4, 4, 0, 4, 4, 4, 4, 4, 4, 0];

// Sow seeds from pit index for player (1 or 2).
// Returns (newBoard, bonusTurn) — bonusTurn=true if last seed lands in own store.
(List<int>, bool) sow(List<int> board, int pitIdx, int player) {
  final b = List<int>.from(board);
  int seeds = b[pitIdx];
  if (seeds == 0) return (b, false);
  b[pitIdx] = 0;
  int idx = pitIdx;
  final opponentStore = player == 1 ? 13 : 6;
  while (seeds > 0) {
    idx = (idx + 1) % 14;
    if (idx == opponentStore) continue; // skip opponent's store
    b[idx]++;
    seeds--;
  }
  final ownStore = player == 1 ? 6 : 13;
  final bonusTurn = idx == ownStore;
  return (b, bonusTurn);
}

bool isGameOver(List<int> board) {
  final p1Empty = board.sublist(0, 6).every((s) => s == 0);
  final p2Empty = board.sublist(7, 13).every((s) => s == 0);
  return p1Empty || p2Empty;
}

int winner(List<int> board) {
  final p1 = board[6] + board.sublist(0, 6).fold(0, (s, v) => s + v);
  final p2 = board[13] + board.sublist(7, 13).fold(0, (s, v) => s + v);
  if (p1 > p2) return 1;
  if (p2 > p1) return 2;
  return 0; // draw
}

void main() {
  group('Mancala – initialBoard', () {
    test('has 48 total seeds', () {
      expect(initialBoard().fold(0, (s, v) => s + v), 48);
    });

    test('stores start empty', () {
      final b = initialBoard();
      expect(b[6], 0);
      expect(b[13], 0);
    });
  });

  group('Mancala – sow', () {
    test('seeds are distributed correctly', () {
      final b = initialBoard();
      final (next, bonus) = sow(b, 0, 1); // sow pit 0 (4 seeds)
      expect(next[0], 0);
      expect(next[1], 5);
      expect(next[2], 5);
      expect(next[3], 5);
      expect(next[4], 5);
      expect(bonus, false);
    });

    test('landing in own store gives bonus turn', () {
      // Pit 2 with 4 seeds: lands at pits 3,4,5,store(6)
      final b = List<int>.from(initialBoard());
      b[2] = 4;
      b[0] = 0; b[1] = 0; // clear others to isolate
      sow(b, 2, 1);
      // Actually standard initial board: pit 2 sows to 3,4,5,6 → bonus
      // Re-run on standard board
      final (_, bonus2) = sow(initialBoard(), 2, 1);
      expect(bonus2, true);
    });

    test('total seeds are conserved', () {
      final b = initialBoard();
      final (next, _) = sow(b, 3, 1);
      expect(next.fold(0, (s, v) => s + v), 48);
    });

    test('empty pit sow returns unchanged board', () {
      final b = initialBoard();
      b[0] = 0;
      final (next, _) = sow(b, 0, 1);
      expect(next, b);
    });
  });

  group('Mancala – isGameOver', () {
    test('not over on initial board', () {
      expect(isGameOver(initialBoard()), false);
    });

    test('over when player 1 pits are empty', () {
      final b = [0, 0, 0, 0, 0, 0, 24, 4, 4, 4, 4, 4, 4, 0];
      expect(isGameOver(b), true);
    });

    test('over when player 2 pits are empty', () {
      final b = [4, 4, 4, 4, 4, 4, 0, 0, 0, 0, 0, 0, 0, 24];
      expect(isGameOver(b), true);
    });
  });

  group('Mancala – winner', () {
    test('player with more seeds wins', () {
      final b = [0, 0, 0, 0, 0, 0, 30, 0, 0, 0, 0, 0, 0, 18];
      expect(winner(b), 1);
    });

    test('draw when equal', () {
      final b = [0, 0, 0, 0, 0, 0, 24, 0, 0, 0, 0, 0, 0, 24];
      expect(winner(b), 0);
    });
  });
}
