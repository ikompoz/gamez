// Widget tests for the Akari screen — verifies wiring to AkariGame.
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/core/design/design.dart';
import 'package:gamez/games/game_27_akari/game_screen.dart';
import 'package:gamez/games/game_27_akari/logic.dart';
import 'package:shared_preferences/shared_preferences.dart';

const int _seed = 1;

/// The board the seeded screen will deal.
AkariGame get _reference =>
    AkariGame(level: AkariLevel.easy, random: Random(_seed));

Future<void> _pumpGame(WidgetTester tester) async {
  await tester.pumpWidget(
    MaterialApp(home: GameScreen(random: Random(_seed))),
  );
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

Finder _cellFinder(Cell cell) => find
    .byWidgetPredicate(
      (w) =>
          w is Semantics &&
          (w.properties.label ?? '')
              .startsWith('Row ${cell.$1 + 1}, column ${cell.$2 + 1},'),
    )
    .first;

String _cellLabel(WidgetTester tester, Cell cell) =>
    tester.widget<Semantics>(_cellFinder(cell)).properties.label ?? '';

Future<void> _tapCell(WidgetTester tester, Cell cell) async {
  await tester.tap(_cellFinder(cell));
  await tester.pump();
}

/// A white square of the seeded board.
Cell get _whiteCell {
  final ref = _reference;
  for (var r = 0; r < ref.size; r++) {
    for (var c = 0; c < ref.size; c++) {
      if (ref.isWhite((r, c))) return (r, c);
    }
  }
  throw StateError('the board has no white squares');
}

/// Solves the board with repeated hints.
Future<void> _solve(WidgetTester tester) async {
  for (var i = 0; i < 60; i++) {
    if (find.byType(WinBanner).evaluate().isNotEmpty) return;
    await tester.tap(find.byIcon(Icons.lightbulb_outline));
    await tester.pump();
  }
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

  testWidgets('shows bulbs, dark and solved pills', (tester) async {
    await _pumpGame(tester);

    expect(_pillValue(tester, 'BULBS'), '0');
    expect(_pillValue(tester, 'DARK'), '${_reference.whiteCount}');
    expect(_pillValue(tester, 'SOLVED'), '0');
  });

  testWidgets('walls announce their numbers', (tester) async {
    await _pumpGame(tester);
    final ref = _reference;

    for (final entry in ref.clues.entries) {
      expect(_cellLabel(tester, entry.key),
          contains('wall needing ${entry.value}'),
          reason: 'wall at ${entry.key}');
    }
  });

  testWidgets('white squares start dark', (tester) async {
    await _pumpGame(tester);

    expect(_cellLabel(tester, _whiteCell), contains('dark'));
  });

  testWidgets('tapping cycles bulb, cross, empty', (tester) async {
    await _pumpGame(tester);
    final cell = _whiteCell;

    await _tapCell(tester, cell);
    expect(_cellLabel(tester, cell), contains('bulb'));

    await _tapCell(tester, cell);
    expect(_cellLabel(tester, cell), contains('crossed'));

    await _tapCell(tester, cell);
    expect(_cellLabel(tester, cell), anyOf(contains('dark'), contains('lit')));
  });

  testWidgets('a wall cannot be tapped', (tester) async {
    await _pumpGame(tester);
    final wall = _reference.clues.keys.first;

    await _tapCell(tester, wall);

    expect(_pillValue(tester, 'BULBS'), '0');
  });

  testWidgets('placing a bulb lights its line', (tester) async {
    await _pumpGame(tester);
    final ref = _reference;
    final cell = _whiteCell;

    await _tapCell(tester, cell);

    expect(_pillValue(tester, 'BULBS'), '1');
    // Fewer squares are dark than before.
    expect(
      int.parse(_pillValue(tester, 'DARK')),
      lessThan(ref.whiteCount),
    );
  });

  testWidgets('a crossed square places no bulb', (tester) async {
    await _pumpGame(tester);
    final cell = _whiteCell;

    await _tapCell(tester, cell);
    await _tapCell(tester, cell);

    expect(_pillValue(tester, 'BULBS'), '0');
  });

  testWidgets('two bulbs shining on each other are flagged', (tester) async {
    // The rule the shipped board broke four times over.
    await _pumpGame(tester);
    final ref = _reference;

    // Find two white squares sharing a clear row.
    Cell? a;
    Cell? b;
    for (var r = 0; r < ref.size && a == null; r++) {
      final whites = [
        for (var c = 0; c < ref.size; c++)
          if (ref.isWhite((r, c))) (r, c),
      ];
      for (var i = 0; i + 1 < whites.length; i++) {
        // Adjacent whites always see each other.
        if (whites[i + 1].$2 == whites[i].$2 + 1) {
          a = whites[i];
          b = whites[i + 1];
          break;
        }
      }
    }

    expect(a, isNotNull, reason: 'the board should have two adjacent whites');
    await _tapCell(tester, a!);
    await _tapCell(tester, b!);

    expect(_cellLabel(tester, a), contains('conflict'));
    expect(find.textContaining('shining on each other'), findsOneWidget);
  });

  testWidgets('the footer names a broken rule', (tester) async {
    // An empty board has unmet numbered walls as well as dark squares, and
    // the status names only the highest-priority problem, so accept either.
    await _pumpGame(tester);

    final status = tester
        .widgetList<Text>(find.byType(Text))
        .map((t) => t.data ?? '')
        .join(' ');

    expect(
      status.contains('still dark') || status.contains('bulb count'),
      isTrue,
      reason: 'the status should name a broken rule, got: $status',
    );
  });

  testWidgets('a hint places a bulb', (tester) async {
    await _pumpGame(tester);

    await tester.tap(find.byIcon(Icons.lightbulb_outline));
    await tester.pump();

    expect(_pillValue(tester, 'BULBS'), '1');
  });

  testWidgets('repeated hints solve the board', (tester) async {
    await _pumpGame(tester);

    await _solve(tester);

    expect(find.byType(WinBanner), findsOneWidget);
    expect(find.textContaining('Every square is lit'), findsOneWidget);
    expect(_pillValue(tester, 'DARK'), '0');
  });

  testWidgets('solving records a completed board', (tester) async {
    await _pumpGame(tester);

    await _solve(tester);

    expect(_pillValue(tester, 'SOLVED'), '1');
  });

  testWidgets('the size menu switches board', (tester) async {
    await _pumpGame(tester);

    await tester.tap(find.byIcon(Icons.tune));
    await tester.pumpAndSettle();
    await tester.tap(find.textContaining('Hard').last);
    await tester.pumpAndSettle();

    // Hard is 7x7, so row 7 exists.
    expect(
      find.byWidgetPredicate(
        (w) =>
            w is Semantics &&
            (w.properties.label ?? '').startsWith('Row 7, column 7,'),
      ),
      findsWidgets,
    );
  });

  testWidgets('a new board clears the bulbs', (tester) async {
    await _pumpGame(tester);
    await _solve(tester);

    await tester.tap(find.text('New Board'));
    await tester.pump();

    expect(find.byType(WinBanner), findsNothing);
    expect(_pillValue(tester, 'BULBS'), '0');
  });

  testWidgets('help sheet explains the rules', (tester) async {
    await _pumpGame(tester);

    await tester.tap(find.byIcon(Icons.help_outline));
    await tester.pumpAndSettle();

    // The shipped screen never mentioned this rule at all.
    expect(find.textContaining('shine on another bulb'), findsWidgets);
  });

  testWidgets('loads the persisted solve count', (tester) async {
    SharedPreferences.setMockInitialValues({'game_27_bestscore': 9});

    await _pumpGame(tester);
    await tester.pump();

    expect(_pillValue(tester, 'SOLVED'), '9');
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

  testWidgets('survives disposal while loading the count', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: GameScreen()));
    await tester.pumpWidget(const MaterialApp(home: SizedBox()));
    await tester.pump();

    expect(tester.takeException(), isNull);
  });
}
