// Every localized game, opened in every language on a phone with the real
// fonts: its title is the translated name, and nothing overflows (an
// overflow fails the test as an exception). A game joins once it leaves
// kNotYetLocalized.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/core/design/design.dart';
import 'package:gamez/core/game_registry.dart';
import 'package:gamez/l10n/game_texts.dart';
import 'package:gamez/main.dart';
import 'package:gamez/services/preferences.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../support/fonts.dart';
import 'hardcoded_strings_test.dart' show kNotYetLocalized;

bool _localized(GameMeta game) {
  final prefix = 'game_${game.id.toString().padLeft(2, '0')}_';
  return !kNotYetLocalized.any((folder) => folder.startsWith(prefix));
}

void main() {
  setUpAll(loadBundledFontsForTest);

  for (final game in kGames.where(_localized)) {
    testWidgets('#${game.id} ${game.name} in every language', (tester) async {
      tester.view.physicalSize = const Size(390, 844) * 3;
      tester.view.devicePixelRatio = 3;
      addTearDown(tester.view.reset);

      for (final code in kLocaleNativeNames.keys) {
        SharedPreferences.setMockInitialValues({'app.language': code});
        final prefs = await Preferences.load();
        await tester.pumpWidget(
          GamezApp(
            key: ValueKey(code),
            preferences: prefs,
            home: game.builder(),
          ),
        );
        await tester.pump(const Duration(milliseconds: 500));
        // Let google_fonts finish its loads: a weight that is not bundled
        // throws only then.
        await tester.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 20)),
        );
        await tester.pump();

        final l = lookupAppLocalizations(Locale(code));
        expect(
          find.text(game.localName(l)),
          findsWidgets,
          reason: '$code: the title is the translated name',
        );
        expect(tester.takeException(), isNull, reason: code);
      }
      // Stop timers and tickers of the last game before the test ends.
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(seconds: 1));
    });
  }
}
