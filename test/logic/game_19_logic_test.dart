// Tests for Hangman logic (guess tracking, win/lose detection).
import 'package:flutter_test/flutter_test.dart';

bool isRevealed(String word, Set<String> guessed) =>
    word.split('').every(guessed.contains);

bool isGameOver(int wrongGuesses, int maxWrong) => wrongGuesses >= maxWrong;

int countWrong(String word, Set<String> guessed) =>
    guessed.where((l) => !word.contains(l)).length;

String maskedWord(String word, Set<String> guessed) =>
    word.split('').map((c) => guessed.contains(c) ? c : '_').join('');

void main() {
  group('Hangman – isRevealed', () {
    test('all letters guessed returns true', () {
      expect(isRevealed('cat', {'c', 'a', 't'}), true);
    });

    test('missing letter returns false', () {
      expect(isRevealed('cat', {'c', 'a'}), false);
    });

    test('extra guesses do not affect result', () {
      expect(isRevealed('cat', {'c', 'a', 't', 'z', 'q'}), true);
    });
  });

  group('Hangman – countWrong', () {
    test('no wrong guesses', () {
      expect(countWrong('hello', {'h', 'e', 'l', 'o'}), 0);
    });

    test('counts wrong guesses correctly', () {
      expect(countWrong('hello', {'h', 'z', 'x'}), 2);
    });

    test('all wrong', () {
      expect(countWrong('abc', {'x', 'y', 'z'}), 3);
    });
  });

  group('Hangman – isGameOver', () {
    test('not over when wrong < max', () {
      expect(isGameOver(5, 6), false);
    });

    test('over when wrong == max', () {
      expect(isGameOver(6, 6), true);
    });

    test('over when wrong > max', () {
      expect(isGameOver(7, 6), true);
    });
  });

  group('Hangman – maskedWord', () {
    test('no guesses shows all blanks', () {
      expect(maskedWord('hello', {}), '_____');
    });

    test('partial guesses', () {
      expect(maskedWord('hello', {'h', 'e'}), 'he___');
    });

    test('all guessed shows word', () {
      expect(maskedWord('hello', {'h', 'e', 'l', 'o'}), 'hello');
    });
  });
}
