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
      title: 'Calcudoku',
      bestScoreKey: kCalcudokuBestScorePrefix,
      rules: _rules,
      cageLabel: calcudokuCageLabel,
    );
  }
}

const _rules = GameRules(
  objective:
      'Fill the grid so every row and column holds each digit once, '
      'and every cage hits its target.',
  rules: [
    'Tap a cell, then tap a digit to place it.',
    'A cage is the group outlined in bold; its label reads operator '
        'first, as in +12 or ×24.',
    'Subtraction and division work either way round.',
    'A cage with a bare number simply holds that digit.',
  ],
  tips: [
    'A two-cell cage with a large product usually has only one pair that '
        'fits.',
    'Start where a cage and a nearly full row cross — the cage narrows '
        'the digit and the row rules out the rest.',
    'Calcudoku is KenKen with the operator written first; the puzzle is '
        'the same.',
  ],
);
