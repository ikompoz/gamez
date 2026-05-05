// Tests for Stroop Test game logic.
import 'package:flutter_test/flutter_test.dart';

// Stroop test: word displayed in a color (ink). Player must tap the ink color,
// NOT the word meaning. Correct answer = correctColorIndex (index of ink color).

const words = ['RED', 'BLUE', 'GREEN', 'YELLOW', 'PURPLE'];

// Generate a question: wordIdx != colorIdx (mismatch is the challenge)
Map<String, int> makeQuestion(int wordIdx, int colorIdx) {
  assert(wordIdx != colorIdx, 'Stroop requires word != ink color');
  return {'word': wordIdx, 'correctColor': colorIdx};
}

bool isCorrect(int tapped, int correctColor) => tapped == correctColor;

int newScore(int current, bool correct) => correct ? current + 1 : current;

void main() {
  group('StroopTest – makeQuestion', () {
    test('word and color indices differ', () {
      final q = makeQuestion(0, 2);
      expect(q['word'] != q['correctColor'], true);
    });

    test('word index maps to a word', () {
      final q = makeQuestion(1, 3);
      expect(words[q['word']!], 'BLUE');
    });

    test('correct color index stored', () {
      final q = makeQuestion(2, 4);
      expect(q['correctColor'], 4);
    });
  });

  group('StroopTest – isCorrect', () {
    test('tapping correct color passes', () {
      expect(isCorrect(2, 2), true);
    });

    test('tapping wrong color fails', () {
      expect(isCorrect(1, 2), false);
    });

    test('tapping the word index (not ink) fails', () {
      // word=0 (RED), ink=2 (GREEN) — tapping 0 is wrong
      expect(isCorrect(0, 2), false);
    });
  });

  group('StroopTest – score', () {
    test('correct answer increments score', () {
      expect(newScore(5, true), 6);
    });

    test('wrong answer keeps score same', () {
      expect(newScore(5, false), 5);
    });

    test('score starts at 0', () {
      expect(newScore(0, true), 1);
    });

    test('multiple correct answers accumulate', () {
      int score = 0;
      for (int i = 0; i < 10; i++) {
        score = newScore(score, true);
      }
      expect(score, 10);
    });
  });

  group('StroopTest – words list', () {
    test('5 words available', () {
      expect(words.length, 5);
    });

    test('words are uppercase strings', () {
      for (final w in words) {
        expect(w, w.toUpperCase());
      }
    });
  });
}
