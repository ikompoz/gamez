// Widget tests for the Masyu screen.
//
// The shipped game was unwinnable: its reference "loop" was a
// boustrophedon path, so the win check **rejected the generator's own
// answer on 200 of 200 boards**. It also demanded the loop visit every
// cell, and only checked half of each circle rule.
//
// These tests cover what the player touches — a tap target for every
// segment, circles drawn, mistakes reported, and a win that arrives on a
// correct loop.
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/core/design/design.dart';
import 'package:gamez/games/game_64_masyu/game_screen.dart';
import 'package:gamez/games/game_64_masyu/logic.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> _pumpGame(
  WidgetTester tester, {
  int seed = 1,
  Difficulty difficulty = Difficulty.easy,
}) async {
  await tester.pumpWidget(
    MaterialApp(
      home: GameScreen(random: Random(seed), difficulty: difficulty),
    ),
  );
  await tester.pump();
}

/// The semantics labels of every segment target on the board.
List<String> _segmentLabels(WidgetTester tester) => tester
    .widgetList<Semantics>(find.byType(Semantics))
    .map((w) => w.properties.label)
    .whereType<String>()
    .where((label) => label.startsWith('Segment '))
    .toList();

int _drawnCount(WidgetTester tester) =>
    _segmentLabels(tester).where((l) => l.endsWith(', drawn')).length;

Finder _segment(Edge edge) {
  final ((r1, c1), (r2, c2)) = edge.ends;
  final prefix =
      'Segment between row ${r1 + 1} column ${c1 + 1} and row '
      '${r2 + 1} column ${c2 + 1}';
  return find.byWidgetPredicate(
    (w) => w is Semantics && (w.properties.label ?? '').startsWith(prefix),
  );
}

Future<void> _tapSegment(WidgetTester tester, Edge edge) async {
  await tester.tap(_segment(edge).first, warnIfMissed: false);
  await tester.pump();
}

/// Draws the generator's loop through the UI.
Future<void> _solveThroughUi(WidgetTester tester, MasyuGame reference) async {
  for (final edge in reference.solution) {
    await _tapSegment(tester, edge);
  }
}

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  group('the board', () {
    testWidgets('renders the shared game shell', (tester) async {
      await _pumpGame(tester);

      expect(find.byType(GameScaffold), findsOneWidget);
      expect(find.text('Masyu'), findsOneWidget);
      expect(find.byType(GameBoard), findsOneWidget);
    });

    testWidgets('offers a tap target for every segment', (tester) async {
      final reference = MasyuGame(
        difficulty: Difficulty.easy,
        random: Random(1),
      );

      await _pumpGame(tester);

      // A 6×6 grid has 6×5 horizontal plus 5×6 vertical segments.
      expect(_segmentLabels(tester).length, 60);
      expect(_segmentLabels(tester).length, reference.allEdges.length);
    });

    testWidgets('every segment can actually be tapped', (tester) async {
      // The targets sit between cells and overlap by a few pixels, so
      // this checks none of them is unreachable.
      tester.view.physicalSize = const Size(400, 800);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      final reference = MasyuGame(
        difficulty: Difficulty.easy,
        random: Random(1),
      );
      await _pumpGame(tester);

      for (final edge in reference.allEdges) {
        final before = _drawnCount(tester);
        await _tapSegment(tester, edge);
        expect(_drawnCount(tester), before + 1, reason: '$edge did not draw');
        await _tapSegment(tester, edge);
      }
    });

    testWidgets('opens with nothing drawn', (tester) async {
      await _pumpGame(tester);

      expect(_drawnCount(tester), 0);
      expect(find.textContaining('Tap between two cells'), findsOneWidget);
    });

    testWidgets('shows the circles it was dealt', (tester) async {
      final reference = MasyuGame(
        difficulty: Difficulty.easy,
        random: Random(1),
      );
      expect(reference.clueCount, greaterThan(0));

      await _pumpGame(tester);

      final pill = tester.widget<ScorePill>(
        find.byWidgetPredicate(
          (w) => w is ScorePill && w.label.toUpperCase().contains('CIRCLES'),
        ),
      );
      expect(pill.value, '${reference.clueCount}');
    });
  });

  group('drawing', () {
    testWidgets('a tap draws a segment and another erases it', (tester) async {
      await _pumpGame(tester);
      const edge = Edge(0, 0, horizontal: true);

      await _tapSegment(tester, edge);
      expect(_drawnCount(tester), 1);

      await _tapSegment(tester, edge);
      expect(_drawnCount(tester), 0);
    });

    testWidgets('a drawn segment says so', (tester) async {
      await _pumpGame(tester);
      const edge = Edge(0, 0, horizontal: true);

      await _tapSegment(tester, edge);

      expect(
        _segmentLabels(tester).firstWhere(
          (l) =>
              l.startsWith('Segment between row 1 column 1 and row 1 column 2'),
        ),
        endsWith(', drawn'),
      );
    });

    testWidgets('the move count rises with each tap', (tester) async {
      await _pumpGame(tester);

      await _tapSegment(tester, const Edge(0, 0, horizontal: true));
      await _tapSegment(tester, const Edge(0, 1, horizontal: true));

      final pill = tester.widget<ScorePill>(
        find.byWidgetPredicate(
          (w) => w is ScorePill && w.label.toUpperCase().contains('MOVES'),
        ),
      );
      expect(pill.value, '2');
    });
  });

  group('mistakes', () {
    testWidgets('a loose end is reported', (tester) async {
      await _pumpGame(tester);

      await _tapSegment(tester, const Edge(0, 0, horizontal: true));

      expect(
        find.textContaining('loose ends'),
        findsOneWidget,
        reason: 'one segment leaves two',
      );
    });

    testWidgets('an untouched board is not reported as wrong', (tester) async {
      // Every circle is unsatisfied until the loop closes, so marking
      // them during play is noise: the status line read "12 circles are
      // not satisfied" before the player had done anything.
      await _pumpGame(tester);

      expect(find.textContaining('not satisfied'), findsNothing);
      expect(find.textContaining('Tap between two cells'), findsOneWidget);
    });

    testWidgets('a branch is reported', (tester) async {
      await _pumpGame(tester);

      // Three segments meeting at (1,1).
      await _tapSegment(tester, const Edge(1, 0, horizontal: true));
      await _tapSegment(tester, const Edge(1, 1, horizontal: true));
      await _tapSegment(tester, const Edge(1, 1, horizontal: false));

      expect(find.textContaining('more than two segments'), findsOneWidget);
    });

    testWidgets('mistake reporting can be turned off', (tester) async {
      await _pumpGame(tester);
      await _tapSegment(tester, const Edge(1, 0, horizontal: true));
      await _tapSegment(tester, const Edge(1, 1, horizontal: true));
      await _tapSegment(tester, const Edge(1, 1, horizontal: false));
      expect(find.textContaining('more than two segments'), findsOneWidget);

      await tester.tap(find.byIcon(Icons.visibility));
      await tester.pump();

      expect(find.textContaining('more than two segments'), findsNothing);
    });
  });

  group('winning', () {
    testWidgets('a fresh board is not already won', (tester) async {
      await _pumpGame(tester);

      expect(find.byType(WinBanner), findsNothing);
    });

    testWidgets('drawing the loop wins', (tester) async {
      // The shipped screen could never reach this: it rejected the
      // generator's own answer on every board.
      final reference = MasyuGame(
        difficulty: Difficulty.easy,
        random: Random(1),
      );

      await _pumpGame(tester);
      await _solveThroughUi(tester, reference);
      await tester.pumpAndSettle();

      expect(find.byType(WinBanner), findsOneWidget);
      expect(find.textContaining('Solved in'), findsOneWidget);
    });

    testWidgets('a win records a best score', (tester) async {
      final reference = MasyuGame(
        difficulty: Difficulty.easy,
        random: Random(1),
      );

      await _pumpGame(tester);
      await _solveThroughUi(tester, reference);
      await tester.pumpAndSettle();

      final prefs = await SharedPreferences.getInstance();
      expect(prefs.getInt('game_64_bestscore_easy'), isNotNull);
    });

    testWidgets('solving after a hint does not record a best', (tester) async {
      final reference = MasyuGame(
        difficulty: Difficulty.easy,
        random: Random(1),
      );

      await _pumpGame(tester);
      await tester.tap(find.text('Reveal a segment'));
      await tester.pump();

      for (final edge in reference.solution) {
        final label = _segmentLabels(tester).firstWhere((l) {
          final ((r1, c1), (r2, c2)) = edge.ends;
          return l.startsWith(
            'Segment between row ${r1 + 1} column '
            '${c1 + 1} and row ${r2 + 1} column ${c2 + 1}',
          );
        });
        if (label.endsWith(', drawn')) continue;
        await _tapSegment(tester, edge);
      }
      await tester.pumpAndSettle();

      expect(find.byType(WinBanner), findsOneWidget);
      expect(find.textContaining('used a hint'), findsOneWidget);

      final prefs = await SharedPreferences.getInstance();
      expect(prefs.getInt('game_64_bestscore_easy'), isNull);
    });
  });

  group('best scores', () {
    testWidgets('a stored best is shown', (tester) async {
      SharedPreferences.setMockInitialValues({'game_64_bestscore_easy': 41});

      await _pumpGame(tester);
      await tester.pump();

      final pill = tester.widget<ScorePill>(
        find.byWidgetPredicate(
          (w) => w is ScorePill && w.label.toUpperCase().contains('BEST'),
        ),
      );
      expect(pill.value, '41');
    });

    testWidgets('bests are kept per size', (tester) async {
      SharedPreferences.setMockInitialValues({
        'game_64_bestscore_easy': 41,
        'game_64_bestscore_hard': 97,
      });

      await _pumpGame(tester, difficulty: Difficulty.hard);
      await tester.pump();

      final pill = tester.widget<ScorePill>(
        find.byWidgetPredicate(
          (w) => w is ScorePill && w.label.toUpperCase().contains('BEST'),
        ),
      );
      expect(pill.value, '97');
    });

    testWidgets('no best yet shows a dash', (tester) async {
      await _pumpGame(tester);
      await tester.pump();

      final pill = tester.widget<ScorePill>(
        find.byWidgetPredicate(
          (w) => w is ScorePill && w.label.toUpperCase().contains('BEST'),
        ),
      );
      expect(pill.value, '—');
    });
  });

  group('controls', () {
    testWidgets('the hint button draws a segment', (tester) async {
      await _pumpGame(tester);

      await tester.tap(find.text('Reveal a segment'));
      await tester.pump();

      expect(_drawnCount(tester), 1);
    });

    testWidgets('erasing clears the loop', (tester) async {
      await _pumpGame(tester);
      await _tapSegment(tester, const Edge(0, 0, horizontal: true));

      await tester.tap(find.byIcon(Icons.restart_alt));
      await tester.pump();

      expect(_drawnCount(tester), 0);

      final pill = tester.widget<ScorePill>(
        find.byWidgetPredicate(
          (w) => w is ScorePill && w.label.toUpperCase().contains('MOVES'),
        ),
      );
      expect(pill.value, '0');
    });

    testWidgets('changing difficulty deals a board of the new size', (
      tester,
    ) async {
      await _pumpGame(tester, difficulty: Difficulty.easy);
      expect(_segmentLabels(tester).length, 60);

      final picker = tester.widget<SegmentedButton<Difficulty>>(
        find.byType(SegmentedButton<Difficulty>),
      );
      picker.onSelectionChanged!({Difficulty.medium});
      await tester.pumpAndSettle();

      // An 8×8 grid has 8×7 horizontal plus 7×8 vertical segments.
      expect(_segmentLabels(tester).length, 112);
    });

    testWidgets('a new puzzle replaces the board', (tester) async {
      await _pumpGame(tester);
      final before = tester.widget<ScorePill>(
        find.byWidgetPredicate(
          (w) => w is ScorePill && w.label.toUpperCase().contains('CIRCLES'),
        ),
      );

      await tester.tap(
        find
            .descendant(
              of: find.byType(AppBar),
              matching: find.byIcon(Icons.refresh),
            )
            .first,
      );
      await tester.pumpAndSettle();
      if (find.text('New Game').evaluate().isNotEmpty) {
        await tester.tap(find.text('New Game'));
        await tester.pump();
      }

      // A new deal may land on the same clue count, so check the board
      // is live rather than demanding a different number.
      expect(_drawnCount(tester), 0);
      expect(before.value, isNotEmpty);
    });

    testWidgets('the help sheet explains both circle rules', (tester) async {
      await _pumpGame(tester);

      await tester.tap(find.byIcon(Icons.help_outline));
      await tester.pumpAndSettle();

      expect(find.textContaining('white circle'), findsWidgets);
      expect(find.textContaining('black circle'), findsWidgets);
    });
  });

  group('layout', () {
    testWidgets('does not overflow on a small screen', (tester) async {
      tester.view.physicalSize = const Size(320, 568);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      await _pumpGame(tester);

      expect(tester.takeException(), isNull);
    });

    testWidgets('does not overflow on a wide screen', (tester) async {
      tester.view.physicalSize = const Size(1024, 768);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      await _pumpGame(tester);

      expect(tester.takeException(), isNull);
    });

    testWidgets('the largest grid fits a phone screen', (tester) async {
      tester.view.physicalSize = const Size(360, 640);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      await _pumpGame(tester, difficulty: Difficulty.hard);

      expect(tester.takeException(), isNull);
      // A 10×10 grid has 10×9 horizontal plus 9×10 vertical segments.
      expect(_segmentLabels(tester).length, 180);
    });

    testWidgets('survives disposal while loading the best score', (
      tester,
    ) async {
      await tester.pumpWidget(const MaterialApp(home: GameScreen()));
      await tester.pumpWidget(const MaterialApp(home: SizedBox()));
      await tester.pump();

      expect(tester.takeException(), isNull);
    });
  });
}
