import 'package:flutter/material.dart';

import '../../core/design/design.dart';
import 'logic.dart';
import 'peg_screen.dart';

/// Peg Solitaire — the classic 33-hole English board.
///
/// The rules live in [PegGame]; the screen is the shared [PegScreen].
class GameScreen extends StatelessWidget {
  const GameScreen({super.key});

  static GameRules rules(AppLocalizations l) => GameRules(
    objective: l.g74Objective,
    rules: [l.g74Rule1, l.g74Rule2, l.g74Rule3],
    tips: [l.g74Tip1, l.g74Tip2],
  );

  @override
  Widget build(BuildContext context) => PegScreen(
    title: context.l10n.game74Name,
    rules: rules(context.l10n),
    levels: const [kEnglishBoard],
    bestKey: (_) => 'game_74_bestscore',
  );
}
