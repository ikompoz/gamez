// ignore_for_file: file_names — the number orders the scenes.
// Scene: Tetris. A stack built off camera, then filmed play with the
// on-screen controls while pieces fall in real time.
import 'package:flutter_test/flutter_test.dart';

import 'marketing.dart';

void main() {
  marketingBinding();

  testWidgets('marketing: tetris', (tester) async {
    final pointer = await launchApp(tester);
    await openGame(tester, 'Falling Blocks');
    await waitFor(tester, find.text('Start'));
    await tester.tap(find.text('Start'));
    await settle(tester, const Duration(milliseconds: 400));

    // Off camera: spread a few pieces over the well so there is a stack.
    final left = find.byTooltip('Move left');
    final right = find.byTooltip('Move right');
    final rotate = find.byTooltip('Rotate');
    final drop = find.byTooltip('Hard drop');
    for (final shift in const [-4, 3, -1, 1, -3, 4, 0]) {
      if (shift.isOdd) await tester.tap(rotate);
      for (var i = 0; i < shift.abs(); i++) {
        await tester.tap(shift < 0 ? left : right);
        await tester.pump(const Duration(milliseconds: 16));
      }
      await tester.tap(drop);
      await settle(tester, const Duration(milliseconds: 250));
    }

    final rec = FrameRecorder(tester, clip: 'tetris');
    final g = Gesture(tester, pointer, rec);
    await rec.record(const Duration(milliseconds: 600));
    for (final control in [
      rotate,
      left,
      left,
      rotate,
      drop,
      right,
      rotate,
      drop,
    ]) {
      await g.tap(
        control,
        travel: 5,
        sound: control == drop ? 'thud' : 'touch',
      );
      await g.hold(2);
    }
    await rec.still();
    await g.away(8);
    await rec.finish();
  });
}
