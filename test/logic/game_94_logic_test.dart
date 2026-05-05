// Tests for Odd One Out game logic.
import 'package:flutter_test/flutter_test.dart';

// The game shows N items from the same group + 1 odd item at a random position.
// Core logic: build the display list and identify the odd item index.

List<String> buildItems(List<String> group, String oddItem, int oddIndex) {
  final result = List<String>.from(group.take(group.length));
  result.insert(oddIndex, oddItem);
  return result;
}

bool isCorrect(int selected, int oddIndex) => selected == oddIndex;

int streakAfterCorrect(int streak) => streak + 1;
int streakAfterWrong(int streak) => 0;

void main() {
  group('OddOneOut – buildItems', () {
    test('odd item inserted at correct index', () {
      final items = buildItems(['A', 'B', 'C'], 'X', 1);
      expect(items[1], 'X');
      expect(items.length, 4);
    });

    test('odd item at index 0', () {
      final items = buildItems(['A', 'B', 'C'], 'X', 0);
      expect(items[0], 'X');
      expect(items[1], 'A');
    });

    test('odd item at last index', () {
      final items = buildItems(['A', 'B', 'C'], 'X', 3);
      expect(items.last, 'X');
    });

    test('surrounding items are from group', () {
      final group = ['Lion', 'Tiger', 'Leopard'];
      final items = buildItems(group, 'Apple', 2);
      expect(items[0], 'Lion');
      expect(items[1], 'Tiger');
      expect(items[2], 'Apple');
      expect(items[3], 'Leopard');
    });
  });

  group('OddOneOut – isCorrect', () {
    test('correct selection returns true', () {
      expect(isCorrect(2, 2), true);
    });

    test('wrong selection returns false', () {
      expect(isCorrect(1, 2), false);
    });
  });

  group('OddOneOut – streak', () {
    test('correct answer increments streak', () {
      expect(streakAfterCorrect(4), 5);
    });

    test('wrong answer resets streak to 0', () {
      expect(streakAfterWrong(7), 0);
    });

    test('streak starts at 0 before first answer', () {
      expect(streakAfterCorrect(0), 1);
    });
  });
}
