// Widget tests for the Mental Rotation screen.
//
// The shipped screen had no timer and rounds with several right options.
// These tests cover the shape and options, picking, the time limit and
// its bonus, a full run and the best score.
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/core/design/design.dart';
import 'package:gamez/games/game_96_spatial_rotate/game_screen.dart';
import 'package:gamez/games/game_96_spatial_rotate/logic.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _seed = 5;

Future<void> _pumpGame(WidgetTester tester) async {
  await tester.pumpWidget(MaterialApp(home: GameScreen(random: Random(_seed))));
  await tester.pump();
}

/// A run in step with the screen's.
RotationRun _shadow() => RotationRun(random: Random(_seed));

Finder _option(int i) => find.byWidgetPredicate(
  (w) =>
      w is Semantics &&
      (w.properties.label ?? '').startsWith('Option ${i + 1},'),
);

String _label(WidgetTester tester, int i) =>
    tester.widget<Semantics>(_option(i)).properties.label!;

ScorePill _pill(WidgetTester tester, String label) => tester.widget<ScorePill>(
  find.byWidgetPredicate(
    (w) => w is ScorePill && w.label.toUpperCase().contains(label),
  ),
);

Future<void> _pick(WidgetTester tester, int i) async {
  await tester.tap(_option(i));
  await tester.pump();
}

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('renders the shared game shell', (tester) async {
    await _pumpGame(tester);

    expect(find.byType(GameScaffold), findsOneWidget);
    expect(find.text('Mental Rotation'), findsOneWidget);
  });

  testWidgets('shows the shape and four options', (tester) async {
    await _pumpGame(tester);

    expect(find.bySemanticsLabel(RegExp('^Shape: ')), findsOneWidget);
    for (var i = 0; i < 4; i++) {
      expect(_option(i), findsOneWidget);
    }
    expect(_pill(tester, 'ROUND').value, '1/20');
    expect(find.text('10 seconds'), findsOneWidget);
  });

  testWidgets('a quick right pick scores 10 plus the seconds left', (
    tester,
  ) async {
    await _pumpGame(tester);
    final answer = _shadow().current.answer;
    await tester.pump(const Duration(seconds: 2));

    await _pick(tester, answer);

    expect(_pill(tester, 'SCORE').value, '18');
    expect(find.textContaining('Right'), findsOneWidget);
    expect(_label(tester, answer), endsWith('the turned shape'));
  });

  testWidgets('a wrong pick scores nothing and marks the answer', (
    tester,
  ) async {
    await _pumpGame(tester);
    final answer = _shadow().current.answer;
    final wrong = (answer + 1) % 4;

    await _pick(tester, wrong);

    expect(_pill(tester, 'SCORE').value, '0');
    expect(find.textContaining('Not that one. Option ${answer + 1}'), findsOne);
    expect(_label(tester, wrong), endsWith('your pick'));
  });

  testWidgets('running out of time ends the round', (tester) async {
    await _pumpGame(tester);

    await tester.pump(const Duration(seconds: 11));

    expect(find.textContaining('Time!'), findsOneWidget);
    await _pick(tester, _shadow().current.answer);
    expect(_pill(tester, 'SCORE').value, '0');
  });

  testWidgets('the clock waits while a round is answered', (tester) async {
    await _pumpGame(tester);
    await _pick(tester, _shadow().current.answer);

    await tester.pump(const Duration(seconds: 15));

    expect(find.textContaining('Time!'), findsNothing);
    await tester.tap(find.text('Next Round'));
    await tester.pump();
    expect(find.text('10 seconds'), findsOneWidget);
    expect(_pill(tester, 'ROUND').value, '2/20');
  });

  testWidgets('twenty rounds make a run, and the best is kept', (tester) async {
    await _pumpGame(tester);
    final shadow = _shadow();
    for (var k = 0; k < RotationRun.rounds; k++) {
      await _pick(tester, shadow.current.answer);
      shadow.pick(shadow.current.answer, 10);
      if (k < RotationRun.rounds - 1) {
        shadow.next();
        await tester.tap(find.text('Next Round'));
        await tester.pump();
      }
    }
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.byType(WinBanner), findsOneWidget);
    expect(find.text('400 points'), findsOneWidget);
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getInt('game_96_bestscore'), 400);
  });

  testWidgets('the best score is shown', (tester) async {
    SharedPreferences.setMockInitialValues({'game_96_bestscore': 250});
    await _pumpGame(tester);
    await tester.pump();

    expect(_pill(tester, 'BEST').value, '250');
  });

  testWidgets('a new run starts over', (tester) async {
    await _pumpGame(tester);
    await _pick(tester, _shadow().current.answer);
    await tester.tap(find.text('Next Round'));
    await tester.pump();

    await tester.tap(find.byTooltip('New game'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('New Game'));
    await tester.pump();

    expect(_pill(tester, 'ROUND').value, '1/20');
    expect(_pill(tester, 'SCORE').value, '0');
  });

  testWidgets('fits a small phone', (tester) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await _pumpGame(tester);

    expect(tester.takeException(), isNull);
    await _pick(tester, 0);
    expect(tester.takeException(), isNull);
    expect(tester.getRect(find.text('Next Round')).bottom, lessThan(568));
  });
}
