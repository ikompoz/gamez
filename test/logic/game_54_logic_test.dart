// Tests for the real Binairo logic in lib/games/game_54_binairo.
//
// Binairo is the same puzzle as game 50, so the rules, generator and
// solver are reused from BinaryPuzzleGame rather than written a second
// time. What this file covers is the part that makes Binairo its own
// game: the daily puzzle.
//
// The version this replaces had **no seed at all**, so "daily" was only a
// line in the spec, and it blanked 55% of cells with no uniqueness check —
// measured, 73% of its 6×6 boards and 78% of its 8×8 boards had more than
// one answer. Its fallback board, used when generation failed, was all
// zeros: identical rows, no balance, and a run of three in every line.
import 'dart:math';

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/games/game_54_binairo/game_screen.dart';
import 'package:gamez/l10n/l10n.dart';
import 'package:gamez/games/game_54_binairo/logic.dart';

final _en = lookupAppLocalizations(const Locale('en'));

void main() {
  group('the daily puzzle', () {
    test('the same date gives the same board', () {
      // The point of a daily: everyone plays one puzzle, all day.
      final morning = BinairoGame(today: DateTime.utc(2026, 3, 14));
      final evening = BinairoGame(today: DateTime.utc(2026, 3, 14));

      for (var r = 0; r < morning.puzzle.size; r++) {
        for (var c = 0; c < morning.puzzle.size; c++) {
          expect(
            morning.puzzle.solutionAt(r, c),
            evening.puzzle.solutionAt(r, c),
            reason: 'cell $r,$c',
          );
          expect(
            morning.puzzle.isFixed(r, c),
            evening.puzzle.isFixed(r, c),
            reason: 'clue at $r,$c',
          );
        }
      }
    });

    test('the hour of day does not change the puzzle', () {
      // A player just after midnight and one just before must get the
      // same board.
      final early = BinairoGame(today: DateTime.utc(2026, 3, 14, 0, 1));
      final late = BinairoGame(today: DateTime.utc(2026, 3, 14, 23, 59));

      expect(early.dayNumber, late.dayNumber);
      expect(early.puzzle.solutionAt(0, 0), late.puzzle.solutionAt(0, 0));
    });

    test('different dates give different boards', () {
      var identical = 0;
      for (var day = 0; day < 30; day++) {
        final first = BinairoGame(
          today: DateTime.utc(2026, 1, 1).add(Duration(days: day)),
        );
        final second = BinairoGame(
          today: DateTime.utc(2026, 1, 1).add(Duration(days: day + 1)),
        );

        var same = true;
        for (var r = 0; r < first.puzzle.size && same; r++) {
          for (var c = 0; c < first.puzzle.size; c++) {
            if (first.puzzle.solutionAt(r, c) !=
                second.puzzle.solutionAt(r, c)) {
              same = false;
              break;
            }
          }
        }
        if (same) identical++;
      }

      expect(identical, 0, reason: 'consecutive days must not share a board');
    });

    test('the day number counts from the epoch', () {
      expect(BinairoGame.dayNumberFor(BinairoGame.epoch), 0);
      expect(
        BinairoGame.dayNumberFor(
          BinairoGame.epoch.add(const Duration(days: 1)),
        ),
        1,
      );
      expect(BinairoGame.dayNumberFor(DateTime.utc(2024, 1, 31)), 30);
    });

    test('the seed spreads consecutive days apart', () {
      // Random(n) and Random(n + 1) can open with similar sequences, so
      // the day number is mixed rather than used directly.
      final seeds = [
        for (var day = 0; day < 10; day++)
          BinairoGame.seedFor(BinairoGame.epoch.add(Duration(days: day))),
      ];

      expect(seeds.toSet().length, 10, reason: 'no two days share a seed');
      for (var i = 1; i < seeds.length; i++) {
        expect(
          (seeds[i] - seeds[i - 1]).abs(),
          greaterThan(1000),
          reason: 'day $i sits too close to day ${i - 1}',
        );
      }
    });

    test('the daily is a single fixed size', () {
      // "Today's puzzle" has to mean one board, not three.
      final game = BinairoGame(today: DateTime.utc(2026, 6, 1));

      expect(game.puzzle.size, BinairoGame.dailySize.size);
      expect(game.mode, PuzzleMode.daily);
      expect(game.date, DateTime.utc(2026, 6, 1));
    });

    test('every daily puzzle has exactly one answer', () {
      // The failure this replaced: 73% of 6×6 boards were ambiguous.
      for (var day = 0; day < 20; day++) {
        final game = BinairoGame(
          today: DateTime.utc(2026, 1, 1).add(Duration(days: day)),
        );

        expect(game.puzzle.hasUniqueSolution, isTrue, reason: 'day $day');
      }
    });

    test('the stored answer obeys every rule', () {
      // The shipped fallback was an all-zeros grid: identical rows, no
      // balance, and a run of three everywhere.
      for (var day = 0; day < 10; day++) {
        final game = BinairoGame(
          today: DateTime.utc(2026, 2, 1).add(Duration(days: day)),
        );
        final puzzle = game.puzzle;

        for (var r = 0; r < puzzle.size; r++) {
          for (var c = 0; c < puzzle.size; c++) {
            puzzle.setCell(r, c, puzzle.solutionAt(r, c));
          }
        }

        expect(puzzle.conflicts(), isEmpty, reason: 'day $day');
        expect(puzzle.isSolved, isTrue, reason: 'day $day');
      }
    });

    test('an all-zeros grid breaks every rule', () {
      // Checked rather than asserted, so the claim about the shipped
      // fallback is backed by the real rule checker.
      final zeros = BinaryPuzzleGame.fromRows(const [
        '000000',
        '000000',
        '000000',
        '000000',
        '000000',
        '000000',
      ]);

      expect(zeros.conflicts(), isNotEmpty);
      expect(zeros.isSolved, isFalse);
    });

    test('loading a later date replaces the board', () {
      final game = BinairoGame(today: DateTime.utc(2026, 4, 1));
      final before = game.dayNumber;

      game.loadDaily(DateTime.utc(2026, 4, 2));

      expect(game.dayNumber, before! + 1);
      expect(game.puzzle.moves, 0);
    });

    test('a loaded daily knows when it has gone stale', () {
      // Once the date rolls over the screen must offer the new board
      // rather than silently keeping yesterday's.
      final game = BinairoGame(today: DateTime.utc(2026, 4, 1, 12));

      expect(game.isCurrentDaily(DateTime.utc(2026, 4, 1, 23)), isTrue);
      expect(game.isCurrentDaily(DateTime.utc(2026, 4, 2, 0, 1)), isFalse);
    });

    test('practice is never current', () {
      final game = BinairoGame(mode: PuzzleMode.practice, random: Random(1));

      expect(game.isCurrentDaily(DateTime.utc(2026, 4, 1)), isFalse);
      expect(game.date, isNull);
      expect(game.dayNumber, isNull);
    });
  });

  group('practice', () {
    test('offers every size', () {
      for (final size in Difficulty.values) {
        final game = BinairoGame(
          mode: PuzzleMode.practice,
          practiceSize: size,
          random: Random(1),
        );

        expect(game.puzzle.size, size.size, reason: size.name);
        expect(game.mode, PuzzleMode.practice);
      }
    });

    test('a new practice puzzle replaces the board', () {
      final game = BinairoGame(mode: PuzzleMode.practice, random: Random(2));
      final before = [
        for (var r = 0; r < game.puzzle.size; r++)
          for (var c = 0; c < game.puzzle.size; c++)
            game.puzzle.solutionAt(r, c),
      ];

      game.newPractice();

      final after = [
        for (var r = 0; r < game.puzzle.size; r++)
          for (var c = 0; c < game.puzzle.size; c++)
            game.puzzle.solutionAt(r, c),
      ];
      expect(after, isNot(equals(before)));
    });

    test('changing practice size generates at the new size', () {
      final game = BinairoGame(mode: PuzzleMode.practice, random: Random(3));

      game.newPractice(size: Difficulty.hard);

      expect(game.practiceSize, Difficulty.hard);
      expect(game.puzzle.size, 10);
      expect(game.puzzle.hasUniqueSolution, isTrue);
    });

    test('every practice puzzle has exactly one answer', () {
      for (final size in Difficulty.values) {
        for (var seed = 0; seed < 4; seed++) {
          final game = BinairoGame(
            mode: PuzzleMode.practice,
            practiceSize: size,
            random: Random(seed),
          );

          expect(
            game.puzzle.hasUniqueSolution,
            isTrue,
            reason: '${size.name} seed $seed',
          );
        }
      }
    });
  });

  group('switching mode', () {
    test('practice to daily loads the date', () {
      final game = BinairoGame(mode: PuzzleMode.practice, random: Random(4));
      expect(game.date, isNull);

      game.setMode(PuzzleMode.daily, today: DateTime.utc(2026, 7, 4));

      expect(game.mode, PuzzleMode.daily);
      expect(game.date, DateTime.utc(2026, 7, 4));
      expect(game.puzzle.size, BinairoGame.dailySize.size);
    });

    test('daily to practice starts a fresh board', () {
      final game = BinairoGame(today: DateTime.utc(2026, 7, 4));

      game.setMode(PuzzleMode.practice);

      expect(game.mode, PuzzleMode.practice);
      expect(game.date, isNull);
      expect(game.puzzle.moves, 0);
    });

    test('setting the mode already in use changes nothing', () {
      final game = BinairoGame(today: DateTime.utc(2026, 7, 4));
      game.puzzle.cycleCell(_firstEmpty(game).$1, _firstEmpty(game).$2);
      final moves = game.puzzle.moves;

      game.setMode(PuzzleMode.daily, today: DateTime.utc(2026, 7, 4));

      expect(
        game.puzzle.moves,
        moves,
        reason: 'progress should not be thrown away for nothing',
      );
    });
  });

  group('labels and keys', () {
    test('the daily names its day', () {
      final game = BinairoGame(today: DateTime.utc(2026, 8, 20));

      expect(binairoTitle(_en, game), 'Daily #${game.dayNumber}');
    });

    test('practice names its size', () {
      final game = BinairoGame(
        mode: PuzzleMode.practice,
        practiceSize: Difficulty.medium,
        random: Random(5),
      );

      expect(binairoTitle(_en, game), '8×8');
    });

    test('daily and practice scores are kept apart', () {
      final daily = BinairoGame(today: DateTime.utc(2026, 8, 20));
      final practice = BinairoGame(
        mode: PuzzleMode.practice,
        random: Random(6),
      );

      expect(daily.bestScoreKey, 'game_54_bestscore_daily');
      expect(practice.bestScoreKey, isNot(daily.bestScoreKey));
    });

    test('practice scores are kept apart by size', () {
      final keys = <String>{};
      for (final size in Difficulty.values) {
        keys.add(
          BinairoGame(
            mode: PuzzleMode.practice,
            practiceSize: size,
            random: Random(7),
          ).bestScoreKey,
        );
      }

      expect(
        keys.length,
        Difficulty.values.length,
        reason: 'a 6×6 board and a 10×10 are not comparable',
      );
    });
  });

  group('the rules come from game 50', () {
    test('the reused puzzle enforces them', () {
      // Not a second copy of the rules — this checks the shared
      // implementation is actually reachable and working here.
      final game = BinairoGame(today: DateTime.utc(2026, 9, 9));
      final puzzle = game.puzzle;

      // Find three free cells in a row and set them all the same.
      int? row;
      int? start;
      for (var r = 0; r < puzzle.size && row == null; r++) {
        for (var c = 0; c + 2 < puzzle.size; c++) {
          if (!puzzle.isFixed(r, c) &&
              !puzzle.isFixed(r, c + 1) &&
              !puzzle.isFixed(r, c + 2)) {
            row = r;
            start = c;
            break;
          }
        }
      }
      expect(row, isNotNull, reason: 'this puzzle should have such a run');

      for (var i = 0; i < 3; i++) {
        puzzle.setCell(row!, start! + i, 0);
      }

      expect(
        puzzle.conflicts(),
        isNotEmpty,
        reason: 'three in a row is a conflict',
      );
    });

    test('solving the daily wins', () {
      final game = BinairoGame(today: DateTime.utc(2026, 9, 9));
      final puzzle = game.puzzle;

      for (var r = 0; r < puzzle.size; r++) {
        for (var c = 0; c < puzzle.size; c++) {
          puzzle.setCell(r, c, puzzle.solutionAt(r, c));
        }
      }

      expect(puzzle.isSolved, isTrue);
    });

    test('generating a daily is quick enough to do at startup', () {
      final stopwatch = Stopwatch()..start();
      for (var day = 0; day < 10; day++) {
        BinairoGame(today: DateTime.utc(2026, 1, 1).add(Duration(days: day)));
      }
      stopwatch.stop();

      expect(stopwatch.elapsedMilliseconds, lessThan(1000));
    });
  });
}

/// The first cell the player may fill in.
(int, int) _firstEmpty(BinairoGame game) {
  for (var r = 0; r < game.puzzle.size; r++) {
    for (var c = 0; c < game.puzzle.size; c++) {
      if (!game.puzzle.isFixed(r, c)) return (r, c);
    }
  }
  throw StateError('no empty cell');
}
