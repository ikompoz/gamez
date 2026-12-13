// Widget tests for the Sliding Maze screen.
//
// The shipped screen had no holes, jumped the ball, and read a slow
// swipe as "up". These tests cover tilting by arrows, keys and swipes,
// holes, winning, unlocking the next level, undo, hints and the bests.
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/core/design/design.dart';
import 'package:gamez/games/game_100_sliding_maze/game_screen.dart';
import 'package:gamez/games/game_100_sliding_maze/logic.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> _pumpGame(WidgetTester tester, {int level = 0}) async {
  await tester.pumpWidget(
    MaterialApp(
      home: GameScreen(key: ValueKey(level), level: level),
    ),
  );
  await tester.pump();
}

/// Lets a roll (and any fall) finish.
Future<void> _settle(WidgetTester tester) async {
  await tester.pump(const Duration(seconds: 1));
  await tester.pump(const Duration(seconds: 1));
}

Future<void> _tilt(WidgetTester tester, Dir d) async {
  await tester.tap(find.byTooltip('Tilt ${d.name}'));
  await _settle(tester);
}

Cell _ball(WidgetTester tester) {
  final s = tester.widget<Semantics>(
    find.byWidgetPredicate(
      (w) => w is Semantics && (w.properties.label ?? '').startsWith('Ball at'),
    ),
  );
  final m = RegExp(
    r'row (\d+), column (\d+);',
  ).firstMatch(s.properties.label!)!;
  return (int.parse(m[1]!) - 1, int.parse(m[2]!) - 1);
}

ScorePill _pill(WidgetTester tester, String label) => tester.widget<ScorePill>(
  find.byWidgetPredicate(
    (w) => w is ScorePill && w.label.toUpperCase().contains(label),
  ),
);

/// Plays level [maze] to the goal by the shortest way.
Future<void> _solve(WidgetTester tester, SlideMaze maze) async {
  final g = SlideGame(maze);
  while (!g.won) {
    final d = g.hint()!;
    g.move(d);
    await _tilt(tester, d);
  }
}

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('renders the shared game shell', (tester) async {
    await _pumpGame(tester);

    expect(find.byType(GameScaffold), findsOneWidget);
    expect(find.text('Sliding Maze'), findsOneWidget);
  });

  testWidgets('shows the level, its par and the ball at the start', (
    tester,
  ) async {
    await _pumpGame(tester);
    final m = makeLevel(0);

    expect(find.textContaining('Level 1/30'), findsOneWidget);
    expect(_pill(tester, 'PAR').value, '${shortest(m, m.start)!.$1}');
    expect(_ball(tester), m.start);
  });

  testWidgets('tilting rolls the ball until a wall stops it', (tester) async {
    await _pumpGame(tester);
    final m = makeLevel(0);
    final d = Dir.values.firstWhere(
      (d) => roll(m, m.start, d).outcome == SlideOutcome.stopped,
    );

    await _tilt(tester, d);

    expect(_ball(tester), roll(m, m.start, d).end);
    expect(_pill(tester, 'MOVES').value, '1');
  });

  testWidgets('a slow swipe moves the way it is dragged', (tester) async {
    await _pumpGame(tester);
    final m = makeLevel(0);
    final d = Dir.values.firstWhere(
      (d) => roll(m, m.start, d).outcome == SlideOutcome.stopped,
    );
    final board = tester.getCenter(
      find.byWidgetPredicate(
        (w) =>
            w is Semantics && (w.properties.label ?? '').startsWith('Ball at'),
      ),
    );

    final g = await tester.startGesture(board);
    for (var k = 0; k < 10; k++) {
      await g.moveBy(Offset(d.dc * 8.0, d.dr * 8.0));
      await tester.pump(const Duration(milliseconds: 50));
    }
    await tester.pump(const Duration(milliseconds: 500));
    await g.up();
    await _settle(tester);

    expect(_ball(tester), roll(m, m.start, d).end);
  });

  testWidgets('arrow keys tilt the board', (tester) async {
    await _pumpGame(tester);
    final m = makeLevel(0);
    final d = Dir.values.firstWhere(
      (d) => roll(m, m.start, d).outcome == SlideOutcome.stopped,
    );
    final key = switch (d) {
      Dir.up => LogicalKeyboardKey.arrowUp,
      Dir.down => LogicalKeyboardKey.arrowDown,
      Dir.left => LogicalKeyboardKey.arrowLeft,
      Dir.right => LogicalKeyboardKey.arrowRight,
    };

    await tester.sendKeyEvent(key);
    await _settle(tester);

    expect(_ball(tester), roll(m, m.start, d).end);
  });

  testWidgets('a hole sends the ball back to the start', (tester) async {
    // The first level where a roll from the start falls in.
    late int level;
    late Dir d;
    search:
    for (level = 0; level < kLevels; level++) {
      final m = makeLevel(level);
      for (final x in Dir.values) {
        if (roll(m, m.start, x).outcome == SlideOutcome.hole) {
          d = x;
          break search;
        }
      }
    }
    expect(level, lessThan(kLevels), reason: 'some level has such a roll');
    await _pumpGame(tester, level: level);

    await tester.tap(find.byTooltip('Tilt ${d.name}'));
    await tester.pump(const Duration(seconds: 1));
    expect(find.textContaining('Into a hole'), findsOneWidget);
    await _settle(tester);

    expect(_ball(tester), makeLevel(level).start);
  });

  testWidgets('reaching the goal clears the level and opens the next', (
    tester,
  ) async {
    await _pumpGame(tester);
    final m = makeLevel(0);

    await _solve(tester, m);

    expect(find.byType(WinBanner), findsOneWidget);
    expect(find.textContaining('That is par!'), findsOneWidget);
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getInt('game_100_bestscore'), 1);
    expect(
      prefs.getInt('game_100_bestscore_moves_0'),
      shortest(m, m.start)!.$1,
    );

    await tester.tap(find.text('Next Level'));
    await tester.pump();
    expect(find.textContaining('Level 2/30'), findsOneWidget);
  });

  testWidgets('levels not yet opened are locked', (tester) async {
    await _pumpGame(tester);

    final next = tester.widget<IconButton>(
      find.widgetWithIcon(IconButton, Icons.chevron_right),
    );
    expect(next.onPressed, isNull);
  });

  testWidgets('a hint lights the first move of a shortest way', (tester) async {
    await _pumpGame(tester);
    final m = makeLevel(0);

    await tester.tap(find.byTooltip('Hint'));
    await tester.pump();

    expect(find.text('Try ${shortest(m, m.start)!.$2.name}.'), findsOneWidget);
  });

  testWidgets('undo takes the ball back', (tester) async {
    await _pumpGame(tester);
    final m = makeLevel(0);
    final d = Dir.values.firstWhere(
      (d) => roll(m, m.start, d).outcome == SlideOutcome.stopped,
    );
    await _tilt(tester, d);

    await tester.tap(find.byTooltip('Undo'));
    await tester.pump();

    expect(_ball(tester), m.start);
  });

  testWidgets('the best for a level is shown', (tester) async {
    SharedPreferences.setMockInitialValues({
      'game_100_bestscore': 3,
      'game_100_bestscore_moves_2': 5,
    });
    await _pumpGame(tester, level: 2);
    await tester.pump();

    expect(_pill(tester, 'BEST').value, '5');
    final next = tester.widget<IconButton>(
      find.widgetWithIcon(IconButton, Icons.chevron_right),
    );
    expect(next.onPressed, isNotNull, reason: 'level 4 is open');
  });

  testWidgets('fits a small phone, even on the largest board', (tester) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await _pumpGame(tester, level: kLevels - 1);

    expect(tester.takeException(), isNull);
    expect(tester.getRect(find.byTooltip('Hint')).bottom, lessThan(568));
  });
}
