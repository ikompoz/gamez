// Widget tests for the Water Sort screen.
//
// Pouring, undo, hints and dead-end detection come from the SortScreen
// shared with Color Sort and are tested there (game 71). These tests
// cover what Water Sort adds: a ladder of fixed levels from six colours
// to twelve, stepped with arrows, with a best score and a solved mark per
// level.
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/core/design/design.dart';
import 'package:gamez/games/game_72_water_sort/game_screen.dart';
import 'package:gamez/games/game_72_water_sort/logic.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> _pumpGame(WidgetTester tester, {int level = 0}) async {
  await tester.pumpWidget(
    MaterialApp(
      home: GameScreen(key: ValueKey(level), level: level),
    ),
  );
  await tester.pump();
}

SortGame _reference(int level) {
  final l = kWaterSortLevels[level];
  return SortGame(l.config, random: Random(l.seed));
}

List<String> _tubeLabels(WidgetTester tester) => tester
    .widgetList<Semantics>(find.byType(Semantics))
    .map((w) => w.properties.label)
    .whereType<String>()
    .where((l) => l.startsWith('Tube '))
    .toList();

Finder _tube(int i) => find.byWidgetPredicate(
  (w) =>
      w is Semantics &&
      (w.properties.label ?? '').startsWith('Tube ${i + 1} of'),
);

ScorePill _pill(WidgetTester tester, String label) => tester.widget<ScorePill>(
  find.byWidgetPredicate(
    (w) => w is ScorePill && w.label.toUpperCase().contains(label),
  ),
);

Future<void> _solve(WidgetTester tester, int level) async {
  for (final (a, b) in _reference(level).solve()!) {
    await tester.tap(_tube(a).first);
    await tester.pump();
    await tester.tap(_tube(b).first);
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
    expect(find.text('Water Sort'), findsOneWidget);
  });

  testWidgets('opens on level 1 with six colours and two spares', (
    tester,
  ) async {
    // The shipped screen had five colours and no levels.
    await _pumpGame(tester);

    expect(find.text('Level 1'), findsOneWidget);
    expect(_tubeLabels(tester).length, 8);
    expect(_pill(tester, 'SOLVED').value, '0/28');
  });

  testWidgets('the arrows step through the ladder', (tester) async {
    await _pumpGame(tester);
    expect(
      tester
          .widget<IconButton>(
            find.widgetWithIcon(IconButton, Icons.chevron_left),
          )
          .onPressed,
      isNull,
    );

    await tester.tap(find.byTooltip('Next level'));
    await tester.pump();
    expect(find.text('Level 2'), findsOneWidget);

    await tester.tap(find.byTooltip('Previous level'));
    await tester.pump();
    expect(find.text('Level 1'), findsOneWidget);
  });

  testWidgets('the last level has twelve colours', (tester) async {
    await _pumpGame(tester, level: 27);

    expect(find.text('Level 28'), findsOneWidget);
    expect(_tubeLabels(tester).length, 14);
  });

  testWidgets('a level is the same puzzle when you come back to it', (
    tester,
  ) async {
    await _pumpGame(tester);
    final first = _tubeLabels(tester);

    await tester.tap(find.byTooltip('Next level'));
    await tester.pump();
    await tester.tap(find.byTooltip('Previous level'));
    await tester.pump();

    expect(_tubeLabels(tester), first);
  });

  testWidgets('solving a level records it and offers the next', (tester) async {
    await _pumpGame(tester);
    await _solve(tester, 0);

    expect(find.byType(WinBanner), findsOneWidget);
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getInt('game_72_bestscore_1'), _reference(0).solve()!.length);
    expect(_pill(tester, 'SOLVED').value, '1/28');

    await tester.tap(find.text('Next Level'));
    await tester.pumpAndSettle();
    expect(find.text('Level 2'), findsOneWidget);
    expect(find.byType(WinBanner), findsNothing);
  });

  testWidgets('stored bests show per level, with a solved mark', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({
      'game_72_bestscore_1': 21,
      'game_72_bestscore_5': 40,
    });

    await _pumpGame(tester);
    await tester.pump();

    expect(_pill(tester, 'BEST').value, '21');
    expect(_pill(tester, 'SOLVED').value, '2/28');
    expect(find.byIcon(Icons.check_circle), findsOneWidget);

    await tester.tap(find.byTooltip('Next level'));
    await tester.pump();
    expect(_pill(tester, 'BEST').value, '—');
  });

  testWidgets('the top level fits a small screen', (tester) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await _pumpGame(tester, level: 27);

    expect(tester.takeException(), isNull);
    for (var i = 0; i < 14; i++) {
      final rect = tester.getRect(_tube(i).first);
      expect(rect.right, lessThanOrEqualTo(320));
      expect(rect.bottom, lessThanOrEqualTo(568));
    }
  });

  testWidgets('survives disposal while loading the bests', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: GameScreen()));
    await tester.pumpWidget(const MaterialApp(home: SizedBox()));
    await tester.pump();

    expect(tester.takeException(), isNull);
  });
}
