// App-level tests: the home screen and its settings.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/core/feel/game_feel.dart';
import 'package:gamez/main.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await GameFeel.load();
  });

  testWidgets('App smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const GamezApp());
    expect(find.text('Gamez — 100 Logic Games'), findsOneWidget);
  });

  testWidgets('settings turn vibration off and back on', (tester) async {
    await tester.pumpWidget(const GamezApp());

    await tester.tap(find.byTooltip('Settings'));
    await tester.pumpAndSettle();
    expect(find.text('Vibration'), findsOneWidget);
    expect(find.textContaining('Games animate'), findsOneWidget);

    await tester.tap(find.byType(Switch));
    await tester.pumpAndSettle();
    expect(GameFeel.hapticsEnabled, isFalse);
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getBool(GameFeel.prefsKey), isFalse);

    await tester.tap(find.byType(Switch));
    await tester.pumpAndSettle();
    expect(GameFeel.hapticsEnabled, isTrue);
  });
}
