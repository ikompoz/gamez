// Tests for Nurikabe — exercises the REAL implementation from
// package:gamez. See docs/PRODUCTION_PLAN.md §2.1.
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/games/game_25_nurikabe/logic.dart';

/// Paints the stored answer.
void _solve(NurikabeGame game) => game.revealSolution();

void main() {
  group('the shipped puzzle was broken', () {
    test('its stored answer split the sea in two', () {
      // The game hardcoded this 5x5 with a solution beneath it and compared
      // the player's painting cell-by-cell against that answer. But the
      // answer itself was illegal: only 8 of its 15 sea cells were
      // reachable from each other, and Nurikabe requires one connected sea.
      // The board could not be finished correctly, and the game checked no
      // rule that would have caught it.
      final shipped = NurikabeGame.fromClues(
        boardSize: 5,
        clues: const {(0, 0): 2, (0, 3): 3, (2, 2): 1, (4, 1): 2, (4, 4): 2},
        solutionSea: const {
          (0, 2),
          (1, 0),
          (1, 1),
          (1, 2),
          (1, 4),
          (2, 0),
          (2, 1),
          (2, 3),
          (2, 4),
          (3, 0),
          (3, 2),
          (3, 3),
          (3, 4),
          (4, 0),
          (4, 2),
        },
      );

      shipped.revealSolution();

      expect(
        shipped.violations(),
        contains(NurikabeViolation.seaSplit),
        reason: 'the shipped answer breaks the connected-sea rule',
      );
      expect(shipped.isSolved, isFalse);
    });
  });

  group('rules', () {
    test('an unfinished board is incomplete', () {
      final game = NurikabeGame.fromClues(
        boardSize: 3,
        clues: const {(0, 0): 1},
      );

      expect(game.violations(), contains(NurikabeViolation.incomplete));
      expect(game.isSolved, isFalse);
    });

    test('a 2x2 block of sea is a violation', () {
      final game = NurikabeGame.fromClues(
        boardSize: 3,
        clues: const {(2, 2): 1},
      );

      for (final cell in const [(0, 0), (0, 1), (1, 0), (1, 1)]) {
        game.setState(cell, CellState.sea);
      }

      expect(game.violations(), contains(NurikabeViolation.seaPool));
    });

    test('a split sea is a violation', () {
      final game = NurikabeGame.fromClues(
        boardSize: 3,
        clues: const {(1, 1): 3},
      );

      // Two sea cells in opposite corners cannot reach each other.
      game.setState((0, 0), CellState.sea);
      game.setState((2, 2), CellState.sea);

      expect(game.violations(), contains(NurikabeViolation.seaSplit));
    });

    test('an island of the wrong size is a violation', () {
      final game = NurikabeGame.fromClues(
        boardSize: 3,
        clues: const {(0, 0): 1},
      );

      // The clue says 1, but this island is 2 cells.
      game.setState((0, 1), CellState.island);
      for (final cell in const [
        (0, 2),
        (1, 0),
        (1, 1),
        (1, 2),
        (2, 0),
        (2, 1),
        (2, 2),
      ]) {
        game.setState(cell, CellState.sea);
      }

      expect(game.violations(), contains(NurikabeViolation.badIsland));
    });

    test('an island with no clue is a violation', () {
      final game = NurikabeGame.fromClues(
        boardSize: 3,
        clues: const {(0, 0): 1},
      );

      // A stray white cell far from the clue forms an unnumbered island.
      game.setState((2, 2), CellState.island);
      for (final cell in const [
        (0, 1),
        (0, 2),
        (1, 0),
        (1, 1),
        (1, 2),
        (2, 0),
        (2, 1),
      ]) {
        game.setState(cell, CellState.sea);
      }

      expect(game.violations(), contains(NurikabeViolation.badIsland));
    });

    test('a clue cell is always island', () {
      final game = NurikabeGame.fromClues(
        boardSize: 3,
        clues: const {(1, 1): 1},
      );

      expect(game.stateAt((1, 1)), CellState.island);
      expect(
        game.setState((1, 1), CellState.sea),
        isFalse,
        reason: 'a numbered cell cannot be painted over',
      );
    });

    test('islands are only judged once the board is full', () {
      // A part-painted island is not yet wrong; flagging it would be noise.
      final game = NurikabeGame.fromClues(
        boardSize: 3,
        clues: const {(0, 0): 3},
      );

      game.setState((0, 1), CellState.island);

      expect(game.violations().contains(NurikabeViolation.badIsland), isFalse);
    });
  });

  group('generation', () {
    test('deals a board at every level', () {
      for (final level in NurikabeLevel.values) {
        final game = NurikabeGame(level: level, random: Random(1));

        expect(game.size, level.size, reason: level.label);
        expect(game.clues, isNotEmpty, reason: level.label);
      }
    });

    test('every dealt board has exactly one solution', () {
      // A Nurikabe with two answers cannot be deduced, only guessed at.
      for (final level in NurikabeLevel.values) {
        for (var seed = 0; seed < 5; seed++) {
          final game = NurikabeGame(level: level, random: Random(seed));

          expect(
            game.countSolutions(limit: 3),
            1,
            reason: '${level.label} seed $seed is ambiguous',
          );
        }
      }
    });

    test('the stored answer is legal', () {
      // The defect that shipped: an answer that broke the rules it claimed
      // to satisfy.
      for (final level in NurikabeLevel.values) {
        for (var seed = 0; seed < 6; seed++) {
          final game = NurikabeGame(level: level, random: Random(seed));
          _solve(game);

          expect(
            game.isSolved,
            isTrue,
            reason: '${level.label} seed $seed: stored answer is illegal',
          );
        }
      }
    });

    test('the sea in the answer is connected and pool-free', () {
      for (final level in NurikabeLevel.values) {
        for (var seed = 0; seed < 6; seed++) {
          final game = NurikabeGame(level: level, random: Random(seed));
          _solve(game);

          final v = game.violations();
          expect(
            v.contains(NurikabeViolation.seaSplit),
            isFalse,
            reason: '${level.label} seed $seed: sea is split',
          );
          expect(
            v.contains(NurikabeViolation.seaPool),
            isFalse,
            reason: '${level.label} seed $seed: sea has a 2x2 pool',
          );
        }
      }
    });

    test('clue sizes add up to the island cells', () {
      for (final level in NurikabeLevel.values) {
        final game = NurikabeGame(level: level, random: Random(2));
        final clueTotal = game.clues.values.fold<int>(0, (a, b) => a + b);

        expect(
          clueTotal + game.solutionSea.length,
          level.size * level.size,
          reason: level.label,
        );
        expect(game.requiredSea, game.solutionSea.length, reason: level.label);
      }
    });

    test('every board has at least two islands', () {
      // A single island is not much of a puzzle.
      for (final level in NurikabeLevel.values) {
        for (var seed = 0; seed < 4; seed++) {
          final game = NurikabeGame(level: level, random: Random(seed));

          expect(
            game.clues.length,
            greaterThanOrEqualTo(2),
            reason: '${level.label} seed $seed',
          );
        }
      }
    });

    test('a dealt board is not already solved', () {
      for (final level in NurikabeLevel.values) {
        final game = NurikabeGame(level: level, random: Random(3));

        expect(game.isSolved, isFalse, reason: level.label);
        expect(game.unknownCount, greaterThan(0), reason: level.label);
      }
    });

    test('is deterministic for a given seed', () {
      expect(
        NurikabeGame(random: Random(7)).clues,
        NurikabeGame(random: Random(7)).clues,
      );
    });

    test('different seeds deal different boards', () {
      final seen = <String>{};
      for (var seed = 0; seed < 10; seed++) {
        seen.add(NurikabeGame(random: Random(seed)).clues.toString());
      }

      expect(seen.length, greaterThan(5));
    });

    test('clues cannot be modified through the getter', () {
      final game = NurikabeGame(random: Random(1));

      expect(() => game.clues[(9, 9)] = 1, throwsUnsupportedError);
    });
  });

  group('painting', () {
    test('cycling steps unknown, sea, island, unknown', () {
      final game = NurikabeGame.fromClues(
        boardSize: 3,
        clues: const {(0, 0): 1},
      );

      expect(game.stateAt((2, 2)), CellState.unknown);
      game.cycle((2, 2));
      expect(game.stateAt((2, 2)), CellState.sea);
      game.cycle((2, 2));
      expect(game.stateAt((2, 2)), CellState.island);
      game.cycle((2, 2));
      expect(game.stateAt((2, 2)), CellState.unknown);
    });

    test('clue cells cannot be cycled', () {
      final game = NurikabeGame.fromClues(
        boardSize: 3,
        clues: const {(0, 0): 1},
      );

      expect(game.cycle((0, 0)), isFalse);
      expect(game.stateAt((0, 0)), CellState.island);
    });

    test('out-of-bounds cells are refused', () {
      final game = NurikabeGame.fromClues(
        boardSize: 3,
        clues: const {(0, 0): 1},
      );

      expect(game.cycle((-1, 0)), isFalse);
      expect(game.setState((0, 99), CellState.sea), isFalse);
    });

    test('clear resets the painting', () {
      final game = NurikabeGame(random: Random(1));
      _solve(game);

      game.clear();

      expect(game.seaCells, isEmpty);
      expect(game.unknownCount, greaterThan(0));
    });

    test('unknownCount excludes clue cells', () {
      final game = NurikabeGame.fromClues(
        boardSize: 2,
        clues: const {(0, 0): 1},
      );

      // Four cells, one of which is a clue and so already decided.
      expect(game.unknownCount, 3);
    });
  });

  group('conflicts', () {
    test('a cell in a 2x2 sea block is a conflict', () {
      final game = NurikabeGame.fromClues(
        boardSize: 3,
        clues: const {(2, 2): 1},
      );

      for (final cell in const [(0, 0), (0, 1), (1, 0), (1, 1)]) {
        game.setState(cell, CellState.sea);
      }

      expect(game.isConflictAt((0, 0)), isTrue);
      expect(game.isConflictAt((1, 1)), isTrue);
    });

    test('sea outside a pool is not a conflict', () {
      final game = NurikabeGame.fromClues(
        boardSize: 3,
        clues: const {(2, 2): 1},
      );

      game.setState((0, 0), CellState.sea);
      game.setState((0, 1), CellState.sea);

      expect(game.isConflictAt((0, 0)), isFalse);
    });

    test('an island cell is never a conflict', () {
      final game = NurikabeGame.fromClues(
        boardSize: 3,
        clues: const {(0, 0): 1},
      );

      expect(game.isConflictAt((0, 0)), isFalse);
    });
  });

  group('hints', () {
    test('a hint paints toward the answer', () {
      final game = NurikabeGame(random: Random(1));
      final before = game.unknownCount;

      expect(game.applyHint(), isTrue);
      expect(game.unknownCount, lessThan(before));
    });

    test('repeated hints solve the board', () {
      for (final level in NurikabeLevel.values) {
        final game = NurikabeGame(level: level, random: Random(1));

        var guard = 0;
        while (game.applyHint() && guard++ < 200) {}

        expect(game.isSolved, isTrue, reason: level.label);
        expect(game.hint(), isNull, reason: level.label);
      }
    });

    test('revealSolution finishes the board', () {
      final game = NurikabeGame(random: Random(2));

      game.revealSolution();

      expect(game.isSolved, isTrue);
      expect(game.unknownCount, 0);
    });
  });

  group('restarting', () {
    test('newGame clears the painting', () {
      final game = NurikabeGame(random: Random(1));
      _solve(game);

      game.newGame();

      expect(game.seaCells, isEmpty);
      expect(game.isSolved, isFalse);
    });

    test('newGame deals a fresh board', () {
      final game = NurikabeGame(random: Random(1));
      final seen = <String>{game.clues.toString()};

      for (var i = 0; i < 6; i++) {
        game.newGame();
        seen.add(game.clues.toString());
      }

      expect(seen.length, greaterThan(3));
    });
  });
}
