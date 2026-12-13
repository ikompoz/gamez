// Logic tests for the Sudoku-variant engine behind Jigsaw Sudoku (83),
// shared with Arrow Sudoku (84) and Killer Sudoku (85).
//
// The shipped Jigsaw Sudoku's 6×6 regions held 5, 4, 5, 6, 7 and 9
// squares — a 9-square region cannot hold six different digits — so the
// layout had no answer at all, and both stored "solutions" broke twelve
// rules each. These tests drive the real engine, check its solver against
// brute force, and check every kind of deal.
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/games/game_83_chain_sudoku/logic.dart';

/// 2×2 boxes on a 4×4.
const _boxes4 = [
  [0, 0, 1, 1],
  [0, 0, 1, 1],
  [2, 2, 3, 3],
  [2, 2, 3, 3],
];

List<List<int>> _empty(int n) => List.generate(n, (_) => List.filled(n, 0));

/// Answers by trying every row arrangement. Only for 4×4.
int _brute(VariantRules rules, List<List<int>> givens) {
  final perms = <List<int>>[];
  void permute(List<int> head, List<int> rest) {
    if (rest.isEmpty) {
      perms.add(head);
      return;
    }
    for (var i = 0; i < rest.length; i++) {
      permute([...head, rest[i]], [...rest]..removeAt(i));
    }
  }

  permute([], [1, 2, 3, 4]);
  var count = 0;
  final grid = _empty(4);
  void row(int r) {
    if (r == 4) {
      if (isComplete(rules, grid)) count++;
      return;
    }
    for (final p in perms) {
      var ok = true;
      for (var c = 0; c < 4 && ok; c++) {
        if (givens[r][c] != 0 && givens[r][c] != p[c]) ok = false;
      }
      if (!ok) continue;
      grid[r] = p;
      row(r + 1);
    }
    grid[r] = List.filled(4, 0);
  }

  row(0);
  return count;
}

void main() {
  group('the shipped Jigsaw', () {
    test('its regions were the wrong sizes and it had no answer', () {
      const regions = [
        [0, 0, 1, 1, 2, 2],
        [0, 0, 1, 2, 2, 3],
        [4, 0, 1, 2, 3, 3],
        [4, 4, 5, 5, 3, 3],
        [4, 4, 5, 5, 5, 3],
        [4, 4, 5, 5, 5, 5],
      ];
      final sizes = List.filled(6, 0);
      for (final row in regions) {
        for (final g in row) {
          sizes[g]++;
        }
      }
      expect(sizes, [5, 4, 5, 6, 7, 9]);
      final rules = const VariantRules(n: 6, regions: regions);
      expect(VariantSolver(rules).count(_empty(6)), 0);
    });
  });

  group('the rules', () {
    test('a repeated digit in a row, column or region conflicts', () {
      final rules = VariantRules(n: 4, regions: _boxes4);
      final grid = _empty(4)
        ..[0] = [1, 0, 0, 1]
        ..[3] = [0, 2, 0, 0];
      grid[2][1] = 2;

      expect(conflictsIn(rules, grid), containsAll([(0, 0), (0, 3)]));
      expect(conflictsIn(rules, grid), containsAll([(2, 1), (3, 1)]));
    });

    test('a cage must add up, and may not repeat', () {
      final rules = VariantRules(
        n: 4,
        regions: _boxes4,
        cages: const [
          Cage([(0, 0), (1, 0)], 5),
        ],
      );
      final grid = _empty(4);
      grid[0][0] = 4;
      expect(conflictsIn(rules, grid), isEmpty, reason: 'not full yet');
      grid[1][0] = 2;
      expect(conflictsIn(rules, grid), contains((0, 0)), reason: '6 is not 5');
      grid[1][0] = 1;
      expect(conflictsIn(rules, grid), isEmpty);
    });

    test('an arrow\'s shaft must add up to its circle', () {
      final rules = VariantRules(
        n: 4,
        regions: _boxes4,
        arrows: const [
          Arrow((0, 0), [(0, 1), (1, 2)]),
        ],
      );
      final grid = _empty(4);
      grid[0][0] = 4;
      grid[0][1] = 3;
      expect(conflictsIn(rules, grid), isEmpty, reason: 'not full yet');
      grid[1][2] = 2;
      expect(conflictsIn(rules, grid), contains((0, 0)), reason: '5 is not 4');
      grid[1][2] = 1;
      expect(conflictsIn(rules, grid), isEmpty);
    });

    test('the usual boxes are 2×3 on a 6×6 and 3×3 on a 9×9', () {
      expect(VariantRules.boxes(6)[1][5], 1);
      expect(VariantRules.boxes(6)[2][0], 2);
      expect(VariantRules.boxes(9)[4][4], 4);
    });
  });

  group('the solver', () {
    test('agrees with brute force, with cages and arrows', () {
      // Its cage and arrow cut-offs must never cut away a real answer.
      final random = Random(3);
      var checked = 0;
      for (var t = 0; t < 30; t++) {
        final solution = VariantSolver(
          const VariantRules(n: 4, regions: _boxes4),
        ).fill(_empty(4), random)!;
        final rules = VariantRules(
          n: 4,
          regions: _boxes4,
          cages: t.isEven ? makeCages(solution, random, maxSize: 3) : const [],
          arrows: t.isOdd ? makeArrows(solution, random, count: 2) : const [],
        );
        final givens = [
          for (final row in solution)
            [for (final v in row) random.nextInt(3) == 0 ? v : 0],
        ];
        expect(
          VariantSolver(rules).count(givens, limit: 1000),
          _brute(rules, givens),
          reason: 'trial $t',
        );
        checked++;
      }
      expect(checked, 30);
    });

    test('fills an empty grid to a complete answer', () {
      for (final n in [6, 9]) {
        final rules = VariantRules(n: n, regions: VariantRules.boxes(n));
        final answer = VariantSolver(rules).fill(_empty(n), Random(n))!;
        expect(isComplete(rules, answer), isTrue);
      }
    });
  });

  group('making puzzles', () {
    test('jigsaw regions keep their size and stay in one piece', () {
      for (final n in [6, 9]) {
        final regions = jigsawRegions(n, Random(n));
        for (var g = 0; g < n; g++) {
          final cells = [
            for (var r = 0; r < n; r++)
              for (var c = 0; c < n; c++)
                if (regions[r][c] == g) (r, c),
          ];
          expect(cells.length, n, reason: 'region $g');
          final seen = {cells.first};
          final stack = [cells.first];
          while (stack.isNotEmpty) {
            final (r, c) = stack.removeLast();
            for (final (dr, dc) in const [(1, 0), (-1, 0), (0, 1), (0, -1)]) {
              final next = (r + dr, c + dc);
              if (cells.contains(next) && seen.add(next)) stack.add(next);
            }
          }
          expect(seen.length, n, reason: 'region $g is connected');
        }
        expect(
          regions,
          isNot(VariantRules.boxes(n)),
          reason: 'really irregular',
        );
      }
    });

    test('cages cover every square once, add up, and never repeat', () {
      final solution = VariantSolver(
        VariantRules(n: 9, regions: VariantRules.boxes(9)),
      ).fill(_empty(9), Random(1))!;
      final cages = makeCages(solution, Random(2));
      final covered = [for (final cage in cages) ...cage.cells];
      expect(covered.length, 81);
      expect(covered.toSet().length, 81);
      for (final cage in cages) {
        final digits = [for (final (r, c) in cage.cells) solution[r][c]];
        expect(digits.toSet().length, digits.length);
        expect(digits.fold(0, (a, b) => a + b), cage.sum);
      }
    });

    test('arrows add up and share no square', () {
      final solution = VariantSolver(
        VariantRules(n: 9, regions: VariantRules.boxes(9)),
      ).fill(_empty(9), Random(3))!;
      final arrows = makeArrows(solution, Random(4), count: 9);
      expect(arrows.length, greaterThan(4));
      final used = <(int, int)>[];
      for (final a in arrows) {
        expect(
          a.shaft.fold(0, (s, x) => s + solution[x.$1][x.$2]),
          solution[a.circle.$1][a.circle.$2],
        );
        used.addAll([a.circle, ...a.shaft]);
      }
      expect(used.toSet().length, used.length);
    });

    test('every kind deals a puzzle with exactly one answer', () {
      for (final kind in VariantKind.values) {
        for (var seed = 0; seed < 3; seed++) {
          final p = makeVariant(kind, VariantDifficulty.easy, seed);
          expect(isComplete(p.rules, p.solution), isTrue);
          expect(
            VariantSolver(p.rules).count(p.givens, limit: 2),
            1,
            reason: '$kind $seed',
          );
        }
      }
    });

    test('a 9×9 jigsaw deals, with one answer', () {
      final p = makeVariant(VariantKind.jigsaw, VariantDifficulty.hard, 1);
      expect(p.n, 9);
      expect(VariantSolver(p.rules).count(p.givens, limit: 2), 1);
    });

    test('medium keeps more givens than hard', () {
      int givens(VariantPuzzle p) =>
          p.givens.fold(0, (a, row) => a + row.where((v) => v != 0).length);
      final medium = makeVariant(
        VariantKind.jigsaw,
        VariantDifficulty.medium,
        2,
      );
      final hard = makeVariant(VariantKind.jigsaw, VariantDifficulty.hard, 2);
      expect(givens(medium), greaterThanOrEqualTo(30));
      expect(givens(medium), greaterThan(givens(hard)));
    });
  });

  group('playing', () {
    final puzzle = makeVariant(VariantKind.jigsaw, VariantDifficulty.easy, 5);

    test('givens cannot change; other squares take digits 1–n', () {
      final game = VariantGame(puzzle);
      final given = [
        for (var r = 0; r < 6; r++)
          for (var c = 0; c < 6; c++)
            if (game.isGiven(r, c)) (r, c),
      ].first;
      final open = [
        for (var r = 0; r < 6; r++)
          for (var c = 0; c < 6; c++)
            if (!game.isGiven(r, c)) (r, c),
      ].first;

      expect(game.setValue(given.$1, given.$2, 1), isFalse);
      expect(game.setValue(open.$1, open.$2, 7), isFalse);
      expect(game.setValue(open.$1, open.$2, 3), isTrue);
      expect(game.valueAt(open.$1, open.$2), 3);
      expect(game.setValue(open.$1, open.$2, 0), isTrue, reason: 'erase');
    });

    test('filling in the answer wins; the rules judge it', () {
      final game = VariantGame(puzzle);
      for (var r = 0; r < 6; r++) {
        for (var c = 0; c < 6; c++) {
          if (!game.isGiven(r, c)) game.setValue(r, c, puzzle.solution[r][c]);
        }
      }
      expect(game.isSolved, isTrue);
      expect(game.conflicts, isEmpty);
    });

    test('hints fix wrong digits first, then fill the rest', () {
      final game = VariantGame(puzzle, random: Random(1));
      final open = [
        for (var r = 0; r < 6; r++)
          for (var c = 0; c < 6; c++)
            if (!game.isGiven(r, c)) (r, c),
      ].first;
      final wrong = puzzle.solution[open.$1][open.$2] % 6 + 1;
      game.setValue(open.$1, open.$2, wrong);

      expect(game.hint(), open);
      while (!game.isSolved) {
        game.hint();
      }
      expect(game.emptyCount, 0);
    });

    test('restart returns to the givens', () {
      final game = VariantGame(puzzle);
      final open = [
        for (var r = 0; r < 6; r++)
          for (var c = 0; c < 6; c++)
            if (!game.isGiven(r, c)) (r, c),
      ].first;
      game.setValue(open.$1, open.$2, 1);
      game.restart();

      expect(game.valueAt(open.$1, open.$2), 0);
      expect(game.moves, 0);
    });
  });
}
