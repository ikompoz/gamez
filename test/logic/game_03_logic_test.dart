// Tests for Minesweeper — exercises the REAL implementation from
// package:gamez. See docs/PRODUCTION_PLAN.md §2.1.
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/games/game_03_minesweeper/logic.dart';

void main() {
  group('geometry', () {
    test('index and row/column conversions agree', () {
      final game = MinesweeperGame(random: Random(1));
      final index = game.indexOf(3, 4);
      expect(game.rowOf(index), 3);
      expect(game.colOf(index), 4);
    });

    test('an interior cell has eight neighbours', () {
      final game = MinesweeperGame(random: Random(1));
      expect(game.neighbours(game.indexOf(4, 4)), hasLength(8));
    });

    test('a corner has three neighbours', () {
      final game = MinesweeperGame(random: Random(1));
      expect(game.neighbours(game.indexOf(0, 0)), hasLength(3));
    });

    test('an edge cell has five neighbours', () {
      final game = MinesweeperGame(random: Random(1));
      expect(game.neighbours(game.indexOf(0, 4)), hasLength(5));
    });

    test('neighbours never wrap across a row boundary', () {
      final game = MinesweeperGame(random: Random(1));
      // Last column of row 1 must not neighbour the first column of row 2.
      final index = game.indexOf(1, game.cols - 1);
      final wrapped = game.indexOf(2, 0);
      expect(game.neighbours(index), isNot(contains(wrapped)));
    });
  });

  group('mine placement', () {
    test('places exactly the configured number of mines', () {
      final game = MinesweeperGame(random: Random(2))..placeMines(0);
      final mines = [
        for (var i = 0; i < game.cellCount; i++)
          if (game.isMine(i)) i,
      ];
      expect(mines, hasLength(game.mineCount));
    });

    test('keeps the first tapped cell and its neighbours mine-free', () {
      // The original only excluded the tapped cell, so an opening tap could
      // land on a lone number instead of opening a region.
      for (var seed = 0; seed < 20; seed++) {
        final game = MinesweeperGame(random: Random(seed));
        final safe = game.indexOf(4, 4);
        game.placeMines(safe);

        expect(game.isMine(safe), isFalse, reason: 'seed $seed');
        for (final n in game.neighbours(safe)) {
          expect(
            game.isMine(n),
            isFalse,
            reason: 'seed $seed: neighbour $n was mined',
          );
        }
      }
    });

    test('the opening reveal always opens more than one cell', () {
      for (var seed = 0; seed < 10; seed++) {
        final game = MinesweeperGame(random: Random(seed));
        final opened = game.reveal(game.indexOf(4, 4));
        expect(opened.length, greaterThan(1), reason: 'seed $seed');
      }
    });

    test('placing mines twice is a no-op', () {
      final game = MinesweeperGame(random: Random(3))..placeMines(0);
      final before = [for (var i = 0; i < game.cellCount; i++) game.isMine(i)];

      game.placeMines(40);

      final after = [for (var i = 0; i < game.cellCount; i++) game.isMine(i)];
      expect(after, before);
    });

    test('a dense board still places every mine', () {
      // Hard packs 99 mines into 480 cells; the safe neighbourhood must not
      // starve placement.
      final game = MinesweeperGame(
        level: MinesweeperLevel.hard,
        random: Random(4),
      )..placeMines(0);

      final count = [
        for (var i = 0; i < game.cellCount; i++)
          if (game.isMine(i)) i,
      ].length;
      expect(count, game.mineCount);
    });

    test('is deterministic for a given seed', () {
      List<bool> layout(int seed) {
        final game = MinesweeperGame(random: Random(seed))..placeMines(0);
        return [for (var i = 0; i < game.cellCount; i++) game.isMine(i)];
      }

      expect(layout(11), layout(11));
    });
  });

  group('adjacentMines', () {
    test('counts mines around a cell', () {
      final game = MinesweeperGame(random: Random(5))..placeMines(0);
      final index = game.indexOf(4, 4);
      final expected = game.neighbours(index).where(game.isMine).length;
      expect(game.adjacentMines(index), expected);
    });

    test('is zero on a board with no mines placed yet', () {
      final game = MinesweeperGame(random: Random(5));
      expect(game.adjacentMines(0), 0);
    });
  });

  group('revealing', () {
    test('the first reveal places the mines', () {
      final game = MinesweeperGame(random: Random(6));
      expect(game.hasStarted, isFalse);

      game.reveal(0);

      expect(game.hasStarted, isTrue);
    });

    test('revealing a mine loses the round and exposes every mine', () {
      final game = MinesweeperGame(random: Random(7));
      game.reveal(game.indexOf(4, 4)); // Safe opening.

      final mine = [
        for (var i = 0; i < game.cellCount; i++)
          if (game.isMine(i)) i,
      ].first;

      game.reveal(mine);

      expect(game.isLost, isTrue);
      expect(game.detonatedIndex, mine);
      for (var i = 0; i < game.cellCount; i++) {
        if (game.isMine(i)) expect(game.isRevealed(i), isTrue);
      }
    });

    test('an empty cell cascades to its region', () {
      final game = MinesweeperGame(random: Random(8));
      final opened = game.reveal(game.indexOf(4, 4));
      expect(opened.length, greaterThan(1));
    });

    test('the cascade stops at numbered cells', () {
      final game = MinesweeperGame(random: Random(9));
      game.reveal(game.indexOf(4, 4));

      // Every revealed cell is either empty, or adjacent to one that is.
      for (var i = 0; i < game.cellCount; i++) {
        if (!game.isRevealed(i)) continue;
        if (game.adjacentMines(i) == 0) continue;
        final touchesEmpty = game
            .neighbours(i)
            .any((n) => game.isRevealed(n) && game.adjacentMines(n) == 0);
        expect(
          touchesEmpty,
          isTrue,
          reason: 'cell $i revealed without touching an empty region',
        );
      }
    });

    test('revealing an already revealed cell does nothing', () {
      final game = MinesweeperGame(random: Random(10));
      game.reveal(game.indexOf(4, 4));
      expect(game.reveal(game.indexOf(4, 4)), isEmpty);
    });

    test('a flagged cell cannot be revealed', () {
      final game = MinesweeperGame(random: Random(11));
      game.reveal(game.indexOf(0, 0));
      final hidden = [
        for (var i = 0; i < game.cellCount; i++)
          if (!game.isRevealed(i)) i,
      ].first;

      game.toggleFlag(hidden);
      expect(game.reveal(hidden), isEmpty);
      expect(game.isRevealed(hidden), isFalse);
    });

    test('reveals nothing once the round is over', () {
      final game = MinesweeperGame(random: Random(12));
      game.reveal(game.indexOf(4, 4));
      final mine = [
        for (var i = 0; i < game.cellCount; i++)
          if (game.isMine(i)) i,
      ].first;
      game.reveal(mine);

      expect(game.reveal(0), isEmpty);
    });

    test('a large empty region does not overflow the stack', () {
      // The original flood fill recursed once per cell; a 16x30 board with
      // few mines could exhaust the stack.
      final game = MinesweeperGame(
        level: MinesweeperLevel.hard,
        random: Random(13),
      );
      expect(() => game.reveal(game.indexOf(8, 15)), returnsNormally);
    });
  });

  group('flagging', () {
    test('toggles on and off', () {
      final game = MinesweeperGame(random: Random(14));
      expect(game.toggleFlag(0), isTrue);
      expect(game.isFlagged(0), isTrue);

      game.toggleFlag(0);
      expect(game.isFlagged(0), isFalse);
    });

    test('cannot flag a revealed cell', () {
      final game = MinesweeperGame(random: Random(15));
      game.reveal(game.indexOf(4, 4));
      expect(game.toggleFlag(game.indexOf(4, 4)), isFalse);
    });

    test('minesRemaining counts down as flags are placed', () {
      final game = MinesweeperGame(random: Random(16));
      expect(game.minesRemaining, game.mineCount);

      game.toggleFlag(0);
      expect(game.minesRemaining, game.mineCount - 1);
      expect(game.flagCount, 1);
    });

    test('over-flagging drives the counter negative', () {
      final game = MinesweeperGame(random: Random(17));
      for (var i = 0; i < game.mineCount + 2; i++) {
        game.toggleFlag(i);
      }
      expect(game.minesRemaining, -2);
    });

    test('stateOf reports hidden, flagged and revealed', () {
      final game = MinesweeperGame(random: Random(18));
      expect(game.stateOf(0), CellState.hidden);

      game.toggleFlag(0);
      expect(game.stateOf(0), CellState.flagged);

      game.toggleFlag(0);
      game.reveal(0);
      expect(game.stateOf(0), CellState.revealed);
    });
  });

  group('chording', () {
    test('does nothing on a hidden cell', () {
      final game = MinesweeperGame(random: Random(19));
      expect(game.chord(0), isEmpty);
    });

    test('does nothing when the flag count does not match', () {
      final game = MinesweeperGame(random: Random(20));
      game.reveal(game.indexOf(4, 4));

      final numbered = [
        for (var i = 0; i < game.cellCount; i++)
          if (game.isRevealed(i) && game.adjacentMines(i) > 0) i,
      ];
      expect(game.chord(numbered.first), isEmpty);
    });

    test('reveals unflagged neighbours when the count matches', () {
      final game = MinesweeperGame(random: Random(21));
      game.reveal(game.indexOf(4, 4));

      final numbered = [
        for (var i = 0; i < game.cellCount; i++)
          if (game.isRevealed(i) && game.adjacentMines(i) > 0) i,
      ].first;

      // Flag the actual mines around it, then chord.
      for (final n in game.neighbours(numbered)) {
        if (game.isMine(n)) game.toggleFlag(n);
      }
      final opened = game.chord(numbered);

      expect(opened, isNotEmpty);
    });

    test('a wrongly flagged chord can lose the round', () {
      final game = MinesweeperGame(random: Random(22));
      game.reveal(game.indexOf(4, 4));

      final numbered = [
        for (var i = 0; i < game.cellCount; i++)
          if (game.isRevealed(i) && game.adjacentMines(i) == 1) i,
      ].first;

      // Flag a safe neighbour instead of the mine, then chord.
      final wrong = game
          .neighbours(numbered)
          .firstWhere((n) => !game.isMine(n) && !game.isRevealed(n));
      game.toggleFlag(wrong);
      game.chord(numbered);

      expect(game.isLost, isTrue);
    });
  });

  group('winning', () {
    test('revealing every safe cell wins', () {
      final game = MinesweeperGame(random: Random(23));
      game.reveal(game.indexOf(4, 4));

      for (var i = 0; i < game.cellCount; i++) {
        if (!game.isMine(i)) game.reveal(i);
      }

      expect(game.isWon, isTrue);
    });

    test('a win auto-flags every remaining mine', () {
      final game = MinesweeperGame(random: Random(24));
      game.reveal(game.indexOf(4, 4));
      for (var i = 0; i < game.cellCount; i++) {
        if (!game.isMine(i)) game.reveal(i);
      }

      for (var i = 0; i < game.cellCount; i++) {
        if (game.isMine(i)) expect(game.isFlagged(i), isTrue);
      }
    });

    test('a partly cleared board has not won', () {
      final game = MinesweeperGame(random: Random(25));
      game.reveal(game.indexOf(4, 4));
      expect(game.isWon, isFalse);
      expect(game.isPlaying, isTrue);
    });
  });

  group('reset', () {
    test('clears the board and status', () {
      final game = MinesweeperGame(random: Random(26));
      game.reveal(game.indexOf(4, 4));
      game.toggleFlag(0);

      game.reset();

      expect(game.hasStarted, isFalse);
      expect(game.isPlaying, isTrue);
      expect(game.flagCount, 0);
      expect(game.detonatedIndex, isNull);
      for (var i = 0; i < game.cellCount; i++) {
        expect(game.isRevealed(i), isFalse);
      }
    });
  });

  group('levels', () {
    test('each preset defines a consistent board', () {
      for (final level in MinesweeperLevel.values) {
        expect(level.cellCount, level.rows * level.cols);
        expect(
          level.mines,
          lessThan(level.cellCount),
          reason: '${level.name} has more mines than cells',
        );
      }
    });

    test('harder levels are denser', () {
      double density(MinesweeperLevel l) => l.mines / l.cellCount;
      expect(
        density(MinesweeperLevel.easy),
        lessThan(density(MinesweeperLevel.hard)),
      );
    });
  });
}
