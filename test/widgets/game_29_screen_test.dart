// Widget tests for the Picross Slice screen — verifies wiring to SliceGame.
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/core/design/design.dart';
import 'package:gamez/games/game_29_picross_3d/game_screen.dart';
import 'package:gamez/games/game_29_picross_3d/logic.dart';
import 'package:shared_preferences/shared_preferences.dart';

const int _seed = 2;

/// The board the seeded screen will deal.
SliceGame get _reference =>
    SliceGame(level: SliceLevel.medium, random: Random(_seed));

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

Finder _cellFinder(Cell cell) => find
    .byWidgetPredicate(
      (w) =>
          w is Semantics &&
          (w.properties.label ?? '').startsWith(
            'Row ${cell.$1 + 1}, column ${cell.$2 + 1},',
          ),
    )
    .first;

String _cellLabel(WidgetTester tester, Cell cell) =>
    tester.widget<Semantics>(_cellFinder(cell)).properties.label ?? '';

Future<void> _tapCell(WidgetTester tester, Cell cell) async {
  await tester.tap(_cellFinder(cell));
  await tester.pump();
}

/// Solves the board with repeated hints.
Future<void> _solve(WidgetTester tester) async {
  for (var i = 0; i < 80; i++) {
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

  testWidgets('shows filled, lines and solved pills', (tester) async {
    await _pumpGame(tester);

    expect(_pillValue(tester, 'FILLED'), '0/${_reference.requiredCount}');
    expect(int.parse(_pillValue(tester, 'LINES')), greaterThan(0));
    expect(_pillValue(tester, 'SOLVED'), '0');
  });

  testWidgets('row and column clues are announced', (tester) async {
    await _pumpGame(tester);
    final ref = _reference;

    for (var r = 0; r < ref.size; r++) {
      expect(
        find.byWidgetPredicate(
          (w) =>
              w is Semantics &&
              (w.properties.label ?? '').startsWith('Row ${r + 1} clue'),
        ),
        findsOneWidget,
        reason: 'row $r clue',
      );
    }
    for (var c = 0; c < ref.size; c++) {
      expect(
        find.byWidgetPredicate(
          (w) =>
              w is Semantics &&
              (w.properties.label ?? '').startsWith('Column ${c + 1} clue'),
        ),
        findsOneWidget,
        reason: 'column $c clue',
      );
    }
  });

  testWidgets('cells start undecided', (tester) async {
    await _pumpGame(tester);
    final ref = _reference;

    for (var r = 0; r < ref.size; r++) {
      for (var c = 0; c < ref.size; c++) {
        expect(
          _cellLabel(tester, (r, c)),
          endsWith('undecided'),
          reason: 'cell ($r,$c)',
        );
      }
    }
  });

  testWidgets('tapping cycles filled, carved, undecided', (tester) async {
    await _pumpGame(tester);
    const cell = (0, 0);

    await _tapCell(tester, cell);
    expect(_cellLabel(tester, cell), endsWith('filled'));

    await _tapCell(tester, cell);
    expect(_cellLabel(tester, cell), endsWith('carved'));

    await _tapCell(tester, cell);
    expect(_cellLabel(tester, cell), endsWith('undecided'));
  });

  testWidgets('the filled count follows the board', (tester) async {
    await _pumpGame(tester);

    await _tapCell(tester, (0, 0));

    expect(_pillValue(tester, 'FILLED'), startsWith('1/'));
  });

  testWidgets('a carved cell is not counted as filled', (tester) async {
    await _pumpGame(tester);
    const cell = (0, 0);

    await _tapCell(tester, cell);
    await _tapCell(tester, cell);

    expect(_pillValue(tester, 'FILLED'), startsWith('0/'));
  });

  testWidgets('the footer counts lines still to match', (tester) async {
    await _pumpGame(tester);

    expect(find.textContaining('still'), findsOneWidget);
  });

  testWidgets('a hint settles a cell', (tester) async {
    await _pumpGame(tester);

    await tester.tap(find.byIcon(Icons.lightbulb_outline));
    await tester.pump();

    // Either filled or carved, but no longer undecided.
    expect(_cellLabel(tester, (0, 0)), isNot(endsWith('undecided')));
  });

  testWidgets('repeated hints solve the board', (tester) async {
    await _pumpGame(tester);

    await _solve(tester);

    expect(find.byType(WinBanner), findsOneWidget);
    expect(find.textContaining('The shape reads correctly'), findsOneWidget);
    expect(_pillValue(tester, 'LINES'), '0');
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

    // Hard is 6x6, so row 6 exists.
    expect(
      find.byWidgetPredicate(
        (w) =>
            w is Semantics &&
            (w.properties.label ?? '').startsWith('Row 6, column 6,'),
      ),
      findsWidgets,
    );
  });

  testWidgets('a new shape clears the board', (tester) async {
    await _pumpGame(tester);
    await _solve(tester);

    await tester.tap(find.text('New Shape'));
    await tester.pump();

    expect(find.byType(WinBanner), findsNothing);
    expect(_pillValue(tester, 'FILLED'), startsWith('0/'));
  });

  testWidgets('help sheet explains the rules', (tester) async {
    await _pumpGame(tester);

    await tester.tap(find.byIcon(Icons.help_outline));
    await tester.pumpAndSettle();

    expect(find.textContaining('lengths of the filled runs'), findsWidgets);
  });

  testWidgets('loads the persisted solve count', (tester) async {
    SharedPreferences.setMockInitialValues({'game_29_bestscore': 6});

    await _pumpGame(tester);
    await tester.pump();

    expect(_pillValue(tester, 'SOLVED'), '6');
  });

  testWidgets('does not overflow on a small screen', (tester) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await _pumpGame(tester);

    // A 6x6 board plus its clue tracks is the tightest case here.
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
