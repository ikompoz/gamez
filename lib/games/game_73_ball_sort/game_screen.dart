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

  static const rules = GameRules(
    objective: 'Move the balls until every tube holds a single colour.',
    rules: [
      'Tap a tube, then tap where its top ball goes. One ball moves at a '
          'time.',
      'A ball can go onto a ball of the same colour or into an empty tube.',
      'Undo takes back a move. Every deal can be solved.',
    ],
    tips: [
      'Moving one ball at a time takes more moves than pouring — plan the '
          'order before you fill a spare tube.',
      'If you get stuck, the hint says whether the position can still be '
          'solved.',
    ],
  );

  @override
  Widget build(BuildContext context) => SortScreen(
    title: 'Ball Sort',
    rules: rules,
    levels: kBallSortLevels,
    bestKeyPrefix: 'game_73_bestscore_',
    balls: true,
    initialLevel: difficulty,
    random: random,
  );
}
