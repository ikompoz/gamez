import 'package:flutter/material.dart';

import '../../core/design/design.dart';
import 'logic.dart';
import 'traffic_screen.dart';

/// Rush Hour — slide the traffic aside so the red car can leave.
///
/// The rules live in [TrafficGame]; the screen is the shared
/// [TrafficScreen].
class GameScreen extends StatelessWidget {
  /// Starting level, from 0. Tests use this.
  final int level;

  const GameScreen({super.key, this.level = 0});

  static GameRules rules(AppLocalizations l) => GameRules(
    objective: l.g76Objective,
    rules: [l.g76Rule1, l.g76Rule2, l.g76Rule3],
    tips: [l.g76Tip1, l.g76Tip2],
  );

  @override
  Widget build(BuildContext context) => TrafficScreen(
    title: context.l10n.game76Name,
    rules: rules(context.l10n),
    goal: TrafficGoal.escape,
    levels: kRushHourLevels,
    bestKeyPrefix: 'game_76_bestscore_',
    initialLevel: level,
  );
}
