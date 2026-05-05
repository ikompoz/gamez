// Tests for Countdown Numbers game logic.
import 'package:flutter_test/flutter_test.dart';

// Evaluate a simple left-to-right expression list: ['6', '+', '3', '×', '4']
// Operations: +, −, ×, ÷  (no precedence — left to right like the TV show)
int? evaluate(List<String> tokens) {
  if (tokens.isEmpty) { return null; }
  // Must start with a number and alternate number/operator
  if (tokens.length % 2 == 0) { return null; } // must be odd length
  int? result = int.tryParse(tokens[0]);
  if (result == null) { return null; }
  for (int i = 1; i < tokens.length; i += 2) {
    final op = tokens[i];
    final operand = int.tryParse(tokens[i + 1]);
    if (operand == null) { return null; }
    switch (op) {
      case '+': result = result! + operand;
      case '−': result = result! - operand;
      case '×': result = result! * operand;
      case '÷':
        if (operand == 0 || result! % operand != 0) { return null; }
        result = result ~/ operand;
    }
  }
  return result;
}

int diffToTarget(int? result, int target) {
  if (result == null) { return target; } // worst case
  return (result - target).abs();
}

void main() {
  group('CountdownNumbers – evaluate', () {
    test('single number', () {
      expect(evaluate(['42']), 42);
    });

    test('addition', () {
      expect(evaluate(['3', '+', '5']), 8);
    });

    test('subtraction', () {
      expect(evaluate(['10', '−', '4']), 6);
    });

    test('multiplication', () {
      expect(evaluate(['6', '×', '7']), 42);
    });

    test('exact division', () {
      expect(evaluate(['12', '÷', '4']), 3);
    });

    test('non-exact division returns null', () {
      expect(evaluate(['7', '÷', '2']), null);
    });

    test('division by zero returns null', () {
      expect(evaluate(['5', '÷', '0']), null);
    });

    test('chained left-to-right: 6+3×4 = 36 (left-to-right)', () {
      expect(evaluate(['6', '+', '3', '×', '4']), 36);
    });

    test('empty expression returns null', () {
      expect(evaluate([]), null);
    });
  });

  group('CountdownNumbers – diffToTarget', () {
    test('exact match gives diff 0', () {
      expect(diffToTarget(357, 357), 0);
    });

    test('off by 1', () {
      expect(diffToTarget(356, 357), 1);
    });

    test('null result gives target as diff', () {
      expect(diffToTarget(null, 100), 100);
    });
  });
}
