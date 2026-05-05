import 'package:flutter_test/flutter_test.dart';

// Re-implemented logic from game_22_number_puzzle (8-Puzzle / sliding tiles)

const int n = 3;
const List<int> goal = [1, 2, 3, 4, 5, 6, 7, 8, 0];

// Return valid neighbor indices for a blank at idx
List<int> neighbors(int idx) {
  final r = idx ~/ n;
  final c = idx % n;
  final result = <int>[];
  if (r > 0) result.add((r - 1) * n + c);
  if (r < n - 1) result.add((r + 1) * n + c);
  if (c > 0) result.add(r * n + c - 1);
  if (c < n - 1) result.add(r * n + c + 1);
  return result;
}

// Check element-wise equality
bool listEq(List<int> a, List<int> b) {
  for (int i = 0; i < a.length; i++) {
    if (a[i] != b[i]) return false;
  }
  return true;
}

// Apply a tap: move tile at idx to blank position if adjacent
List<int>? applyTap(List<int> tiles, int idx) {
  final blank = tiles.indexOf(0);
  if (!neighbors(blank).contains(idx)) return null;
  final next = List<int>.from(tiles);
  next[blank] = next[idx];
  next[idx] = 0;
  return next;
}

// Check win condition
bool isWon(List<int> tiles) => listEq(tiles, goal);

void main() {
  group('NumberPuzzle – neighbors', () {
    test('center cell (idx 4) has 4 neighbors', () {
      expect(neighbors(4), containsAll([1, 3, 5, 7]));
      expect(neighbors(4).length, 4);
    });

    test('corner cell (idx 0) has 2 neighbors', () {
      expect(neighbors(0), containsAll([1, 3]));
      expect(neighbors(0).length, 2);
    });

    test('corner cell (idx 8) has 2 neighbors', () {
      expect(neighbors(8), containsAll([5, 7]));
      expect(neighbors(8).length, 2);
    });

    test('edge cell (idx 1) has 3 neighbors', () {
      expect(neighbors(1), containsAll([0, 2, 4]));
      expect(neighbors(1).length, 3);
    });

    test('edge cell (idx 3) has 3 neighbors', () {
      expect(neighbors(3), containsAll([0, 4, 6]));
      expect(neighbors(3).length, 3);
    });
  });

  group('NumberPuzzle – listEq', () {
    test('equal lists returns true', () {
      expect(listEq([1, 2, 3], [1, 2, 3]), isTrue);
    });

    test('different lists returns false', () {
      expect(listEq([1, 2, 3], [1, 2, 4]), isFalse);
    });

    test('goal vs goal is true', () {
      expect(listEq(goal, goal), isTrue);
    });

    test('goal vs shuffled is false', () {
      expect(listEq(goal, [0, 1, 2, 3, 4, 5, 6, 7, 8]), isFalse);
    });
  });

  group('NumberPuzzle – applyTap', () {
    test('tapping non-adjacent tile returns null', () {
      // blank at 8; tile at 0 is not adjacent
      expect(applyTap(goal, 0), isNull);
    });

    test('tapping adjacent tile moves it to blank', () {
      // blank at 8, tap 7 -> tile 8 goes to blank, 0 to pos 7
      final result = applyTap(goal, 7);
      expect(result, isNotNull);
      expect(result![7], 0);
      expect(result[8], 8);
    });

    test('tapping above blank works', () {
      // blank at 8, tap 5 (above-right neighbor)
      final result = applyTap(goal, 5);
      expect(result, isNotNull);
      expect(result![8], 6);
      expect(result[5], 0);
    });

    test('blank at idx 4, tap idx 1 is valid', () {
      final tiles = [1, 2, 3, 4, 0, 6, 7, 8, 5];
      final result = applyTap(tiles, 1);
      expect(result, isNotNull);
      expect(result![4], 2);
      expect(result[1], 0);
    });
  });

  group('NumberPuzzle – isWon', () {
    test('goal state is won', () {
      expect(isWon(goal), isTrue);
    });

    test('scrambled state is not won', () {
      expect(isWon([0, 1, 2, 3, 4, 5, 6, 7, 8]), isFalse);
    });

    test('almost solved (last two swapped) is not won', () {
      expect(isWon([1, 2, 3, 4, 5, 6, 7, 0, 8]), isFalse);
    });

    test('after valid move to goal is won', () {
      // one move away: blank at 7, tile 8 at 8
      final almostDone = [1, 2, 3, 4, 5, 6, 7, 0, 8];
      final result = applyTap(almostDone, 8)!;
      expect(isWon(result), isTrue);
    });
  });
}
