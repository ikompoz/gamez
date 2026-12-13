import 'package:flutter/material.dart';

import '../../core/design/design.dart';
import '../game_71_color_sort/sort_screen.dart';
import 'logic.dart';

/// Water Sort — Color Sort's pouring, over a ladder of fixed levels from
/// six colours up to twelve.
///
/// The rules live in [SortGame]; the levels in [kWaterSortLevels]; the
/// screen is the shared [SortScreen].
class GameScreen extends StatelessWidget {
  /// Starting level, from 0. Tests use this.
  final int level;

  const GameScreen({super.key, this.level = 0});

  static const rules = GameRules(
    objective:
        'Pour until every tube holds a single colour, level by '
        'level.',
    rules: [
      'Tap a tube, then tap where to pour. The top colour pours, as much '
          'of it as fits.',
      'You can pour onto the same colour or into an empty tube.',
      'Each level is a fixed puzzle — six colours at first, twelve by the '
          'end. Every one can be solved.',
    ],
    tips: [
      'Fill a tube with one colour early: it frees space for the rest.',
      'Use the hint to check whether a position can still be solved.',
    ],
  );

  @override
  Widget build(BuildContext context) => SortScreen(
    title: 'Water Sort',
    rules: rules,
    levels: kWaterSortLevels,
    bestKeyPrefix: 'game_72_bestscore_',
    ladder: true,
    initialLevel: level,
  );
}
