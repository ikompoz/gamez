// Every language the app offers, on a phone: Home and Settings lay out
// without overflow in real fonts, the picker changes the language and keeps
// it, and a right-to-left language mirrors the chrome but not a game board.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/core/design/design.dart';
import 'package:gamez/core/game_registry.dart';
import 'package:gamez/home/settings_screen.dart';
import 'package:gamez/l10n/game_texts.dart';
import 'package:gamez/main.dart';
import 'package:gamez/services/preferences.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../support/fonts.dart';

Future<void> _phone(WidgetTester tester) async {
  tester.view.physicalSize = const Size(390, 844) * 3;
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);
}

Future<Preferences> _prefs(String language) async {
  SharedPreferences.setMockInitialValues({'app.language': language});
  return Preferences.load();
}

void main() {
  setUpAll(loadBundledFontsForTest);
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await GameFeel.load();
  });

  for (final code in kLocaleNativeNames.keys) {
    testWidgets('$code: Home and Settings fit a phone', (tester) async {
      await _phone(tester);
      await tester.pumpWidget(GamezApp(preferences: await _prefs(code)));
      await tester.pumpAndSettle();

      final l = lookupAppLocalizations(Locale(code));
      expect(find.text(l.homeTagline), findsOneWidget);
      expect(find.text(l.homeCategoryAll), findsOneWidget);
      expect(find.text(kGames.first.localName(l)), findsOneWidget);
      expect(
        Directionality.of(tester.element(find.text(l.homeTagline))),
        kRightToLeftLanguages.contains(code)
            ? TextDirection.rtl
            : TextDirection.ltr,
      );

      await tester.tap(find.byTooltip(l.settingsTitle));
      await tester.pumpAndSettle();
      expect(find.byType(SettingsScreen), findsOneWidget);
      expect(find.text(l.settingsLanguage), findsOneWidget);
      expect(find.text(kLocaleNativeNames[code]!), findsOneWidget);
      await tester.drag(find.byType(ListView), const Offset(0, -2000));
      await tester.pumpAndSettle();
      expect(find.text(l.settingsLicenses), findsOneWidget);
      // Overflow would have been reported as an exception by now.
    });
  }

  testWidgets('the picker changes the language and keeps the choice', (
    tester,
  ) async {
    await _phone(tester);
    final prefs = await _prefs('');
    await tester.pumpWidget(GamezApp(preferences: prefs));
    await tester.pumpAndSettle();

    final en = lookupAppLocalizations(const Locale('en'));
    final de = lookupAppLocalizations(const Locale('de'));
    await tester.tap(find.byTooltip(en.settingsTitle));
    await tester.pumpAndSettle();
    expect(find.text(en.settingsLanguageDevice), findsOneWidget);

    await tester.tap(find.text(en.settingsLanguage));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Deutsch'));
    await tester.pumpAndSettle();

    expect(find.text(de.settingsTitle), findsWidgets);
    expect(find.text(de.settingsLanguage), findsOneWidget);
    expect(prefs.language, 'de');

    // Back to the device's language.
    await tester.tap(find.text(de.settingsLanguage));
    await tester.pumpAndSettle();
    await tester.tap(find.text(de.settingsLanguageDevice).last);
    await tester.pumpAndSettle();
    expect(find.text(en.settingsLanguage), findsOneWidget);
    expect(prefs.language, '');
  });

  testWidgets('an unknown stored language falls back to the device', (
    tester,
  ) async {
    await tester.pumpWidget(GamezApp(preferences: await _prefs('xx')));
    await tester.pumpAndSettle();
    final en = lookupAppLocalizations(const Locale('en'));
    expect(find.text(en.homeTagline), findsOneWidget);
  });

  testWidgets(
    'right to left: the chrome mirrors, a board and its controls do not',
    (tester) async {
      await _phone(tester);
      final ar = lookupAppLocalizations(const Locale('ar'));
      await tester.pumpWidget(
        GamezApp(
          preferences: await _prefs('ar'),
          home: GameScaffold(
            title: ar.game01Name,
            onRestart: () {},
            statusBar: const Text('status'),
            footer: const Text('footer'),
            body: const SizedBox(key: Key('board')),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(
        Directionality.of(tester.element(find.text('status'))),
        TextDirection.rtl,
      );
      expect(
        Directionality.of(tester.element(find.text('footer'))),
        TextDirection.ltr,
      );
      expect(
        Directionality.of(tester.element(find.byKey(const Key('board')))),
        TextDirection.ltr,
      );
      expect(find.byTooltip(ar.gameNewGameTooltip), findsOneWidget);
    },
  );

  test('capitals follow the language', () {
    expect(capitalsIn('en', 'time'), 'TIME');
    expect(capitalsIn('tr', 'ipucu sırası'), 'İPUCU SIRASI');
    expect(capitalsIn('el', 'Κινήσεις'), 'ΚΙΝΗΣΕΙΣ');
    expect(capitalsIn('ka', 'ქულა'), 'ქულა');
  });

  test('a phone set to Norwegian gets Norwegian', () {
    Locale pick(List<Locale> device) =>
        resolveAppLocale(device, AppLocalizations.supportedLocales);
    expect(pick(const [Locale('nb', 'NO')]), const Locale('no'));
    expect(pick(const [Locale('nn')]), const Locale('no'));
    expect(pick(const [Locale('az'), Locale('de')]), const Locale('de'));
    expect(pick(const [Locale('az')]), const Locale('en'));
  });

  test('every palette colour has its own name in every language', () {
    for (final code in kLocaleNativeNames.keys) {
      final l = lookupAppLocalizations(Locale(code));
      final names = {
        for (var i = 0; i < GameColors.palette.length; i++)
          paletteColorName(l, i),
      };
      expect(names, hasLength(GameColors.palette.length), reason: code);
    }
  });

  test('every game has a name and a line in every language', () {
    for (final code in kLocaleNativeNames.keys) {
      final l = lookupAppLocalizations(Locale(code));
      for (final game in kGames) {
        expect(game.localName(l), isNotEmpty, reason: '$code #${game.id}');
        expect(game.localDescription(l), isNotEmpty);
        if (code == 'ru') {
          // Every category has a key: none falls back to its English id.
          expect(game.localCategory(l), isNot(game.category));
        }
      }
      final names = kGames.map((g) => g.localName(l)).toSet();
      expect(names, hasLength(kGames.length), reason: '$code: names repeat');
    }
  });
}
