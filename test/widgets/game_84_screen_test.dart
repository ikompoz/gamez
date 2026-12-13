// Widget tests for the Arrow Sudoku screen.
//
// The VariantScreen is shared with Jigsaw Sudoku and tested there (game
// 83). These tests cover what Arrow Sudoku adds: arrows described to
// screen readers, solving, and its own best times.
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/core/design/design.dart';
import 'package:gamez/games/game_84_arrow_sudoku/game_screen.dart';
import 'package:gamez/games/game_84_arrow_sudoku/logic.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<VariantPuzzle> _now(VariantKind k, VariantDifficulty d, int s) async =>
    makeVariant(k, d, s);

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

List<String> _labels(WidgetTester tester) => tester
    .widgetList<Semantics>(find.byType(Semantics))
    .map((w) => w.properties.label ?? '')
    .where((l) => l.startsWith('Row '))
    .toList();

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('renders the shared game shell', (tester) async {
    await _pumpGame(tester);

    expect(find.byType(GameScaffold), findsOneWidget);
    expect(find.text('Arrow Sudoku'), findsOneWidget);
  });

  testWidgets('arrows are described, not only drawn', (tester) async {
    final p = makeVariant(
      VariantKind.arrow,
      VariantDifficulty.easy,
      Random(1).nextInt(1 << 30),
    );
    await _pumpGame(tester);
    final labels = _labels(tester);

    expect(
      labels.where((l) => l.contains('circle of an arrow')).length,
      p.rules.arrows.length,
    );
    expect(
      labels.where((l) => l.contains('on an arrow')).length,
      p.rules.arrows.fold(0, (a, x) => a + x.shaft.length),
    );
  });

  testWidgets('hints solve it, and the time is not recorded', (tester) async {
    await _pumpGame(tester);
    for (var i = 0; i < 40; i++) {
      if (find.byType(WinBanner).evaluate().isNotEmpty) break;
      await tester.tap(find.text('Hint'));
      await tester.pump();
    }
    await tester.pumpAndSettle();

    expect(find.byType(WinBanner), findsOneWidget);
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getInt('game_84_besttime_easy'), isNull);
  });

  testWidgets('best times are its own', (tester) async {
    SharedPreferences.setMockInitialValues({
      'game_84_besttime_easy': 61,
      'game_83_besttime_easy': 5,
    });

    await _pumpGame(tester);
    await tester.pump();

    final pill = tester.widget<ScorePill>(
      find.byWidgetPredicate(
        (w) => w is ScorePill && w.label.toUpperCase().contains('BEST'),
      ),
    );
    expect(pill.value, '1:01');
  });

  testWidgets('a 9×9 fits a small screen', (tester) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await _pumpGame(tester, difficulty: VariantDifficulty.medium);

    expect(tester.takeException(), isNull);
  });
}
