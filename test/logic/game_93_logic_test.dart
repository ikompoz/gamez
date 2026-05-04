// Tests for Sequence Guess — next-term prediction logic.
import 'package:flutter_test/flutter_test.dart';

// These helpers mirror the sequence types in the game.
int arithmeticNext(List<int> seq) => seq.last + (seq[1] - seq[0]);
int geometricNext(List<int> seq) => seq.last * (seq[1] ~/ seq[0]);
int fibonacciNext(List<int> seq) => seq[seq.length - 1] + seq[seq.length - 2];
int squaresNext(List<int> seq) {
  final n = seq.length + 1;
  return n * n;
}
int cubesNext(List<int> seq) {
  final n = seq.length + 1;
  return n * n * n;
}
int powersOf2Next(List<int> seq) => seq.last * 2;
int triangularNext(List<int> seq) {
  final n = seq.length + 1;
  return n * (n + 1) ~/ 2;
}

void main() {
  group('Sequence Guess – arithmetic', () {
    test('diff +3: [3,6,9,12] → 15', () {
      expect(arithmeticNext([3, 6, 9, 12]), 15);
    });

    test('diff +5: [5,10,15,20] → 25', () {
      expect(arithmeticNext([5, 10, 15, 20]), 25);
    });

    test('diff +1: [1,2,3,4] → 5', () {
      expect(arithmeticNext([1, 2, 3, 4]), 5);
    });
  });

  group('Sequence Guess – geometric', () {
    test('ratio 2: [2,4,8,16] → 32', () {
      expect(geometricNext([2, 4, 8, 16]), 32);
    });

    test('ratio 3: [3,9,27,81] → 243', () {
      expect(geometricNext([3, 9, 27, 81]), 243);
    });
  });

  group('Sequence Guess – fibonacci', () {
    test('[1,1,2,3,5] → 8', () {
      expect(fibonacciNext([1, 1, 2, 3, 5]), 8);
    });

    test('[1,2,3,5,8] → 13', () {
      expect(fibonacciNext([1, 2, 3, 5, 8]), 13);
    });
  });

  group('Sequence Guess – squares', () {
    test('[1,4,9,16] → 25 (5th term)', () {
      expect(squaresNext([1, 4, 9, 16]), 25);
    });
  });

  group('Sequence Guess – cubes', () {
    test('[1,8,27,64] → 125 (5th term)', () {
      expect(cubesNext([1, 8, 27, 64]), 125);
    });
  });

  group('Sequence Guess – powers of 2', () {
    test('[1,2,4,8] → 16', () {
      expect(powersOf2Next([1, 2, 4, 8]), 16);
    });

    test('[2,4,8,16] → 32', () {
      expect(powersOf2Next([2, 4, 8, 16]), 32);
    });
  });

  group('Sequence Guess – triangular', () {
    test('[1,3,6,10] → 15 (5th term)', () {
      expect(triangularNext([1, 3, 6, 10]), 15);
    });
  });
}
