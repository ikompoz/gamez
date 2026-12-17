// ignore_for_file: file_names — the number orders the scenes.
// Scene: Connect Four against the AI. The player drops discs; the AI answers.
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/core/design/design.dart';

import 'marketing.dart';

void main() {
  marketingBinding();

  testWidgets('marketing: connect four', (tester) async {
    final pointer = await launchApp(tester);
    await openGame(tester, 'Four in a Row');

    final rec = FrameRecorder(tester, clip: 'connect_four');
    final g = Gesture(tester, pointer, rec);
    final board = rectOf(tester, find.byType(GameBoard));
    Offset column(int c) => Offset(
      board.left + board.width * (c + 0.5) / 7,
      board.top + board.height * 0.2,
    );

    await rec.record(const Duration(milliseconds: 500));
    for (final c in const [3, 2, 4, 3, 1]) {
      await g.tapAt(column(c), travel: 7, sound: 'plonk');
      // The AI pauses before it answers, then its disc falls.
      await g.hold(9);
    }
    await rec.still();
    await g.away(6);
    await rec.finish();
  });
}
