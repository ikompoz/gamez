// Widget tests for the Unblock Me screen.
//
// Sliding, undo, hints and par come from the TrafficScreen shared with
// Rush Hour and are tested there (game 76). These tests cover what Unblock
// Me adds: thirty levels of wooden blocks, and its own best scores.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/core/design/design.dart';
import 'package:gamez/games/game_77_unblock_me/game_screen.dart';
import 'package:gamez/games/game_77_unblock_me/logic.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> _pumpGame(WidgetTester tester, {int level = 0}) async {
  await tester.pumpWidget(
    MaterialApp(
      home: GameScreen(key: ValueKey(level), level: level),
    ),
  );
  await tester.pump();
}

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
    expect(find.text('Block Escape'), findsOneWidget);
  });

  testWidgets('offers thirty levels', (tester) async {
    // The shipped screen had two, both illegal from the start.
    await _pumpGame(tester, level: 29);

    expect(find.text('Level 30'), findsOneWidget);
    expect(_pill(tester, 'SOLVED').value, '0/30');
    expect(_pill(tester, 'PAR').value, '${kUnblockLevels[29].$1}');
  });

  testWidgets('hints solve the first level in par', (tester) async {
    await _pumpGame(tester);
    for (var i = 0; i < kUnblockLevels[0].$1; i++) {
      await tester.tap(find.text('Hint'));
      await tester.pump();
    }
    await tester.pumpAndSettle();

    expect(find.byType(WinBanner), findsOneWidget);
    expect(_pill(tester, 'MOVES').value, '${kUnblockLevels[0].$1}');
  });

  testWidgets('bests are its own', (tester) async {
    SharedPreferences.setMockInitialValues({
      'game_77_bestscore_1': 4,
      'game_76_bestscore_1': 99,
    });

    await _pumpGame(tester);
    await tester.pump();

    expect(_pill(tester, 'BEST').value, '4');
  });

  testWidgets('fits a small screen', (tester) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await _pumpGame(tester, level: 29);

    expect(tester.takeException(), isNull);
  });

  testWidgets('survives disposal while loading the bests', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: GameScreen()));
    await tester.pumpWidget(const MaterialApp(home: SizedBox()));
    await tester.pump();

    expect(tester.takeException(), isNull);
  });
}
