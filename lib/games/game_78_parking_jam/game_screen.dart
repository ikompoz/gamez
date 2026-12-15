import 'package:flutter/material.dart';

import '../../core/design/design.dart';
import '../game_76_rush_hour/traffic_screen.dart';
import 'logic.dart';

/// Parking Jam — get every car out of the lot.
///
/// The rules live in [TrafficGame] (clear-all goal); the levels in
/// [kParkingLevels]; the screen is the shared [TrafficScreen].
class GameScreen extends StatelessWidget {
  /// Starting level, from 0. Tests use this.
  final int level;

  const GameScreen({super.key, this.level = 0});

  static GameRules rules(AppLocalizations l) => GameRules(
    objective: l.g78Objective,
    rules: [l.g78Rule1, l.g78Rule2, l.g78Rule3],
    tips: [l.g78Tip1, l.g78Tip2],
  );

  @override
  Widget build(BuildContext context) => TrafficScreen(
    title: context.l10n.game78Name,
    rules: rules(context.l10n),
    goal: TrafficGoal.clearAll,
    levels: kParkingLevels,
    bestKeyPrefix: 'game_78_bestscore_',
    initialLevel: level,
  );
}
