// Widget tests for the Kakuro screen — verifies wiring to KakuroGame.
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/core/design/design.dart';
import 'package:gamez/games/game_23_kakuro/game_screen.dart';
import 'package:gamez/games/game_23_kakuro/logic.dart';
import 'package:shared_preferences/shared_preferences.dart';

const int _seed = 2;

/// The board the seeded screen will deal.
KakuroGame get _reference => KakuroGame(random: Random(_seed));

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

Future<void> _tapDigit(WidgetTester tester, int digit) async {
  await tester.tap(
    find
        .byWidgetPredicate(
          (w) =>
              w is Semantics &&
              (w.properties.label ?? '') == 'Digit $digit',
        )
        .first,
  );
  await tester.pump();
}

/// Fills every square with the answer.
Future<void> _solve(WidgetTester tester) async {
  final ref = _reference;
  for (final entry in ref.solution.entries) {
    await _tapCell(tester, entry.key);
    await _tapDigit(tester, entry.value);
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

  testWidgets('shows filled, boards and solved pills', (tester) async {
    await _pumpGame(tester);

    expect(_pillValue(tester, 'FILLED'), '0/${_reference.entryCount}');
    expect(_pillValue(tester, 'SOLVED'), '0');
  });

  testWidgets('renders the digit pad', (tester) async {
    await _pumpGame(tester);

    for (var digit = 1; digit <= 9; digit++) {
      expect(
        find.byWidgetPredicate(
          (w) =>
              w is Semantics && (w.properties.label ?? '') == 'Digit $digit',
        ),
        findsOneWidget,
        reason: 'digit $digit',
      );
    }
    expect(
      find.byWidgetPredicate(
        (w) => w is Semantics && (w.properties.label ?? '') == 'Erase',
      ),
      findsOneWidget,
    );
  });

  testWidgets('the grid starts empty', (tester) async {
    await _pumpGame(tester);

    for (final cell in _reference.solution.keys) {
      expect(_cellLabel(tester, cell), endsWith('empty'), reason: '$cell');
    }
  });

  testWidgets('clue squares announce their sums', (tester) async {
    await _pumpGame(tester);

    expect(
      find.byWidgetPredicate(
        (w) =>
            w is Semantics && (w.properties.label ?? '').startsWith('Clue:'),
      ),
      findsWidgets,
    );
  });

  testWidgets('tapping a square then a digit fills it', (tester) async {
    await _pumpGame(tester);
    final cell = _reference.solution.keys.first;

    await _tapCell(tester, cell);
    await _tapDigit(tester, 5);

    expect(_cellLabel(tester, cell), contains(', 5'));
    expect(_pillValue(tester, 'FILLED'), '1/${_reference.entryCount}');
  });

  testWidgets('erase clears the selected square', (tester) async {
    await _pumpGame(tester);
    final cell = _reference.solution.keys.first;

    await _tapCell(tester, cell);
    await _tapDigit(tester, 5);
    await tester.tap(
      find
          .byWidgetPredicate(
            (w) => w is Semantics && (w.properties.label ?? '') == 'Erase',
          )
          .first,
    );
    await tester.pump();

    expect(_pillValue(tester, 'FILLED'), '0/${_reference.entryCount}');
  });

  testWidgets('a repeated digit in a run is flagged', (tester) async {
    await _pumpGame(tester);
    final run = _reference.runs.firstWhere((r) => r.length >= 2);

    await _tapCell(tester, run.cells[0]);
    await _tapDigit(tester, 3);
    await _tapCell(tester, run.cells[1]);
    await _tapDigit(tester, 3);

    expect(_cellLabel(tester, run.cells[0]), contains('conflict'));
  });

  testWidgets('the correct answer is not flagged', (tester) async {
    await _pumpGame(tester);
    final cell = _reference.solution.keys.first;

    await _tapCell(tester, cell);
    await _tapDigit(tester, _reference.solutionAt(cell)!);

    expect(_cellLabel(tester, cell), isNot(contains('conflict')));
  });

  testWidgets('filling the board correctly wins', (tester) async {
    await _pumpGame(tester);

    await _solve(tester);

    expect(find.byType(WinBanner), findsOneWidget);
    expect(find.textContaining('Every run adds up'), findsOneWidget);
    expect(
      _pillValue(tester, 'FILLED'),
      '${_reference.entryCount}/${_reference.entryCount}',
    );
  });

  testWidgets('solving records a completed board', (tester) async {
    await _pumpGame(tester);

    await _solve(tester);

    expect(_pillValue(tester, 'SOLVED'), '1');
  });

  testWidgets('reveal fills the answer and wins', (tester) async {
    await _pumpGame(tester);

    await tester.tap(find.byIcon(Icons.lightbulb_outline));
    await tester.pump();

    expect(find.byType(WinBanner), findsOneWidget);
  });

  testWidgets('a new board clears the grid', (tester) async {
    await _pumpGame(tester);
    await _solve(tester);

    await tester.tap(find.text('New Board'));
    await tester.pump();

    expect(find.byType(WinBanner), findsNothing);
    expect(_pillValue(tester, 'FILLED'), startsWith('0/'));
  });

  testWidgets('help sheet explains the rules', (tester) async {
    await _pumpGame(tester);

    await tester.tap(find.byIcon(Icons.help_outline));
    await tester.pumpAndSettle();

    expect(find.textContaining('adds up to its'), findsWidgets);
  });

  testWidgets('loads the persisted solve count', (tester) async {
    SharedPreferences.setMockInitialValues({'game_23_bestscore': 6});

    await _pumpGame(tester);
    await tester.pump();

    expect(_pillValue(tester, 'SOLVED'), '6');
  });

  testWidgets('does not overflow on a small screen', (tester) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await _pumpGame(tester);

    // The grid plus a ten-key digit pad is the tightest case here.
    expect(tester.takeException(), isNull);
  });

  testWidgets('survives disposal while loading the count', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: GameScreen()));
    await tester.pumpWidget(const MaterialApp(home: SizedBox()));
    await tester.pump();

    expect(tester.takeException(), isNull);
  });
}
