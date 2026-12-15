// Widget tests for the Triples screen.
//
// The shipped screen let the table grow for good once extra cards were
// dealt, and counted wins. These tests cover picking cards, finds and
// misses with their reason, hints, the end of the deck and the best time.
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/core/design/design.dart';
import 'package:gamez/games/game_90_set_game/game_screen.dart';
import 'package:gamez/games/game_90_set_game/logic.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _seed = 5;
final _en = lookupAppLocalizations(const Locale('en'));

Future<void> _pumpGame(WidgetTester tester) async {
  await tester.pumpWidget(MaterialApp(home: GameScreen(random: Random(_seed))));
  await tester.pump();
}

Finder _card(int i) => find.byWidgetPredicate(
  (w) =>
      w is Semantics && (w.properties.label ?? '').startsWith('Card ${i + 1},'),
);

String _label(WidgetTester tester, int i) =>
    tester.widget<Semantics>(_card(i)).properties.label!;

/// The cards on the table, read back from the screen.
List<TripleCard> _table(WidgetTester tester) {
  final words = {for (var c = 0; c < 81; c++) describeCard(_en, c): c};
  final out = <TripleCard>[];
  for (var i = 0; ; i++) {
    if (_card(i).evaluate().isEmpty) return out;
    final label = _label(tester, i);
    final text = label
        .substring('Card ${i + 1}, '.length)
        .replaceAll(', picked', '');
    out.add(words[text]!);
  }
}

Future<void> _tapCard(WidgetTester tester, int i) async {
  await tester.tap(_card(i));
  await tester.pump();
}

ScorePill _pill(WidgetTester tester, String label) => tester.widget<ScorePill>(
  find.byWidgetPredicate(
    (w) => w is ScorePill && w.label.toUpperCase().contains(label),
  ),
);

Future<void> _findOne(WidgetTester tester) async {
  final (i, j, k) = triplesIn(_table(tester)).first;
  await _tapCard(tester, i);
  await _tapCard(tester, j);
  await _tapCard(tester, k);
}

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('renders the shared game shell', (tester) async {
    await _pumpGame(tester);

    expect(find.byType(GameScaffold), findsOneWidget);
    expect(find.text('Triples'), findsOneWidget);
  });

  testWidgets('deals at least twelve cards with a triple among them', (
    tester,
  ) async {
    await _pumpGame(tester);
    final table = _table(tester);

    expect(table.length, greaterThanOrEqualTo(12));
    expect(triplesIn(table), isNotEmpty);
    expect(find.textContaining('Deck: ${81 - table.length}'), findsOneWidget);
  });

  testWidgets('cards read out their four features', (tester) async {
    await _pumpGame(tester);

    expect(
      _label(tester, 0),
      matches(
        RegExp(
          r'^Card 1, [123] (circle|triangle|square)s?, '
          r'(blue|amber|pink), (solid|striped|outlined)$',
        ),
      ),
    );
  });

  testWidgets('tapping picks a card; tapping again unpicks it', (tester) async {
    await _pumpGame(tester);

    await _tapCard(tester, 2);
    expect(_label(tester, 2), endsWith('picked'));
    await _tapCard(tester, 2);
    expect(_label(tester, 2), isNot(endsWith('picked')));
  });

  testWidgets('a triple is counted and replaced', (tester) async {
    await _pumpGame(tester);
    final before = _table(tester);

    await _findOne(tester);

    expect(_pill(tester, 'FOUND').value, '1');
    expect(find.text('Triple!'), findsOneWidget);
    expect(_table(tester), isNot(before));
    expect(find.textContaining('Deck: ${81 - before.length - 3}'), findsOne);
  });

  testWidgets('a miss says which feature breaks it', (tester) async {
    await _pumpGame(tester);
    final table = _table(tester);
    late (int, int, int) miss;
    outer:
    for (var i = 0; i < table.length; i++) {
      for (var j = i + 1; j < table.length; j++) {
        for (var k = j + 1; k < table.length; k++) {
          if (brokenFeatures(table[i], table[j], table[k]).length == 1) {
            miss = (i, j, k);
            break outer;
          }
        }
      }
    }
    final broken = brokenFeatures(
      table[miss.$1],
      table[miss.$2],
      table[miss.$3],
    ).single;

    await _tapCard(tester, miss.$1);
    await _tapCard(tester, miss.$2);
    await _tapCard(tester, miss.$3);

    expect(
      find.textContaining(
        'neither all the same nor all different: ${broken.name}.',
      ),
      findsOneWidget,
    );
    expect(find.textContaining('Misses: 1'), findsOneWidget);
    expect(_table(tester), table);
  });

  testWidgets('a hint picks two cards of a triple', (tester) async {
    await _pumpGame(tester);

    await tester.tap(find.text('Hint'));
    await tester.pump();

    final table = _table(tester);
    final picked = [
      for (var i = 0; i < table.length; i++)
        if (_label(tester, i).endsWith('picked')) i,
    ];
    expect(picked.length, 2);
    final third = completeTriple(table[picked[0]], table[picked[1]]);
    expect(table, contains(third));
    expect(find.textContaining('find the third'), findsOneWidget);
  });

  testWidgets('clearing the deck wins and records the time', (tester) async {
    await _pumpGame(tester);
    await tester.pump(const Duration(seconds: 2));

    while (triplesIn(_table(tester)).isNotEmpty) {
      await _findOne(tester);
    }
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.byType(WinBanner), findsOneWidget);
    expect(find.textContaining('Deck: 0'), findsOneWidget);
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getInt('game_90_besttime'), 2);
    expect(_pill(tester, 'BEST').value, '0:02');
  });

  testWidgets('after a hint the time is not recorded', (tester) async {
    await _pumpGame(tester);

    await tester.tap(find.text('Hint'));
    await tester.pump();
    // Finish the hinted triple: tap the card that completes the two picked.
    final table = _table(tester);
    final picked = [
      for (var i = 0; i < table.length; i++)
        if (_label(tester, i).endsWith('picked')) table[i],
    ];
    await _tapCard(tester, table.indexOf(completeTriple(picked[0], picked[1])));
    expect(_pill(tester, 'FOUND').value, '1');
    while (triplesIn(_table(tester)).isNotEmpty) {
      await _findOne(tester);
    }
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.textContaining('you used a hint'), findsOneWidget);
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getInt('game_90_besttime'), isNull);
  });

  testWidgets('the best time is shown', (tester) async {
    SharedPreferences.setMockInitialValues({'game_90_besttime': 312});
    await _pumpGame(tester);
    await tester.pump();

    expect(_pill(tester, 'BEST').value, '5:12');
  });

  testWidgets('the clock runs', (tester) async {
    await _pumpGame(tester);
    await tester.pump(const Duration(seconds: 3));

    expect(_pill(tester, 'TIME').value, '0:03');
  });

  testWidgets('fits a small phone', (tester) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await _pumpGame(tester);

    expect(tester.takeException(), isNull);
    expect(tester.getRect(find.text('Hint')).bottom, lessThan(568));
    expect(tester.getRect(_card(11)).bottom, lessThan(568));
  });
}
