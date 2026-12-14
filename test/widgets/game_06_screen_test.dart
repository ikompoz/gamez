// Widget tests for the 15 Puzzle screen — verifies wiring to SlidingPuzzle.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/core/design/design.dart';
import 'package:gamez/games/game_06_fifteen_puzzle/game_screen.dart';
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

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('renders the shared game shell', (tester) async {
    await _pumpGame(tester);

    expect(find.byType(GameScaffold), findsOneWidget);
    expect(find.byType(GameBoard), findsOneWidget);
  });

  testWidgets('shows moves, placed and best pills', (tester) async {
    await _pumpGame(tester);

    expect(_pillValue(tester, 'MOVES'), '0');
    expect(_pillValue(tester, 'PLACED'), contains('/15'));
    expect(
      _pillValue(tester, 'BEST'),
      '—',
      reason: 'no record yet should read as a dash, not zero',
    );
  });

  testWidgets('renders fifteen tiles and one gap', (tester) async {
    await _pumpGame(tester);

    // The blank renders as nothing, so exactly 15 numbered tiles remain.
    final tiles = find.descendant(
      of: find.byType(GridView),
      matching: find.byType(AnimatedContainer),
    );
    expect(tester.widgetList(tiles).length, 15);
  });

  testWidgets('tapping a movable tile increments the move counter', (
    tester,
  ) async {
    await _pumpGame(tester);

    // Tap tiles until one of them is a legal move.
    final tiles = find.descendant(
      of: find.byType(GridView),
      matching: find.byType(AnimatedContainer),
    );

    for (var i = 0; i < 15; i++) {
      await tester.tap(tiles.at(i));
      await tester.pumpAndSettle();
      if (_pillValue(tester, 'MOVES') != '0') return;
    }

    fail('no tile tap registered as a move');
  });

  testWidgets('tapping a tile out of line with the gap does nothing', (
    tester,
  ) async {
    await _pumpGame(tester);

    final tiles = find.descendant(
      of: find.byType(GridView),
      matching: find.byType(AnimatedContainer),
    );

    // Find a tile whose semantics say it cannot move, tap it, and confirm the
    // move counter stays put.
    for (var i = 0; i < 15; i++) {
      final semantics = tester.getSemantics(
        find.ancestor(of: tiles.at(i), matching: find.byType(Semantics)).first,
      );
      if (semantics.label.contains('can move')) continue;

      await tester.tap(tiles.at(i));
      await tester.pumpAndSettle();
      expect(_pillValue(tester, 'MOVES'), '0');
      return;
    }

    fail('every tile reported as movable, which cannot happen');
  });

  testWidgets('help sheet explains the rules', (tester) async {
    await _pumpGame(tester);

    await tester.tap(find.byIcon(Icons.help_outline));
    await tester.pumpAndSettle();

    expect(find.textContaining('with the gap last'), findsWidgets);
  });

  testWidgets('restarting deals a new board', (tester) async {
    await _pumpGame(tester);

    await tester.tap(find.byIcon(Icons.refresh));
    await tester.pumpAndSettle();

    expect(_pillValue(tester, 'MOVES'), '0');
  });

  testWidgets('loads the persisted best score', (tester) async {
    SharedPreferences.setMockInitialValues({'game_06_bestscore': 87});

    await _pumpGame(tester);

    expect(_pillValue(tester, 'BEST'), '87');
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
}
