// Tests for Simon Says core logic.
import 'package:flutter_test/flutter_test.dart';

// Check if player's input matches the sequence up to the given index.
bool checkInput(List<int> sequence, List<int> playerInput) {
  if (playerInput.length > sequence.length) return false;
  for (int i = 0; i < playerInput.length; i++) {
    if (playerInput[i] != sequence[i]) return false;
  }
  return true;
}

bool isComplete(List<int> sequence, List<int> playerInput) =>
    playerInput.length == sequence.length && checkInput(sequence, playerInput);

int visibleDuration(int level) {
  final speed = (level / 5).floor();
  final ms = 800 - speed * 100;
  return ms < 300 ? 300 : ms;
}

int pauseDuration(int level) {
  final speed = (level / 5).floor();
  final ms = 400 - speed * 50;
  return ms < 200 ? 200 : ms;
}

void main() {
  group('SimonSays – checkInput', () {
    test('correct first element passes', () {
      expect(checkInput([2, 0, 1], [2]), true);
    });

    test('wrong first element fails', () {
      expect(checkInput([2, 0, 1], [1]), false);
    });

    test('full correct sequence passes', () {
      expect(checkInput([0, 3, 1, 2], [0, 3, 1, 2]), true);
    });

    test('full wrong sequence fails', () {
      expect(checkInput([0, 3, 1, 2], [0, 3, 2, 1]), false);
    });

    test('empty player input is always valid', () {
      expect(checkInput([1, 2, 3], []), true);
    });

    test('player input longer than sequence is invalid', () {
      expect(checkInput([1, 2], [1, 2, 3]), false);
    });
  });

  group('SimonSays – isComplete', () {
    test('returns true when all correct', () {
      expect(isComplete([1, 3, 2], [1, 3, 2]), true);
    });

    test('returns false when partially entered', () {
      expect(isComplete([1, 3, 2], [1, 3]), false);
    });

    test('returns false when last is wrong', () {
      expect(isComplete([1, 3, 2], [1, 3, 0]), false);
    });
  });

  group('SimonSays – speed', () {
    test('level 1 uses base duration 800ms', () {
      expect(visibleDuration(1), 800);
    });

    test('level 5 reduces by 100ms per speed step', () {
      expect(visibleDuration(5), 700);
    });

    test('duration is clamped at 300ms minimum', () {
      expect(visibleDuration(100), 300);
    });

    test('pause duration clamped at 200ms minimum', () {
      expect(pauseDuration(100), 200);
    });
  });
}
