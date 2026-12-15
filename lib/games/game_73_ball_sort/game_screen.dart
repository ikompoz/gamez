import 'dart:math';

import 'package:flutter/material.dart';

import '../../core/design/design.dart';
import '../game_71_color_sort/sort_screen.dart';
import 'logic.dart';

/// Ball Sort — move one ball at a time until each tube holds one colour.
///
/// The rules live in [SortGame] in single-ball mode; the screen is the
/// shared [SortScreen], drawing balls.
class GameScreen extends StatelessWidget {
  /// Injected by tests so deals are predictable.
  final Random? random;

  /// Starting difficulty: 0 easy, 1 medium, 2 hard.
  final int difficulty;

  const GameScreen({super.key, this.random, this.difficulty = 0});

  static GameRules rules(AppLocalizations l) => GameRules(
    objective: l.g73Objective,
    rules: [l.g73Rule1, l.g73Rule2, l.g71Rule3],
    tips: [l.g73Tip1, l.g71Tip2],
  );

  @override
  Widget build(BuildContext context) => SortScreen(
    title: context.l10n.game73Name,
    rules: rules(context.l10n),
    levels: kBallSortLevels,
    bestKeyPrefix: 'game_73_bestscore_',
    balls: true,
    initialLevel: difficulty,
    random: random,
  );
}
