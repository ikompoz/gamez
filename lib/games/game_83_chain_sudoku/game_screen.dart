import 'dart:math';

import 'package:flutter/material.dart';

import '../../core/design/design.dart';
import 'logic.dart';
import 'variant_screen.dart';

/// Jigsaw Sudoku — Sudoku with irregular regions.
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
        'Fill the grid so every row, every column and every '
        'outlined region holds each digit once.',
    rules: [
      'The regions are irregular: each is outlined in bold, and holds as '
          'many squares as the grid is wide.',
      'Tap a square, then a digit. Digits that break a rule turn red.',
      'Every puzzle has exactly one answer.',
    ],
    tips: [
      'Regions that bulge into a row or column can pin a digit to the '
          'part of the row outside them.',
    ],
  );

  @override
  Widget build(BuildContext context) => VariantScreen(
    title: 'Jigsaw Sudoku',
    rules: rules,
    kind: VariantKind.jigsaw,
    bestKeyPrefix: 'game_83_besttime_',
    maker: maker,
    random: random,
    initialDifficulty: difficulty,
  );
}
