// Logic tests for Killer Sudoku.
//
// The shipped screen's two puzzles could not be solved: no grid met their
// cages (one two-square cage added up to 1), and their stored "solutions"
// broke 17 and 22 rules. The engine is tested with game 83; these tests
// pin the old breakage and what killer puzzles must be.
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/games/game_85_killer_sudoku/logic.dart';

void main() {
  test('the shipped puzzle had no answer', () {
    // The second shipped puzzle: its last-but-two cage of two squares
    // adds up to 1, which no two digits can.
    final rules = VariantRules(
      n: 6,
      regions: VariantRules.boxes(6),
      cages: const [
        Cage([(0, 0), (0, 1)], 3),
        Cage([(0, 2), (0, 3)], 7),
        Cage([(0, 4), (0, 5)], 11),
        Cage([(1, 0), (1, 1), (1, 2)], 9),
        Cage([(1, 3), (1, 4)], 3),
        Cage([(1, 5), (2, 5)], 4),
        Cage([(2, 0), (2, 1)], 5),
        Cage([(2, 2), (2, 3), (2, 4)], 9),
        Cage([(3, 0), (3, 1), (3, 2)], 11),
        Cage([(3, 3), (3, 4), (3, 5)], 5),
        Cage([(4, 0), (4, 1)], 7),
        Cage([(4, 2), (4, 3), (4, 4)], 11),
        Cage([(4, 5), (5, 5)], 1),
        Cage([(5, 0), (5, 1), (5, 2)], 9),
        Cage([(5, 3), (5, 4)], 7),
      ],
    );
    final empty = List.generate(6, (_) => List.filled(6, 0));

    expect(VariantSolver(rules).count(empty), 0);
  });

  test('cages cover the grid, add up, and never hold one square', () {
    for (final d in [VariantDifficulty.easy, VariantDifficulty.medium]) {
      final p = makeVariant(VariantKind.killer, d, 4);
      final covered = [for (final cage in p.rules.cages) ...cage.cells];
      expect(covered.toSet().length, p.n * p.n);
      expect(covered.length, p.n * p.n);
      for (final cage in p.rules.cages) {
        expect(
          cage.cells.length,
          greaterThan(1),
          reason: 'a one-square cage is a given in disguise',
        );
        final digits = [for (final (r, c) in cage.cells) p.solution[r][c]];
        expect(digits.toSet().length, digits.length);
        expect(digits.fold(0, (a, b) => a + b), cage.sum);
      }
    }
  });

  test('killer puzzles have one answer with few or no givens', () {
    for (var seed = 0; seed < 3; seed++) {
      final p = makeVariant(VariantKind.killer, VariantDifficulty.easy, seed);
      expect(VariantSolver(p.rules).count(p.givens, limit: 2), 1);
      final givens = p.givens.fold(
        0,
        (a, r) => a + r.where((v) => v != 0).length,
      );
      expect(givens, lessThan(6), reason: 'the cages carry the puzzle');
    }
  });
}
