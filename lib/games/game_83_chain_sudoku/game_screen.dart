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

  static GameRules rules(AppLocalizations l) => GameRules(
    objective: l.g83Objective,
    rules: [l.g83Rule1, l.g83Rule2, l.g83Rule3],
    tips: [l.g83Tip1],
  );

  @override
  Widget build(BuildContext context) => VariantScreen(
    title: context.l10n.game83Name,
    rules: rules(context.l10n),
    kind: VariantKind.jigsaw,
    bestKeyPrefix: 'game_83_besttime_',
    maker: maker,
    random: random,
    initialDifficulty: difficulty,
  );
}
