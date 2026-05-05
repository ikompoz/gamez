// Tests for Reaction Time game logic.
import 'package:flutter_test/flutter_test.dart';

int average(List<int> times) {
  if (times.isEmpty) { return 0; }
  return times.reduce((a, b) => a + b) ~/ times.length;
}

int? bestAvg(int current, int newAvg) {
  if (current == 0) { return newAvg; }
  return newAvg < current ? newAvg : current;
}

bool isSessionComplete(List<int> times) => times.length >= 5;

String ratingLabel(int ms) {
  if (ms < 200) { return 'Excellent'; }
  if (ms < 300) { return 'Good'; }
  if (ms < 400) { return 'Average'; }
  return 'Slow';
}

void main() {
  group('ReactionTime – average', () {
    test('average of identical values', () {
      expect(average([200, 200, 200]), 200);
    });

    test('average of varied values', () {
      expect(average([100, 200, 300, 400, 500]), 300);
    });

    test('empty list returns 0', () {
      expect(average([]), 0);
    });

    test('single value average is itself', () {
      expect(average([250]), 250);
    });

    test('integer truncation', () {
      expect(average([100, 101]), 100); // 201 ~/ 2
    });
  });

  group('ReactionTime – bestAvg', () {
    test('first session always saved', () {
      expect(bestAvg(0, 250), 250);
    });

    test('better avg replaces current best', () {
      expect(bestAvg(300, 200), 200);
    });

    test('worse avg keeps current best', () {
      expect(bestAvg(200, 350), 200);
    });

    test('equal avg keeps current best', () {
      expect(bestAvg(250, 250), 250);
    });
  });

  group('ReactionTime – isSessionComplete', () {
    test('5 times is complete', () {
      expect(isSessionComplete([1, 2, 3, 4, 5]), true);
    });

    test('4 times is not complete', () {
      expect(isSessionComplete([1, 2, 3, 4]), false);
    });

    test('more than 5 times is complete', () {
      expect(isSessionComplete([1, 2, 3, 4, 5, 6]), true);
    });

    test('empty is not complete', () {
      expect(isSessionComplete([]), false);
    });
  });

  group('ReactionTime – ratingLabel', () {
    test('under 200ms is Excellent', () {
      expect(ratingLabel(150), 'Excellent');
    });

    test('200-299ms is Good', () {
      expect(ratingLabel(250), 'Good');
    });

    test('300-399ms is Average', () {
      expect(ratingLabel(350), 'Average');
    });

    test('400ms+ is Slow', () {
      expect(ratingLabel(500), 'Slow');
    });
  });
}
