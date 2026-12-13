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

  static const rules = GameRules(
    objective: 'Get every car out of the lot.',
    rules: [
      'A car drives out forwards — the way its headlights face — once '
          'nothing is in its way to the edge.',
      'Tap a car to drive it forwards as far as it can go, out if the way '
          'is clear. Drag a car to back it up or move it along its lane.',
      'A move is one drive or one slide. Par is the fewest moves a level '
          'needs.',
    ],
    tips: [
      'A car blocked ahead may need to back up to let a crossing car '
          'through.',
      'Cars facing an empty lane can always go first.',
    ],
  );

  @override
  Widget build(BuildContext context) => TrafficScreen(
    title: 'Parking Jam',
    rules: rules,
    goal: TrafficGoal.clearAll,
    levels: kParkingLevels,
    bestKeyPrefix: 'game_78_bestscore_',
    initialLevel: level,
  );
}
