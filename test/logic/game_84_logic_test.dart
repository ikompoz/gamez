// Logic tests for Arrow Sudoku.
//
// The shipped screen's two puzzles stored "solutions" that broke 17 and
// 18 rules — digits repeated in rows, one carrying the comment
// "intentionally simplified". The engine is tested with game 83; these
// tests pin the old breakage and what arrow puzzles must be.
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/games/game_84_arrow_sudoku/logic.dart';

void main() {
  test('the shipped solutions broke the rules', () {
    final boxes = VariantRules.boxes(6);
    final rules0 = VariantRules(
      n: 6,
      regions: boxes,
      arrows: const [
        Arrow((0, 0), [(0, 1), (0, 2)]),
        Arrow((5, 5), [(5, 4), (4, 5)]),
      ],
    );
    const solution0 = [
      [2, 5, 4, 3, 1, 6],
      [1, 3, 6, 5, 2, 4],
      [3, 4, 5, 6, 2, 1],
      [4, 1, 2, 2, 3, 5],
      [6, 2, 3, 1, 4, 5],
      [5, 6, 1, 4, 3, 2],
    ];
    expect(conflictsIn(rules0, solution0).length, 18);
  });

  test('every arrow adds up in the answer', () {
    for (final d in [VariantDifficulty.easy, VariantDifficulty.medium]) {
      final p = makeVariant(VariantKind.arrow, d, 3);
      expect(p.rules.arrows, isNotEmpty);
      for (final a in p.rules.arrows) {
        final shaft = a.shaft.fold(0, (s, x) => s + p.solution[x.$1][x.$2]);
        expect(shaft, p.solution[a.circle.$1][a.circle.$2]);
      }
    }
  });

  test('arrow puzzles have exactly one answer, and use the usual boxes', () {
    for (var seed = 0; seed < 3; seed++) {
      final p = makeVariant(VariantKind.arrow, VariantDifficulty.easy, seed);
      expect(p.rules.regions, VariantRules.boxes(6));
      expect(VariantSolver(p.rules).count(p.givens, limit: 2), 1);
    }
  });

  test('the arrows do work: without them, more than one answer', () {
    // With the arrows removed, the same givens leave the grid open —
    // so the arrows are part of the puzzle, not decoration.
    var openWithout = 0;
    for (var seed = 0; seed < 4; seed++) {
      final p = makeVariant(VariantKind.arrow, VariantDifficulty.easy, seed);
      final bare = VariantRules(n: p.n, regions: p.rules.regions);
      if (VariantSolver(bare).count(p.givens, limit: 2) > 1) openWithout++;
    }
    expect(openWithout, 4);
  });
}
