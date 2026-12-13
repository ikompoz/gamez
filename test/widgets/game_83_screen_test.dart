// Widget tests for the Jigsaw Sudoku screen, and through it the
// VariantScreen shared with Arrow and Killer Sudoku.
//
// The shipped screen's two puzzles sat on a region layout with no answer.
// These tests cover dealing (with a waiting state), choosing a square,
// entering and erasing digits, rule breaks shown, the clock and best
// time, hints, and sizes.
import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/core/design/design.dart';
import 'package:gamez/games/game_83_chain_sudoku/game_screen.dart';
import 'package:gamez/games/game_83_chain_sudoku/logic.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<VariantPuzzle> _now(VariantKind k, VariantDifficulty d, int s) async =>
    makeVariant(k, d, s);

/// The puzzle the screen will deal for seed 1's first draw.
VariantPuzzle _reference(VariantDifficulty d) =>
    makeVariant(VariantKind.jigsaw, d, Random(1).nextInt(1 << 30));

Future<void> _pumpGame(
  WidgetTester tester, {
  VariantDifficulty difficulty = VariantDifficulty.easy,
}) async {
  await tester.pumpWidget(
    MaterialApp(
      home: GameScreen(
        key: ValueKey(difficulty),
        maker: _now,
        random: Random(1),
        difficulty: difficulty,
      ),
    ),
  );
  await tester.pump();
  await tester.pump();
}

Finder _cell(int r, int c) => find.byWidgetPredicate(
  (w) =>
      w is Semantics &&
      (w.properties.label ?? '').startsWith('Row ${r + 1} column ${c + 1},'),
);

String _label(WidgetTester tester, int r, int c) =>
    tester.widgetList<Semantics>(_cell(r, c)).first.properties.label!;

ScorePill _pill(WidgetTester tester, String label) => tester.widget<ScorePill>(
  find.byWidgetPredicate(
    (w) => w is ScorePill && w.label.toUpperCase().contains(label),
  ),
);

Future<void> _enter(WidgetTester tester, int r, int c, int value) async {
  // A tap on the chosen square lets it go, so tap only to choose it.
  if (!_label(tester, r, c).contains('selected')) {
    await tester.tap(_cell(r, c).first);
    await tester.pump();
  }
  if (value == 0) {
    await tester.tap(find.byTooltip('Erase'));
  } else {
    await tester.tap(find.widgetWithText(OutlinedButton, '$value'));
  }
  await tester.pump();
}

(int, int) _firstOpen(VariantPuzzle p) => [
  for (var r = 0; r < p.n; r++)
    for (var c = 0; c < p.n; c++)
      if (p.givens[r][c] == 0) (r, c),
].first;

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('shows a waiting state while a puzzle is dealt', (tester) async {
    final pending = Completer<VariantPuzzle>();
    await tester.pumpWidget(
      MaterialApp(home: GameScreen(maker: (_, _, _) => pending.future)),
    );
    await tester.pump();

    expect(find.text('Dealing a puzzle…'), findsOneWidget);
    pending.complete(
      makeVariant(VariantKind.jigsaw, VariantDifficulty.easy, 1),
    );
    await tester.pump();
    await tester.pump();
    expect(find.text('Dealing a puzzle…'), findsNothing);
    expect(_cell(5, 5), findsWidgets);
  });

  testWidgets('renders the shared game shell and the dealt puzzle', (
    tester,
  ) async {
    final p = _reference(VariantDifficulty.easy);
    await _pumpGame(tester);

    expect(find.byType(GameScaffold), findsOneWidget);
    expect(find.text('Jigsaw Sudoku'), findsOneWidget);
    for (var r = 0; r < 6; r++) {
      for (var c = 0; c < 6; c++) {
        final g = p.givens[r][c];
        expect(
          _label(tester, r, c),
          startsWith(
            'Row ${r + 1} column ${c + 1}, ${g == 0 ? "empty" : "$g, given"}',
          ),
        );
      }
    }
  });

  testWidgets('a chosen square takes a digit from the pad and can be erased', (
    tester,
  ) async {
    final p = _reference(VariantDifficulty.easy);
    final (r, c) = _firstOpen(p);
    await _pumpGame(tester);

    await _enter(tester, r, c, p.solution[r][c]);
    expect(_label(tester, r, c), contains(', ${p.solution[r][c]}'));
    await _enter(tester, r, c, 0);
    expect(_label(tester, r, c), contains('empty'));
  });

  testWidgets('a given square cannot be chosen', (tester) async {
    final p = _reference(VariantDifficulty.easy);
    final given = [
      for (var r = 0; r < 6; r++)
        for (var c = 0; c < 6; c++)
          if (p.givens[r][c] != 0) (r, c),
    ].first;
    await _pumpGame(tester);

    await tester.tap(_cell(given.$1, given.$2).first);
    await tester.pump();
    expect(_label(tester, given.$1, given.$2), isNot(contains('selected')));
  });

  testWidgets('a digit that breaks a rule is marked', (tester) async {
    final p = _reference(VariantDifficulty.easy);
    // An open square, and a digit already given in its row.
    for (var r = 0; r < 6; r++) {
      final inRow = [
        for (var c = 0; c < 6; c++)
          if (p.givens[r][c] != 0) p.givens[r][c],
      ];
      final open = [
        for (var c = 0; c < 6; c++)
          if (p.givens[r][c] == 0) c,
      ];
      if (inRow.isEmpty || open.isEmpty) continue;
      await _pumpGame(tester);
      await _enter(tester, r, open.first, inRow.first);
      expect(_label(tester, r, open.first), contains('breaks a rule'));
      return;
    }
    fail('no row with a given and a gap');
  });

  testWidgets('filling the answer wins and records the time', (tester) async {
    final p = _reference(VariantDifficulty.easy);
    await _pumpGame(tester);
    var first = true;
    for (var r = 0; r < 6; r++) {
      for (var c = 0; c < 6; c++) {
        if (p.givens[r][c] != 0) continue;
        await _enter(tester, r, c, p.solution[r][c]);
        if (first) {
          await tester.pump(const Duration(seconds: 3));
          first = false;
        }
      }
    }
    await tester.pumpAndSettle();

    expect(find.byType(WinBanner), findsOneWidget);
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getInt('game_83_besttime_easy'), 3);
    await tester.pump(const Duration(seconds: 2));
    expect(_pill(tester, 'TIME').value, '0:03', reason: 'the clock stops');
  });

  testWidgets('hints solve it, unrecorded', (tester) async {
    await _pumpGame(tester);
    for (var i = 0; i < 40; i++) {
      if (find.byType(WinBanner).evaluate().isNotEmpty) break;
      await tester.tap(find.text('Hint'));
      await tester.pump();
    }
    await tester.pumpAndSettle();

    expect(find.byType(WinBanner), findsOneWidget);
    expect(find.textContaining('used a hint'), findsOneWidget);
  });

  testWidgets('medium deals a 9×9', (tester) async {
    await _pumpGame(tester, difficulty: VariantDifficulty.medium);

    expect(_cell(8, 8), findsWidgets);
    expect(find.widgetWithText(OutlinedButton, '9'), findsOneWidget);
  });

  testWidgets('best times are kept per difficulty', (tester) async {
    SharedPreferences.setMockInitialValues({'game_83_besttime_easy': 95});

    await _pumpGame(tester);
    await tester.pump();

    expect(_pill(tester, 'BEST').value, '1:35');
  });

  testWidgets('a 9×9 fits a small screen', (tester) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await _pumpGame(tester, difficulty: VariantDifficulty.medium);

    expect(tester.takeException(), isNull);
  });

  testWidgets('survives disposal while dealing and loading', (tester) async {
    await tester.pumpWidget(MaterialApp(home: GameScreen(maker: _now)));
    await tester.pumpWidget(const MaterialApp(home: SizedBox()));
    await tester.pump(const Duration(seconds: 2));

    expect(tester.takeException(), isNull);
  });
}
