// Widget tests for the Killer Sudoku screen.
//
// The VariantScreen is shared with Jigsaw Sudoku and tested there (game
// 83). These tests cover what Killer adds: cages described to screen
// readers, solving, and its own best times.
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/core/design/design.dart';
import 'package:gamez/games/game_85_killer_sudoku/game_screen.dart';
import 'package:gamez/games/game_85_killer_sudoku/logic.dart';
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

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('renders the shared game shell', (tester) async {
    await _pumpGame(tester);

    expect(find.byType(GameScaffold), findsOneWidget);
    expect(find.text('Killer Sudoku'), findsOneWidget);
  });

  testWidgets('every square says which cage it is in', (tester) async {
    await _pumpGame(tester);
    final labels = tester
        .widgetList<Semantics>(find.byType(Semantics))
        .map((w) => w.properties.label ?? '')
        .where((l) => l.startsWith('Row '))
        .toList();

    expect(labels.length, 36);
    expect(labels.every((l) => l.contains('in a cage of')), isTrue);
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
    expect(prefs.getInt('game_85_besttime_easy'), isNull);
  });

  testWidgets('best times are its own', (tester) async {
    SharedPreferences.setMockInitialValues({'game_85_besttime_hard': 600});

    await _pumpGame(tester, difficulty: VariantDifficulty.hard);
    await tester.pump();

    final pill = tester.widget<ScorePill>(
      find.byWidgetPredicate(
        (w) => w is ScorePill && w.label.toUpperCase().contains('BEST'),
      ),
    );
    expect(pill.value, '10:00');
  });

  testWidgets('a 9×9 fits a small screen', (tester) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await _pumpGame(tester, difficulty: VariantDifficulty.medium);

    expect(tester.takeException(), isNull);
  });
}
