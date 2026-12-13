// Tests for Lights Out — exercises the REAL implementation from
// package:gamez. See docs/PRODUCTION_PLAN.md §2.1.
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/games/game_10_lights_out/logic.dart';

const _blank = ['.....', '.....', '.....', '.....', '.....'];

/// A board with one light on in the far corner, so presses elsewhere are
/// still accepted. A fully blank board is already solved, and solved boards
/// correctly refuse further presses.
const _oneCorner = ['....#', '.....', '.....', '.....', '.....'];

/// A board with a single plus of lights, cleared by one press at (2,2).
const _onePress = ['.....', '..#..', '.###.', '..#..', '.....'];

void main() {
  group('pressing', () {
    test('toggles the cell and its four neighbours', () {
      final game = LightsOutGame.fromRows(_oneCorner);

      game.press(2, 2);

      expect(game.isLit(2, 2), isTrue);
      expect(game.isLit(1, 2), isTrue);
      expect(game.isLit(3, 2), isTrue);
      expect(game.isLit(2, 1), isTrue);
      expect(game.isLit(2, 3), isTrue);
      // Five newly lit, plus the corner that was already on.
      expect(game.litCount, 6);
    });

    test('a corner press toggles only three cells', () {
      final game = LightsOutGame.fromRows(_oneCorner);
      game.press(0, 0);
      expect(game.litCount, 4, reason: '3 toggled plus the existing corner');
    });

    test('an edge press toggles four cells', () {
      final game = LightsOutGame.fromRows(_oneCorner);
      game.press(0, 2);
      expect(game.litCount, 5, reason: '4 toggled plus the existing corner');
    });

    test('pressing the same cell twice restores the board', () {
      final game = LightsOutGame.fromRows(const [
        '#.#..',
        '.#...',
        '..#..',
        '.....',
        '.....',
      ]);
      final before = game.grid;

      game.press(1, 1);
      game.press(1, 1);

      expect(game.grid, before);
    });

    test('each press counts as a move', () {
      final game = LightsOutGame.fromRows(const [
        '#....',
        '.....',
        '.....',
        '.....',
        '.....',
      ]);

      game.press(0, 0);
      game.press(1, 1);

      expect(game.moves, 2);
    });

    test('presses outside the board are ignored', () {
      final game = LightsOutGame.fromRows(const [
        '#....',
        '.....',
        '.....',
        '.....',
        '.....',
      ]);

      expect(game.press(-1, 0), isEmpty);
      expect(game.press(0, 99), isEmpty);
      expect(game.moves, 0);
    });

    test('pressFootprint reports the cells that would change', () {
      final game = LightsOutGame.fromRows(_blank);

      expect(game.pressFootprint(2, 2), hasLength(5));
      expect(game.pressFootprint(0, 0), hasLength(3));
    });
  });

  group('solving', () {
    test('an empty board is solved', () {
      final game = LightsOutGame.fromRows(_blank);
      expect(game.isSolved, isTrue);
      expect(game.litCount, 0);
    });

    test('a lit board is not solved', () {
      final game = LightsOutGame.fromRows(const [
        '#....',
        '.....',
        '.....',
        '.....',
        '.....',
      ]);
      expect(game.isSolved, isFalse);
    });

    test('presses are refused once solved', () {
      final game = LightsOutGame.fromRows(_blank);
      expect(game.press(0, 0), isEmpty);
      expect(game.moves, 0);
    });

    test('turning off the last light solves the board', () {
      final game = LightsOutGame.fromRows(_onePress);
      game.press(2, 2);
      expect(game.isSolved, isTrue);
    });
  });

  group('solve', () {
    test('an already solved board needs no presses', () {
      expect(LightsOutGame.fromRows(_blank).solve(), isEmpty);
    });

    test('a one-press board is solved by that press', () {
      expect(LightsOutGame.fromRows(_onePress).solve(), [(2, 2)]);
    });

    test('applying the solution clears the board', () {
      // The real test of the solver: it must work from any state, including
      // one the player has already changed.
      for (var seed = 0; seed < 25; seed++) {
        final game = LightsOutGame(random: Random(seed));

        game.press(seed % 5, (seed * 3) % 5);
        game.press((seed * 7) % 5, seed % 5);

        final solution = game.solve();
        expect(solution, isNotNull, reason: 'seed $seed had no solution');

        for (final (row, col) in solution!) {
          game.press(row, col);
        }

        expect(game.isSolved, isTrue, reason: 'seed $seed did not clear');
      }
    });

    test('works on board sizes other than five', () {
      for (final size in [3, 4, 6]) {
        final game = LightsOutGame(size: size, random: Random(1));
        final solution = game.solve();

        expect(solution, isNotNull, reason: '${size}x$size had no solution');
        for (final (row, col) in solution!) {
          game.press(row, col);
        }
        expect(game.isSolved, isTrue, reason: '${size}x$size did not clear');
      }
    });

    test('reports no solution for an unsolvable board', () {
      // On a 4x4 grid, a single lit corner cannot be cleared.
      final game = LightsOutGame.fromRows(const [
        '#...',
        '....',
        '....',
        '....',
      ]);

      expect(game.solve(), isNull);
    });

    test('pressesRemaining tracks the work left', () {
      final game = LightsOutGame.fromRows(_onePress);

      expect(game.pressesRemaining, 1);
      game.press(2, 2);
      expect(game.pressesRemaining, 0);
    });
  });

  group('hints', () {
    test('returns null on a solved board', () {
      expect(LightsOutGame.fromRows(_blank).hint(), isNull);
    });

    test('suggests a press from a valid solution', () {
      expect(LightsOutGame.fromRows(_onePress).hint(), (2, 2));
    });

    test('stays valid after the player makes their own moves', () {
      // The scramble presses stop describing the remaining work once the
      // player has pressed anything, so hints must come from a fresh solve.
      final game = LightsOutGame(random: Random(3));
      game.press(0, 0);
      game.press(4, 4);

      final hint = game.hint()!;
      final solution = game.solve()!;

      expect(solution, contains(hint));
    });
  });

  group('new game', () {
    test('is always solvable', () {
      // A purely random fill would often be unsolvable, so the board is built
      // by pressing cells on a cleared grid.
      for (var seed = 0; seed < 30; seed++) {
        final game = LightsOutGame(random: Random(seed));
        expect(game.solve(), isNotNull, reason: 'seed $seed is unsolvable');
      }
    });

    test('never deals an already solved board', () {
      for (var seed = 0; seed < 30; seed++) {
        expect(
          LightsOutGame(random: Random(seed)).isSolved,
          isFalse,
          reason: 'seed $seed',
        );
      }
    });

    test('starts with no moves', () {
      expect(LightsOutGame(random: Random(1)).moves, 0);
    });

    test('is deterministic for a given seed', () {
      expect(
        LightsOutGame(random: Random(8)).grid,
        LightsOutGame(random: Random(8)).grid,
      );
    });

    test('a new game clears the move counter', () {
      final game = LightsOutGame(random: Random(2));
      game.press(0, 0);
      expect(game.moves, 1);

      game.newGame();
      expect(game.moves, 0);
    });
  });

  group('restart', () {
    test('restores the starting board and clears moves', () {
      final game = LightsOutGame(random: Random(5));
      final start = game.grid;

      game.press(1, 1);
      game.press(3, 3);
      expect(game.grid, isNot(start));

      game.restart();

      expect(game.grid, start);
      expect(game.moves, 0);
    });
  });

  group('board invariants', () {
    test('grid is not modifiable through the public getter', () {
      final game = LightsOutGame(random: Random(1));
      expect(() => game.grid[0][0] = true, throwsUnsupportedError);
    });

    test('litCount matches the grid', () {
      final game = LightsOutGame.fromRows(const [
        '#.#..',
        '.....',
        '..#..',
        '.....',
        '.....',
      ]);

      expect(game.litCount, 3);
    });

    test('fromRows infers the board size', () {
      final game = LightsOutGame.fromRows(const ['...', '...', '...']);
      expect(game.size, 3);
    });
  });

  group('other sizes', () {
    for (final n in [3, 7]) {
      test('$n×$n boards are dealt solvable and not already solved', () {
        for (var seed = 0; seed < 20; seed++) {
          final g = LightsOutGame(size: n, random: Random(seed));
          expect(g.isSolved, isFalse);
          final presses = g.solve();
          expect(presses, isNotNull);
          for (final (r, c) in presses!) {
            g.press(r, c);
          }
          expect(g.isSolved, isTrue, reason: 'seed $seed');
        }
      });
    }
  });
}
