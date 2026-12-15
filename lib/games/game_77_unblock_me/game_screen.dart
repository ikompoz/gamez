import 'package:flutter/material.dart';

import '../../core/design/design.dart';
import '../game_76_rush_hour/traffic_screen.dart';
import 'logic.dart';

/// Unblock Me — slide the wooden blocks so the red block can leave.
///
/// The rules live in [TrafficGame]; the levels in [kUnblockLevels]; the
/// screen is the shared [TrafficScreen], drawing blocks.
class GameScreen extends StatelessWidget {
  /// Starting level, from 0. Tests use this.
  final int level;

  const GameScreen({super.key, this.level = 0});

  static GameRules rules(AppLocalizations l) => GameRules(
    objective: l.g77Objective,
    rules: [l.g77Rule1, l.g77Rule2, l.g77Rule3],
    tips: [l.g77Tip1, l.g77Tip2],
  );

  @override
  Widget build(BuildContext context) => TrafficScreen(
    title: context.l10n.game77Name,
    rules: rules(context.l10n),
    goal: TrafficGoal.escape,
    levels: kUnblockLevels,
    bestKeyPrefix: 'game_77_bestscore_',
    blocks: true,
    initialLevel: level,
  );
}
