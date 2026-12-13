import 'package:flutter/material.dart';

import '../../core/design/design.dart';
import '../game_74_peg_solitaire/peg_screen.dart';
import 'logic.dart';

/// Hi-Q — clear patterns of pegs on a diamond board down to one in the
/// centre.
///
/// The rules live in [PegGame]; the patterns in [kHiQPatterns]; the screen
/// is the shared [PegScreen].
class GameScreen extends StatelessWidget {
  /// Starting pattern, from 0. Tests use this.
  final int pattern;

  const GameScreen({super.key, this.pattern = 0});

  static const rules = GameRules(
    objective:
        'Clear each pattern down to one peg, in the centre of the '
        'diamond.',
    rules: [
      'Tap a peg, then an empty hole two steps away, up, down, left or '
          'right. The peg it jumps over is removed.',
      'Each level starts from a different pattern. The ringed hole in the '
          'middle is where the last peg must stand.',
      'Undo takes back a jump. Every pattern can be solved.',
    ],
    tips: [
      'Work from the outside in: pegs far from the centre need the most '
          'help to get back.',
      'The hint also tells you when a position can no longer be finished.',
    ],
  );

  @override
  Widget build(BuildContext context) => PegScreen(
    title: 'Hi-Q',
    rules: rules,
    levels: kHiQPatterns,
    bestKey: (level) => 'game_75_bestscore_${level + 1}',
    initialLevel: pattern,
  );
}
