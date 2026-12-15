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

  static GameRules rules(AppLocalizations l) => GameRules(
    objective: l.g72Objective,
    rules: [l.g71Rule1, l.g71Rule2, l.g72Rule3],
    tips: [l.g72Tip1, l.g72Tip2],
  );

  @override
  Widget build(BuildContext context) => SortScreen(
    title: context.l10n.game72Name,
    rules: rules(context.l10n),
    levels: kWaterSortLevels,
    bestKeyPrefix: 'game_72_bestscore_',
    ladder: true,
    initialLevel: level,
  );
}
