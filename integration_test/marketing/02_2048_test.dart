// ignore_for_file: file_names — the number orders the scenes.
// Scene: 2048. A board already in play (bigger tiles make a better picture
// than the opening two), then a few filmed swipes.
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/core/design/design.dart';

import 'marketing.dart';

void main() {
  marketingBinding();

  testWidgets('marketing: 2048', (tester) async {
    final pointer = await launchApp(tester);
    await openGame(tester, '2048');

    // Play a while off camera with the arrow keys, keeping the big tiles in a
    // corner so the game does not end.
    const keys = [
      LogicalKeyboardKey.arrowDown,
      LogicalKeyboardKey.arrowLeft,
      LogicalKeyboardKey.arrowDown,
      LogicalKeyboardKey.arrowRight,
    ];
    for (var i = 0; i < 44; i++) {
      await tester.sendKeyEvent(keys[i % keys.length]);
      await settle(tester, const Duration(milliseconds: 60));
    }
    await settle(tester, const Duration(milliseconds: 600));

    final rec = FrameRecorder(tester, clip: '2048');
    final g = Gesture(tester, pointer, rec);
    final board = rectOf(tester, find.byType(GameBoard));
    final c = board.center;
    final reach = board.width * 0.32;

    await rec.record(const Duration(milliseconds: 500));
    for (final dir in const [
      Offset(-1, 0),
      Offset(0, 1),
      Offset(1, 0),
      Offset(0, 1),
      Offset(-1, 0),
    ]) {
      await g.swipe(c - dir * reach / 2, dir * reach);
      await g.hold(4);
    }
    await rec.still();
    await g.away(6);
    await rec.finish();
  });
}
