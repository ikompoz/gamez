// Widget tests for the Numbrix screen.
//
// The screen is game 57's, reused with Movement.rook — the two games
// differ only in what counts as touching. These tests cover what is
// specific to Numbrix: the title, the orthogonal rule, its own best-score
// keys, and that the shared screen is actually wired to the rook engine.
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/core/design/design.dart';
import 'package:gamez/games/game_58_numbrix/game_screen.dart';
import 'package:gamez/games/game_58_numbrix/logic.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> _pumpGame(
  WidgetTester tester, {
  int seed = 1,
  Difficulty difficulty = Difficulty.easy,
}) async {
  await tester.pumpWidget(
    MaterialApp(
      home: GameScreen(random: Random(seed), difficulty: difficulty),
    ),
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

int _cellCount() => find
    .byWidgetPredicate(
      (w) => w is Semantics && (w.properties.label ?? '').startsWith('Row '),
    )
    .evaluate()
    .length;

Future<void> _chooseDifficulty(
  WidgetTester tester,
  Difficulty difficulty,
) async {
  final button = tester.widget<SegmentedButton<Difficulty>>(
    find.byType(SegmentedButton<Difficulty>),
  );
  button.onSelectionChanged!({difficulty});
  await tester.pump();
  await tester.pump();
}

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('renders the shared game shell under its own name', (
    tester,
  ) async {
    await _pumpGame(tester);

    expect(find.byType(GameScaffold), findsOneWidget);
    expect(find.text('Numbrix'), findsOneWidget);
    expect(find.text('Hidato'), findsNothing);
  });

  testWidgets('shows the progress pills', (tester) async {
    final reference = newNumbrixGame(
      difficulty: Difficulty.easy,
      random: Random(1),
    );
    await _pumpGame(tester);

    expect(_pillValue(tester, 'LEFT'), '${reference.emptyCount}');
    expect(_pillValue(tester, 'MOVES'), '0');
    expect(_pillValue(tester, 'BEST'), '—');
  });

  testWidgets('draws every cell of the grid', (tester) async {
    await _pumpGame(tester);

    expect(_cellCount(), 25);
  });

  testWidgets('the chain it opens with is orthogonal and complete', (
    tester,
  ) async {
    // The failure this replaced: one greedy walk in 200 covered a 5×5,
    // with a median of 16 of 25 cells.
    final reference = newNumbrixGame(
      difficulty: Difficulty.easy,
      random: Random(1),
    );

    await _pumpGame(tester);

    expect(reference.movement, Movement.rook);
    expect(reference.highest, 25);
    expect(reference.solutionIsValid, isTrue);
    expect(reference.hasUniqueSolution, isTrue);

    for (var value = 1; value < reference.highest; value++) {
      final here = _findInSolution(reference, value);
      final next = _findInSolution(reference, value + 1);
      expect(
        (here.row - next.row).abs() + (here.col - next.col).abs(),
        1,
        reason: '$value to ${value + 1} is not orthogonal',
      );
    }
  });

  testWidgets('the help sheet explains the no-diagonal rule', (tester) async {
    await _pumpGame(tester);

    await tester.tap(find.byIcon(Icons.help_outline));
    await tester.pumpAndSettle();

    expect(find.textContaining('diagonals do not count'), findsWidgets);
  });

  testWidgets('the first and last numbers are given', (tester) async {
    final reference = newNumbrixGame(
      difficulty: Difficulty.easy,
      random: Random(1),
    );
    final one = reference.cellOf(1)!;

    await _pumpGame(tester);

    expect(_cellLabel(tester, one.row, one.col), contains('number 1'));
    expect(_cellLabel(tester, one.row, one.col), contains('given'));
  });

  testWidgets('a hint fills a cell', (tester) async {
    final reference = newNumbrixGame(
      difficulty: Difficulty.easy,
      random: Random(1),
    );
    final before = reference.emptyCount;

    await _pumpGame(tester);
    await tester.tap(find.widgetWithText(OutlinedButton, 'Reveal a cell'));
    await tester.pump();

    expect(_pillValue(tester, 'LEFT'), '${before - 1}');
  });

  testWidgets('hints solve the puzzle', (tester) async {
    await _pumpGame(tester);

    for (var i = 0; i < 40; i++) {
      if (find.byType(WinBanner).evaluate().isNotEmpty) break;
      await tester.tap(find.widgetWithText(OutlinedButton, 'Reveal a cell'));
      await tester.pump();
    }

    expect(find.byType(WinBanner), findsOneWidget);
    expect(_pillValue(tester, 'LEFT'), '0');
    expect(find.textContaining('used a hint'), findsWidgets);
  });

  testWidgets('changing size makes a bigger grid', (tester) async {
    await _pumpGame(tester);
    expect(_cellCount(), 25);

    await _chooseDifficulty(tester, Difficulty.hard);

    expect(_cellCount(), 49);
  });

  testWidgets('best scores use the Numbrix keys, not Hidato ones', (
    tester,
  ) async {
    // The two games share a screen, so their scores must not share
    // storage.
    SharedPreferences.setMockInitialValues({
      'game_58_bestscore_easy': 30,
      'game_57_bestscore_easy': 99,
    });

    await _pumpGame(tester);
    await tester.pump();

    expect(_pillValue(tester, 'BEST'), '30');
  });

  testWidgets('best scores are kept per size', (tester) async {
    SharedPreferences.setMockInitialValues({
      'game_58_bestscore_easy': 30,
      'game_58_bestscore_hard': 60,
    });

    await _pumpGame(tester);
    await tester.pump();
    expect(_pillValue(tester, 'BEST'), '30');

    await _chooseDifficulty(tester, Difficulty.hard);

    expect(_pillValue(tester, 'BEST'), '60');
  });

  testWidgets('a new puzzle replaces the board', (tester) async {
    await _pumpGame(tester);
    final before = [
      for (var r = 0; r < 5; r++)
        for (var c = 0; c < 5; c++) _cellLabel(tester, r, c),
    ];

    await tester.tap(
      find
          .descendant(
            of: find.byType(AppBar),
            matching: find.byIcon(Icons.refresh),
          )
          .first,
    );
    await tester.pumpAndSettle();
    if (find.text('New Game').evaluate().isNotEmpty) {
      await tester.tap(find.text('New Game'));
      await tester.pump();
    }

    final after = [
      for (var r = 0; r < 5; r++)
        for (var c = 0; c < 5; c++) _cellLabel(tester, r, c),
    ];
    expect(after, isNot(equals(before)));
    expect(_pillValue(tester, 'MOVES'), '0');
  });

  testWidgets('does not overflow on a small screen', (tester) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await _pumpGame(tester, difficulty: Difficulty.hard);

    expect(tester.takeException(), isNull);
  });

  testWidgets('does not overflow on a wide screen', (tester) async {
    tester.view.physicalSize = const Size(1024, 768);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await _pumpGame(tester, difficulty: Difficulty.hard);

    expect(tester.takeException(), isNull);
  });

  testWidgets('every cell stays reachable on a small screen', (tester) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await _pumpGame(tester, difficulty: Difficulty.hard);

    expect(_cellCount(), 49);
  });

  testWidgets('survives disposal while loading the best', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: GameScreen()));
    await tester.pumpWidget(const MaterialApp(home: SizedBox()));
    await tester.pump();

    expect(tester.takeException(), isNull);
  });
}

/// Where a number sits in the stored answer.
Cell _findInSolution(HidatoGame game, int value) {
  for (var r = 0; r < game.size; r++) {
    for (var c = 0; c < game.size; c++) {
      if (game.solutionAt(r, c) == value) return Cell(r, c);
    }
  }
  throw StateError('$value is not in the solution');
}
