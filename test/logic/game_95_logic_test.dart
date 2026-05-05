// Tests for Pattern Lock game logic.
import 'package:flutter_test/flutter_test.dart';

// Pattern lock: player must replicate a sequence of dot indices (0-8 on 3x3 grid).
bool inputCorrect(List<int> sequence, List<int> playerInput) {
  if (playerInput.length != sequence.length) { return false; }
  for (int i = 0; i < sequence.length; i++) {
    if (playerInput[i] != sequence[i]) { return false; }
  }
  return true;
}

bool inputFailed(List<int> sequence, List<int> playerInput) {
  final checkLen = playerInput.length < sequence.length
      ? playerInput.length
      : sequence.length;
  for (int i = 0; i < checkLen; i++) {
    if (playerInput[i] != sequence[i]) { return true; }
  }
  return false;
}

bool isComplete(List<int> sequence, List<int> playerInput) =>
    playerInput.length >= sequence.length && inputCorrect(sequence, playerInput);

void main() {
  group('PatternLock – inputCorrect', () {
    test('matching sequences pass', () {
      expect(inputCorrect([0, 4, 8], [0, 4, 8]), true);
    });

    test('wrong element fails', () {
      expect(inputCorrect([0, 4, 8], [0, 4, 7]), false);
    });

    test('shorter player input fails', () {
      expect(inputCorrect([0, 4, 8], [0, 4]), false);
    });

    test('longer player input fails', () {
      expect(inputCorrect([0, 4], [0, 4, 8]), false);
    });

    test('empty sequences match', () {
      expect(inputCorrect([], []), true);
    });
  });

  group('PatternLock – inputFailed', () {
    test('wrong first dot immediately fails', () {
      expect(inputFailed([2, 4, 6], [3]), true);
    });

    test('correct prefix does not fail yet', () {
      expect(inputFailed([2, 4, 6], [2, 4]), false);
    });

    test('empty player input never fails', () {
      expect(inputFailed([1, 2, 3], []), false);
    });
  });

  group('PatternLock – isComplete', () {
    test('correct full sequence is complete', () {
      expect(isComplete([1, 5, 3], [1, 5, 3]), true);
    });

    test('correct partial sequence is not complete', () {
      expect(isComplete([1, 5, 3], [1, 5]), false);
    });

    test('wrong full sequence is not complete', () {
      expect(isComplete([1, 5, 3], [1, 5, 2]), false);
    });
  });

  group('PatternLock – dot grid', () {
    test('9 dots on a 3x3 grid', () {
      final dots = List.generate(9, (i) => i);
      expect(dots.length, 9);
      expect(dots.contains(0), true);
      expect(dots.contains(8), true);
    });

    test('dot positions are unique', () {
      final dots = List.generate(9, (i) => i);
      expect(dots.toSet().length, 9);
    });
  });
}
