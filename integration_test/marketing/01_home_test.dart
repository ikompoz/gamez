// ignore_for_file: file_names — the number orders the scenes.
// Scene: Home. The mascot, the categories, then a slow scroll through the
// game cards, so the size of the collection shows.
import 'package:flutter_test/flutter_test.dart';

import 'marketing.dart';

void main() {
  marketingBinding();

  testWidgets('marketing: home', (tester) async {
    final pointer = await launchApp(tester);
    final rec = FrameRecorder(tester, clip: 'home');
    final g = Gesture(tester, pointer, rec);

    await rec.still();
    await rec.record(const Duration(milliseconds: 900));

    // Two slow scrolls down through the cards.
    final size = tester.view.physicalSize / tester.view.devicePixelRatio;
    final start = Offset(size.width * 0.62, size.height * 0.78);
    await g.drag(
      start,
      Offset(0, -size.height * 0.45),
      frames: 12,
      sound: 'riffle',
      msPerStep: 40,
    );
    await g.hold(4);
    await g.drag(
      start,
      Offset(0, -size.height * 0.45),
      frames: 12,
      sound: 'riffle',
      msPerStep: 40,
    );
    await g.away(10);
    await rec.finish();
  });
}
