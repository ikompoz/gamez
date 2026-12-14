// Widget tests for the Magic Square screen — verifies wiring to
// MagicSquareGame.
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/core/design/design.dart';
import 'package:gamez/games/game_32_magic_square/game_screen.dart';
import 'package:gamez/games/game_32_magic_square/logic.dart';
import 'package:shared_preferences/shared_preferences.dart';

const int _seed = 4;

/// The board the seeded screen will deal.
MagicSquareGame get _reference =>
    MagicSquareGame(level: MagicLevel.three, random: Random(_seed));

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

Finder _cellFinder(int row, int col) => find
    .byWidgetPredicate(
      (w) =>
          w is Semantics &&
          (w.properties.label ?? '').startsWith(
            'Row ${row + 1}, column ${col + 1},',
          ),
    )
    .first;

String _cellLabel(WidgetTester tester, int row, int col) =>
    tester.widget<Semantics>(_cellFinder(row, col)).properties.label ?? '';

Future<void> _tapCell(WidgetTester tester, int row, int col) async {
  await tester.tap(_cellFinder(row, col));
  await tester.pump();
}

Future<void> _tapNumber(WidgetTester tester, int value) async {
  await tester.tap(
    find
        .byWidgetPredicate(
          (w) =>
              w is Semantics &&
              (w.properties.label ?? '').startsWith('Number $value'),
        )
        .first,
  );
  await tester.pump();
}

/// The first cell of the seeded board that was not dealt.
(int, int) get _emptyCell {
  final ref = _reference;
  for (var i = 0; i < ref.cellCount; i++) {
    if (!ref.isGiven(i)) return (i ~/ ref.size, i % ref.size);
  }
  throw StateError('the whole board was given');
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

  testWidgets('shows placed, lines and solved pills', (tester) async {
    await _pumpGame(tester);
    final ref = _reference;

    expect(_pillValue(tester, 'PLACED'), '${ref.givens.length}/9');
    expect(_pillValue(tester, 'LINES'), endsWith('/8'));
    expect(_pillValue(tester, 'SOLVED'), '0');
  });

  testWidgets('given squares are marked', (tester) async {
    await _pumpGame(tester);
    final ref = _reference;

    for (final index in ref.givens) {
      expect(
        _cellLabel(tester, index ~/ ref.size, index % ref.size),
        contains('given'),
        reason: 'cell $index',
      );
    }
  });

  testWidgets('the magic constant is on screen', (tester) async {
    await _pumpGame(tester);

    expect(find.textContaining('sum to 15'), findsOneWidget);
  });

  testWidgets('renders a pad key for every number', (tester) async {
    await _pumpGame(tester);

    for (var value = 1; value <= 9; value++) {
      expect(
        find.byWidgetPredicate(
          (w) =>
              w is Semantics &&
              (w.properties.label ?? '').startsWith('Number $value'),
        ),
        findsOneWidget,
        reason: 'number $value',
      );
    }
  });

  testWidgets('tapping a square then a number places it', (tester) async {
    await _pumpGame(tester);
    final (row, col) = _emptyCell;

    await _tapCell(tester, row, col);
    // Pick a number the deal did not already use.
    final free = _reference.remainingNumbers.first;
    await _tapNumber(tester, free);

    expect(_cellLabel(tester, row, col), contains(', $free'));
  });

  testWidgets('a given square cannot be changed', (tester) async {
    await _pumpGame(tester);
    final ref = _reference;
    final given = ref.givens.first;
    final row = given ~/ ref.size;
    final col = given % ref.size;
    final before = _cellLabel(tester, row, col);

    await _tapCell(tester, row, col);
    await _tapNumber(tester, ref.remainingNumbers.first);

    expect(_cellLabel(tester, row, col), before);
  });

  testWidgets('a placed number is marked on the pad', (tester) async {
    await _pumpGame(tester);
    final (row, col) = _emptyCell;
    final free = _reference.remainingNumbers.first;

    await _tapCell(tester, row, col);
    await _tapNumber(tester, free);

    expect(
      find.byWidgetPredicate(
        (w) =>
            w is Semantics &&
            (w.properties.label ?? '') == 'Number $free, placed',
      ),
      findsOneWidget,
    );
  });

  testWidgets('erase clears the selected square', (tester) async {
    await _pumpGame(tester);
    final (row, col) = _emptyCell;
    final before = _pillValue(tester, 'PLACED');

    await _tapCell(tester, row, col);
    await _tapNumber(tester, _reference.remainingNumbers.first);
    await tester.tap(
      find
          .byWidgetPredicate(
            (w) => w is Semantics && (w.properties.label ?? '') == 'Erase',
          )
          .first,
    );
    await tester.pump();

    expect(_pillValue(tester, 'PLACED'), before);
  });

  testWidgets('a hint fills a square', (tester) async {
    await _pumpGame(tester);
    final before = int.parse(_pillValue(tester, 'PLACED').split('/').first);

    await tester.tap(find.byIcon(Icons.lightbulb_outline));
    await tester.pump();

    expect(
      int.parse(_pillValue(tester, 'PLACED').split('/').first),
      before + 1,
    );
  });

  testWidgets('repeated hints solve the board', (tester) async {
    await _pumpGame(tester);

    await _solve(tester);

    expect(find.byType(WinBanner), findsOneWidget);
    expect(find.textContaining('Every line sums to 15'), findsOneWidget);
    expect(_pillValue(tester, 'PLACED'), '9/9');
    expect(_pillValue(tester, 'LINES'), '8/8');
  });

  testWidgets('solving records a completed board', (tester) async {
    await _pumpGame(tester);

    await _solve(tester);

    expect(_pillValue(tester, 'SOLVED'), '1');
  });

  testWidgets('the size menu switches to 4x4', (tester) async {
    await _pumpGame(tester);

    await tester.tap(find.byIcon(Icons.tune));
    await tester.pumpAndSettle();
    await tester.tap(find.textContaining('4×4').last);
    await tester.pumpAndSettle();

    // A 4x4 board has a row 4 and sums to 34.
    expect(_cellFinder(3, 3), findsOneWidget);
    expect(find.textContaining('sum to 34'), findsOneWidget);
    expect(_pillValue(tester, 'LINES'), endsWith('/10'));
  });

  testWidgets('a new board clears the player squares', (tester) async {
    await _pumpGame(tester);
    await _solve(tester);

    await tester.tap(find.text('New Board'));
    await tester.pump();

    expect(find.byType(WinBanner), findsNothing);
    expect(_pillValue(tester, 'PLACED'), isNot('9/9'));
  });

  testWidgets('help sheet explains the rules', (tester) async {
    await _pumpGame(tester);

    await tester.tap(find.byIcon(Icons.help_outline));
    await tester.pumpAndSettle();

    expect(find.textContaining('add up to the same total'), findsWidgets);
  });

  testWidgets('loads the persisted solve count', (tester) async {
    SharedPreferences.setMockInitialValues({'game_32_bestscore': 7});

    await _pumpGame(tester);
    await tester.pump();

    expect(_pillValue(tester, 'SOLVED'), '7');
  });

  testWidgets('does not overflow on a small screen', (tester) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await _pumpGame(tester);

    // A 4x4 board plus a seventeen-key pad is the tightest case here.
    await tester.tap(find.byIcon(Icons.tune));
    await tester.pumpAndSettle();
    await tester.tap(find.textContaining('4×4').last);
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
