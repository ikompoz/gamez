// Tests for 24 Game — expression evaluation reaching 24.
import 'package:flutter_test/flutter_test.dart';

double? applyOp(double a, double b, String op) {
  switch (op) {
    case '+': return a + b;
    case '-': return a - b;
    case '*': return a * b;
    case '/': return b == 0 ? null : a / b;
  }
  return null;
}

// Brute-force check if four numbers can make 24 using +,-,*,/
bool canMake24(List<double> nums) {
  if (nums.length == 1) return (nums[0] - 24).abs() < 1e-9;
  for (int i = 0; i < nums.length; i++) {
    for (int j = 0; j < nums.length; j++) {
      if (i == j) continue;
      final rest = [
        for (int k = 0; k < nums.length; k++)
          if (k != i && k != j) nums[k]
      ];
      for (final op in ['+', '-', '*', '/']) {
        final result = applyOp(nums[i], nums[j], op);
        if (result != null && canMake24([result, ...rest])) return true;
      }
    }
  }
  return false;
}

void main() {
  group('24 Game – applyOp', () {
    test('addition', () => expect(applyOp(3, 4, '+'), 7));
    test('subtraction', () => expect(applyOp(10, 4, '-'), 6));
    test('multiplication', () => expect(applyOp(3, 8, '*'), 24));
    test('division', () => expect(applyOp(24, 4, '/'), 6));
    test('division by zero returns null', () => expect(applyOp(5, 0, '/'), isNull));
  });

  group('24 Game – canMake24', () {
    test('[1,2,3,4] can make 24 (1*2*3*4)', () {
      expect(canMake24([1, 2, 3, 4]), true);
    });

    test('[3,3,8,8] can make 24 (8/(3-8/3))', () {
      expect(canMake24([3, 3, 8, 8]), true);
    });

    test('[4,4,4,4] can make 24 (4+4+4+4*? no — 4*4+4+4=24 yes)', () {
      expect(canMake24([4, 4, 4, 4]), true);
    });

    test('[6,6,6,6] can make 24 (6+6+6+6)', () {
      expect(canMake24([6, 6, 6, 6]), true);
    });

    test('[1,1,1,1] cannot make 24', () {
      expect(canMake24([1, 1, 1, 1]), false);
    });

    test('single number 24 is solved', () {
      expect(canMake24([24]), true);
    });

    test('single number not 24 is unsolved', () {
      expect(canMake24([7]), false);
    });
  });
}
