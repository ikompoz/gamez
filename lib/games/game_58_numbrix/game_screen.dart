import 'dart:math';

import 'package:flutter/material.dart';

import '../../core/design/design.dart';
import '../game_57_hidato/game_screen.dart' as hidato;
import 'logic.dart';

/// Numbrix — link 1 to N through every cell, without diagonals.
///
/// Presentation reuses the Hidato screen with the movement rule changed,
/// because the two games differ only in what counts as touching. The rules
/// live in [HidatoGame] with [Movement.rook].
class GameScreen extends StatelessWidget {
  /// Injected by tests so a puzzle is generated predictably.
  final Random? random;

  /// Starting difficulty. Tests use this to skip the picker.
  final Difficulty? difficulty;

  const GameScreen({super.key, this.random, this.difficulty});

  @override
  Widget build(BuildContext context) {
    return hidato.GameScreen(
      random: random,
      difficulty: difficulty,
      movement: kNumbrixMovement,
      title: context.l10n.game58Name,
      bestScoreKeyPrefix: 'game_58_bestscore',
      rules: _rules(context.l10n),
    );
  }
}

GameRules _rules(AppLocalizations l) => GameRules(
  objective: l.g58Objective,
  rules: [l.g58Rule1, l.g57Rule2, l.g57Rule3, l.g57Rule4],
  tips: [l.g58Tip1, l.g58Tip2, l.g58Tip3],
);
