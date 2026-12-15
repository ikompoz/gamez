// Widget tests for the Number Cross screen.
//
// The shipped screen's three puzzles had no answers and it never checked
// for repeats. These tests cover crossing and circling, sums shown live,
// repeats flagged only once settled, solving to a best, and hints.
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/core/design/design.dart';
import 'package:gamez/games/game_82_number_cross/game_screen.dart';
import 'package:gamez/games/game_82_number_cross/logic.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> _pumpGame(
  WidgetTester tester, {
  int seed = 4,
  Difficulty difficulty = Difficulty.easy,
}) async {
  await tester.pumpWidget(
    MaterialApp(
      home: GameScreen(
        key: ValueKey('$seed$difficulty'),
        random: Random(seed),
        difficulty: difficulty,
      ),
    ),
  );
  await tester.pump();
}

Finder _cell(int r, int c) => find.byWidgetPredicate(
  (w) =>
      w is Semantics &&
      (w.properties.label ?? '').startsWith('Row ${r + 1}, column ${c + 1},'),
);

String _label(WidgetTester tester, int r, int c) =>
    tester.widgetList<Semantics>(_cell(r, c)).first.properties.label!;

String _clue(WidgetTester tester, String what) => tester
    .widgetList<Semantics>(
      find.byWidgetPredicate(
        (w) =>
            w is Semantics &&
            (w.properties.label ?? '').startsWith('$what, target'),
      ),
    )
    .first
    .properties
    .label!;

ScorePill _pill(WidgetTester tester, String label) => tester.widget<ScorePill>(
  find.byWidgetPredicate(
    (w) => w is ScorePill && w.label.toUpperCase().contains(label),
  ),
);

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('renders the shared game shell', (tester) async {
    await _pumpGame(tester);

    expect(find.byType(GameScaffold), findsOneWidget);
    expect(find.text('Number Cross'), findsOneWidget);
  });

  testWidgets('shows each row and column with its target and sum', (
    tester,
  ) async {
    final ref = NumberCrossGame(random: Random(4));
    await _pumpGame(tester);

    expect(
      _clue(tester, 'Row 1'),
      'Row 1, target ${ref.rowTarget(0)}, now ${ref.rowSum(0)}',
    );
    expect(
      _clue(tester, 'Column 5'),
      'Column 5, target ${ref.colTarget(4)}, now ${ref.colSum(4)}',
    );
  });

  testWidgets('a tap crosses out and the sums follow', (tester) async {
    final ref = NumberCrossGame(random: Random(4));
    await _pumpGame(tester);

    await tester.tap(_cell(0, 0).first);
    await tester.pump();

    expect(_label(tester, 0, 0), contains('crossed out'));
    expect(
      _clue(tester, 'Row 1'),
      endsWith('now ${ref.rowSum(0) - ref.numberAt(0, 0)}'),
    );
    expect(_pill(tester, 'MOVES').value, '1');
  });

  testWidgets('a long-press circles a number', (tester) async {
    await _pumpGame(tester);

    await tester.longPress(_cell(1, 1).first);
    await tester.pump();

    expect(_label(tester, 1, 1), contains('circled'));
  });

  testWidgets('an untouched board flags nothing', (tester) async {
    // Repeats are part of every deal; they are work, not mistakes.
    await _pumpGame(tester, difficulty: Difficulty.hard);
    final labels = tester
        .widgetList<Semantics>(find.byType(Semantics))
        .map((w) => w.properties.label ?? '')
        .where((l) => l.startsWith('Row ') && l.contains('column'));

    expect(labels.where((l) => l.contains('repeats')), isEmpty);
  });

  testWidgets('crossing out the answer wins and records the moves', (
    tester,
  ) async {
    final ref = NumberCrossGame(random: Random(4));
    await _pumpGame(tester);
    for (var r = 0; r < ref.size; r++) {
      for (var c = 0; c < ref.size; c++) {
        if (!ref.answerKeeps(r, c)) {
          await tester.tap(_cell(r, c).first);
          await tester.pump();
        }
      }
    }
    await tester.pumpAndSettle();

    expect(find.byType(WinBanner), findsOneWidget);
    final prefs = await SharedPreferences.getInstance();
    expect(
      prefs.getInt('game_82_bestscore_easy'),
      int.parse(_pill(tester, 'MOVES').value),
    );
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

  testWidgets('each size has its own best', (tester) async {
    SharedPreferences.setMockInitialValues({'game_82_bestscore_hard': 30});

    await _pumpGame(tester, difficulty: Difficulty.hard);
    await tester.pump();

    expect(_pill(tester, 'BEST').value, '30');
    expect(_cell(6, 6), findsWidgets);
  });

  testWidgets('fits a small screen at every size', (tester) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    for (final d in Difficulty.values) {
      await _pumpGame(tester, difficulty: d);
      expect(tester.takeException(), isNull);
    }
  });

  testWidgets('survives disposal while loading the best', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: GameScreen()));
    await tester.pumpWidget(const MaterialApp(home: SizedBox()));
    await tester.pump();

    expect(tester.takeException(), isNull);
  });
}
