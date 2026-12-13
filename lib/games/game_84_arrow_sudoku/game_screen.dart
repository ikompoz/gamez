import 'dart:math';

import 'package:flutter/material.dart';

import '../../core/design/design.dart';
import '../game_83_chain_sudoku/variant_screen.dart';
import 'logic.dart';

/// Arrow Sudoku — Sudoku with arrows whose digits add up to their circle.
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
        'digit once — and the digits along each arrow add up to the digit '
        'in its circle.',
    rules: [
      'An arrow starts at a circle. The squares along its shaft add up to '
          'the circle\'s digit; they may repeat if they are not in the same '
          'row, column or box.',
      'Tap a square, then a digit. Digits that break a rule turn red.',
      'Every puzzle has exactly one answer.',
    ],
    tips: [
      'A circle is always bigger than any one digit on its arrow.',
      'A two-square arrow on a 1–9 grid can never have a circle of 1 or 2.',
    ],
  );

  @override
  Widget build(BuildContext context) => VariantScreen(
    title: 'Arrow Sudoku',
    rules: rules,
    kind: VariantKind.arrow,
    bestKeyPrefix: 'game_84_besttime_',
    maker: maker,
    random: random,
    initialDifficulty: difficulty,
  );
}
