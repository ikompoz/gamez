// Logic tests for the Stroop Challenge.
//
// The shipped game answered with colour swatches, printed every word in
// a different ink, and gave ten fresh seconds per question. These tests
// drive the real module: the trial mix, the session clock and penalty,
// and the measured Stroop effect.
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/games/game_97_stroop_test/logic.dart';

void main() {
  group('trials', () {
    test('about a quarter match their ink', () {
      final r = Random(1);
      var matched = 0;
      StroopTrial? last;
      for (var t = 0; t < 4000; t++) {
        last = nextTrial(r, last);
        if (last.congruent) matched++;
      }
      // Rejecting repeats shifts the share a little; it stays near 25%.
      expect(matched / 4000, closeTo(kCongruentShare, 0.06));
    });

    test('so the word\'s own colour cannot be ruled out', () {
      final r = Random(2);
      final kinds = {for (var t = 0; t < 200; t++) nextTrial(r).congruent};
      expect(kinds, {true, false});
    });

    test('never the same word or ink twice running', () {
      final r = Random(3);
      var last = nextTrial(r);
      for (var t = 0; t < 500; t++) {
        final next = nextTrial(r, last);
        expect(next.word, isNot(last.word));
        expect(next.ink, isNot(last.ink));
        last = next;
      }
    });

    test('every word and ink turns up', () {
      final r = Random(4);
      final trials = [for (var t = 0; t < 200; t++) nextTrial(r)];
      expect(trials.map((t) => t.word).toSet(), InkColour.values.toSet());
      expect(trials.map((t) => t.ink).toSet(), InkColour.values.toSet());
    });
  });

  group('a session', () {
    test('the ink is the right answer, not the word', () {
      final s = StroopSession(random: Random(5));
      for (var k = 0; s.trial.congruent; k++) {
        expect(k, lessThan(100));
        s.answer(s.trial.ink);
      }
      final word = s.trial.word;
      final before = s.score;

      expect(s.answer(word), isFalse);
      expect(s.score, before);
      expect(s.mistakes, 1);
      expect(s.answer(s.trial.ink), isTrue);
    });

    test('right answers build a streak; a wrong one ends it', () {
      final s = StroopSession(random: Random(6));
      for (var k = 0; k < 4; k++) {
        s.answer(s.trial.ink);
      }
      expect(s.streak, 4);
      final wrong = InkColour.values.firstWhere((i) => i != s.trial.ink);
      s.answer(wrong);

      expect(s.streak, 0);
      expect(s.bestStreak, 4);
      expect(s.score, 4);
    });

    test('a wrong answer costs two seconds', () {
      final s = StroopSession(random: Random(7));
      final wrong = InkColour.values.firstWhere((i) => i != s.trial.ink);

      s.answer(wrong);
      expect(s.msLeft, (StroopSession.seconds - StroopSession.penalty) * 1000);
    });

    test('the session ends when time runs out', () {
      final s = StroopSession(random: Random(8));

      s.elapse(StroopSession.seconds * 1000 - 100);
      expect(s.isOver, isFalse);
      s.elapse(500);
      expect(s.isOver, isTrue);
      expect(s.msLeft, 0);
      expect(s.answer(s.trial.ink), isNull);
    });

    test('the Stroop effect compares matched and mismatched times', () {
      final s = StroopSession(random: Random(9));
      // Answer matched words in 400ms and mismatched ones in 700ms.
      var guard = 0;
      while (s.congruentTimes.length < 3 || s.incongruentTimes.length < 3) {
        expect(++guard, lessThan(200), reason: 'both kinds should appear');
        s.elapse(s.trial.congruent ? 400 : 700);
        s.answer(s.trial.ink);
      }

      expect(s.congruentTimes.every((t) => t == 400), isTrue);
      expect(s.incongruentTimes.every((t) => t == 700), isTrue);
      expect(s.stroopEffect, 300);
    });

    test('no effect without both kinds of answer', () {
      expect(StroopSession(random: Random(10)).stroopEffect, isNull);
    });
  });
}
