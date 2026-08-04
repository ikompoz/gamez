// Widget tests for the KenKen screen — verifies wiring to KenKenGame.
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/core/design/design.dart';
import 'package:gamez/games/game_30_kenken/game_screen.dart';
import 'package:gamez/games/game_30_kenken/logic.dart';
import 'package:shared_preferences/shared_preferences.dart';

const int _seed = 1;

/// The board the seeded screen will deal.
KenKenGame get _reference =>
    KenKenGame(level: KenKenLevel.easy, random: Random(_seed));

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
              w is Semantics && (w.properties.label ?? '') == 'Digit $digit',
        )
        .first,
  );
  await tester.pump();
}

/// Solves the board with repeated hints.
Future<void> _solve(WidgetTester tester) async {
  for (var i = 0; i < 40; i++) {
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

  testWidgets('shows filled, cages and solved pills', (tester) async {
    await _pumpGame(tester);

    expect(_pillValue(tester, 'FILLED'), '0/${_reference.cellCount}');
    expect(_pillValue(tester, 'CAGES'), '${_reference.cages.length}');
    expect(_pillValue(tester, 'SOLVED'), '0');
  });

  testWidgets('renders a digit pad sized to the board', (tester) async {
    await _pumpGame(tester);

    for (var digit = 1; digit <= _reference.size; digit++) {
      expect(
        find.byWidgetPredicate(
          (w) =>
              w is Semantics && (w.properties.label ?? '') == 'Digit $digit',
        ),
        findsOneWidget,
        reason: 'digit $digit',
      );
    }

    // A 4x4 board offers no 5.
    expect(
      find.byWidgetPredicate(
        (w) => w is Semantics && (w.properties.label ?? '') == 'Digit 5',
      ),
      findsNothing,
    );
  });

  testWidgets('cage labels appear on their anchor cells', (tester) async {
    await _pumpGame(tester);
    final ref = _reference;

    for (final cage in ref.cages) {
      final anchor = cage.cells.firstWhere(ref.isCageAnchor);
      expect(_cellLabel(tester, anchor), contains('cage ${cage.label}'),
          reason: 'cage ${cage.label}');
    }
  });

  testWidgets('cells start empty', (tester) async {
    await _pumpGame(tester);

    expect(_cellLabel(tester, (1, 1)), contains('empty'));
  });

  testWidgets('tapping a cell then a digit fills it', (tester) async {
    await _pumpGame(tester);

    await _tapCell(tester, (0, 0));
    await _tapDigit(tester, 2);

    expect(_cellLabel(tester, (0, 0)), contains(', 2'));
    expect(_pillValue(tester, 'FILLED'), '1/${_reference.cellCount}');
  });

  testWidgets('erase clears the selected cell', (tester) async {
    await _pumpGame(tester);

    await _tapCell(tester, (0, 0));
    await _tapDigit(tester, 2);
    await tester.tap(
      find
          .byWidgetPredicate(
            (w) => w is Semantics && (w.properties.label ?? '') == 'Erase',
          )
          .first,
    );
    await tester.pump();

    expect(_pillValue(tester, 'FILLED'), '0/${_reference.cellCount}');
  });

  testWidgets('a repeated digit in a row is flagged', (tester) async {
    await _pumpGame(tester);

    await _tapCell(tester, (0, 0));
    await _tapDigit(tester, 1);
    await _tapCell(tester, (0, 1));
    await _tapDigit(tester, 1);

    expect(_cellLabel(tester, (0, 0)), contains('conflict'));
    expect(_cellLabel(tester, (0, 1)), contains('conflict'));
  });

  testWidgets('a lone digit is not flagged', (tester) async {
    await _pumpGame(tester);

    await _tapCell(tester, (0, 0));
    await _tapDigit(tester, 1);

    expect(_cellLabel(tester, (0, 0)), isNot(contains('conflict')));
  });

  testWidgets('the selected cage is described', (tester) async {
    await _pumpGame(tester);

    // Something about the cage the cursor sits in is on screen.
    expect(
      find.textContaining(RegExp('This cage makes|This cell holds')),
      findsOneWidget,
    );
  });

  testWidgets('a hint fills a cell', (tester) async {
    await _pumpGame(tester);

    await tester.tap(find.byIcon(Icons.lightbulb_outline));
    await tester.pump();

    expect(_pillValue(tester, 'FILLED'), '1/${_reference.cellCount}');
  });

  testWidgets('repeated hints solve the board', (tester) async {
    await _pumpGame(tester);

    await _solve(tester);

    expect(find.byType(WinBanner), findsOneWidget);
    expect(find.textContaining('Every cage adds up'), findsOneWidget);
    expect(
      _pillValue(tester, 'FILLED'),
      '${_reference.cellCount}/${_reference.cellCount}',
    );
  });

  testWidgets('solving records a completed board', (tester) async {
    await _pumpGame(tester);

    await _solve(tester);

    expect(_pillValue(tester, 'SOLVED'), '1');
  });

  testWidgets('the size menu switches board and pad', (tester) async {
    await _pumpGame(tester);

    await tester.tap(find.byIcon(Icons.tune));
    await tester.pumpAndSettle();
    await tester.tap(find.textContaining('Hard').last);
    await tester.pumpAndSettle();

    // Hard is 6x6, so row 6 and a digit 6 both exist.
    expect(
      find.byWidgetPredicate(
        (w) =>
            w is Semantics &&
            (w.properties.label ?? '').startsWith('Row 6, column 6,'),
      ),
      findsWidgets,
    );
    expect(
      find.byWidgetPredicate(
        (w) => w is Semantics && (w.properties.label ?? '') == 'Digit 6',
      ),
      findsOneWidget,
    );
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

    expect(find.textContaining('either way round'), findsWidgets);
  });

  testWidgets('loads the persisted solve count', (tester) async {
    SharedPreferences.setMockInitialValues({'game_30_bestscore': 8});

    await _pumpGame(tester);
    await tester.pump();

    expect(_pillValue(tester, 'SOLVED'), '8');
  });

  testWidgets('does not overflow on a small screen', (tester) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await _pumpGame(tester);

    // A 6x6 board plus a seven-key pad is the tightest case here.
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
