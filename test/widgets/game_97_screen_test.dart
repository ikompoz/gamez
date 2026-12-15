// Widget tests for the Stroop Challenge screen.
//
// The shipped screen answered with colour swatches and reset a ten-second
// clock every question. These tests cover starting, answering by colour
// name, the penalty, the end of a session with its Stroop effect, and the
// best score.
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/core/design/design.dart';
import 'package:gamez/games/game_97_stroop_test/game_screen.dart';
import 'package:gamez/games/game_97_stroop_test/logic.dart';
import 'package:shared_preferences/shared_preferences.dart';

final _en = lookupAppLocalizations(const Locale('en'));

const _seed = 5;

Future<void> _pumpGame(WidgetTester tester) async {
  await tester.pumpWidget(MaterialApp(home: GameScreen(random: Random(_seed))));
  await tester.pump();
}

/// A session in step with the one Start begins. The screen holds an idle
/// session before Start, which draws its first trial too.
StroopSession _shadow() {
  final r = Random(_seed);
  StroopSession(random: r);
  return StroopSession(random: r);
}

Future<void> _start(WidgetTester tester) async {
  await tester.tap(find.text('Start'));
  await tester.pump();
}

Future<void> _answer(
  WidgetTester tester,
  StroopSession shadow, {
  required bool right,
}) async {
  final ink = right
      ? shadow.trial.ink
      : InkColour.values.firstWhere((i) => i != shadow.trial.ink);
  shadow.answer(ink);
  await tester.tap(
    find.widgetWithText(OutlinedButton, inkName(_en, ink).toUpperCase()),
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
    expect(find.text('Stroop Challenge'), findsOneWidget);
  });

  testWidgets('waits for Start, with the answers locked', (tester) async {
    await _pumpGame(tester);
    await tester.pump(const Duration(seconds: 5));

    expect(_pill(tester, 'TIME').value, '45s');
    final red = tester.widget<OutlinedButton>(
      find.widgetWithText(OutlinedButton, 'RED'),
    );
    expect(red.onPressed, isNull);
  });

  testWidgets('shows a colour word in an ink', (tester) async {
    await _pumpGame(tester);
    final t = _shadow().trial;

    await _start(tester);

    expect(
      find.bySemanticsLabel(
        'The word ${inkName(_en, t.word).toUpperCase()}, ink colour: ${inkName(_en, t.ink)}',
      ),
      findsOneWidget,
    );
  });

  testWidgets('naming the ink scores and builds a streak', (tester) async {
    await _pumpGame(tester);
    final shadow = _shadow();
    await _start(tester);

    await _answer(tester, shadow, right: true);
    await _answer(tester, shadow, right: true);

    expect(_pill(tester, 'SCORE').value, '2');
    expect(find.text('Right — streak 2'), findsOneWidget);
  });

  testWidgets('a wrong answer costs two seconds', (tester) async {
    await _pumpGame(tester);
    final shadow = _shadow();
    await _start(tester);

    await _answer(tester, shadow, right: false);

    expect(find.textContaining('Wrong'), findsOneWidget);
    expect(_pill(tester, 'TIME').value, '43s');
    expect(_pill(tester, 'SCORE').value, '0');
  });

  testWidgets('the clock runs down, and the session ends', (tester) async {
    await _pumpGame(tester);
    final shadow = _shadow();
    await _start(tester);
    await tester.pump(const Duration(seconds: 1));
    await _answer(tester, shadow, right: true);

    await tester.pump(const Duration(seconds: 10));
    expect(_pill(tester, 'TIME').value, '34s');

    await tester.pump(const Duration(seconds: 40));
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.byType(WinBanner), findsOneWidget);
    expect(find.text('1 right'), findsOneWidget);
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getInt('game_97_bestscore'), 1);
  });

  testWidgets('the end shows the player\'s Stroop effect', (tester) async {
    await _pumpGame(tester);
    final shadow = _shadow();
    await _start(tester);
    var guard = 0;
    while (shadow.congruentTimes.isEmpty || shadow.incongruentTimes.isEmpty) {
      expect(++guard, lessThan(30), reason: 'both kinds should appear');
      await tester.pump(
        Duration(milliseconds: shadow.trial.congruent ? 500 : 800),
      );
      shadow.elapse(shadow.trial.congruent ? 500 : 800);
      await _answer(tester, shadow, right: true);
    }

    await tester.pump(const Duration(seconds: 50));

    expect(
      find.textContaining('Mismatched words slowed you by 300 ms'),
      findsOne,
    );
  });

  testWidgets('the best score is shown', (tester) async {
    SharedPreferences.setMockInitialValues({'game_97_bestscore': 33});
    await _pumpGame(tester);
    await tester.pump();

    expect(_pill(tester, 'BEST').value, '33');
  });

  testWidgets('play again starts a fresh session', (tester) async {
    await _pumpGame(tester);
    await _start(tester);
    await tester.pump(const Duration(seconds: 50));

    await tester.tap(find.text('Play Again'));
    await tester.pump();

    expect(find.byType(WinBanner), findsNothing);
    expect(_pill(tester, 'TIME').value, '45s');
    expect(_pill(tester, 'SCORE').value, '0');
  });

  testWidgets('fits a small phone', (tester) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await _pumpGame(tester);
    await _start(tester);

    expect(tester.takeException(), isNull);
    expect(
      tester.getRect(find.widgetWithText(OutlinedButton, 'YELLOW')).bottom,
      lessThan(568),
    );
    await tester.pump(const Duration(seconds: 50));
    expect(tester.takeException(), isNull);
  });
}
