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

  static const rules = GameRules(
    objective:
        'Slide the wooden blocks until the red block can slide out '
        'through the gap on the right.',
    rules: [
      'Long blocks slide left and right; tall blocks slide up and down.',
      'Drag a block to slide it, or tap it and then a square in its lane.',
      'A move is one slide, however far. Par is the fewest moves a level '
          'needs.',
    ],
    tips: [
      'Find the block in the red block\'s way, then ask what blocks that.',
      'Thirty levels, from two moves up to twenty-five.',
    ],
  );

  @override
  Widget build(BuildContext context) => TrafficScreen(
    title: 'Unblock Me',
    rules: rules,
    goal: TrafficGoal.escape,
    levels: kUnblockLevels,
    bestKeyPrefix: 'game_77_bestscore_',
    blocks: true,
    initialLevel: level,
  );
}
