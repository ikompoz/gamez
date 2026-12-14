// Widget tests for the Lights Out screen — verifies wiring to LightsOutGame.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/core/design/design.dart';
import 'package:gamez/games/game_10_lights_out/game_screen.dart';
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

/// Taps the light at row 1, column 1 via its semantic label.
Future<void> _tapFirstLight(WidgetTester tester) async {
  final lit = find.bySemanticsLabel('Row 1, column 1, on');
  final off = find.bySemanticsLabel('Row 1, column 1, off');
  await tester.tap(lit.evaluate().isNotEmpty ? lit : off);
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

  testWidgets('shows moves, lit and best pills', (tester) async {
    await _pumpGame(tester);

    expect(_pillValue(tester, 'MOVES'), '0');
    expect(int.parse(_pillValue(tester, 'LIT')), greaterThan(0));
    expect(_pillValue(tester, 'BEST'), '—');
  });

  testWidgets('tapping a light counts a move and changes the board', (
    tester,
  ) async {
    await _pumpGame(tester);

    final litBefore = _pillValue(tester, 'LIT');
    await _tapFirstLight(tester);

    expect(_pillValue(tester, 'MOVES'), '1');
    expect(_pillValue(tester, 'LIT'), isNot(litBefore));
  });

  testWidgets('retry is disabled until a move is made', (tester) async {
    await _pumpGame(tester);

    final retry = tester.widget<IconButton>(
      find.ancestor(
        of: find.byIcon(Icons.replay),
        matching: find.byType(IconButton),
      ),
    );
    expect(retry.onPressed, isNull);
  });

  testWidgets('retry restores the starting board', (tester) async {
    await _pumpGame(tester);

    final litAtStart = _pillValue(tester, 'LIT');
    await _tapFirstLight(tester);
    await tester.tap(find.byIcon(Icons.replay));
    await tester.pumpAndSettle();

    expect(_pillValue(tester, 'MOVES'), '0');
    expect(_pillValue(tester, 'LIT'), litAtStart);
  });

  testWidgets('a hint outlines a cell', (tester) async {
    await _pumpGame(tester);

    await tester.tap(find.byIcon(Icons.lightbulb_outline));
    await tester.pumpAndSettle();

    // Every light is inked; the hinted one is ringed in the primary colour.
    final primary = Theme.of(
      tester.element(find.byType(GameBoard)),
    ).colorScheme.primary;
    final containers = tester.widgetList<AnimatedContainer>(
      find.descendant(
        of: find.byType(GameBoard),
        matching: find.byType(AnimatedContainer),
      ),
    );
    final ringed = containers.where(
      (c) =>
          ((c.decoration as BoxDecoration).border as Border?)?.top.color ==
          primary,
    );
    expect(ringed, hasLength(1));
  });

  testWidgets('help sheet explains the rules', (tester) async {
    await _pumpGame(tester);

    await tester.tap(find.byIcon(Icons.help_outline));
    await tester.pumpAndSettle();

    expect(find.textContaining('Turn every light off'), findsWidgets);
  });

  testWidgets('new game resets the move counter', (tester) async {
    await _pumpGame(tester);

    await _tapFirstLight(tester);
    await tester.tap(find.byIcon(Icons.refresh));
    await tester.pumpAndSettle();

    // A move was made, so restarting asks for confirmation.
    if (find.text('New Game').evaluate().isNotEmpty) {
      await tester.tap(find.text('New Game'));
      await tester.pumpAndSettle();
    }

    expect(_pillValue(tester, 'MOVES'), '0');
  });

  testWidgets('loads the persisted best score', (tester) async {
    SharedPreferences.setMockInitialValues({'game_10_bestscore': 11});

    await _pumpGame(tester);

    expect(_pillValue(tester, 'BEST'), '11');
  });

  testWidgets('does not overflow on a small screen', (tester) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await _pumpGame(tester);

    expect(tester.takeException(), isNull);
  });

  testWidgets('survives disposal while loading the best score', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: GameScreen()));
    await tester.pumpWidget(const MaterialApp(home: SizedBox()));
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
  });

  testWidgets('a 7×7 board fits a small phone', (tester) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(const MaterialApp(home: GameScreen()));
    await tester.pump();

    await tester.tap(find.byTooltip('Board size'));
    await tester.pumpAndSettle();
    await tester.tap(find.textContaining('7×7'));
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
    final cells = find.byWidgetPredicate(
      (w) => w is Semantics && (w.properties.label ?? '').startsWith('Row 7'),
    );
    expect(cells, findsWidgets);
    expect(tester.getRect(cells.last).bottom, lessThan(568));
  });
}
