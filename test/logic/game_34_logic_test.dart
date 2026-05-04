// Tests for Nim strategy logic.
import 'package:flutter_test/flutter_test.dart';

// Nim losing position: XOR of all pile sizes == 0
bool isLosingPosition(List<int> piles) =>
    piles.fold(0, (xor, p) => xor ^ p) == 0;

// Returns piles after removing [count] from [pile].
List<int>? removePieces(List<int> piles, int pile, int count) {
  if (pile < 0 || pile >= piles.length) return null;
  if (count <= 0 || count > piles[pile]) return null;
  final next = List<int>.from(piles);
  next[pile] -= count;
  return next;
}

// Returns a winning move [pile, count] if one exists, else null.
(int, int)? findWinningMove(List<int> piles) {
  final xorSum = piles.fold(0, (xor, p) => xor ^ p);
  if (xorSum == 0) return null; // already losing position
  for (int i = 0; i < piles.length; i++) {
    final target = piles[i] ^ xorSum;
    if (target < piles[i]) return (i, piles[i] - target);
  }
  return null;
}

void main() {
  group('Nim – isLosingPosition', () {
    test('single pile of 1 is winning (opponent takes last)', () {
      // XOR of [1] = 1 ≠ 0, so current player can win
      expect(isLosingPosition([1]), false);
    });

    test('[1,1] is a losing position (XOR=0)', () {
      expect(isLosingPosition([1, 1]), true);
    });

    test('[3,5,6] XOR=0 is losing', () {
      // 3^5^6 = 0
      expect(isLosingPosition([3, 5, 6]), true);
    });

    test('[1,2,3] XOR=0 is losing', () {
      // 1^2^3 = 0
      expect(isLosingPosition([1, 2, 3]), true);
    });

    test('[1,2,4] XOR=7 is winning', () {
      expect(isLosingPosition([1, 2, 4]), false);
    });
  });

  group('Nim – removePieces', () {
    test('valid removal', () {
      final result = removePieces([3, 5, 2], 1, 3);
      expect(result, [3, 2, 2]);
    });

    test('remove all from pile', () {
      final result = removePieces([3, 5, 2], 2, 2);
      expect(result, [3, 5, 0]);
    });

    test('returns null when removing more than pile size', () {
      expect(removePieces([3, 5, 2], 0, 5), isNull);
    });

    test('returns null for zero removal', () {
      expect(removePieces([3, 5, 2], 0, 0), isNull);
    });

    test('returns null for invalid pile index', () {
      expect(removePieces([3, 5, 2], 5, 1), isNull);
    });

    test('does not mutate original', () {
      final piles = [3, 5, 2];
      removePieces(piles, 0, 2);
      expect(piles[0], 3);
    });
  });

  group('Nim – findWinningMove', () {
    test('returns null for losing position', () {
      expect(findWinningMove([1, 2, 3]), isNull);
    });

    test('finds winning move for [1,2,4]', () {
      final move = findWinningMove([1, 2, 4]);
      expect(move, isNotNull);
      final (pile, count) = move!;
      final after = removePieces([1, 2, 4], pile, count)!;
      expect(isLosingPosition(after), true);
    });

    test('finds winning move for [4,5,6]', () {
      final move = findWinningMove([4, 5, 6]);
      expect(move, isNotNull);
      final (pile, count) = move!;
      final after = removePieces([4, 5, 6], pile, count)!;
      expect(isLosingPosition(after), true);
    });
  });
}
