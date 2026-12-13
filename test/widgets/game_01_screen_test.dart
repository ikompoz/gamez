// Widget tests for the 2048 screen.
//
// The logic itself is covered in test/logic/game_01_logic_test.dart; these
// tests verify the screen is correctly wired to it — that swipes reach the
// board, the score renders, and the design-system shell is in place.
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/core/design/design.dart';
import 'package:gamez/games/game_01_twenty_forty_eight/game_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> _pumpGame(WidgetTester tester) async {
  // Seeded: about 1 random board in 90 scores nothing in the swipe test
  // below, which made it fail now and then.
  await tester.pumpWidget(MaterialApp(home: GameScreen(random: Random(2))));
  await tester.pumpAndSettle();
}

/// Reads the numeric value rendered inside the pill labelled [label].
int _pillValue(WidgetTester tester, String label) {
  final pill = tester.widget<ScorePill>(
    find.byWidgetPredicate(
      (w) => w is ScorePill && w.label.toUpperCase() == label.toUpperCase(),
    ),
  );
  return int.parse(pill.value);
}

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('renders the shared game shell', (tester) async {
    await _pumpGame(tester);

    expect(find.byType(GameScaffold), findsOneWidget);
    expect(find.byType(GameBoard), findsOneWidget);
    expect(find.text('2048'), findsWidgets);
  });

  testWidgets('shows score and best pills', (tester) async {
    await _pumpGame(tester);

    expect(find.text('SCORE'), findsOneWidget);
    expect(find.text('BEST'), findsOneWidget);
    expect(_pillValue(tester, 'SCORE'), 0);
  });

  testWidgets('starts with exactly two tiles on the board', (tester) async {
    await _pumpGame(tester);

    // Empty cells render no text, so every text node in the grid is a tile.
    final tileTexts = find.descendant(
      of: find.byType(GridView),
      matching: find.byType(Text),
    );
    expect(tester.widgetList(tileTexts).length, 2);
  });

  testWidgets('swiping moves tiles and can raise the score', (tester) async {
    await _pumpGame(tester);

    // Swipe repeatedly in one direction; on a real board this eventually
    // merges something. Verifies gestures reach the logic at all.
    for (var i = 0; i < 12; i++) {
      await tester.fling(find.byType(GameBoard), const Offset(-300, 0), 1200);
      await tester.pumpAndSettle();
      await tester.fling(find.byType(GameBoard), const Offset(0, 300), 1200);
      await tester.pumpAndSettle();
    }

    expect(_pillValue(tester, 'SCORE'), greaterThan(0));
  });

  testWidgets('help sheet explains the rules', (tester) async {
    await _pumpGame(tester);

    await tester.tap(find.byIcon(Icons.help_outline));
    await tester.pumpAndSettle();

    expect(
      find.text('Merge tiles to create a tile worth 2048.'),
      findsOneWidget,
    );
  });

  testWidgets('restart is immediate before any move is made', (tester) async {
    await _pumpGame(tester);

    // With a zero score there is no progress to lose, so no confirmation.
    await tester.tap(find.byIcon(Icons.refresh));
    await tester.pumpAndSettle();

    expect(find.text('Start a new game?'), findsNothing);
    expect(_pillValue(tester, 'SCORE'), 0);
  });

  testWidgets('loads the persisted best score', (tester) async {
    SharedPreferences.setMockInitialValues({'game_01_bestscore': 4820});

    await _pumpGame(tester);

    expect(_pillValue(tester, 'BEST'), 4820);
  });

  testWidgets('survives being disposed while loading the best score', (
    tester,
  ) async {
    // Guards the mounted check in _loadBest: navigating away before
    // SharedPreferences resolves must not throw.
    await tester.pumpWidget(const MaterialApp(home: GameScreen()));
    await tester.pumpWidget(const MaterialApp(home: SizedBox()));
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
  });

  testWidgets('the board size menu switches to 5×5 with its own best', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({'game_01_bestscore_5': 9000});
    await _pumpGame(tester);

    await tester.tap(find.byTooltip('Board size'));
    await tester.pumpAndSettle();
    await tester.tap(find.textContaining('5×5 to 4096'));
    await tester.pumpAndSettle();

    expect(_pillValue(tester, 'BEST'), 9000);
  });

  testWidgets('fits a small phone while playing', (tester) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await _pumpGame(tester);

    for (var i = 0; i < 6; i++) {
      await tester.fling(find.byType(GameBoard), const Offset(-200, 0), 1200);
      await tester.pumpAndSettle();
      await tester.fling(find.byType(GameBoard), const Offset(0, 200), 1200);
      await tester.pumpAndSettle();
    }

    expect(tester.takeException(), isNull);
    expect(tester.getRect(find.byType(GameBoard)).bottom, lessThan(568));
  });
}
