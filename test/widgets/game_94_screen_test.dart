// Widget tests for the Odd One Out screen.
//
// The shipped screen showed four items and moved on by itself. These
// tests cover five items, picking, the reason shown, lives, the end of a
// run and the best score.
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/core/design/design.dart';
import 'package:gamez/games/game_94_odd_one_out/game_screen.dart';
import 'package:gamez/games/game_94_odd_one_out/logic.dart';
import 'package:shared_preferences/shared_preferences.dart';

final _en = lookupAppLocalizations(const Locale('en'));

const _seed = 5;

Future<void> _pumpGame(WidgetTester tester) async {
  await tester.pumpWidget(MaterialApp(home: GameScreen(random: Random(_seed))));
  await tester.pump();
}

/// A run in step with the screen's, to know each round's answer.
OddRun _shadow() => OddRun(random: Random(_seed));

Finder _item(int i) => find.byWidgetPredicate(
  (w) =>
      w is Semantics && (w.properties.label ?? '').startsWith('Item ${i + 1},'),
);

String _label(WidgetTester tester, int i) =>
    tester.widget<Semantics>(_item(i)).properties.label!;

ScorePill _pill(WidgetTester tester, String label) => tester.widget<ScorePill>(
  find.byWidgetPredicate(
    (w) => w is ScorePill && w.label.toUpperCase().contains(label),
  ),
);

Future<void> _pick(
  WidgetTester tester,
  OddRun shadow, {
  required bool right,
}) async {
  final odd = shadow.current.odd;
  final i = right ? odd : (odd + 1) % 5;
  shadow.pick(i);
  await tester.tap(_item(i));
  await tester.pump();
}

Future<void> _next(WidgetTester tester, OddRun shadow) async {
  shadow.next();
  await tester.tap(find.text('Next Round'));
  await tester.pump();
}

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('renders the shared game shell', (tester) async {
    await _pumpGame(tester);

    expect(find.byType(GameScaffold), findsOneWidget);
    expect(find.text('Odd One Out'), findsOneWidget);
  });

  testWidgets('shows five items, starting with shapes', (tester) async {
    await _pumpGame(tester);
    final shadow = _shadow();

    for (var i = 0; i < 5; i++) {
      expect(
        _label(tester, i),
        'Item ${i + 1}, ${oddItem(_en, shadow.current, i)}',
      );
    }
    expect(find.textContaining('Round 1 of 100'), findsOneWidget);
  });

  testWidgets('a right pick scores and shows the reason', (tester) async {
    await _pumpGame(tester);
    final shadow = _shadow();

    await _pick(tester, shadow, right: true);

    expect(_pill(tester, 'SCORE').value, '1');
    expect(
      find.textContaining('Right! ${oddReason(_en, shadow.current)}'),
      findsOne,
    );
    expect(_label(tester, shadow.current.odd), endsWith('the odd one out'));
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getInt('game_94_bestscore'), 1);
  });

  testWidgets('a wrong pick costs a life and marks the answer', (tester) async {
    await _pumpGame(tester);
    final shadow = _shadow();

    await _pick(tester, shadow, right: false);

    expect(_pill(tester, 'LIVES').value, '♥♥♡');
    expect(find.textContaining('Not that one.'), findsOneWidget);
    expect(_label(tester, shadow.current.odd), endsWith('the odd one out'));
    expect(_label(tester, shadow.picked!), endsWith('your pick'));
  });

  testWidgets('a second tap on an answered round does nothing', (tester) async {
    await _pumpGame(tester);
    final shadow = _shadow();
    await _pick(tester, shadow, right: true);

    await tester.tap(_item((shadow.current.odd + 1) % 5));
    await tester.pump();

    expect(_pill(tester, 'LIVES').value, '♥♥♥');
  });

  testWidgets('rounds cycle through shapes, numbers and words', (tester) async {
    await _pumpGame(tester);
    final shadow = _shadow();

    await _pick(tester, shadow, right: true);
    await _next(tester, shadow);
    expect(shadow.current.kind, OddKind.number);
    expect(_label(tester, 0), 'Item 1, ${shadow.current.items[0]}');

    await _pick(tester, shadow, right: true);
    await _next(tester, shadow);
    expect(shadow.current.kind, OddKind.word);
    expect(find.text('${shadow.current.items[0]}'), findsOneWidget);
    expect(find.textContaining('Round 3 of 100'), findsOneWidget);
  });

  testWidgets('three misses end the run', (tester) async {
    await _pumpGame(tester);
    final shadow = _shadow();

    await _pick(tester, shadow, right: true);
    await _next(tester, shadow);
    for (var k = 0; k < 3; k++) {
      await _pick(tester, shadow, right: false);
      if (k < 2) await _next(tester, shadow);
    }
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.byType(WinBanner), findsOneWidget);
    expect(find.text('Out of lives at round 4'), findsOneWidget);
    expect(find.text('Next Round'), findsNothing);
    expect(_pill(tester, 'BEST').value, '1');
  });

  testWidgets('a new run starts over', (tester) async {
    await _pumpGame(tester);
    final shadow = _shadow();
    await _pick(tester, shadow, right: true);
    await _next(tester, shadow);

    await tester.tap(find.byTooltip('New game'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('New Game'));
    await tester.pumpAndSettle();

    expect(_pill(tester, 'SCORE').value, '0');
    expect(find.textContaining('Round 1 of 100'), findsOneWidget);
  });

  testWidgets('the best score is shown', (tester) async {
    SharedPreferences.setMockInitialValues({'game_94_bestscore': 57});
    await _pumpGame(tester);
    await tester.pump();

    expect(_pill(tester, 'BEST').value, '57');
  });

  testWidgets('fits a small phone', (tester) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await _pumpGame(tester);
    final shadow = _shadow();

    expect(tester.takeException(), isNull);
    await _pick(tester, shadow, right: false);
    expect(tester.takeException(), isNull);
    expect(tester.getRect(find.text('Next Round')).bottom, lessThan(568));
  });
}
