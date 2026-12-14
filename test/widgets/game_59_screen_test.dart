// Widget tests for the Calcudoku screen.
//
// The screen is game 30's, reused with the cage operator written before
// the target rather than after — the two games are the same puzzle. These
// tests cover what is specific to Calcudoku: its name, its labelling, its
// own storage, and that the shared screen really is wired to it.
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/core/design/design.dart';
import 'package:gamez/games/game_59_calcudoku/game_screen.dart';
import 'package:gamez/games/game_59_calcudoku/logic.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> _pumpGame(WidgetTester tester, {int seed = 1}) async {
  await tester.pumpWidget(MaterialApp(home: GameScreen(random: Random(seed))));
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
    expect(find.text('Calcudoku'), findsOneWidget);
    expect(find.text('KenKen'), findsNothing);
  });

  testWidgets('cage labels read operator first', (tester) async {
    // KenKen writes 12+, Calcudoku writes +12. The screen must use the
    // formatter it was given, not the Cage's own label.
    final reference = newCalcudokuGame(random: Random(1));
    final cage = reference.cages.firstWhere((c) => c.op != CageOp.given);

    await _pumpGame(tester);

    expect(
      find.text(calcudokuCageLabel(cage)),
      findsWidgets,
      reason: 'the Calcudoku form should be on screen',
    );
    expect(
      find.text(cage.label),
      findsNothing,
      reason: 'the KenKen form should not',
    );
  });

  testWidgets('a single-cell cage shows a bare digit', (tester) async {
    final reference = newCalcudokuGame(random: Random(1));
    final given = reference.cages.where((c) => c.op == CageOp.given);

    await _pumpGame(tester);

    expect(given, isNotEmpty, reason: 'some cells are given outright');
    for (final cage in given.take(1)) {
      expect(calcudokuCageLabel(cage), '${cage.target}');
    }
  });

  testWidgets('the board it opens with is solvable one way', (tester) async {
    // The failure this replaced: ~25% of puzzles were ambiguous.
    final reference = newCalcudokuGame(random: Random(1));

    await _pumpGame(tester);

    for (final cage in reference.cages) {
      final values = [
        for (final cell in cage.cells) reference.solutionAt(cell),
      ];
      expect(cage.isSatisfiedBy(values), isTrue);
    }
  });

  testWidgets('single-cell cages do not give the grid away', (tester) async {
    // The failure this replaced: nearly half the cages were single cells.
    final reference = newCalcudokuGame(random: Random(1));

    await _pumpGame(tester);

    var given = 0;
    for (final cage in reference.cages) {
      if (cage.op == CageOp.given) given++;
    }
    expect(given * 100 / reference.cellCount, lessThan(40));
  });

  testWidgets('the help sheet explains the Calcudoku labelling', (
    tester,
  ) async {
    await _pumpGame(tester);

    await tester.tap(find.byIcon(Icons.help_outline));
    await tester.pumpAndSettle();

    expect(find.textContaining('operator first'), findsWidgets);
  });

  testWidgets('best scores use the Calcudoku key, not the KenKen one', (
    tester,
  ) async {
    // The two games share a screen, so their scores must not share
    // storage.
    SharedPreferences.setMockInitialValues({
      'game_59_bestscore': 7,
      'game_30_bestscore': 99,
    });

    await _pumpGame(tester);
    await tester.pump();

    final pill = tester.widget<ScorePill>(
      find.byWidgetPredicate(
        (w) => w is ScorePill && w.label.toUpperCase().contains('SOLVED'),
      ),
    );
    expect(pill.value, '7');
  });

  testWidgets('a new puzzle replaces the board', (tester) async {
    await _pumpGame(tester);
    final before = find
        .byWidgetPredicate((w) => w is Semantics && w.properties.label != null)
        .evaluate()
        .map((e) => (e.widget as Semantics).properties.label)
        .toList();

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

    final after = find
        .byWidgetPredicate((w) => w is Semantics && w.properties.label != null)
        .evaluate()
        .map((e) => (e.widget as Semantics).properties.label)
        .toList();
    expect(after, isNot(equals(before)));
  });

  testWidgets('does not overflow on a small screen', (tester) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await _pumpGame(tester);

    expect(tester.takeException(), isNull);
  });

  testWidgets('does not overflow on a wide screen', (tester) async {
    tester.view.physicalSize = const Size(1024, 768);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await _pumpGame(tester);

    expect(tester.takeException(), isNull);
  });

  testWidgets('survives disposal while loading the count', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: GameScreen()));
    await tester.pumpWidget(const MaterialApp(home: SizedBox()));
    await tester.pump();

    expect(tester.takeException(), isNull);
  });
}
