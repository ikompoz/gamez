// Widget tests for the Euler Path screen.
//
// The shipped screen dealt drawings with no path and its undo kept the
// line. These tests cover putting the pen down, tapping and dragging
// along lines, undo, the dead-end warning, hints, the difficulties and
// the best time.
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/core/design/design.dart';
import 'package:gamez/games/game_89_graph_puzzle/game_screen.dart';
import 'package:gamez/games/game_89_graph_puzzle/logic.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _seed = 5;

Future<void> _pumpGame(
  WidgetTester tester, {
  EulerDifficulty difficulty = EulerDifficulty.easy,
}) async {
  await tester.pumpWidget(
    MaterialApp(
      home: GameScreen(
        key: ValueKey(difficulty),
        difficulty: difficulty,
        random: Random(_seed),
      ),
    ),
  );
  await tester.pump();
}

/// The drawing the screen deals first with [_seed].
EulerGraph _dealt(EulerDifficulty d) =>
    makeDrawing(d, Random(_seed).nextInt(1 << 30));

/// A full stroke through [g], found by the hints.
List<int> _stroke(EulerGraph g) {
  final game = EulerGame(g, random: Random(1));
  while (game.hint() != null) {}
  return game.trail;
}

Finder _dot(int i) => find.byWidgetPredicate(
  (w) =>
      w is Semantics && (w.properties.label ?? '').startsWith('Dot ${i + 1},'),
);

String _label(WidgetTester tester, int i) =>
    tester.widget<Semantics>(_dot(i)).properties.label!;

Future<void> _tapDot(WidgetTester tester, int i) async {
  await tester.tapAt(tester.getCenter(_dot(i)));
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
    expect(find.text('Euler Path'), findsOneWidget);
  });

  testWidgets('shows every dot and the line count', (tester) async {
    await _pumpGame(tester);
    final g = _dealt(EulerDifficulty.easy);

    for (var i = 0; i < g.dots.length; i++) {
      expect(_dot(i), findsOneWidget);
    }
    expect(_pill(tester, 'LINES').value, '0/${g.lines.length}');
  });

  testWidgets('tap a dot to start, then a neighbour to draw', (tester) async {
    await _pumpGame(tester);
    final g = _dealt(EulerDifficulty.easy);
    final path = _stroke(g);

    await _tapDot(tester, path[0]);
    expect(_label(tester, path[0]), contains('pen here'));
    expect(_label(tester, path[1]), contains('can draw to'));

    await _tapDot(tester, path[1]);
    expect(_label(tester, path[1]), contains('pen here'));
    expect(_pill(tester, 'LINES').value, '1/${g.lines.length}');
  });

  testWidgets('a dot with no line from the pen is not drawn to', (
    tester,
  ) async {
    await _pumpGame(tester);
    final g = _dealt(EulerDifficulty.easy);
    final start = _stroke(g).first;
    final far = List.generate(
      g.dots.length,
      (i) => i,
    ).firstWhere((i) => i != start && g.lineBetween(start, i) == null);

    await _tapDot(tester, start);
    await _tapDot(tester, far);

    expect(_label(tester, start), contains('pen here'));
    expect(_pill(tester, 'LINES').value, '0/${g.lines.length}');
  });

  testWidgets('dragging draws along the lines', (tester) async {
    await _pumpGame(tester);
    final g = _dealt(EulerDifficulty.easy);
    final path = _stroke(g);

    final gesture = await tester.startGesture(tester.getCenter(_dot(path[0])));
    for (var step = 1; step <= 3; step++) {
      final from = tester.getCenter(_dot(path[step - 1]));
      final to = tester.getCenter(_dot(path[step]));
      for (var k = 1; k <= 6; k++) {
        await gesture.moveTo(Offset.lerp(from, to, k / 6)!);
        await tester.pump();
      }
    }
    await gesture.up();
    await tester.pump();

    expect(_pill(tester, 'LINES').value, '3/${g.lines.length}');
    expect(_label(tester, path[3]), contains('pen here'));
  });

  testWidgets('undo gives the line back', (tester) async {
    await _pumpGame(tester);
    final g = _dealt(EulerDifficulty.easy);
    final path = _stroke(g);

    await _tapDot(tester, path[0]);
    await _tapDot(tester, path[1]);
    await tester.tap(find.byTooltip('Undo'));
    await tester.pump();

    expect(_pill(tester, 'LINES').value, '0/${g.lines.length}');
    expect(_label(tester, path[0]), contains('pen here'));
    await _tapDot(tester, path[1]);
    expect(_pill(tester, 'LINES').value, '1/${g.lines.length}');
  });

  testWidgets('a start that cannot finish is flagged at once', (tester) async {
    await _pumpGame(tester);
    final g = _dealt(EulerDifficulty.easy);
    expect(g.oddDots.length, 2, reason: 'the fixture has two odd dots');
    final wrong = List.generate(
      g.dots.length,
      (i) => i,
    ).firstWhere((i) => !g.oddDots.contains(i));

    await _tapDot(tester, wrong);

    expect(find.textContaining('can no longer all be drawn'), findsOneWidget);
  });

  testWidgets('drawing every line wins and records the time', (tester) async {
    await _pumpGame(tester);
    final g = _dealt(EulerDifficulty.easy);

    for (final dot in _stroke(g)) {
      await _tapDot(tester, dot);
    }
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.byType(WinBanner), findsOneWidget);
    expect(_pill(tester, 'LINES').value, '${g.lines.length}/${g.lines.length}');
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getInt('game_89_besttime_easy'), isNotNull);
  });

  testWidgets('hints draw it, but the time is not recorded', (tester) async {
    await _pumpGame(tester);
    final g = _dealt(EulerDifficulty.easy);

    for (var k = 0; k <= g.lines.length; k++) {
      await tester.tap(find.text('Hint'));
      await tester.pump();
    }
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.byType(WinBanner), findsOneWidget);
    expect(find.textContaining('you used a hint'), findsOneWidget);
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getInt('game_89_besttime_easy'), isNull);
  });

  testWidgets('the best time per difficulty is shown', (tester) async {
    SharedPreferences.setMockInitialValues({
      'game_89_besttime_easy': 42,
      'game_89_besttime_medium': 95,
    });
    await _pumpGame(tester);
    await tester.pump();

    expect(_pill(tester, 'BEST').value, '0:42');

    await tester.tap(find.text('Medium'));
    await tester.pump();
    expect(_pill(tester, 'BEST').value, '1:35');
  });

  testWidgets('the clock starts when the pen goes down', (tester) async {
    await _pumpGame(tester);
    final g = _dealt(EulerDifficulty.easy);
    await tester.pump(const Duration(seconds: 3));
    expect(_pill(tester, 'TIME').value, '0:00');

    await _tapDot(tester, _stroke(g).first);
    await tester.pump(const Duration(seconds: 2));

    expect(_pill(tester, 'TIME').value, '0:02');
  });

  testWidgets('switching difficulty deals a bigger drawing', (tester) async {
    await _pumpGame(tester);

    await tester.tap(find.text('Hard'));
    await tester.pump();

    expect(_pill(tester, 'LINES').value, '0/${EulerDifficulty.hard.lines}');
  });

  testWidgets('starting again wipes the lines', (tester) async {
    await _pumpGame(tester);
    final g = _dealt(EulerDifficulty.easy);
    final path = _stroke(g);

    await _tapDot(tester, path[0]);
    await _tapDot(tester, path[1]);
    await tester.tap(find.byTooltip('Start this drawing again'));
    await tester.pump();

    expect(_pill(tester, 'LINES').value, '0/${g.lines.length}');
    expect(find.textContaining('put the pen down'), findsOneWidget);
  });

  testWidgets('fits a small phone', (tester) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await _pumpGame(tester, difficulty: EulerDifficulty.hard);

    expect(tester.takeException(), isNull);
    expect(tester.getRect(find.text('Hint')).bottom, lessThan(568));
  });
}
