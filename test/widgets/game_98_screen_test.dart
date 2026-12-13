// Widget tests for the Reaction Time screen.
//
// The shipped screen ran five rounds and restarted silently on an early
// tap. These tests drive it with a fake clock: starting, waiting, green,
// recording a time, false starts, ten rounds and the best average.
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/core/design/design.dart';
import 'package:gamez/games/game_98_reaction_time/game_screen.dart';
import 'package:gamez/games/game_98_reaction_time/logic.dart';
import 'package:shared_preferences/shared_preferences.dart';

int _clock = 0;

Future<void> _pumpGame(WidgetTester tester) async {
  _clock = 0;
  await tester.pumpWidget(
    MaterialApp(
      home: GameScreen(random: Random(5), now: () => _clock),
    ),
  );
  await tester.pump();
}

Finder get _panel => find.byWidgetPredicate(
  (w) => w is Semantics && (w.properties.liveRegion ?? false),
);

String _panelText(WidgetTester tester) =>
    tester.widget<Semantics>(_panel).properties.label!;

Future<void> _tap(WidgetTester tester) async {
  await tester.tap(_panel);
  await tester.pump();
}

/// Waits out the longest possible delay, so green is showing.
Future<void> _waitForGreen(WidgetTester tester) async {
  _clock += ReactionSession.maxDelayMs;
  await tester.pump(const Duration(milliseconds: ReactionSession.maxDelayMs));
  await tester.pump();
}

/// One clean round reacting in [ms].
Future<void> _round(WidgetTester tester, int ms) async {
  await _tap(tester);
  await _waitForGreen(tester);
  _clock += ms;
  await _tap(tester);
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
    expect(find.text('Reaction Time'), findsOneWidget);
    expect(_panelText(tester), startsWith('Tap to start'));
  });

  testWidgets('a tap starts the wait; green follows', (tester) async {
    await _pumpGame(tester);

    await _tap(tester);
    expect(_panelText(tester), startsWith('Wait for green'));

    await _waitForGreen(tester);
    expect(_panelText(tester), startsWith('TAP!'));
  });

  testWidgets('tapping green records the reaction time', (tester) async {
    await _pumpGame(tester);

    await _round(tester, 234);

    expect(_panelText(tester), startsWith('234 ms'));
    expect(_pill(tester, 'ROUND').value, '1/10');
    expect(_pill(tester, 'AVG').value, '234');
  });

  testWidgets('tapping too soon is a false start', (tester) async {
    await _pumpGame(tester);
    await _tap(tester);

    _clock += 500;
    await tester.pump(const Duration(milliseconds: 500));
    await _tap(tester);

    expect(_panelText(tester), startsWith('Too soon!'));
    expect(_pill(tester, 'ROUND').value, '0/10');

    // Green never comes for the abandoned wait.
    await tester.pump(const Duration(seconds: 5));
    expect(_panelText(tester), startsWith('Too soon!'));
  });

  testWidgets('a guess right on green is a false start too', (tester) async {
    await _pumpGame(tester);
    await _tap(tester);
    await _waitForGreen(tester);

    _clock += 40;
    await _tap(tester);

    expect(_panelText(tester), startsWith('Too soon!'));
  });

  testWidgets('ten rounds give an average and a best', (tester) async {
    await _pumpGame(tester);
    for (var k = 0; k < 10; k++) {
      await _round(tester, 200 + 10 * k);
    }
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.byType(WinBanner), findsOneWidget);
    expect(find.text('Average 245 ms'), findsOneWidget);
    expect(find.textContaining('Fastest 200 ms, slowest 290 ms'), findsOne);
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getInt('game_98_bestscore'), 245);
    expect(_pill(tester, 'BEST').value, '245');
  });

  testWidgets('a slower session does not replace the best', (tester) async {
    SharedPreferences.setMockInitialValues({'game_98_bestscore': 180});
    await _pumpGame(tester);
    await tester.pump();
    for (var k = 0; k < 10; k++) {
      await _round(tester, 300);
    }

    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getInt('game_98_bestscore'), 180);
    expect(_pill(tester, 'BEST').value, '180');
  });

  testWidgets('false starts are counted in the summary', (tester) async {
    await _pumpGame(tester);
    await _tap(tester);
    await _tap(tester); // too soon
    for (var k = 0; k < 10; k++) {
      await _round(tester, 250);
    }

    expect(find.textContaining('1 false start'), findsOneWidget);
  });

  testWidgets('play again starts a fresh session', (tester) async {
    await _pumpGame(tester);
    for (var k = 0; k < 10; k++) {
      await _round(tester, 250);
    }

    await tester.tap(find.text('New Game'));
    await tester.pump();

    expect(_panelText(tester), startsWith('Tap to start'));
    expect(_pill(tester, 'ROUND').value, '0/10');
  });

  testWidgets('fits a small phone', (tester) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await _pumpGame(tester);

    expect(tester.takeException(), isNull);
    for (var k = 0; k < 10; k++) {
      await _round(tester, 250);
    }
    expect(tester.takeException(), isNull);
  });
}
