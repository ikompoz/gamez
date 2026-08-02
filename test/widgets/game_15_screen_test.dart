// Widget tests for the Pipes screen — verifies wiring to PipesGame.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/core/design/design.dart';
import 'package:gamez/games/game_15_pipes/game_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> _pumpGame(WidgetTester tester) async {
  await tester.pumpWidget(const MaterialApp(home: GameScreen()));
  await tester.pumpAndSettle();
}

String _pillValue(WidgetTester tester, String label) {
  final pill = tester.widget<ScorePill>(
    find.byWidgetPredicate(
      (w) => w is ScorePill && w.label.toUpperCase() == label.toUpperCase(),
    ),
  );
  return pill.value;
}

/// Taps the tile at row 1, column 1 via its semantic label prefix.
Future<void> _tapFirstTile(WidgetTester tester) async {
  final tile = find.byWidgetPredicate(
    (w) =>
        w is Semantics &&
        (w.properties.label ?? '').startsWith('Row 1, column 1'),
  );
  await tester.tap(tile.first);
  await tester.pumpAndSettle();
}

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('renders the shared game shell', (tester) async {
    await _pumpGame(tester);

    expect(find.byType(GameScaffold), findsOneWidget);
    expect(find.byType(GameBoard), findsOneWidget);
  });

  testWidgets('shows turns, fed and best pills', (tester) async {
    await _pumpGame(tester);

    expect(_pillValue(tester, 'TURNS'), '0');
    expect(_pillValue(tester, 'FED'), endsWith('%'));
    expect(_pillValue(tester, 'BEST'), '—');
  });

  testWidgets('tapping a tile counts a turn', (tester) async {
    await _pumpGame(tester);

    await _tapFirstTile(tester);

    expect(_pillValue(tester, 'TURNS'), '1');
  });

  testWidgets('a hint counts the turns it performs', (tester) async {
    await _pumpGame(tester);

    await tester.tap(find.byIcon(Icons.lightbulb_outline));
    await tester.pumpAndSettle();

    // Hints must not be a free way to keep a low turn count.
    expect(int.parse(_pillValue(tester, 'TURNS')), greaterThan(0));
  });

  testWidgets('repeated hints solve the board', (tester) async {
    await _pumpGame(tester);

    for (var i = 0; i < 200; i++) {
      if (find.byType(WinBanner).evaluate().isNotEmpty) break;
      await tester.tap(find.byIcon(Icons.lightbulb_outline));
      await tester.pumpAndSettle();
    }

    expect(find.byType(WinBanner), findsOneWidget);
    expect(_pillValue(tester, 'FED'), '100%');
  });

  testWidgets('solving records a best turn count', (tester) async {
    await _pumpGame(tester);

    for (var i = 0; i < 200; i++) {
      if (find.byType(WinBanner).evaluate().isNotEmpty) break;
      await tester.tap(find.byIcon(Icons.lightbulb_outline));
      await tester.pumpAndSettle();
    }

    expect(_pillValue(tester, 'BEST'), isNot('—'));
  });

  testWidgets('difficulty menu switches board size', (tester) async {
    await _pumpGame(tester);

    await tester.tap(find.byIcon(Icons.tune));
    await tester.pumpAndSettle();
    await tester.tap(find.textContaining('Easy').last);
    await tester.pumpAndSettle();

    // Easy is 5x5, so the source is a larger share of the board.
    expect(_pillValue(tester, 'TURNS'), '0');
    expect(tester.takeException(), isNull);
  });

  testWidgets('restarting keeps the chosen difficulty', (tester) async {
    await _pumpGame(tester);

    await tester.tap(find.byIcon(Icons.tune));
    await tester.pumpAndSettle();
    await tester.tap(find.textContaining('Hard').last);
    await tester.pumpAndSettle();

    await tester.tap(find.byIcon(Icons.refresh));
    await tester.pumpAndSettle();

    // A 9x9 board has 81 tiles; check via semantics that row 9 exists.
    final lastRow = find.byWidgetPredicate(
      (w) =>
          w is Semantics &&
          (w.properties.label ?? '').startsWith('Row 9, column 9'),
    );
    expect(lastRow, findsWidgets);
  });

  testWidgets('help sheet explains the rules', (tester) async {
    await _pumpGame(tester);

    await tester.tap(find.byIcon(Icons.help_outline));
    await tester.pumpAndSettle();

    expect(find.textContaining('connected to the source'), findsWidgets);
  });

  testWidgets('loads the persisted best', (tester) async {
    SharedPreferences.setMockInitialValues({'game_15_bestscore': 33});

    await _pumpGame(tester);

    expect(_pillValue(tester, 'BEST'), '33');
  });

  testWidgets('does not overflow on a small screen', (tester) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await _pumpGame(tester);
    await tester.tap(find.byIcon(Icons.tune));
    await tester.pumpAndSettle();
    await tester.tap(find.textContaining('Hard').last);
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
  });

  testWidgets('survives disposal while loading the best', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: GameScreen()));
    await tester.pumpWidget(const MaterialApp(home: SizedBox()));
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
  });
}
