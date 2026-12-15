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

  static GameRules rules(AppLocalizations l) => GameRules(
    objective: l.g75Objective,
    rules: [l.g74Rule1, l.g75Rule2, l.g75Rule3],
    tips: [l.g75Tip1, l.g75Tip2],
  );

  @override
  Widget build(BuildContext context) => PegScreen(
    title: context.l10n.game75Name,
    rules: rules(context.l10n),
    levels: kHiQPatterns,
    bestKey: (level) => 'game_75_bestscore_${level + 1}',
    initialLevel: pattern,
  );
}
