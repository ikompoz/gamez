import 'dart:math';

import 'package:flutter/material.dart';

import '../../core/design/design.dart';
import '../game_30_kenken/game_screen.dart' as kenken;
import 'logic.dart';

/// Calcudoku — cage arithmetic on a Latin square.
///
/// The same puzzle as KenKen, so the screen is game 30's reused with the
/// cage operator written before the target rather than after. The rules
/// live in [KenKenGame].
class GameScreen extends StatelessWidget {
  /// Injected by tests so a board is reproducible.
  final Random? random;

  const GameScreen({super.key, this.random});

  @override
  Widget build(BuildContext context) {
    return kenken.GameScreen(
      random: random,
      title: context.l10n.game59Name,
      bestScoreKey: kCalcudokuBestScorePrefix,
      rules: _rules(context.l10n),
      cageLabel: calcudokuCageLabel,
    );
  }
}

GameRules _rules(AppLocalizations l) => GameRules(
  objective: l.g59Objective,
  rules: [l.g59Rule1, l.g59Rule2, l.g59Rule3, l.g59Rule4],
  tips: [l.g59Tip1, l.g59Tip2, l.g59Tip3],
);
