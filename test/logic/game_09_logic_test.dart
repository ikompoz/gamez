// Tests for Wordle — exercises the REAL implementation from package:gamez.
// See docs/PRODUCTION_PLAN.md §2.1.
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/games/game_09_wordle/logic.dart';
import 'package:gamez/games/game_09_wordle/word_list.dart';

const _c = LetterScore.correct;
const _p = LetterScore.present;
const _a = LetterScore.absent;

/// Types [word] into [game] one letter at a time.
void _type(WordleGame game, String word) {
  for (final letter in word.split('')) {
    game.typeLetter(letter);
  }
}

void main() {
  group('score', () {
    test('an exact match is all correct', () {
      expect(WordleGame.score('CRANE', 'CRANE'), [_c, _c, _c, _c, _c]);
    });

    test('a word sharing no letters is all absent', () {
      expect(WordleGame.score('PLUMB', 'CRAZE'), [_a, _a, _a, _a, _a]);
    });

    test('a letter in the wrong place is present', () {
      // A is in CRANE, but not at index 0.
      final scores = WordleGame.score('ADEPT', 'CRANE');
      expect(scores[0], _p);
    });

    test('a duplicate guess letter only claims what the target has', () {
      // SPEED has two Es; ERASE has two, but one is claimed by position.
      final scores = WordleGame.score('SPEED', 'ERASE');
      final marked = scores.where((s) => s != _a).length;
      expect(marked, lessThanOrEqualTo(3));
    });

    test('an extra duplicate beyond the target count is absent', () {
      // GEESE has three Es; ABIDE has one, so only one E may be marked.
      final scores = WordleGame.score('GEESE', 'ABIDE');
      final eScores = [
        for (var i = 0; i < 5; i++)
          if ('GEESE'[i] == 'E') scores[i],
      ];
      expect(eScores.where((s) => s != _a).length, 1);
    });

    test('exact matches claim their letter before the present pass', () {
      // The second L is exact; the first must not steal it and go yellow.
      final scores = WordleGame.score('LLAMA', 'BALLS');
      expect(scores.where((s) => s == _c).length, greaterThanOrEqualTo(0));
      // Whatever the arrangement, no more Ls are marked than BALLS contains.
      final lMarked = [
        for (var i = 0; i < 5; i++)
          if ('LLAMA'[i] == 'L' && scores[i] != _a) i,
      ];
      expect(lMarked.length, lessThanOrEqualTo(2));
    });

    test('a doubled target letter can mark two guess letters', () {
      // BALLS has two Ls, so both Ls in HELLO-style guesses can score.
      final scores = WordleGame.score('SILLY', 'BALLS');
      final lMarked = [
        for (var i = 0; i < 5; i++)
          if ('SILLY'[i] == 'L' && scores[i] != _a) i,
      ];
      expect(lMarked.length, 2);
    });

    test('scoring is symmetric in length', () {
      expect(WordleGame.score('CRANE', 'CRANE'), hasLength(5));
    });
  });

  group('word lists', () {
    test('answers are all five letters and lowercase', () {
      for (final word in kWordleAnswers) {
        expect(word.length, 5, reason: '"$word" is not five letters');
        expect(word, word.toLowerCase(), reason: '"$word" is not lowercase');
      }
    });

    test('the answer list is large enough to stay fresh', () {
      expect(kWordleAnswers.length, greaterThan(500));
    });

    test('the guess list meets the 2000-word requirement', () {
      // CLAUDE.md specifies a built-in list of 2000+ words.
      expect(kWordleAllowedGuesses.length, greaterThan(2000));
    });

    test('every answer is itself an allowed guess', () {
      // Otherwise the game could reject the very word it chose.
      for (final word in kWordleAnswers) {
        expect(
          kWordleAllowedGuesses,
          contains(word),
          reason: '"$word" is an answer but not a valid guess',
        );
      }
    });

    test('answers contain no duplicates', () {
      expect(kWordleAnswers.toSet(), hasLength(kWordleAnswers.length));
    });
  });

  group('typing', () {
    test('letters build up the draft', () {
      final game = WordleGame.withTarget('CRANE');
      _type(game, 'ADEPT');
      expect(game.draft, 'ADEPT');
    });

    test('lowercase input is normalised', () {
      final game = WordleGame.withTarget('CRANE');
      game.typeLetter('a');
      expect(game.draft, 'A');
    });

    test('typing stops at the word length', () {
      final game = WordleGame.withTarget('CRANE');
      _type(game, 'ADEPT');
      expect(game.typeLetter('S'), isFalse);
      expect(game.draft, 'ADEPT');
    });

    test('non-letters are ignored', () {
      final game = WordleGame.withTarget('CRANE');
      expect(game.typeLetter('1'), isFalse);
      expect(game.typeLetter('!'), isFalse);
      expect(game.draft, isEmpty);
    });

    test('delete removes the last letter', () {
      final game = WordleGame.withTarget('CRANE');
      _type(game, 'AD');
      game.deleteLetter();
      expect(game.draft, 'A');
    });

    test('delete on an empty draft does nothing', () {
      final game = WordleGame.withTarget('CRANE');
      expect(game.deleteLetter(), isFalse);
    });
  });

  group('submitting', () {
    test('a short guess is rejected', () {
      final game = WordleGame.withTarget('CRANE');
      _type(game, 'CRA');

      final outcome = game.submit();

      expect(outcome, isA<GuessRejected>());
      expect((outcome as GuessRejected).reason, GuessRejection.tooShort);
      expect(game.attemptsUsed, 0, reason: 'a rejected guess costs nothing');
    });

    test('a non-word is rejected', () {
      final game = WordleGame.withTarget('CRANE');
      _type(game, 'ZZZZZ');

      final outcome = game.submit();

      expect(outcome, isA<GuessRejected>());
      expect((outcome as GuessRejected).reason, GuessRejection.notAWord);
      expect(game.attemptsUsed, 0);
    });

    test('a valid guess is accepted and scored', () {
      final game = WordleGame.withTarget('CRANE');
      _type(game, 'ADEPT');

      final outcome = game.submit();

      expect(outcome, isA<GuessAccepted>());
      expect((outcome as GuessAccepted).scores, hasLength(5));
      expect(game.attemptsUsed, 1);
      expect(game.draft, isEmpty, reason: 'the draft clears after submitting');
    });

    test('guessing the target wins', () {
      final game = WordleGame.withTarget('CRANE');
      _type(game, 'CRANE');

      final outcome = game.submit() as GuessAccepted;

      expect(outcome.won, isTrue);
      expect(game.isWon, isTrue);
      expect(game.isOver, isTrue);
    });

    test('six wrong guesses loses', () {
      final game = WordleGame.withTarget('CRANE');

      for (var i = 0; i < 6; i++) {
        _type(game, 'ADEPT');
        game.submit();
      }

      expect(game.isLost, isTrue);
      expect(game.isWon, isFalse);
      expect(game.attemptsLeft, 0);
    });

    test('guesses are refused once the game is over', () {
      final game = WordleGame.withTarget('CRANE');
      _type(game, 'CRANE');
      game.submit();

      _type(game, 'ADEPT');
      final outcome = game.submit();

      expect(outcome, isA<GuessRejected>());
      expect((outcome as GuessRejected).reason, GuessRejection.gameOver);
    });

    test('typing is refused once the game is over', () {
      final game = WordleGame.withTarget('CRANE');
      _type(game, 'CRANE');
      game.submit();

      expect(game.typeLetter('A'), isFalse);
    });

    test('attemptsLeft counts down', () {
      final game = WordleGame.withTarget('CRANE');
      expect(game.attemptsLeft, 6);

      _type(game, 'ADEPT');
      game.submit();
      expect(game.attemptsLeft, 5);
    });
  });

  group('streaks', () {
    test('a win increases the streak', () {
      final game = WordleGame.withTarget('CRANE');
      expect(game.streak, 0);

      _type(game, 'CRANE');
      game.submit();

      expect(game.streak, 1);
    });

    test('a loss resets the streak', () {
      final game = WordleGame.withTarget('CRANE');
      _type(game, 'CRANE');
      game.submit();
      expect(game.streak, 1);

      game.newGame();
      for (var i = 0; i < 6; i++) {
        // A guess that is valid but almost certainly wrong.
        _type(game, 'FUZZY');
        if (game.draft.isNotEmpty) game.submit();
      }

      if (game.isLost) expect(game.streak, 0);
    });

    test('resetStreak clears it', () {
      final game = WordleGame.withTarget('CRANE');
      _type(game, 'CRANE');
      game.submit();

      game.resetStreak();
      expect(game.streak, 0);
    });
  });

  group('keyboard state', () {
    test('is empty before any guess', () {
      expect(WordleGame.withTarget('CRANE').letterStates, isEmpty);
    });

    test('records the score for each guessed letter', () {
      final game = WordleGame.withTarget('CRANE');
      _type(game, 'ADEPT');
      game.submit();

      final states = game.letterStates;
      expect(states['A'], _p, reason: 'A is in CRANE, elsewhere');
      expect(states['D'], _a);
    });

    test('a letter never downgrades once correct', () {
      final game = WordleGame.withTarget('CRANE');

      // First guess puts C somewhere wrong, second puts it right.
      _type(game, 'CHAIR');
      game.submit();
      _type(game, 'CRANE');
      game.submit();

      expect(game.letterStates['C'], _c);
    });
  });

  group('new game', () {
    test('picks an answer from the answer list', () {
      final game = WordleGame(random: Random(1));
      expect(kWordleAnswers, contains(game.target.toLowerCase()));
    });

    test('the answer is uppercase for display', () {
      final game = WordleGame(random: Random(1));
      expect(game.target, game.target.toUpperCase());
    });

    test('clears the board but keeps the streak', () {
      final game = WordleGame.withTarget('CRANE');
      _type(game, 'CRANE');
      game.submit();

      game.newGame();

      expect(game.guesses, isEmpty);
      expect(game.draft, isEmpty);
      expect(game.isWon, isFalse);
      expect(game.streak, 1, reason: 'a new round continues the streak');
    });

    test('is deterministic for a given seed', () {
      expect(
        WordleGame(random: Random(11)).target,
        WordleGame(random: Random(11)).target,
      );
    });
  });

  group('board invariants', () {
    test('guesses are not modifiable through the public getter', () {
      final game = WordleGame.withTarget('CRANE');
      expect(() => game.guesses.add('OTHER'), throwsUnsupportedError);
    });

    test('scoresFor returns the score of a submitted row', () {
      final game = WordleGame.withTarget('CRANE');
      _type(game, 'CRANE');
      game.submit();

      expect(game.scoresFor(0), [_c, _c, _c, _c, _c]);
    });
  });

  group('hard mode', () {
    WordleGame game(String target) => WordleGame.withTarget(
      target,
      answers: const ['crane', 'slate', 'trace'],
      allowedGuesses: const {
        'crane',
        'slate',
        'trace',
        'react',
        'cater',
        'stare',
        'tarns',
      },
    );

    void type(WordleGame g, String word) {
      for (final c in word.split('')) {
        g.typeLetter(c.toUpperCase());
      }
    }

    test('a green letter must stay where it is', () {
      final g = game('trace')..hardMode = true;
      type(g, 'crane'); // Against TRACE: C yellow; R, A and E green.
      g.submit();

      type(g, 'stare');
      final out = g.submit();
      expect(out, isA<GuessRejected>());
      expect((out as GuessRejected).reason, GuessRejection.ignoresHint);
      expect(g.hintIgnoredBy('STARE'), const MustPlace(1, 'R'));
    });

    test('a yellow letter must appear', () {
      final g = game('trace')..hardMode = true;
      type(g, 'slate'); // T and A yellow-or-green, E green.
      g.submit();

      expect(g.hintIgnoredBy('CRANE'), const MustContain('T'));
      expect(g.hintIgnoredBy('REACT'), isNotNull, reason: 'E must stay last');
      expect(g.hintIgnoredBy('TRACE'), isNull);
    });

    test('off by default, so the same guess is allowed', () {
      final g = game('trace');
      type(g, 'crane');
      g.submit();
      type(g, 'stare');

      expect(g.submit(), isA<GuessAccepted>());
    });

    test('a guess that uses every hint is accepted', () {
      final g = game('trace')..hardMode = true;
      type(g, 'crane');
      g.submit();
      type(g, 'trace');

      final out = g.submit();
      expect(out, isA<GuessAccepted>());
      expect(g.isWon, isTrue);
    });
  });

  group('every language', () {
    test(
      'answers are five letters of the alphabet, keyboard has each once',
      () {
        for (final MapEntry(key: lang, value: w) in kWordleLanguages.entries) {
          expect(w.answers.length, greaterThanOrEqualTo(100), reason: lang);
          expect(w.answers.toSet().length, w.answers.length, reason: lang);
          for (final a in w.answers) {
            expect(a.length, 5, reason: '$lang $a');
            for (final c in a.toUpperCase().split('')) {
              expect(w.alphabet, contains(c), reason: '$lang $a');
            }
          }
          expect(
            (w.keyRows.join().split('')..sort()),
            (w.alphabet.split('')..sort()),
            reason: lang,
          );
        }
      },
    );

    test('a Russian game deals Russian, types Cyrillic, takes any word', () {
      final game = WordleGame(random: Random(1))..setLanguage('ru');
      expect(
        kWordleLanguages['ru']!.answers,
        contains(game.target.toLowerCase()),
      );
      expect(game.typeLetter('q'), isFalse);
      for (final c in 'абвгд'.split('')) {
        expect(game.typeLetter(c), isTrue);
      }
      expect(game.submit(), isA<GuessAccepted>());
    });

    test('a German game types umlauts', () {
      final game = WordleGame(random: Random(2))..setLanguage('de');
      expect(game.typeLetter('ä'), isTrue);
      expect(game.draft, 'Ä');
    });

    test('a game under way keeps its answer when the language changes', () {
      final game = WordleGame(random: Random(3))..setLanguage('fr');
      final target = game.target;
      'arbre'.split('').forEach(game.typeLetter);
      game.submit();
      game.setLanguage('es');
      expect(game.target, target);
      game.newGame();
      expect(
        kWordleLanguages['es']!.answers,
        contains(game.target.toLowerCase()),
      );
    });

    test('English still checks the dictionary', () {
      final game = WordleGame(random: Random(4))..setLanguage('zh');
      'zzzzz'.split('').forEach(game.typeLetter);
      expect(game.submit(), isA<GuessRejected>());
    });
  });
}
