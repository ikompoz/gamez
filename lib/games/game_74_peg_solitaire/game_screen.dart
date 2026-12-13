import 'package:flutter/material.dart';

import '../../core/design/design.dart';
import 'logic.dart';
import 'peg_screen.dart';

/// Peg Solitaire — the classic 33-hole English board.
///
/// The rules live in [PegGame]; the screen is the shared [PegScreen].
class GameScreen extends StatelessWidget {
  const GameScreen({super.key});

  static const rules = GameRules(
    objective: 'Jump pegs until one is left — in the centre hole.',
    rules: [
      'Tap a peg, then an empty hole two steps away, up, down, left or '
          'right. The peg it jumps over is removed.',
      'The game ends when no jump is left. One peg in the centre is a '
          'perfect finish; fewer pegs left is better.',
      'Undo takes back a jump.',
    ],
    tips: [
      'Clear the arms of the cross before the middle.',
      'Pegs left stranded in a corner of an arm can never be reached '
          'again.',
    ],
  );

  @override
  Widget build(BuildContext context) => PegScreen(
    title: 'Peg Solitaire',
    rules: rules,
    levels: const [kEnglishBoard],
    bestKey: (_) => 'game_74_bestscore',
  );
}
