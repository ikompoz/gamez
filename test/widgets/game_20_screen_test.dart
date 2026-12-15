// Widget tests for the Word Search screen — verifies wiring to
// WordSearchGame.
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/core/design/design.dart';
import 'package:gamez/games/game_20_word_search/game_screen.dart';
import 'package:gamez/games/game_20_word_search/logic.dart';
import 'package:shared_preferences/shared_preferences.dart';

const int _seed = 3;

/// The puzzle the seeded screen will build.
WordSearchGame get _puzzle => WordSearchGame(random: Random(_seed));

Future<void> _pumpGame(WidgetTester tester) async {
  await tester.pumpWidget(MaterialApp(home: GameScreen(random: Random(_seed))));
  await tester.pump();
}

String _pillValue(WidgetTester tester, String label) {
  final pill = tester.widget<ScorePill>(
    find.byWidgetPredicate(
      (w) => w is ScorePill && w.label.toUpperCase() == label.toUpperCase(),
    ),
  );
  return pill.value;
}

/// The on-screen centre of a grid cell.
///
/// Located via the cell's own semantic label rather than by computing a
/// pitch from the layout, so the test does not depend on how the board
/// nests its boxes.
Offset _cellCentre(WidgetTester tester, Cell cell) {
  final finder = find.byWidgetPredicate(
    (w) =>
        w is Semantics &&
        (w.properties.label ?? '').startsWith(
          'Row ${cell.$1 + 1}, column ${cell.$2 + 1}, ',
        ),
  );

  expect(
    finder,
    findsOneWidget,
    reason: 'no cell rendered at row ${cell.$1 + 1}, col ${cell.$2 + 1}',
  );

  return tester.getCenter(finder);
}

/// Sweeps from one cell to another, as a player would.
Future<void> _sweep(WidgetTester tester, Cell from, Cell to) async {
  final gesture = await tester.startGesture(_cellCentre(tester, from));
  await tester.pump();

  // Move in steps so onPanUpdate fires along the way, like a real drag.
  final start = _cellCentre(tester, from);
  final end = _cellCentre(tester, to);
  const steps = 8;
  for (var i = 1; i <= steps; i++) {
    await gesture.moveTo(Offset.lerp(start, end, i / steps)!);
    await tester.pump();
  }

  await gesture.up();
  await tester.pump();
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

  testWidgets('shows found, time and best pills', (tester) async {
    await _pumpGame(tester);

    expect(_pillValue(tester, 'FOUND'), '0/10');
    expect(_pillValue(tester, 'TIME'), '0:00');
    expect(_pillValue(tester, 'BEST'), '—');
  });

  testWidgets('lists every word to find', (tester) async {
    await _pumpGame(tester);

    for (final placed in _puzzle.words) {
      expect(
        find.text(placed.word),
        findsOneWidget,
        reason: 'missing ${placed.word} from the list',
      );
    }
  });

  testWidgets('renders a full grid of letters', (tester) async {
    await _pumpGame(tester);

    final cells = find.byWidgetPredicate(
      (w) => w is Semantics && (w.properties.label ?? '').startsWith('Row 1, '),
    );

    expect(cells, findsNWidgets(WordSearchGame.defaultSize));
  });

  testWidgets('sweeping a word finds it', (tester) async {
    await _pumpGame(tester);
    final target = _puzzle.words.first;

    await _sweep(tester, target.start, target.end);

    expect(_pillValue(tester, 'FOUND'), '1/10');
  });

  testWidgets('a found word is struck through in the list', (tester) async {
    await _pumpGame(tester);
    final target = _puzzle.words.first;

    await _sweep(tester, target.start, target.end);

    final label = tester.widget<Text>(find.text(target.word));
    expect(label.style?.decoration, TextDecoration.lineThrough);
  });

  testWidgets('sweeping backwards also finds the word', (tester) async {
    await _pumpGame(tester);
    final target = _puzzle.words.first;

    await _sweep(tester, target.end, target.start);

    expect(_pillValue(tester, 'FOUND'), '1/10');
  });

  testWidgets('sweeping empty letters finds nothing', (tester) async {
    await _pumpGame(tester);

    // A word is never claimed by a sweep that does not match one; find a
    // line that is not any word's placement.
    final placements = {for (final w in _puzzle.words) '${w.start}-${w.end}'};
    Cell from = (0, 0);
    Cell to = (0, 1);
    if (placements.contains('$from-$to')) {
      from = (11, 11);
      to = (11, 10);
    }

    await _sweep(tester, from, to);

    expect(_pillValue(tester, 'FOUND'), '0/10');
  });

  testWidgets('the same word cannot be claimed twice', (tester) async {
    await _pumpGame(tester);
    final target = _puzzle.words.first;

    await _sweep(tester, target.start, target.end);
    await _sweep(tester, target.start, target.end);

    expect(_pillValue(tester, 'FOUND'), '1/10');
  });

  testWidgets('finding every word wins', (tester) async {
    await _pumpGame(tester);

    for (final placed in _puzzle.words) {
      await _sweep(tester, placed.start, placed.end);
    }

    expect(find.byType(WinBanner), findsOneWidget);
    expect(_pillValue(tester, 'FOUND'), '10/10');
    expect(find.textContaining('All words found'), findsOneWidget);
  });

  testWidgets('winning records a best time', (tester) async {
    await _pumpGame(tester);

    for (final placed in _puzzle.words) {
      await _sweep(tester, placed.start, placed.end);
    }

    expect(_pillValue(tester, 'BEST'), isNot('—'));
  });

  testWidgets('the clock stops once solved', (tester) async {
    await _pumpGame(tester);

    for (final placed in _puzzle.words) {
      await _sweep(tester, placed.start, placed.end);
    }
    final atWin = _pillValue(tester, 'TIME');

    // Real time passes; a running clock would show it.
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 1100)),
    );
    await tester.pump(const Duration(seconds: 1));

    expect(_pillValue(tester, 'TIME'), atWin);
  });

  testWidgets('a new puzzle resets the board', (tester) async {
    await _pumpGame(tester);
    final target = _puzzle.words.first;
    await _sweep(tester, target.start, target.end);

    await tester.tap(
      find.descendant(
        of: find.byType(AppBar),
        matching: find.byIcon(Icons.refresh),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('New Game'));
    await tester.pump();

    expect(_pillValue(tester, 'FOUND'), '0/10');
    expect(find.byType(WinBanner), findsNothing);
  });

  testWidgets('help sheet explains the rules', (tester) async {
    await _pumpGame(tester);

    await tester.tap(find.byIcon(Icons.help_outline));
    await tester.pumpAndSettle();

    expect(find.textContaining('every hidden word'), findsWidgets);
  });

  testWidgets('loads the persisted best time', (tester) async {
    SharedPreferences.setMockInitialValues({'game_20_besttime': 125});

    await _pumpGame(tester);
    await tester.pump();

    expect(_pillValue(tester, 'BEST'), '2:05');
  });

  testWidgets('does not overflow on a small screen', (tester) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await _pumpGame(tester);

    // A 12x12 grid plus a ten-word list is the tightest case in the game.
    expect(tester.takeException(), isNull);
  });

  testWidgets('survives disposal while the clock runs', (tester) async {
    await _pumpGame(tester);

    await tester.pumpWidget(const MaterialApp(home: SizedBox()));
    await tester.pump(const Duration(seconds: 2));

    expect(tester.takeException(), isNull);
  });

  testWidgets('solving celebrates and is not counted as a mistake', (
    tester,
  ) async {
    await _pumpGame(tester);
    final errors = GameFeel.errors.value;

    for (final placed in _puzzle.words) {
      await _sweep(tester, placed.start, placed.end);
    }

    expect(GameFeel.errors.value, errors, reason: 'a win does not shake');
    expect(find.byType(Celebration), findsOneWidget);
    await tester.pumpAndSettle();
  });

  testWidgets('the level menu deals an easy 10×10 puzzle', (tester) async {
    await _pumpGame(tester);

    await tester.tap(find.byTooltip('Level'));
    await tester.pumpAndSettle();
    await tester.tap(find.textContaining('Easy — 10×10'));
    await tester.pumpAndSettle();

    expect(_pillValue(tester, 'FOUND'), '0/8');
  });
}
