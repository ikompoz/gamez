import 'dart:math';

import 'package:flutter/material.dart';

import '../../core/design/design.dart';
import 'logic.dart';
import 'sort_screen.dart';

/// Color Sort — pour liquid between tubes until each holds one colour.
///
/// The rules live in [SortGame]; the screen is the shared [SortScreen].
class GameScreen extends StatelessWidget {
  /// Injected by tests so deals are predictable.
  final Random? random;

  /// Starting difficulty: 0 easy, 1 medium, 2 hard.
  final int difficulty;

  const GameScreen({super.key, this.random, this.difficulty = 0});

  /// Easy and medium have two spare tubes. Hard has one: most random
  /// deals with one spare cannot be solved, so the solver deals only
  /// those that can — which are the ones that take real planning.
  static const levels = [
    SortLevel(key: 'easy', config: SortConfig(colors: 4)),
    SortLevel(key: 'medium', config: SortConfig(colors: 6)),
    SortLevel(key: 'hard', config: SortConfig(colors: 6, spareTubes: 1)),
  ];

  static GameRules rules(AppLocalizations l) => GameRules(
    objective: l.g71Objective,
    rules: [l.g71Rule1, l.g71Rule2, l.g71Rule3],
    tips: [l.g71Tip1, l.g71Tip2],
  );

  @override
  Widget build(BuildContext context) => SortScreen(
    title: context.l10n.game71Name,
    rules: rules(context.l10n),
    levels: levels,
    bestKeyPrefix: 'game_71_bestscore_',
    initialLevel: difficulty,
    random: random,
  );
}
