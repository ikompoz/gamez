import 'dart:math';

import 'package:flutter/material.dart';

import '../../core/design/design.dart';
import '../game_83_chain_sudoku/variant_screen.dart';
import 'logic.dart';

/// Killer Sudoku — Sudoku with cages whose digits add up to their sums.
///
/// The rules live in [VariantGame]; the screen is the shared
/// [VariantScreen].
class GameScreen extends StatelessWidget {
  /// Tests pass a maker that deals at once.
  final PuzzleMaker maker;
  final Random? random;
  final VariantDifficulty difficulty;

  const GameScreen({
    super.key,
    this.maker = dealInBackground,
    this.random,
    this.difficulty = VariantDifficulty.easy,
  });

  static const rules = GameRules(
    objective:
        'Fill the grid so every row, column and box holds each '
        'digit once — and the digits in each dashed cage add up to the '
        'small number in its corner.',
    rules: [
      'No digit repeats within a cage.',
      'Tap a square, then a digit. Digits that break a rule turn red.',
      'Every puzzle has exactly one answer, often with no digits given.',
    ],
    tips: [
      'Every row, column and box adds up to the same total: 21 on a 6×6, '
          '45 on a 9×9.',
      'A two-square cage of 3 can only hold 1 and 2.',
    ],
  );

  @override
  Widget build(BuildContext context) => VariantScreen(
    title: 'Killer Sudoku',
    rules: rules,
    kind: VariantKind.killer,
    bestKeyPrefix: 'game_85_besttime_',
    maker: maker,
    random: random,
    initialDifficulty: difficulty,
  );
}
