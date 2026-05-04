// Tests for Towers of Hanoi move validation and minimum-moves formula.
import 'package:flutter_test/flutter_test.dart';

// State: three pegs, each a stack of discs (largest disc = highest number).
// Valid move: top disc of src to top of dst, only if dst is empty or
// top disc of dst is larger than moving disc.

bool canMove(List<List<int>> pegs, int src, int dst) {
  if (src == dst) return false;
  if (pegs[src].isEmpty) return false;
  if (pegs[dst].isEmpty) return true;
  return pegs[src].last < pegs[dst].last;
}

List<List<int>>? move(List<List<int>> pegs, int src, int dst) {
  if (!canMove(pegs, src, dst)) return null;
  final next = pegs.map((p) => List<int>.from(p)).toList();
  next[dst].add(next[src].removeLast());
  return next;
}

bool isSolved(List<List<int>> pegs, int numDiscs) {
  return pegs[2].length == numDiscs;
}

int minMoves(int numDiscs) => (1 << numDiscs) - 1; // 2^n - 1

void main() {
  group('Towers of Hanoi – canMove', () {
    test('can move to empty peg', () {
      final pegs = <List<int>>[[3, 2, 1], [], []];
      expect(canMove(pegs, 0, 1), true);
    });

    test('cannot move larger onto smaller', () {
      final pegs = <List<int>>[[3, 2], [1], []];
      expect(canMove(pegs, 0, 1), false);
    });

    test('can move smaller onto larger', () {
      // peg[1] = [2,1], last disc = 1; peg[0] = [3], last disc = 3 → 1 < 3 → valid
      final pegs = <List<int>>[[3], [2, 1], []];
      expect(canMove(pegs, 1, 0), true);
    });

    test('cannot move from empty peg', () {
      final pegs = <List<int>>[[], [3, 2, 1], []];
      expect(canMove(pegs, 0, 2), false);
    });

    test('cannot move to same peg', () {
      final pegs = <List<int>>[[3, 2, 1], [], []];
      expect(canMove(pegs, 0, 0), false);
    });
  });

  group('Towers of Hanoi – move', () {
    test('valid move transfers disc', () {
      final pegs = <List<int>>[[3, 2, 1], [], []];
      final result = move(pegs, 0, 1);
      expect(result, isNotNull);
      expect(result![0], [3, 2]);
      expect(result[1], [1]);
    });

    test('invalid move returns null', () {
      final pegs = <List<int>>[[3, 2], [1], []];
      expect(move(pegs, 0, 1), isNull);
    });

    test('does not mutate original', () {
      final pegs = <List<int>>[[3, 2, 1], [], []];
      move(pegs, 0, 1);
      expect(pegs[0], [3, 2, 1]);
      expect(pegs[1], []);
    });
  });

  group('Towers of Hanoi – isSolved', () {
    test('all discs on peg 2 is solved', () {
      final pegs = <List<int>>[[], [], [3, 2, 1]];
      expect(isSolved(pegs, 3), true);
    });

    test('incomplete transfer is not solved', () {
      final pegs = <List<int>>[[3], [], [2, 1]];
      expect(isSolved(pegs, 3), false);
    });
  });

  group('Towers of Hanoi – minMoves', () {
    test('1 disc requires 1 move', () {
      expect(minMoves(1), 1);
    });

    test('2 discs require 3 moves', () {
      expect(minMoves(2), 3);
    });

    test('3 discs require 7 moves', () {
      expect(minMoves(3), 7);
    });

    test('4 discs require 15 moves', () {
      expect(minMoves(4), 15);
    });
  });
}
