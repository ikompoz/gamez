// Widget tests for the Pattern Lock screen.
//
// The shipped screen flashed dots one at a time and could run two
// playbacks at once. These tests cover the playback, drawing by taps and
// by swipe, the lock rule while drawing, results, lives and the best.
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/core/design/design.dart';
import 'package:gamez/games/game_95_pattern_lock/game_screen.dart';
import 'package:gamez/games/game_95_pattern_lock/logic.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _seed = 5;

Future<void> _pumpGame(WidgetTester tester) async {
  await tester.pumpWidget(MaterialApp(home: GameScreen(random: Random(_seed))));
  await tester.pump();
}

/// A run in step with the screen's, to know each pattern.
LockRun _shadow() => LockRun(random: Random(_seed));

/// Lets the playback finish.
Future<void> _watch(WidgetTester tester) async {
  await tester.pump(const Duration(seconds: 6));
  await tester.pump();
}

Finder _dot(int d) => find.byWidgetPredicate(
  (w) =>
      w is Semantics &&
      RegExp('^Dot ${d + 1}(,|\$)').hasMatch(w.properties.label ?? ''),
);

String _label(WidgetTester tester, int d) =>
    tester.widget<Semantics>(_dot(d)).properties.label!;

Future<void> _tapAll(WidgetTester tester, List<int> dots) async {
  for (final d in dots) {
    await tester.tapAt(tester.getCenter(_dot(d)));
    await tester.pump();
  }
}

/// Taps that draw something other than [pattern], of its length.
List<int> _wrongTaps(List<int> pattern) {
  final order = [for (var d = 8; d >= 0; d--) d];
  final draw = PatternDraw();
  final taps = <int>[];
  for (final d in order) {
    if (draw.dots.length >= pattern.length) break;
    if (draw.touch(d).isNotEmpty) taps.add(d);
  }
  expect(draw.dots, isNot(pattern), reason: 'the fixture differs');
  return taps;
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
    expect(find.text('Pattern Lock'), findsOneWidget);
  });

  testWidgets('plays the pattern, then asks for it', (tester) async {
    await _pumpGame(tester);
    final p = _shadow().pattern;

    expect(find.text('Watch…'), findsOneWidget);
    expect(_label(tester, p.first), contains('pattern 1'));
    expect(find.text('${p.length}-dot pattern'), findsOneWidget);

    await _watch(tester);
    expect(find.textContaining('Now draw it'), findsOneWidget);
    expect(_label(tester, p.first), isNot(contains('pattern')));
  });

  testWidgets('dots cannot be drawn during playback', (tester) async {
    await _pumpGame(tester);
    final p = _shadow().pattern;

    await _tapAll(tester, p);
    await _watch(tester);

    expect(_label(tester, p.first), isNot(contains('drawn')));
    expect(_pill(tester, 'SCORE').value, '0');
  });

  testWidgets('tapping the pattern back scores', (tester) async {
    await _pumpGame(tester);
    await _watch(tester);

    await _tapAll(tester, _shadow().pattern);

    expect(find.text('Right!'), findsOneWidget);
    expect(_pill(tester, 'SCORE').value, '1');
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getInt('game_95_bestscore'), 1);
  });

  testWidgets('swiping the pattern back scores', (tester) async {
    await _pumpGame(tester);
    await _watch(tester);
    final p = _shadow().pattern;

    final g = await tester.startGesture(tester.getCenter(_dot(p.first)));
    for (var i = 1; i < p.length; i++) {
      final from = tester.getCenter(_dot(p[i - 1]));
      final to = tester.getCenter(_dot(p[i]));
      for (var k = 1; k <= 8; k++) {
        await g.moveTo(Offset.lerp(from, to, k / 8)!);
        await tester.pump();
      }
    }
    await g.up();
    await tester.pump();

    expect(find.text('Right!'), findsOneWidget);
  });

  testWidgets('a line over an unused dot joins it in', (tester) async {
    await _pumpGame(tester);
    await _watch(tester);

    await _tapAll(tester, [0, 8]);

    expect(_label(tester, 4), contains('drawn 2'));
    expect(_label(tester, 8), contains('drawn 3'));
  });

  testWidgets('a wrong pattern costs a life and shows the right one', (
    tester,
  ) async {
    await _pumpGame(tester);
    await _watch(tester);
    final p = _shadow().pattern;

    await _tapAll(tester, _wrongTaps(p));

    expect(find.textContaining('Not quite'), findsOneWidget);
    expect(_pill(tester, 'LIVES').value, '♥♥♡');
    expect(_label(tester, p.first), contains('pattern 1'));
    expect(find.text('Next Pattern'), findsOneWidget);
  });

  testWidgets('three wrong patterns end the run', (tester) async {
    await _pumpGame(tester);
    final shadow = _shadow();
    for (var k = 0; k < 3; k++) {
      await _watch(tester);
      await _tapAll(tester, _wrongTaps(shadow.pattern));
      shadow
        ..submit(const [])
        ..next();
      if (k < 2) {
        await tester.tap(find.text('Next Pattern'));
        await tester.pump();
      }
    }
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.byType(WinBanner), findsOneWidget);
    expect(find.text('Out of lives'), findsOneWidget);
  });

  testWidgets('patterns grow after two right answers', (tester) async {
    await _pumpGame(tester);
    final shadow = _shadow();
    for (var k = 0; k < 2; k++) {
      await _watch(tester);
      await _tapAll(tester, shadow.pattern);
      shadow
        ..submit(shadow.pattern)
        ..next();
      await tester.tap(find.text('Next Pattern'));
      await tester.pump();
    }

    expect(find.text('5-dot pattern'), findsOneWidget);
    expect(shadow.pattern.length, 5);
  });

  testWidgets('a drawing can be cleared before lifting', (tester) async {
    await _pumpGame(tester);
    await _watch(tester);
    final p = _shadow().pattern;

    await _tapAll(tester, [p.first]);
    await tester.tap(find.byTooltip('Clear my drawing'));
    await tester.pump();

    expect(_label(tester, p.first), isNot(contains('drawn')));
  });

  testWidgets('the best score is shown', (tester) async {
    SharedPreferences.setMockInitialValues({'game_95_bestscore': 12});
    await _pumpGame(tester);
    await tester.pump();

    expect(_pill(tester, 'BEST').value, '12');
    await _watch(tester);
  });

  testWidgets('fits a small phone', (tester) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await _pumpGame(tester);
    await _watch(tester);

    expect(tester.takeException(), isNull);
    await _tapAll(tester, _wrongTaps(_shadow().pattern));
    expect(tester.takeException(), isNull);
    expect(tester.getRect(find.text('Next Pattern')).bottom, lessThan(568));
  });
}
