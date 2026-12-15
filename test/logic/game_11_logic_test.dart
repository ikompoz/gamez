// Tests for Mastermind — exercises the REAL implementation from
// package:gamez. See docs/PRODUCTION_PLAN.md §2.1.
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/games/game_11_mastermind/logic.dart';

/// Fills the draft with [code] and submits it.
PegFeedback? _guess(MastermindGame game, List<int> code) {
  for (var i = 0; i < code.length; i++) {
    game.setSlot(i, code[i]);
  }
  return game.submit();
}

void main() {
  group('evaluate', () {
    test('an exact match scores all pegs exact', () {
      expect(
        MastermindGame.evaluate([0, 1, 2, 3], [0, 1, 2, 3]),
        const PegFeedback(exact: 4, partial: 0),
      );
    });

    test('no shared colours scores nothing', () {
      expect(
        MastermindGame.evaluate([0, 0, 0, 0], [1, 1, 1, 1]),
        const PegFeedback(exact: 0, partial: 0),
      );
    });

    test('right colours in the wrong places are partial', () {
      expect(
        MastermindGame.evaluate([1, 0, 3, 2], [0, 1, 2, 3]),
        const PegFeedback(exact: 0, partial: 4),
      );
    });

    test('a mix of exact and partial is counted correctly', () {
      // First peg exact, second and third swapped, fourth absent.
      expect(
        MastermindGame.evaluate([0, 2, 1, 5], [0, 1, 2, 3]),
        const PegFeedback(exact: 1, partial: 2),
      );
    });

    test('duplicate guess pegs only claim what the secret has', () {
      // Four reds against a secret with one red scores exactly one peg.
      expect(
        MastermindGame.evaluate([0, 0, 0, 0], [0, 1, 2, 3]),
        const PegFeedback(exact: 1, partial: 0),
      );
    });

    test('a duplicate in the secret can be matched twice', () {
      expect(
        MastermindGame.evaluate([0, 0, 1, 1], [0, 0, 2, 2]),
        const PegFeedback(exact: 2, partial: 0),
      );
    });

    test('exact matches claim pegs before the partial pass', () {
      // The classic failure: counting partials first double-counts a peg
      // that is already exact.
      expect(
        MastermindGame.evaluate([0, 0, 1, 2], [0, 1, 0, 3]),
        const PegFeedback(exact: 1, partial: 2),
      );
    });

    test('exact plus partial never exceeds the code length', () {
      final random = Random(7);
      for (var i = 0; i < 200; i++) {
        final guess = List.generate(4, (_) => random.nextInt(6));
        final secret = List.generate(4, (_) => random.nextInt(6));
        final result = MastermindGame.evaluate(guess, secret);

        expect(
          result.exact + result.partial,
          lessThanOrEqualTo(4),
          reason: 'guess $guess vs secret $secret',
        );
      }
    });

    test('feedback equality compares both peg counts', () {
      expect(
        const PegFeedback(exact: 1, partial: 2),
        const PegFeedback(exact: 1, partial: 2),
      );
      expect(
        const PegFeedback(exact: 1, partial: 2),
        isNot(const PegFeedback(exact: 2, partial: 1)),
      );
    });
  });

  group('new game', () {
    test('the secret is the right length', () {
      final game = MastermindGame(random: Random(1));
      expect(game.secret, hasLength(MastermindGame.codeLength));
    });

    test('secret colours stay within the palette', () {
      for (final level in MastermindLevel.values) {
        final game = MastermindGame(level: level, random: Random(2));
        for (final color in game.secret) {
          expect(
            color,
            inInclusiveRange(0, level.colors - 1),
            reason: '${level.name} produced colour $color',
          );
        }
      }
    });

    test('easy never repeats a colour', () {
      // Without repeats the code is drawn from a shuffled palette.
      for (var seed = 0; seed < 20; seed++) {
        final game = MastermindGame(
          level: MastermindLevel.easy,
          random: Random(seed),
        );
        expect(
          game.secret.toSet(),
          hasLength(game.secret.length),
          reason: 'seed $seed repeated a colour',
        );
      }
    });

    test('starts empty and unfinished', () {
      final game = MastermindGame(random: Random(1));
      expect(game.guesses, isEmpty);
      expect(game.feedback, isEmpty);
      expect(game.attemptsLeft, MastermindGame.maxAttempts);
      expect(game.isOver, isFalse);
    });

    test('is deterministic for a given seed', () {
      expect(
        MastermindGame(random: Random(5)).secret,
        MastermindGame(random: Random(5)).secret,
      );
    });
  });

  group('the draft', () {
    test('slots can be filled and cleared', () {
      final game = MastermindGame.withSecret([0, 1, 2, 3]);

      expect(game.setSlot(0, 4), isTrue);
      expect(game.draft[0], 4);

      game.clearSlot(0);
      expect(game.draft[0], MastermindGame.emptySlot);
    });

    test('rejects colours outside the palette', () {
      final game = MastermindGame.withSecret([0, 1, 2, 3]);
      expect(game.setSlot(0, 99), isFalse);
      expect(game.setSlot(0, -1), isFalse);
    });

    test('rejects slots outside the code', () {
      final game = MastermindGame.withSecret([0, 1, 2, 3]);
      expect(game.setSlot(9, 0), isFalse);
      expect(game.setSlot(-1, 0), isFalse);
    });

    test('is complete only when every slot is filled', () {
      final game = MastermindGame.withSecret([0, 1, 2, 3]);
      expect(game.isDraftComplete, isFalse);

      for (var i = 0; i < 4; i++) {
        game.setSlot(i, 0);
      }
      expect(game.isDraftComplete, isTrue);
    });

    test('clearDraft empties every slot', () {
      final game = MastermindGame.withSecret([0, 1, 2, 3]);
      for (var i = 0; i < 4; i++) {
        game.setSlot(i, 1);
      }

      game.clearDraft();

      expect(game.isDraftComplete, isFalse);
      expect(game.draft.every((s) => s == MastermindGame.emptySlot), isTrue);
    });
  });

  group('submitting', () {
    test('an incomplete draft is refused', () {
      final game = MastermindGame.withSecret([0, 1, 2, 3]);
      game.setSlot(0, 1);

      expect(game.submit(), isNull);
      expect(game.attemptsUsed, 0);
    });

    test('a complete guess records feedback and clears the draft', () {
      final game = MastermindGame.withSecret([0, 1, 2, 3]);

      final result = _guess(game, [0, 1, 2, 3]);

      expect(result, const PegFeedback(exact: 4, partial: 0));
      expect(game.attemptsUsed, 1);
      expect(game.guesses.first, [0, 1, 2, 3]);
      expect(game.isDraftComplete, isFalse);
    });

    test('guessing the secret wins', () {
      final game = MastermindGame.withSecret([0, 1, 2, 3]);
      _guess(game, [0, 1, 2, 3]);

      expect(game.isWon, isTrue);
      expect(game.isOver, isTrue);
    });

    test('running out of attempts loses', () {
      final game = MastermindGame.withSecret([0, 1, 2, 3]);

      for (var i = 0; i < MastermindGame.maxAttempts; i++) {
        _guess(game, [5, 5, 5, 5]);
      }

      expect(game.isLost, isTrue);
      expect(game.isWon, isFalse);
      expect(game.attemptsLeft, 0);
    });

    test('guesses are refused once the game is over', () {
      final game = MastermindGame.withSecret([0, 1, 2, 3]);
      _guess(game, [0, 1, 2, 3]);

      expect(_guess(game, [1, 1, 1, 1]), isNull);
      expect(game.attemptsUsed, 1);
    });

    test('the draft cannot be edited once the game is over', () {
      final game = MastermindGame.withSecret([0, 1, 2, 3]);
      _guess(game, [0, 1, 2, 3]);

      expect(game.setSlot(0, 1), isFalse);
    });

    test('attemptsLeft counts down', () {
      final game = MastermindGame.withSecret([0, 1, 2, 3]);
      expect(game.attemptsLeft, 10);

      _guess(game, [5, 5, 5, 5]);
      expect(game.attemptsLeft, 9);
    });
  });

  group('consistent codes', () {
    test('every code is consistent before any guess', () {
      final game = MastermindGame.withSecret([
        0,
        1,
        2,
        3,
      ], level: MastermindLevel.medium);
      // 6 colours over 4 slots.
      expect(game.consistentCodes(), hasLength(1296));
    });

    test('the secret is always among the consistent codes', () {
      final game = MastermindGame.withSecret([0, 1, 2, 3]);

      _guess(game, [0, 5, 5, 5]);
      _guess(game, [1, 1, 2, 2]);

      // Compare by value: `contains` on a List<List<int>> matches by
      // identity, so a structurally equal list would not be found.
      expect(
        game.consistentCodes().map((c) => c.join(',')),
        contains('0,1,2,3'),
      );
    });

    test('feedback narrows the candidate set', () {
      final game = MastermindGame.withSecret([0, 1, 2, 3]);
      final before = game.consistentCodes().length;

      _guess(game, [0, 1, 2, 3]);

      expect(game.consistentCodes().length, lessThan(before));
    });

    test('every consistent code reproduces the feedback seen', () {
      final game = MastermindGame.withSecret([0, 1, 2, 3]);
      _guess(game, [0, 5, 1, 1]);

      for (final candidate in game.consistentCodes()) {
        expect(
          MastermindGame.evaluate(game.guesses.first, candidate),
          game.feedback.first,
        );
      }
    });

    test('easy excludes codes that repeat a colour', () {
      final game = MastermindGame.withSecret([
        0,
        1,
        2,
        3,
      ], level: MastermindLevel.easy);

      for (final candidate in game.consistentCodes()) {
        expect(candidate.toSet(), hasLength(candidate.length));
      }
    });
  });

  group('hints', () {
    test('suggests a code consistent with the feedback so far', () {
      final game = MastermindGame.withSecret([0, 1, 2, 3]);
      _guess(game, [0, 5, 5, 5]);

      final hint = game.hint()!;

      expect(
        MastermindGame.evaluate(game.guesses.first, hint),
        game.feedback.first,
      );
    });

    test('applyHint fills the draft', () {
      final game = MastermindGame.withSecret([0, 1, 2, 3]);

      expect(game.applyHint(), isTrue);
      expect(game.isDraftComplete, isTrue);
    });

    test('returns null once the game is over', () {
      final game = MastermindGame.withSecret([0, 1, 2, 3]);
      _guess(game, [0, 1, 2, 3]);

      expect(game.hint(), isNull);
      expect(game.applyHint(), isFalse);
    });

    test('following hints always solves the puzzle', () {
      // The strongest guarantee available: a player who only ever plays a
      // consistent code cannot run out of attempts on a solvable board.
      for (var seed = 0; seed < 10; seed++) {
        final game = MastermindGame(random: Random(seed));

        while (!game.isOver) {
          if (!game.applyHint()) break;
          game.submit();
        }

        expect(game.isWon, isTrue, reason: 'seed $seed failed to solve');
      }
    });
  });

  group('scoring', () {
    test('a loss scores nothing', () {
      final game = MastermindGame.withSecret([0, 1, 2, 3]);
      for (var i = 0; i < MastermindGame.maxAttempts; i++) {
        _guess(game, [5, 5, 5, 5]);
      }

      expect(game.score, 0);
    });

    test('solving sooner scores higher', () {
      final quick = MastermindGame.withSecret([0, 1, 2, 3]);
      _guess(quick, [0, 1, 2, 3]);

      final slow = MastermindGame.withSecret([0, 1, 2, 3]);
      _guess(slow, [5, 5, 5, 5]);
      _guess(slow, [5, 5, 5, 5]);
      _guess(slow, [0, 1, 2, 3]);

      expect(quick.score, greaterThan(slow.score));
    });

    test('a harder palette scores higher for the same speed', () {
      final medium = MastermindGame.withSecret([
        0,
        1,
        2,
        3,
      ], level: MastermindLevel.medium);
      _guess(medium, [0, 1, 2, 3]);

      final hard = MastermindGame.withSecret([
        0,
        1,
        2,
        3,
      ], level: MastermindLevel.hard);
      _guess(hard, [0, 1, 2, 3]);

      expect(hard.score, greaterThan(medium.score));
    });
  });

  group('difficulty', () {
    test('changing level deals a new game', () {
      final game = MastermindGame(
        level: MastermindLevel.easy,
        random: Random(1),
      );
      _guess(game, [0, 1, 2, 3]);

      game.setLevel(MastermindLevel.hard);

      expect(game.level, MastermindLevel.hard);
      expect(game.guesses, isEmpty);
    });

    test('levels widen the palette', () {
      expect(
        MastermindLevel.easy.colors,
        lessThan(MastermindLevel.medium.colors),
      );
      expect(
        MastermindLevel.medium.colors,
        lessThan(MastermindLevel.hard.colors),
      );
    });

    test('easy has at least as many colours as slots', () {
      // Otherwise a no-repeat secret could not be built.
      expect(
        MastermindLevel.easy.colors,
        greaterThanOrEqualTo(MastermindGame.codeLength),
      );
    });
  });

  group('board invariants', () {
    test('guesses are not modifiable through the public getter', () {
      final game = MastermindGame.withSecret([0, 1, 2, 3]);
      _guess(game, [0, 1, 2, 3]);

      expect(() => game.guesses[0][0] = 9, throwsUnsupportedError);
    });

    test('the secret is not modifiable', () {
      final game = MastermindGame(random: Random(1));
      expect(() => game.secret[0] = 9, throwsUnsupportedError);
    });

    test('withSecret copies rather than aliases its input', () {
      final source = [0, 1, 2, 3];
      final game = MastermindGame.withSecret(source);

      source[0] = 9;

      expect(game.secret[0], 0);
    });
  });
}
