// Logic tests for Sequence Guess.
//
// The shipped game had six kinds of sequence, not the fifty its brief
// asks for. These tests drive the real module: every family, the
// one-answer guarantee, dealing, and the two-try question.
import 'dart:math';

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/games/game_93_sequence_guess/game_screen.dart';
import 'package:gamez/games/game_93_sequence_guess/logic.dart';
import 'package:gamez/l10n/l10n.dart';

final _en = lookupAppLocalizations(const Locale('en'));

SequenceCase _case(String family, List<int> shown) => allCases.firstWhere(
  (c) => c.family == family && c.shown.join(',') == shown.join(','),
);

void main() {
  group('families', () {
    test('fifty families, each with something to play', () {
      expect(familyCount, 50);
      final families = allCases.map((c) => c.family).toSet();
      expect(families.length, 50);
      final dealt = {
        for (final l in SeqLevel.values)
          for (final c in playable[l]!) c.family,
      };
      expect(dealt, families);
    });

    test('each level has its own families', () {
      for (final l in SeqLevel.values) {
        final families = playable[l]!.map((c) => c.family).toSet();
        expect(families.length, greaterThanOrEqualTo(10), reason: l.name);
        expect(playable[l]!.every((c) => c.level == l), isTrue);
      }
    });

    test('known sequences come out right', () {
      expect(_case('add', [3, 7, 11, 15, 19]).answer, 23);
      expect(_case('squares', [1, 4, 9, 16, 25]).answer, 36);
      expect(_case('addTwoBefore', [1, 1, 2, 3, 5]).answer, 8);
      expect(_case('primes', [2, 3, 5, 7, 11]).answer, 13);
      expect(_case('triangles', [1, 3, 6, 10, 15]).answer, 21);
      expect(_case('timesOneMore', [1, 2, 6, 24, 120]).answer, 720);
      expect(_case('collatz', [7, 22, 11, 34, 17]).answer, 52);
      expect(_case('timesMinusTwo', [1, -2, 4, -8, 16]).answer, -32);
      expect(_case('nextDigit', [1, 12, 123, 1234, 12345]).answer, 123456);
      expect(_case('twoSequences', [1, 10, 3, 13, 5]).answer, 16);
    });

    test('every rule is written out', () {
      for (final c in allCases) {
        expect(seqRule(_en, c), isNotEmpty);
        expect(seqRule(_en, c), endsWith('.'));
      }
    });

    test('numbers stay a sensible size', () {
      for (final c in allCases) {
        expect(c.terms.length, 6);
        expect(c.terms.every((t) => t.abs() <= 999999), isTrue);
        expect(c.shown.toSet().length, greaterThan(1));
      }
    });
  });

  group('one answer', () {
    test('a sequence two rules read differently is never dealt', () {
      // Add 1, 2, 4, 8 (the step doubles) gives 41; adding its digits
      // gives 32.
      final doubles = _case('stepDoubles', [10, 11, 13, 17, 25]);
      final digits = _case('addDigits', [10, 11, 13, 17, 25]);

      expect(doubles.answer, 41);
      expect(digits.answer, 32);
      expect(isAmbiguous(doubles), isTrue);
      for (final l in SeqLevel.values) {
        expect(playable[l]!.any((c) => c.key == doubles.key), isFalse);
      }
    });

    test('every dealt sequence has one sixth term among all the rules', () {
      final byKey = <String, Set<int>>{};
      for (final c in allCases) {
        (byKey[c.key] ??= {}).add(c.answer);
      }
      for (final l in SeqLevel.values) {
        for (final c in playable[l]!) {
          expect(byKey[c.key], {c.answer}, reason: c.key);
        }
      }
    });

    test('a sequence two families share stays at the easier level', () {
      // 1, 3, 6, 10, 15 is both the triangle numbers (easy) and a step
      // that grows by one (medium).
      final key = '1,3,6,10,15';
      expect(playable[SeqLevel.easy]!.any((c) => c.key == key), isTrue);
      expect(playable[SeqLevel.medium]!.any((c) => c.key == key), isFalse);
    });
  });

  group('dealing', () {
    test('deals from the level asked for, across its families', () {
      final r = Random(1);
      final families = <String>{};
      for (var t = 0; t < 200; t++) {
        final c = pickCase(r, SeqLevel.hard);
        expect(c.level, SeqLevel.hard);
        families.add(c.family);
      }
      expect(families.length, greaterThanOrEqualTo(15));
    });

    test('avoids recent sequences', () {
      final r = Random(2);
      final recent = <String>{};
      for (var t = 0; t < 30; t++) {
        final c = pickCase(r, SeqLevel.medium, recent: recent);
        expect(recent.contains(c.key), isFalse);
        recent.add(c.key);
      }
    });
  });

  group('questions', () {
    final squares = _case('squares', [1, 4, 9, 16, 25]);

    test('a right answer solves it', () {
      final q = SequenceQuestion(squares);

      expect(q.guess(36), GuessResult.correct);
      expect(q.solved, isTrue);
      expect(q.isOver, isTrue);
      expect(q.guess(36), GuessResult.ignored);
    });

    test('two tries, then the question is over', () {
      final q = SequenceQuestion(squares);

      expect(q.guess(35), GuessResult.tryAgain);
      expect(q.triesLeft, 1);
      expect(q.isOver, isFalse);
      expect(q.guess(30), GuessResult.wrong);
      expect(q.isOver, isTrue);
      expect(q.solved, isFalse);
    });

    test('a hint gives the gaps', () {
      final q = SequenceQuestion(squares);

      expect(q.hint(), [3, 5, 7, 9]);
      expect(q.hinted, isTrue);
      expect(differences([5, 3, 4]), [-2, 1]);
    });

    test('giving up ends it', () {
      final q = SequenceQuestion(squares)..reveal();

      expect(q.isOver, isTrue);
      expect(q.guess(36), GuessResult.ignored);
    });
  });
}
