// The body of test/l10n/games_in_locales_{1,2,3,4}_test.dart.
//
// Every game, opened in every language on a phone with the real fonts: its
// title is the translated name, no text is cut off, and nothing overflows
// (an overflow is an exception, which fails the test). In Arabic, Hebrew,
// Persian and Urdu every paragraph in the language's letters reads right to
// left: GameScaffold lays the board and footer out left to right, so a
// sentence there sets its own direction (`context.languageDirection`).
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/core/design/design.dart';
import 'package:gamez/core/game_registry.dart';
import 'package:gamez/l10n/game_texts.dart';
import 'package:gamez/main.dart';
import 'package:gamez/services/preferences.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'fonts.dart';

/// How many test files share the games, so they run at the same time.
const int kParts = 4;

/// Registers the tests of every [kParts]th game, from [part] (0 is first).
void testGamesInLocales(int part) {
  setUpAll(loadBundledFontsForTest);

  for (final (i, game) in kGames.indexed) {
    if (i % kParts != part) continue;
    testWidgets('#${game.id} ${game.name} in every language', (tester) async {
      tester.view.physicalSize = const Size(390, 844) * 3;
      tester.view.devicePixelRatio = 3;
      addTearDown(tester.view.reset);

      // Every language is tried before the test fails, so one run names them
      // all.
      final wrong = <String>[];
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
        if (find.text(game.localName(l)).evaluate().isEmpty) {
          wrong.add('$code: the title is not the translated name');
        }
        final exception = tester.takeException();
        if (exception != null) {
          wrong.add('$code: ${'$exception'.split('\n').first}');
        }
        for (final p in tester.allRenderObjects.whereType<RenderParagraph>()) {
          if (p.didExceedMaxLines) {
            wrong.add('$code: cut off: ${p.text.toPlainText()}');
          }
        }
        if (kRightToLeftLanguages.contains(code)) {
          for (final text in _laidOutLeftToRight(tester)) {
            wrong.add('$code: laid out left to right: $text');
          }
        }
      }
      // Stop timers and tickers of the last game before the test ends.
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(seconds: 1));
      expect(wrong, isEmpty, reason: wrong.join('\n'));
    });
  }
}

final _rightToLeft = RegExp('[\u0590-\u05FF\u0600-\u06FF]');

/// The paragraphs that hold Arabic or Hebrew letters but are laid out left
/// to right: their punctuation lands on the wrong side and a Latin or numeric
/// run (a chess square, a score) swaps places with the words around it.
List<String> _laidOutLeftToRight(WidgetTester tester) => [
  for (final paragraph in tester.allRenderObjects.whereType<RenderParagraph>())
    if (_rightToLeft.hasMatch(paragraph.text.toPlainText()) &&
        paragraph.textDirection != TextDirection.rtl)
      paragraph.text.toPlainText(),
];
