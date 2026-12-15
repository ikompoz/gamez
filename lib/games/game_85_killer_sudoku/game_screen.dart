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

  static GameRules rules(AppLocalizations l) => GameRules(
    objective: l.g85Objective,
    rules: [l.g85Rule1, l.g83Rule2, l.g85Rule3],
    tips: [l.g85Tip1, l.g85Tip2],
  );

  @override
  Widget build(BuildContext context) => VariantScreen(
    title: context.l10n.game85Name,
    rules: rules(context.l10n),
    kind: VariantKind.killer,
    bestKeyPrefix: 'game_85_besttime_',
    maker: maker,
    random: random,
    initialDifficulty: difficulty,
  );
}
