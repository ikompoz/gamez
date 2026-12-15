// Tests for Word Search — exercises the REAL implementation from
// package:gamez. See docs/PRODUCTION_PLAN.md §2.1.
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/core/words/native_words.dart';
import 'package:gamez/games/game_20_word_search/logic.dart';
import 'package:gamez/games/game_20_word_search/word_list.dart';

/// A 3x3 grid spelling CAT across the top row.
WordSearchGame _tinyGame() => WordSearchGame.fromGrid(
  grid: const [
    ['C', 'A', 'T'],
    ['X', 'Y', 'Z'],
    ['Q', 'R', 'S'],
  ],
  words: [
    PlacedWord(word: 'CAT', cells: const [(0, 0), (0, 1), (0, 2)]),
  ],
);

void main() {
  group('word list', () {
    test('holds a substantial vocabulary', () {
      // The original hid 8 words drawn from 20 Flutter API terms.
      expect(kWordSearchWords.length, greaterThanOrEqualTo(150));
    });

    test('every word is uppercase A-Z only', () {
      // The grid renders single uppercase letters; anything else could not
      // be found by sweeping the grid.
      for (final word in kWordSearchWords) {
        expect(
          RegExp(r'^[A-Z]+$').hasMatch(word),
          isTrue,
          reason: '"$word" is not plain uppercase A-Z',
        );
      }
    });

    test('every word fits a default grid', () {
      for (final word in kWordSearchWords) {
        expect(
          word.length,
          lessThanOrEqualTo(WordSearchGame.defaultSize),
          reason: '"$word" cannot fit',
        );
        expect(
          word.length,
          greaterThanOrEqualTo(4),
          reason: '"$word" is too short to hunt for',
        );
      }
    });

    test('has no duplicates', () {
      expect(kWordSearchWords.toSet(), hasLength(kWordSearchWords.length));
    });
  });

  group('generation', () {
    test('builds a full grid', () {
      final game = WordSearchGame(random: Random(1));

      expect(game.grid, hasLength(WordSearchGame.defaultSize));
      for (final row in game.grid) {
        expect(row, hasLength(WordSearchGame.defaultSize));
      }
    });

    test('the grid is 12x12 as the spec requires', () {
      // The original was 10x10.
      expect(WordSearchGame.defaultSize, 12);
    });

    test('hides ten words as the spec requires', () {
      // The original hid eight.
      expect(WordSearchGame.defaultWordCount, 10);

      final game = WordSearchGame(random: Random(1));
      expect(game.words, hasLength(10));
    });

    test('every cell holds a letter', () {
      for (var seed = 0; seed < 10; seed++) {
        final game = WordSearchGame(random: Random(seed));

        for (final row in game.grid) {
          for (final letter in row) {
            expect(
              RegExp(r'^[A-Z]$').hasMatch(letter),
              isTrue,
              reason: 'seed $seed left "$letter" in the grid',
            );
          }
        }
      }
    });

    test('every listed word is actually in the grid', () {
      // The original placer could fail silently, leaving a word in the list
      // that was nowhere on the board -- unfindable, with no way for the
      // player to know it was the puzzle's fault.
      for (var seed = 0; seed < 20; seed++) {
        final game = WordSearchGame(random: Random(seed));

        for (final placed in game.words) {
          final spelled = placed.cells.map(game.letterAt).join();
          expect(
            spelled,
            placed.word,
            reason: 'seed $seed: ${placed.word} is not on the grid',
          );
        }
      }
    });

    test('every placed word is in bounds', () {
      for (var seed = 0; seed < 20; seed++) {
        final game = WordSearchGame(random: Random(seed));

        for (final placed in game.words) {
          for (final cell in placed.cells) {
            expect(
              game.inBounds(cell),
              isTrue,
              reason: 'seed $seed: ${placed.word} runs off the grid',
            );
          }
        }
      }
    });

    test('every placed word runs in a straight line', () {
      for (var seed = 0; seed < 20; seed++) {
        final game = WordSearchGame(random: Random(seed));

        for (final placed in game.words) {
          final line = game.lineBetween(placed.start, placed.end);
          expect(
            line,
            placed.cells,
            reason: 'seed $seed: ${placed.word} is not straight',
          );
        }
      }
    });

    test('no word is hidden twice', () {
      for (var seed = 0; seed < 10; seed++) {
        final game = WordSearchGame(random: Random(seed));
        final names = game.words.map((w) => w.word).toList();

        expect(names.toSet(), hasLength(names.length), reason: 'seed $seed');
      }
    });

    test('uses more than the two original directions', () {
      // The original only ran east and south. The spec asks for any
      // direction, so backwards and diagonal placements must appear.
      final seen = <(int, int)>{};

      for (var seed = 0; seed < 30; seed++) {
        final game = WordSearchGame(random: Random(seed));
        for (final placed in game.words) {
          if (placed.cells.length < 2) continue;
          final a = placed.cells[0];
          final b = placed.cells[1];
          seen.add((b.$1 - a.$1, b.$2 - a.$2));
        }
      }

      expect(
        seen.length,
        greaterThan(4),
        reason: 'words should run in many directions, saw: $seen',
      );
    });

    test('words start unfound', () {
      final game = WordSearchGame(random: Random(1));

      expect(game.words.every((w) => !w.found), isTrue);
      expect(game.foundCount, 0);
      expect(game.isSolved, isFalse);
      expect(game.foundCells, isEmpty);
    });

    test('is deterministic for a given seed', () {
      expect(
        WordSearchGame(random: Random(9)).grid.toString(),
        WordSearchGame(random: Random(9)).grid.toString(),
      );
    });

    test('different seeds give different puzzles', () {
      final grids = <String>{};
      for (var seed = 0; seed < 10; seed++) {
        grids.add(WordSearchGame(random: Random(seed)).grid.toString());
      }

      expect(grids.length, greaterThan(5));
    });

    test('the grid cannot be modified through the getter', () {
      final game = WordSearchGame(random: Random(1));

      expect(() => game.grid[0][0] = 'Z', throwsUnsupportedError);
    });
  });

  group('lineBetween', () {
    test('a horizontal sweep lines up', () {
      final game = _tinyGame();

      expect(game.lineBetween((0, 0), (0, 2)), [(0, 0), (0, 1), (0, 2)]);
    });

    test('a vertical sweep lines up', () {
      final game = _tinyGame();

      expect(game.lineBetween((0, 0), (2, 0)), [(0, 0), (1, 0), (2, 0)]);
    });

    test('a diagonal sweep lines up', () {
      final game = _tinyGame();

      expect(game.lineBetween((0, 0), (2, 2)), [(0, 0), (1, 1), (2, 2)]);
    });

    test('a backwards sweep lines up', () {
      final game = _tinyGame();

      expect(game.lineBetween((0, 2), (0, 0)), [(0, 2), (0, 1), (0, 0)]);
    });

    test('a single cell is its own line', () {
      final game = _tinyGame();

      expect(game.lineBetween((1, 1), (1, 1)), [(1, 1)]);
    });

    test('a crooked sweep is not a line', () {
      // A knight's-move drag cannot spell a word.
      final game = WordSearchGame(random: Random(1));

      expect(game.lineBetween((0, 0), (1, 2)), isNull);
      expect(game.lineBetween((0, 0), (2, 1)), isNull);
    });

    test('an out-of-bounds sweep is not a line', () {
      final game = _tinyGame();

      expect(game.lineBetween((0, 0), (0, 9)), isNull);
      expect(game.lineBetween((-1, 0), (0, 0)), isNull);
    });

    test('wordAlong reads the letters', () {
      final game = _tinyGame();

      expect(game.wordAlong((0, 0), (0, 2)), 'CAT');
      expect(game.wordAlong((0, 2), (0, 0)), 'TAC');
    });

    test('wordAlong is null for a crooked sweep', () {
      final game = WordSearchGame(random: Random(1));

      expect(game.wordAlong((0, 0), (1, 2)), isNull);
    });
  });

  group('selecting', () {
    test('sweeping a word finds it', () {
      final game = _tinyGame();

      final found = game.select((0, 0), (0, 2));

      expect(found?.word, 'CAT');
      expect(game.foundCount, 1);
    });

    test('sweeping backwards finds it too', () {
      // It must not matter which end the player started from.
      final game = _tinyGame();

      final found = game.select((0, 2), (0, 0));

      expect(found?.word, 'CAT');
    });

    test('a wrong sweep finds nothing', () {
      final game = _tinyGame();

      expect(game.select((1, 0), (1, 2)), isNull);
      expect(game.foundCount, 0);
    });

    test('a partial sweep finds nothing', () {
      // Two of the three letters is not the word.
      final game = _tinyGame();

      expect(game.select((0, 0), (0, 1)), isNull);
    });

    test('a crooked sweep finds nothing', () {
      final game = _tinyGame();

      expect(game.select((0, 0), (1, 2)), isNull);
    });

    test('finding a word marks its cells', () {
      final game = _tinyGame();

      game.select((0, 0), (0, 2));

      expect(game.foundCells, {(0, 0), (0, 1), (0, 2)});
    });

    test('a word cannot be found twice', () {
      final game = _tinyGame();
      game.select((0, 0), (0, 2));

      expect(game.select((0, 0), (0, 2)), isNull);
      expect(game.foundCount, 1);
    });

    test('every generated word can be found by sweeping it', () {
      // The real proof that a puzzle is solvable.
      for (var seed = 0; seed < 15; seed++) {
        final game = WordSearchGame(random: Random(seed));

        for (final placed in game.words.toList()) {
          final found = game.select(placed.start, placed.end);
          expect(
            found,
            isNotNull,
            reason: 'seed $seed: could not sweep ${placed.word}',
          );
        }

        expect(game.isSolved, isTrue, reason: 'seed $seed did not complete');
      }
    });

    test('finding every word solves the puzzle', () {
      final game = WordSearchGame(random: Random(2));

      for (final placed in game.words.toList()) {
        game.select(placed.start, placed.end);
      }

      expect(game.isSolved, isTrue);
      expect(game.foundCount, game.words.length);
    });

    test('the puzzle is unsolved while one word remains', () {
      final game = WordSearchGame(random: Random(2));
      final all = game.words.toList();

      for (final placed in all.take(all.length - 1)) {
        game.select(placed.start, placed.end);
      }

      expect(game.isSolved, isFalse);
    });
  });

  group('restarting', () {
    test('newGame clears the found words', () {
      final game = WordSearchGame(random: Random(2));
      for (final placed in game.words.toList()) {
        game.select(placed.start, placed.end);
      }

      game.newGame();

      expect(game.foundCount, 0);
      expect(game.isSolved, isFalse);
      expect(game.foundCells, isEmpty);
    });

    test('newGame builds a different puzzle', () {
      final game = WordSearchGame(random: Random(2));
      final grids = <String>{game.grid.toString()};

      for (var i = 0; i < 6; i++) {
        game.newGame();
        grids.add(game.grid.toString());
      }

      expect(grids.length, greaterThan(3));
    });

    test('newGame still places every word', () {
      final game = WordSearchGame(random: Random(2));

      for (var i = 0; i < 5; i++) {
        game.newGame();

        expect(game.words, hasLength(WordSearchGame.defaultWordCount));
        for (final placed in game.words) {
          expect(placed.cells.map(game.letterAt).join(), placed.word);
        }
      }
    });
  });

  group('levels', () {
    for (final level in WordSearchLevel.values) {
      test(
        '${level.name}: ${level.size}×${level.size} with ${level.words} words',
        () {
          for (var seed = 0; seed < 20; seed++) {
            final g = WordSearchGame.forLevel(level, random: Random(seed));
            expect(g.size, level.size);
            expect(g.words.length, level.words);
            for (final w in g.words) {
              final (r0, c0) = w.cells.first;
              final (r1, c1) = w.cells[1];
              expect(level.directions, contains((r1 - r0, c1 - c0)));
              for (var i = 0; i < w.word.length; i++) {
                final (r, c) = w.cells[i];
                expect(g.grid[r][c], w.word[i]);
              }
            }
          }
        },
      );
    }

    test('easy words only run forwards', () {
      final ways = <(int, int)>{};
      for (var seed = 0; seed < 20; seed++) {
        final g = WordSearchGame.forLevel(
          WordSearchLevel.easy,
          random: Random(seed),
        );
        for (final w in g.words) {
          ways.add((
            w.cells[1].$1 - w.cells[0].$1,
            w.cells[1].$2 - w.cells[0].$2,
          ));
        }
      }
      expect(ways, {(0, 1), (1, 0)});
    });

    test('normal and hard use all eight directions', () {
      final ways = <(int, int)>{};
      for (var seed = 0; seed < 30; seed++) {
        final g = WordSearchGame.forLevel(
          WordSearchLevel.hard,
          random: Random(seed),
        );
        for (final w in g.words) {
          ways.add((
            w.cells[1].$1 - w.cells[0].$1,
            w.cells[1].$2 - w.cells[0].$2,
          ));
        }
      }
      expect(ways.length, 8);
    });
  });

  group('every language', () {
    test('hides its own words and fills with its own letters', () {
      for (final lang in kLanguageWords.keys) {
        for (final level in WordSearchLevel.values) {
          final game = WordSearchGame.forLevel(
            level,
            random: Random(lang.hashCode),
            language: lang,
          );
          final words = wordSearchWords(lang);
          final letters = wordSearchAlphabet(lang);
          expect(game.words.length, level.words, reason: '$lang $level');
          for (final w in game.words) {
            expect(words, contains(w.word));
            expect(w.cells.map((c) => game.grid[c.$1][c.$2]).join(), w.word);
          }
          for (final row in game.grid) {
            for (final c in row) {
              expect(letters, contains(c), reason: '$lang $c');
            }
          }
        }
      }
    });

    test('languages without their own words play in English', () {
      expect(wordSearchWords('ar'), kWordSearchWords);
      expect(wordSearchAlphabet('hi'), 'ABCDEFGHIJKLMNOPQRSTUVWXYZ');
    });
  });
}
