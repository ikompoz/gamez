// Widget tests for the Nurikabe screen — verifies wiring to NurikabeGame.
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/core/design/design.dart';
import 'package:gamez/games/game_25_nurikabe/game_screen.dart';
import 'package:gamez/games/game_25_nurikabe/logic.dart';
import 'package:shared_preferences/shared_preferences.dart';

const int _seed = 1;

/// The board the seeded screen will deal.
NurikabeGame get _reference =>
    NurikabeGame(level: NurikabeLevel.easy, random: Random(_seed));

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

/// The first cell of the board that is not a clue.
Cell get _plainCell {
  final ref = _reference;
  for (var r = 0; r < ref.size; r++) {
    for (var c = 0; c < ref.size; c++) {
      if (!ref.isClue((r, c))) return (r, c);
    }
  }
  throw StateError('every cell is a clue');
}

/// Solves the board by repeated hints.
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

  testWidgets('shows sea, left and solved pills', (tester) async {
    await _pumpGame(tester);

    expect(_pillValue(tester, 'SEA'), '0/${_reference.requiredSea}');
    expect(_pillValue(tester, 'LEFT'), '${_reference.unknownCount}');
    expect(_pillValue(tester, 'SOLVED'), '0');
  });

  testWidgets('clue cells announce their island size', (tester) async {
    await _pumpGame(tester);
    final ref = _reference;

    for (final entry in ref.clues.entries) {
      expect(
        _cellLabel(tester, entry.key),
        contains('island of ${entry.value}'),
        reason: 'clue at ${entry.key}',
      );
    }
  });

  testWidgets('the board starts undecided', (tester) async {
    await _pumpGame(tester);

    expect(_cellLabel(tester, _plainCell), endsWith('undecided'));
  });

  testWidgets('tapping cycles sea, island, undecided', (tester) async {
    await _pumpGame(tester);
    final cell = _plainCell;

    await _tapCell(tester, cell);
    expect(_cellLabel(tester, cell), contains('sea'));

    await _tapCell(tester, cell);
    expect(_cellLabel(tester, cell), contains('island'));

    await _tapCell(tester, cell);
    expect(_cellLabel(tester, cell), contains('undecided'));
  });

  testWidgets('a clue cell cannot be painted', (tester) async {
    await _pumpGame(tester);
    final clue = _reference.clues.keys.first;

    await _tapCell(tester, clue);

    expect(_cellLabel(tester, clue), contains('island of'));
    expect(_pillValue(tester, 'SEA'), '0/${_reference.requiredSea}');
  });

  testWidgets('the sea count follows the board', (tester) async {
    await _pumpGame(tester);

    await _tapCell(tester, _plainCell);

    expect(_pillValue(tester, 'SEA'), startsWith('1/'));
  });

  testWidgets('the footer reports what is undecided', (tester) async {
    await _pumpGame(tester);

    expect(find.textContaining('undecided'), findsOneWidget);
  });

  testWidgets('a 2x2 sea block is flagged', (tester) async {
    await _pumpGame(tester);
    final ref = _reference;

    // Find a 2x2 square with no clue in it.
    Cell? corner;
    for (var r = 0; r + 1 < ref.size && corner == null; r++) {
      for (var c = 0; c + 1 < ref.size; c++) {
        final block = [(r, c), (r, c + 1), (r + 1, c), (r + 1, c + 1)];
        if (block.every((cell) => !ref.isClue(cell))) {
          corner = (r, c);
          break;
        }
      }
    }

    expect(corner, isNotNull, reason: 'the board should have a clear 2x2');
    final (row, col) = corner!;
    for (final cell in [
      (row, col),
      (row, col + 1),
      (row + 1, col),
      (row + 1, col + 1),
    ]) {
      await _tapCell(tester, cell);
    }

    expect(_cellLabel(tester, corner), contains('conflict'));
    expect(find.textContaining('2×2'), findsOneWidget);
  });

  testWidgets('a hint paints a cell', (tester) async {
    await _pumpGame(tester);
    final before = int.parse(_pillValue(tester, 'LEFT'));

    await tester.tap(find.byIcon(Icons.lightbulb_outline));
    await tester.pump();

    expect(int.parse(_pillValue(tester, 'LEFT')), lessThan(before));
  });

  testWidgets('repeated hints solve the board', (tester) async {
    await _pumpGame(tester);

    await _solve(tester);

    expect(find.byType(WinBanner), findsOneWidget);
    expect(
      find.textContaining('Every island is the right size'),
      findsOneWidget,
    );
    expect(_pillValue(tester, 'LEFT'), '0');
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
    await tester.tap(find.textContaining('Medium').last);
    await tester.pumpAndSettle();

    // Medium is 6x6, so row 6 exists.
    expect(
      find.byWidgetPredicate(
        (w) =>
            w is Semantics &&
            (w.properties.label ?? '').startsWith('Row 6, column 6,'),
      ),
      findsWidgets,
    );
  });

  testWidgets('a new board clears the painting', (tester) async {
    await _pumpGame(tester);
    await _solve(tester);

    await tester.tap(find.text('New Board'));
    await tester.pump();

    expect(find.byType(WinBanner), findsNothing);
    expect(_pillValue(tester, 'SEA'), startsWith('0/'));
  });

  testWidgets('help sheet explains the rules', (tester) async {
    await _pumpGame(tester);

    await tester.tap(find.byIcon(Icons.help_outline));
    await tester.pumpAndSettle();

    expect(find.textContaining('connected sea'), findsWidgets);
  });

  testWidgets('loads the persisted solve count', (tester) async {
    SharedPreferences.setMockInitialValues({'game_25_bestscore': 4});

    await _pumpGame(tester);
    await tester.pump();

    expect(_pillValue(tester, 'SOLVED'), '4');
  });

  testWidgets('does not overflow on a small screen', (tester) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await _pumpGame(tester);
    await tester.tap(find.byIcon(Icons.tune));
    await tester.pumpAndSettle();
    await tester.tap(find.textContaining('Medium').last);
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
