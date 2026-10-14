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
      title: 'Numbrix',
      bestScoreKeyPrefix: 'game_58_bestscore',
      rules: _rules,
    );
  }
}

const _rules = GameRules(
  objective:
      'Fill the grid with the numbers 1 upwards so each number sits next '
      'to the one after it.',
  rules: [
    'Next to means across or down only — diagonals do not count.',
    'Every cell is used exactly once, and every number appears once.',
    'Tap a cell, then a number. Tap the same number again to clear it.',
    'The first and last numbers are always given.',
  ],
  tips: [
    'With only four directions, a corner cell has two neighbours — the '
        'chain has to turn there.',
    'Two givens that differ by two have exactly one cell between them, '
        'and it must touch both.',
    'This is Hidato without diagonals, which makes each step far more '
        'forced.',
  ],
);
