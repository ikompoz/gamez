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
    SortLevel(label: 'Easy', key: 'easy', config: SortConfig(colors: 4)),
    SortLevel(label: 'Medium', key: 'medium', config: SortConfig(colors: 6)),
    SortLevel(
      label: 'Hard',
      key: 'hard',
      config: SortConfig(colors: 6, spareTubes: 1),
    ),
  ];

  static const rules = GameRules(
    objective: 'Pour until every tube holds a single colour.',
    rules: [
      'Tap a tube, then tap where to pour. The top colour pours, as much '
          'of it as fits.',
      'You can pour onto the same colour or into an empty tube.',
      'Undo takes back a move. Every deal can be solved.',
    ],
    tips: [
      'Keep a spare tube empty for as long as you can.',
      'If you get stuck, the hint says whether the position can still be '
          'solved.',
    ],
  );

  @override
  Widget build(BuildContext context) => SortScreen(
    title: 'Color Sort',
    rules: rules,
    levels: levels,
    bestKeyPrefix: 'game_71_bestscore_',
    initialLevel: difficulty,
    random: random,
  );
}
