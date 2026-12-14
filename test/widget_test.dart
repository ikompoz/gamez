// App-level tests: the home screen and its settings.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/app/looks/kit/look_kit.dart';
import 'package:gamez/app/theme/theme_notifier.dart';
import 'package:gamez/core/feel/game_feel.dart';
import 'package:gamez/core/game_registry.dart';
import 'package:gamez/home/game_card.dart';
import 'package:gamez/main.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

Finder _switch(String title) => find.ancestor(
  of: find.text(title),
  matching: find.byWidgetPredicate((w) => w is SwitchListTile),
);

Future<void> _tap(WidgetTester tester, Finder finder) async {
  await tester.ensureVisible(finder);
  await tester.pumpAndSettle();
  await tester.tap(finder);
  await tester.pumpAndSettle();
}

void main() {
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await GameFeel.load();
  });

  testWidgets('Home opens on comic paper with the mascot and the games', (
    tester,
  ) async {
    await tester.pumpWidget(const GamezApp());
    expect(find.text('Gamez'), findsOneWidget);
    expect(find.byType(LookMascot), findsOneWidget);
    expect(find.byType(GameCard), findsWidgets);
    expect(find.text(kGames.first.name), findsOneWidget);
    // No number badge on the cards any more.
    expect(find.text('#01'), findsNothing);
    final context = tester.element(find.byType(GameCard).first);
    expect(Theme.of(context).brightness, Brightness.light);
  });

  testWidgets('search and categories filter the cards', (tester) async {
    await tester.pumpWidget(const GamezApp());
    await tester.enterText(find.byType(TextField), 'sudoku');
    await tester.pump();
    expect(find.text('Sudoku'), findsOneWidget);
    expect(find.text('Minesweeper'), findsNothing);

    await tester.enterText(find.byType(TextField), 'zzzz');
    await tester.pump();
    expect(find.text('No games found.'), findsOneWidget);
  });

  testWidgets('settings: sounds and vibration go off and back on', (
    tester,
  ) async {
    await tester.pumpWidget(const GamezApp());
    await tester.tap(find.byTooltip('Settings'));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(find.text('Vibration'), 200);
    expect(find.textContaining('Games animate'), findsOneWidget);

    await _tap(tester, _switch('Vibration'));
    expect(GameFeel.hapticsEnabled, isFalse);
    await _tap(tester, _switch('Sounds'));
    expect(GameFeel.soundEnabled, isFalse);
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getBool(GameFeel.prefsKey), isFalse);
    expect(prefs.getBool(GameFeel.soundKey), isFalse);

    await _tap(tester, _switch('Vibration'));
    await _tap(tester, _switch('Sounds'));
    expect(GameFeel.hapticsEnabled, isTrue);
    expect(GameFeel.soundEnabled, isTrue);
  });

  testWidgets('settings: theme, colour set and text size apply at once', (
    tester,
  ) async {
    await tester.pumpWidget(const GamezApp());
    await tester.tap(find.byTooltip('Settings'));
    await tester.pumpAndSettle();
    final theme = tester
        .element(find.text('Look & feel'))
        .read<ThemeNotifier>();

    await _tap(tester, find.text('Dark'));
    expect(theme.themeMode, ThemeMode.dark);
    expect(
      Theme.of(tester.element(find.text('Look & feel'))).brightness,
      Brightness.dark,
    );

    await _tap(tester, find.text('Jungle'));
    expect(theme.palette.id, 'jungle');

    await _tap(tester, find.text('Large'));
    expect(theme.textSize.name, 'large');
  });
}
