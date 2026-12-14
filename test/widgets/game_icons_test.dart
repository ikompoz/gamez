// The comic icons on the Home cards: one per game, all decodable, shown on the card.
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/core/game_registry.dart';
import 'package:gamez/home/game_card.dart';
import 'package:gamez/home/game_icon.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('every game has its icon, and there are no strays', () {
    final expected = {for (final g in kGames) g.iconAsset.split('/').last};
    final onDisk = Directory('assets/icons')
        .listSync()
        .map((f) => f.uri.pathSegments.last)
        .where((n) => !n.startsWith('.'))
        .toSet();
    expect(onDisk, expected);
    expect(
      File('pubspec.yaml').readAsStringSync(),
      contains('    - assets/icons/'),
    );
  });

  // The art is a full-bleed opaque square: the app draws the corners and the
  // border (GameIcon), so a see-through pixel would show as a wedge or a seam.
  test('every icon is in the bundle, square and fully opaque', () async {
    for (final g in kGames) {
      final data = await rootBundle.load(g.iconAsset);
      final codec = await ui.instantiateImageCodec(data.buffer.asUint8List());
      final frame = await codec.getNextFrame();
      expect(frame.image.width, frame.image.height, reason: g.name);
      expect(frame.image.width, greaterThanOrEqualTo(128), reason: g.name);
      final rgba = (await frame.image.toByteData())!.buffer.asUint8List();
      var clear = 0;
      for (var i = 3; i < rgba.length; i += 4) {
        if (rgba[i] < 255) clear++;
      }
      expect(clear, 0, reason: '${g.name}: see-through pixels');
      frame.image.dispose();
      codec.dispose();
    }
  });

  testWidgets('the card shows the icon, fitting the smallest card', (
    tester,
  ) async {
    final game = kGames.first;
    await tester.pumpWidget(
      MaterialApp(
        home: Center(
          // A card on a 320 px phone: two columns, 12 px gaps.
          child: SizedBox(width: 142, height: 129, child: GameCard(game: game)),
        ),
      ),
    );
    await tester.runAsync(
      () => precacheImage(
        AssetImage(game.iconAsset),
        tester.element(find.byType(GameCard)),
      ),
    );
    await tester.pump();

    expect(find.byType(GameIcon), findsOneWidget);
    final image = tester.widget<Image>(find.byType(Image));
    expect((image.image as ResizeImage).imageProvider, isA<AssetImage>());
    expect(find.byIcon(game.icon), findsNothing);
    expect(find.text(game.name), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
