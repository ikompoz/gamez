// Widget tests for the Ball Sort screen.
//
// The shipped screen poured whole runs, exactly like Color Sort. The
// shared SortScreen is tested with game 71; these tests cover what Ball
// Sort adds: one ball per move through the UI, its difficulties, and its
// own best scores.
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/core/design/design.dart';
import 'package:gamez/games/game_73_ball_sort/game_screen.dart';
import 'package:gamez/games/game_73_ball_sort/logic.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> _pumpGame(
  WidgetTester tester, {
  int seed = 1,
  int difficulty = 0,
}) async {
  await tester.pumpWidget(
    MaterialApp(
      home: GameScreen(
        key: ValueKey('$seed/$difficulty'),
        random: Random(seed),
        difficulty: difficulty,
      ),
    ),
  );
  await tester.pump();
}

SortGame _reference({int seed = 1, int difficulty = 0}) =>
    SortGame(kBallSortLevels[difficulty].config, random: Random(seed));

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

int _units(WidgetTester tester, int i) {
  final label = _tubeLabels(
    tester,
  ).firstWhere((l) => l.startsWith('Tube ${i + 1} of'));
  if (label.contains('empty')) return 0;
  return label.split('bottom to top: ').last.split(',').length;
}

Future<void> _move(WidgetTester tester, int from, int to) async {
  await tester.tap(_tube(from).first);
  await tester.pump();
  await tester.tap(_tube(to).first);
  await tester.pump();
}

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('renders the shared game shell', (tester) async {
    await _pumpGame(tester);

    expect(find.byType(GameScaffold), findsOneWidget);
    expect(find.text('Ball Sort'), findsOneWidget);
  });

  testWidgets('a move carries one ball even off a run', (tester) async {
    // Find a tube whose top two balls match and a place to put one.
    for (var seed = 1; seed < 40; seed++) {
      final reference = _reference(seed: seed);
      for (var a = 0; a < reference.tubeCount; a++) {
        final t = reference.tube(a);
        if (t.length < 2 || t[t.length - 1] != t[t.length - 2]) continue;
        final to = reference.tubeCount - 1; // an empty spare
        await _pumpGame(tester, seed: seed);
        final before = _units(tester, a);

        await _move(tester, a, to);

        expect(_units(tester, a), before - 1, reason: 'one ball left');
        expect(_units(tester, to), 1);
        return;
      }
    }
    fail('no tube topped by a run');
  });

  testWidgets('each difficulty deals its own size', (tester) async {
    for (final (difficulty, tubes) in [(0, 6), (1, 9), (2, 8)]) {
      await _pumpGame(tester, difficulty: difficulty);
      expect(
        _tubeLabels(tester).length,
        tubes,
        reason: kBallSortLevels[difficulty].label,
      );
    }
  });

  testWidgets('sorting the balls wins and records the moves', (tester) async {
    final plan = _reference().solve()!;
    await _pumpGame(tester);
    for (final (a, b) in plan) {
      await _move(tester, a, b);
    }
    await tester.pumpAndSettle();

    expect(find.byType(WinBanner), findsOneWidget);
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getInt('game_73_bestscore_easy'), plan.length);
  });

  testWidgets('bests are kept per difficulty', (tester) async {
    SharedPreferences.setMockInitialValues({'game_73_bestscore_medium': 44});

    await _pumpGame(tester, difficulty: 1);
    await tester.pump();

    final pill = tester.widget<ScorePill>(
      find.byWidgetPredicate(
        (w) => w is ScorePill && w.label.toUpperCase().contains('BEST'),
      ),
    );
    expect(pill.value, '44');
  });

  testWidgets('fits a small screen at every difficulty', (tester) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    for (var d = 0; d < 3; d++) {
      await _pumpGame(tester, difficulty: d);
      expect(tester.takeException(), isNull);
    }
  });

  testWidgets('survives disposal while loading the bests', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: GameScreen()));
    await tester.pumpWidget(const MaterialApp(home: SizedBox()));
    await tester.pump();

    expect(tester.takeException(), isNull);
  });
}
