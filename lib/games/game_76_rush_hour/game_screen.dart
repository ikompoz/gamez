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

  static const rules = GameRules(
    objective:
        'Slide the other cars out of the way so the red car can '
        'drive out through the exit on the right.',
    rules: [
      'Cars slide only forwards and backwards, along their own lane.',
      'Drag a car to slide it, or tap it and then a square in its lane.',
      'A move is one slide, however far. Par is the fewest moves the '
          'level needs.',
    ],
    tips: [
      'Work backwards: what must move before the car that blocks the red '
          'one can?',
      'The hint always gives the first move of a shortest solution.',
    ],
  );

  @override
  Widget build(BuildContext context) => TrafficScreen(
    title: 'Rush Hour',
    rules: rules,
    goal: TrafficGoal.escape,
    levels: kRushHourLevels,
    bestKeyPrefix: 'game_76_bestscore_',
    initialLevel: level,
  );
}
