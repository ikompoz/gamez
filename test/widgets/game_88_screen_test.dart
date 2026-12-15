// Widget tests for the Map Coloring screen.
//
// The shipped screen drew dots and lines, not a map, and counted wins.
// These tests cover painting countries, clearing, the locked givens,
// clashes, hints, the difficulties and the best time.
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/core/design/design.dart';
import 'package:gamez/games/game_88_map_coloring/game_screen.dart';
import 'package:gamez/games/game_88_map_coloring/logic.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _seed = 5;

Future<void> _pumpGame(
  WidgetTester tester, {
  MapDifficulty difficulty = MapDifficulty.easy,
  Object key = 'game',
}) async {
  await tester.pumpWidget(
    MaterialApp(
      home: GameScreen(
        key: ValueKey(key),
        difficulty: difficulty,
        random: Random(_seed),
      ),
    ),
  );
  await tester.pump();
}

/// The map the screen deals first with [_seed].
MapPuzzle _dealt(MapDifficulty d) => makeMap(d, Random(_seed).nextInt(1 << 30));

Finder _country(int i) => find.byWidgetPredicate(
  (w) =>
      w is Semantics &&
      (w.properties.label ?? '').startsWith('Country ${i + 1},'),
);

String _label(WidgetTester tester, int i) =>
    tester.widget<Semantics>(_country(i)).properties.label!;

Future<void> _tapCountry(WidgetTester tester, int i) async {
  await tester.tapAt(tester.getCenter(_country(i)));
  await tester.pump();
}

Future<void> _brush(WidgetTester tester, String name) async {
  await tester.tap(find.bySemanticsLabel(name));
  await tester.pump();
}

ScorePill _pill(WidgetTester tester, String label) => tester.widget<ScorePill>(
  find.byWidgetPredicate(
    (w) => w is ScorePill && w.label.toUpperCase().contains(label),
  ),
);

const _names = ['Blue', 'Amber', 'Green', 'Red'];

Future<void> _colourAll(WidgetTester tester, MapPuzzle p) async {
  for (var i = 0; i < p.count; i++) {
    if (p.givens.containsKey(i)) continue;
    await _brush(tester, 'Paint ${_names[p.solution[i]]}');
    await _tapCountry(tester, i);
  }
}

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('renders the shared game shell', (tester) async {
    await _pumpGame(tester);

    expect(find.byType(GameScaffold), findsOneWidget);
    expect(find.text('Map Coloring'), findsOneWidget);
  });

  testWidgets('draws a map of countries with its givens', (tester) async {
    await _pumpGame(tester);
    final p = _dealt(MapDifficulty.easy);

    for (var i = 0; i < p.count; i++) {
      expect(_country(i), findsOneWidget);
    }
    final g = p.givens.keys.first;
    expect(_label(tester, g), contains('given'));
    expect(_label(tester, g), contains(_names[p.givens[g]!]));
    expect(_pill(tester, 'LEFT').value, '${p.count - p.givens.length}');
  });

  testWidgets('tapping a country paints it; again clears it', (tester) async {
    await _pumpGame(tester);
    final p = _dealt(MapDifficulty.easy);
    final free = [
      for (var i = 0; i < p.count; i++)
        if (!p.givens.containsKey(i)) i,
    ];

    await _brush(tester, 'Paint Green');
    await _tapCountry(tester, free.first);
    expect(_label(tester, free.first), contains('Green'));

    await _tapCountry(tester, free.first);
    expect(_label(tester, free.first), contains('uncoloured'));
  });

  testWidgets('any square of a country paints the whole country', (
    tester,
  ) async {
    await _pumpGame(tester);
    final p = _dealt(MapDifficulty.easy);
    final i = [
      for (var i = 0; i < p.count; i++)
        if (!p.givens.containsKey(i)) i,
    ].first;
    final square = p.squares[i].firstWhere((s) => s != p.anchors[i]);
    final anchor = tester.getRect(_country(i));
    final cell = anchor.width;
    final origin =
        anchor.topLeft - Offset(p.anchors[i].$2 * cell, p.anchors[i].$1 * cell);

    await _brush(tester, 'Paint Amber');
    await tester.tapAt(
      origin + Offset((square.$2 + 0.5) * cell, (square.$1 + 0.5) * cell),
    );
    await tester.pump();

    expect(_label(tester, i), contains('Amber'));
  });

  testWidgets('the eraser clears a country', (tester) async {
    await _pumpGame(tester);
    final p = _dealt(MapDifficulty.easy);
    final i = [
      for (var i = 0; i < p.count; i++)
        if (!p.givens.containsKey(i)) i,
    ].first;

    await _brush(tester, 'Paint Red');
    await _tapCountry(tester, i);
    await _brush(tester, 'Eraser');
    await _tapCountry(tester, i);

    expect(_label(tester, i), contains('uncoloured'));
  });

  testWidgets('givens cannot be repainted', (tester) async {
    await _pumpGame(tester);
    final p = _dealt(MapDifficulty.easy);
    final g = p.givens.keys.first;
    final other = (p.givens[g]! + 1) % kColours;

    await _brush(tester, 'Paint ${_names[other]}');
    await _tapCountry(tester, g);

    expect(_label(tester, g), contains(_names[p.givens[g]!]));
  });

  testWidgets('neighbours in one colour are flagged', (tester) async {
    await _pumpGame(tester);
    final p = _dealt(MapDifficulty.easy);
    final g = p.givens.keys.first;
    final n = p.neighbours[g].firstWhere((j) => !p.givens.containsKey(j));

    await _brush(tester, 'Paint ${_names[p.givens[g]!]}');
    await _tapCountry(tester, n);

    expect(_label(tester, n), contains('same colour as a neighbour'));
    expect(find.textContaining('clash with a neighbour'), findsOneWidget);
  });

  testWidgets('colouring the whole map wins and records the time', (
    tester,
  ) async {
    await _pumpGame(tester);
    final p = _dealt(MapDifficulty.easy);

    await _colourAll(tester, p);
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.byType(WinBanner), findsOneWidget);
    expect(_pill(tester, 'LEFT').value, '0');
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getInt('game_88_besttime_easy'), isNotNull);
  });

  testWidgets('a hint colours a country but the time is not recorded', (
    tester,
  ) async {
    await _pumpGame(tester);
    final p = _dealt(MapDifficulty.easy);
    final before = p.count - p.givens.length;

    await tester.tap(find.byTooltip('Hint'));
    await tester.pump();
    expect(_pill(tester, 'LEFT').value, '${before - 1}');

    for (var k = 1; k < before; k++) {
      await tester.tap(find.byTooltip('Hint'));
      await tester.pump();
    }
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.byType(WinBanner), findsOneWidget);
    expect(find.textContaining('you used a hint'), findsOneWidget);
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getInt('game_88_besttime_easy'), isNull);
  });

  testWidgets('the best time per difficulty is shown', (tester) async {
    SharedPreferences.setMockInitialValues({
      'game_88_besttime_easy': 75,
      'game_88_besttime_hard': 200,
    });
    await _pumpGame(tester);
    await tester.pump();

    expect(_pill(tester, 'BEST').value, '1:15');

    await tester.tap(find.text('Hard'));
    await tester.pump();
    expect(_pill(tester, 'BEST').value, '3:20');
  });

  testWidgets('the clock runs once the first country is coloured', (
    tester,
  ) async {
    await _pumpGame(tester);
    final p = _dealt(MapDifficulty.easy);
    await tester.pump(const Duration(seconds: 3));
    expect(_pill(tester, 'TIME').value, '0:00');

    final i = [
      for (var i = 0; i < p.count; i++)
        if (!p.givens.containsKey(i)) i,
    ].first;
    await _tapCountry(tester, i);
    await tester.pump(const Duration(seconds: 3));

    expect(_pill(tester, 'TIME').value, '0:03');
  });

  testWidgets('switching difficulty deals a bigger map', (tester) async {
    await _pumpGame(tester);

    await tester.tap(find.text('Hard'));
    await tester.pump();

    expect(_country(MapDifficulty.hard.regions - 1), findsOneWidget);
  });

  testWidgets('clearing my colours keeps the givens', (tester) async {
    await _pumpGame(tester);
    final p = _dealt(MapDifficulty.easy);
    final i = [
      for (var i = 0; i < p.count; i++)
        if (!p.givens.containsKey(i)) i,
    ].first;

    await _tapCountry(tester, i);
    await tester.tap(find.byTooltip('Clear my colours'));
    await tester.pump();

    expect(_label(tester, i), contains('uncoloured'));
    expect(_pill(tester, 'LEFT').value, '${p.count - p.givens.length}');
  });

  testWidgets('fits a small phone', (tester) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await _pumpGame(tester, difficulty: MapDifficulty.hard);

    expect(tester.takeException(), isNull);
    expect(find.byTooltip('Hint'), findsOneWidget);
    expect(tester.getRect(find.byTooltip('Hint')).bottom, lessThan(568));
  });
}
