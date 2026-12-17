// Widget tests for the Hi-Q screen.
//
// Jumping, undo, hints and the end of the game come from the PegScreen
// shared with Peg Solitaire and are tested there (game 74). These tests
// cover what Hi-Q adds: the diamond board, a ladder of patterns stepped
// with arrows, each finishing in the centre, and a best per pattern.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/core/design/design.dart';
import 'package:gamez/games/game_75_hi_q/game_screen.dart';
import 'package:gamez/games/game_75_hi_q/logic.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> _pumpGame(WidgetTester tester, {int pattern = 0}) async {
  await tester.pumpWidget(
    MaterialApp(
      home: GameScreen(key: ValueKey(pattern), pattern: pattern),
    ),
  );
  await tester.pump();
}

List<String> _labels(WidgetTester tester) => tester
    .widgetList<Semantics>(find.byType(Semantics))
    .map((w) => w.properties.label)
    .whereType<String>()
    .where((l) => l.startsWith('Row '))
    .toList();

Finder _hole(int r, int c) => find.byWidgetPredicate(
  (w) =>
      w is Semantics &&
      (w.properties.label ?? '').startsWith('Row ${r + 1}, column ${c + 1},'),
);

ScorePill _pill(WidgetTester tester, String label) => tester.widget<ScorePill>(
  find.byWidgetPredicate(
    (w) => w is ScorePill && w.label.toUpperCase().contains(label),
  ),
);

Future<void> _solve(WidgetTester tester, int pattern) async {
  for (final j in PegGame(kHiQPatterns[pattern]).solve()!) {
    await tester.tap(_hole(j.$1.$1, j.$1.$2).first);
    await tester.pump();
    await tester.tap(_hole(j.$3.$1, j.$3.$2).first);
    await tester.pump();
  }
  await tester.pumpAndSettle();
}

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('renders the shared game shell', (tester) async {
    await _pumpGame(tester);

    expect(find.byType(GameScaffold), findsOneWidget);
    expect(find.text('Diamond Pegs'), findsOneWidget);
  });

  testWidgets('plays on the 41-hole diamond, finishing in the centre', (
    tester,
  ) async {
    // The shipped board was the 37-hole French board, with an impossible
    // goal.
    await _pumpGame(tester);

    expect(_labels(tester).length, 41);
    expect(
      _labels(tester).where((l) => l.contains('finish hole')).single,
      startsWith('Row 5, column 5,'),
    );
  });

  testWidgets('opens on the first pattern', (tester) async {
    await _pumpGame(tester);

    expect(find.text('1. Cross'), findsOneWidget);
    expect(_pill(tester, 'PEGS').value, '6');
    expect(_pill(tester, 'SOLVED').value, '0/13');
  });

  testWidgets('the arrows step through the patterns', (tester) async {
    await _pumpGame(tester);

    await tester.tap(find.byTooltip('Next pattern'));
    await tester.pump();
    expect(find.text('2. Low Cross'), findsOneWidget);

    await tester.tap(find.byTooltip('Previous pattern'));
    await tester.pump();
    expect(find.text('1. Cross'), findsOneWidget);
  });

  testWidgets('solving a pattern records it and offers the next', (
    tester,
  ) async {
    await _pumpGame(tester);
    await _solve(tester, 0);

    final banner = tester.widget<WinBanner>(find.byType(WinBanner));
    expect(banner.outcome, GameOutcome.won);
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getInt('game_75_bestscore_1'), 1);
    expect(_pill(tester, 'SOLVED').value, '1/13');

    await tester.tap(find.text('Next Pattern'));
    await tester.pumpAndSettle();
    expect(find.text('2. Low Cross'), findsOneWidget);
    expect(find.byType(WinBanner), findsNothing);
  });

  testWidgets('bests are kept per pattern', (tester) async {
    SharedPreferences.setMockInitialValues({
      'game_75_bestscore_1': 1,
      'game_75_bestscore_2': 3,
    });

    await _pumpGame(tester, pattern: 1);
    await tester.pump();

    expect(_pill(tester, 'BEST').value, '3 left');
    expect(_pill(tester, 'SOLVED').value, '1/13');
  });

  testWidgets('the largest pattern fits a small screen', (tester) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await _pumpGame(tester, pattern: kHiQPatterns.length - 1);

    expect(tester.takeException(), isNull);
    expect(_pill(tester, 'PEGS').value, '25');
  });

  testWidgets('survives disposal while loading the bests', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: GameScreen()));
    await tester.pumpWidget(const MaterialApp(home: SizedBox()));
    await tester.pump();

    expect(tester.takeException(), isNull);
  });
}
