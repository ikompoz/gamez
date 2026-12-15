// Tests for Hangman — exercises the REAL implementation from package:gamez.
// See docs/PRODUCTION_PLAN.md §2.1.
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/core/words/native_words.dart';
import 'package:gamez/games/game_19_hangman/logic.dart';
import 'package:gamez/games/game_19_hangman/word_list.dart';

/// Guesses every distinct letter of the word, winning the round.
void _solve(HangmanGame game) {
  for (final letter in game.word.split('').toSet()) {
    game.guess(letter);
  }
}

/// Burns all six lives on letters that are not in the word.
void _lose(HangmanGame game) {
  for (final letter in kAlphabet.split('')) {
    if (game.isOver) return;
    if (!game.word.contains(letter)) game.guess(letter);
  }
}

void main() {
  group('word list', () {
    test('every category has words', () {
      for (final category in kHangmanCategories) {
        expect(category.words, isNotEmpty, reason: category.name);
      }
    });

    test('holds a substantial vocabulary', () {
      // The original shipped 30 words, all programming jargon, so rounds
      // repeated quickly and the theme was narrow.
      final total = kHangmanCategories.fold<int>(
        0,
        (sum, c) => sum + c.words.length,
      );

      expect(total, greaterThanOrEqualTo(300));
    });

    test('every word is lowercase a-z only', () {
      // The keyboard offers 26 letters; anything else could never be
      // completed, so the round would be unwinnable.
      for (final category in kHangmanCategories) {
        for (final word in category.words) {
          expect(
            RegExp(r'^[a-z]+$').hasMatch(word),
            isTrue,
            reason: '${category.name}: "$word" is not plain lowercase a-z',
          );
        }
      }
    });

    test('every word is a playable length', () {
      for (final category in kHangmanCategories) {
        for (final word in category.words) {
          expect(
            word.length,
            greaterThanOrEqualTo(4),
            reason: '${category.name}: "$word" is too short',
          );
          expect(
            word.length,
            lessThanOrEqualTo(10),
            reason: '${category.name}: "$word" is too long',
          );
        }
      }
    });

    test('no word is repeated within a category', () {
      for (final category in kHangmanCategories) {
        expect(
          category.words.toSet(),
          hasLength(category.words.length),
          reason: '${category.name} has a duplicate',
        );
      }
    });
  });

  group('dealing', () {
    test('starts with a word and a category', () {
      final game = HangmanGame(random: Random(1));

      expect(game.word, isNotEmpty);
      expect(HangmanTopic.values, contains(game.category));
    });

    test('the category matches the word', () {
      // The hint has to be true, or it misleads instead of helping.
      for (var seed = 0; seed < 30; seed++) {
        final game = HangmanGame(random: Random(seed));
        final category = kHangmanCategories.firstWhere(
          (c) => c.topic == game.category,
        );

        expect(category.words, contains(game.word), reason: 'seed $seed');
      }
    });

    test('starts with nothing guessed and all lives', () {
      final game = HangmanGame(random: Random(1));

      expect(game.guessedLetters, isEmpty);
      expect(game.wrongCount, 0);
      expect(game.livesLeft, kMaxWrong);
      expect(game.isOver, isFalse);
      expect(game.hasWon, isFalse);
    });

    test('the whole word starts hidden', () {
      final game = HangmanGame.withWord('camel');

      expect(game.display, [null, null, null, null, null]);
    });

    test('is deterministic for a given seed', () {
      expect(
        HangmanGame(random: Random(12)).word,
        HangmanGame(random: Random(12)).word,
      );
    });

    test('different seeds give different words', () {
      final words = <String>{};
      for (var seed = 0; seed < 20; seed++) {
        words.add(HangmanGame(random: Random(seed)).word);
      }

      expect(words.length, greaterThan(10));
    });

    test('guessed letters cannot be modified through the getter', () {
      final game = HangmanGame.withWord('camel');

      expect(() => game.guessedLetters.add('z'), throwsUnsupportedError);
    });
  });

  group('guessing', () {
    test('a letter in the word is a hit', () {
      final game = HangmanGame.withWord('camel');

      expect(game.guess('c'), GuessResult.hit);
      expect(game.wrongCount, 0);
      expect(game.livesLeft, kMaxWrong);
    });

    test('a letter not in the word is a miss', () {
      final game = HangmanGame.withWord('camel');

      expect(game.guess('z'), GuessResult.miss);
      expect(game.wrongCount, 1);
      expect(game.livesLeft, kMaxWrong - 1);
    });

    test('a hit reveals every copy of that letter', () {
      // Repeated letters must all show, not just the first.
      final game = HangmanGame.withWord('banana');
      game.guess('a');

      expect(game.display, [null, 'a', null, 'a', null, 'a']);
    });

    test('guessing the same letter twice is ignored', () {
      final game = HangmanGame.withWord('camel');
      game.guess('z');

      expect(game.guess('z'), GuessResult.ignored);
      expect(game.wrongCount, 1, reason: 'it must not cost a second life');
    });

    test('re-guessing a hit is also ignored', () {
      final game = HangmanGame.withWord('camel');
      game.guess('c');

      expect(game.guess('c'), GuessResult.ignored);
    });

    test('guesses are case insensitive', () {
      final game = HangmanGame.withWord('camel');

      expect(game.guess('C'), GuessResult.hit);
      expect(game.wasGuessed('c'), isTrue);
    });

    test('non-letters are refused without costing a life', () {
      final game = HangmanGame.withWord('camel');

      expect(game.guess('1'), GuessResult.ignored);
      expect(game.guess('!'), GuessResult.ignored);
      expect(game.guess(''), GuessResult.ignored);
      expect(game.guess('ab'), GuessResult.ignored);
      expect(game.wrongCount, 0);
    });

    test('wrong letters are listed in order', () {
      final game = HangmanGame.withWord('camel');
      game.guess('z');
      game.guess('b');
      game.guess('q');

      expect(game.wrongLetters, ['b', 'q', 'z']);
    });

    test('correct letters are not listed as wrong', () {
      final game = HangmanGame.withWord('camel');
      game.guess('c');
      game.guess('z');

      expect(game.wrongLetters, ['z']);
    });
  });

  group('winning', () {
    test('revealing every letter wins', () {
      final game = HangmanGame.withWord('cat');

      game.guess('c');
      game.guess('a');

      expect(game.guess('t'), GuessResult.won);
      expect(game.hasWon, isTrue);
      expect(game.isOver, isTrue);
    });

    test('a word with repeats needs each distinct letter only once', () {
      final game = HangmanGame.withWord('banana');

      game.guess('b');
      game.guess('a');

      expect(game.guess('n'), GuessResult.won);
    });

    test('winning shows the whole word', () {
      final game = HangmanGame.withWord('cat');
      _solve(game);

      expect(game.display, ['c', 'a', 't']);
    });

    test('winning with lives already spent still counts', () {
      final game = HangmanGame.withWord('cat');
      game.guess('z');
      game.guess('q');

      _solve(game);

      expect(game.hasWon, isTrue);
    });

    test('guesses are refused once won', () {
      final game = HangmanGame.withWord('cat');
      _solve(game);

      expect(game.guess('z'), GuessResult.ignored);
      expect(game.wrongCount, 0);
    });
  });

  group('losing', () {
    test('six wrong guesses lose the round', () {
      final game = HangmanGame.withWord('cat');

      for (final letter in ['b', 'd', 'e', 'f', 'g']) {
        expect(game.guess(letter), GuessResult.miss);
      }

      expect(game.guess('h'), GuessResult.lost);
      expect(game.isOver, isTrue);
      expect(game.hasWon, isFalse);
      expect(game.livesLeft, 0);
    });

    test('losing reveals the answer', () {
      // Otherwise the player is left wondering what it was.
      final game = HangmanGame.withWord('cat');
      _lose(game);

      expect(game.display, ['c', 'a', 't']);
    });

    test('guesses are refused once lost', () {
      final game = HangmanGame.withWord('cat');
      _lose(game);

      expect(game.guess('c'), GuessResult.ignored);
    });
  });

  group('streak', () {
    test('starts at zero', () {
      expect(HangmanGame(random: Random(1)).streak, 0);
    });

    test('a win increments it', () {
      final game = HangmanGame.withWord('cat');
      _solve(game);

      expect(game.streak, 1);
    });

    test('consecutive wins build it', () {
      final game = HangmanGame(random: Random(3));

      for (var i = 0; i < 4; i++) {
        _solve(game);
        game.newRound();
      }

      expect(game.streak, 4);
    });

    test('a loss resets it', () {
      final game = HangmanGame(random: Random(3));
      _solve(game);
      expect(game.streak, 1);

      game.newRound();
      _lose(game);

      expect(game.streak, 0);
    });

    test('newRound keeps the streak', () {
      // The streak is the whole point of playing on, so a new word must
      // not clear it.
      final game = HangmanGame(random: Random(3));
      _solve(game);

      game.newRound();

      expect(game.streak, 1);
    });

    test('newGame clears the streak', () {
      final game = HangmanGame(random: Random(3));
      _solve(game);

      game.newGame();

      expect(game.streak, 0);
    });
  });

  group('new rounds', () {
    test('newRound clears the board', () {
      final game = HangmanGame(random: Random(3));
      game.guess('z');
      game.guess('q');

      game.newRound();

      expect(game.guessedLetters, isEmpty);
      expect(game.wrongCount, 0);
      expect(game.isOver, isFalse);
      expect(game.hasWon, isFalse);
    });

    test('newRound deals a fresh word', () {
      final game = HangmanGame(random: Random(3));
      final words = <String>{game.word};

      for (var i = 0; i < 10; i++) {
        game.newRound();
        words.add(game.word);
      }

      expect(words.length, greaterThan(4));
    });

    test('a round can be played after losing', () {
      final game = HangmanGame(random: Random(3));
      _lose(game);

      game.newRound();

      expect(game.isOver, isFalse);
      expect(game.guess(game.word[0]), isNot(GuessResult.ignored));
    });
  });

  group('playability', () {
    test('every dealt word can be won', () {
      // Guessing only the letters in the word must always win, whatever
      // the deal.
      for (var seed = 0; seed < 50; seed++) {
        final game = HangmanGame(random: Random(seed));
        _solve(game);

        expect(game.hasWon, isTrue, reason: 'seed $seed was unwinnable');
      }
    });

    test('every dealt word can be lost', () {
      for (var seed = 0; seed < 50; seed++) {
        final game = HangmanGame(random: Random(seed));
        _lose(game);

        expect(game.isOver, isTrue, reason: 'seed $seed could not be lost');
        expect(game.hasWon, isFalse);
      }
    });

    test('the display always matches the word length', () {
      for (var seed = 0; seed < 30; seed++) {
        final game = HangmanGame(random: Random(seed));

        expect(game.display, hasLength(game.word.length), reason: 'seed $seed');
      }
    });
  });

  group('levels', () {
    test('each level deals words of its length, from every category', () {
      for (final level in HangmanLevel.values) {
        final g = HangmanGame(random: Random(1), level: level);
        final categories = <HangmanTopic>{};
        for (var k = 0; k < 120; k++) {
          expect(level.fits(g.word), isTrue, reason: '${level.name} ${g.word}');
          categories.add(g.category);
          g.newRound();
        }
        expect(categories.length, greaterThan(2));
      }
    });

    test('there are plenty of words at every level', () {
      for (final level in HangmanLevel.values) {
        final n = [
          for (final c in kHangmanCategories)
            for (final w in c.words)
              if (level.fits(w)) w,
        ].length;
        expect(n, greaterThan(100), reason: level.name);
      }
    });

    test('without a level any word may come', () {
      final g = HangmanGame(random: Random(2));
      final lengths = <int>{};
      for (var k = 0; k < 200; k++) {
        lengths.add(g.word.length);
        g.newRound();
      }
      expect(lengths.length, greaterThan(4));
    });
  });

  group('every language', () {
    test('words use only their alphabet, 4 to 10 letters', () {
      for (final MapEntry(key: lang, value: w) in kLanguageWords.entries) {
        for (final word in w.all) {
          expect(word.length, inInclusiveRange(4, 10), reason: '$lang $word');
          for (final c in word.split('')) {
            expect(w.alphabet, contains(c), reason: '$lang $word');
          }
        }
        expect(w.all.toSet().length, w.all.length, reason: '$lang repeats');
      }
    });

    test('every topic and every level has words to deal', () {
      for (final MapEntry(key: lang, value: w) in kLanguageWords.entries) {
        expect(w.topics.keys.toSet(), WordTopic.values.toSet(), reason: lang);
        for (final level in HangmanLevel.values) {
          expect(
            w.all.where(level.fits).length,
            greaterThan(15),
            reason: '$lang ${level.name}',
          );
        }
      }
    });

    test('a German round deals German words and takes umlauts', () {
      final game = HangmanGame(random: Random(1), language: 'de');
      expect(languageWords('de')!.all, contains(game.word));
      expect(game.alphabet, contains('ä'));
      final g = HangmanGame.withWord('käse', language: 'de');
      expect(g.guess('ä'), GuessResult.hit);
      expect(g.guess('ñ'), GuessResult.ignored);
    });

    test('a language change re-deals only a round not yet begun', () {
      final game = HangmanGame(random: Random(2));
      game.setLanguage('ru');
      expect(languageWords('ru')!.all, contains(game.word));
      game.guess('а');
      final word = game.word;
      game.setLanguage('fr');
      expect(game.word, word);
      game.newRound();
      expect(languageWords('fr')!.all, contains(game.word));
    });

    test('languages without their own words play in English', () {
      final game = HangmanGame(random: Random(3), language: 'zh');
      expect(game.alphabet, kAlphabet);
      expect(kHangmanCategories.expand((c) => c.words), contains(game.word));
    });
  });
}
