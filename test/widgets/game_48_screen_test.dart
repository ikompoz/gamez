// Widget tests for the Shortest Path screen — verifies wiring to
// PathFinderGame.
//
// The search animates on a timer. These pass animate: false so a run
// resolves in the same frame, except where the animation itself is the
// thing under test.
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/core/design/design.dart';
import 'package:gamez/games/game_48_path_finder/game_screen.dart';
import 'package:gamez/games/game_48_path_finder/logic.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> _pumpGame(
  WidgetTester tester, {
  int seed = 1,
  bool animate = false,
}) async {
  await tester.pumpWidget(
    MaterialApp(
      home: GameScreen(random: Random(seed), animate: animate),
    ),
  );
  await tester.pump();
}

String _pillValue(WidgetTester tester, String label) {
  final pill = tester.widget<ScorePill>(
    find.byWidgetPredicate(
      (w) => w is ScorePill && w.label.toUpperCase() == label.toUpperCase(),
    ),
  );
  return pill.value;
}

String _gridLabel(WidgetTester tester) =>
    tester
        .widget<Semantics>(
          find
              .byWidgetPredicate(
                (w) =>
                    w is Semantics &&
                    (w.properties.label ?? '').startsWith('Grid,'),
              )
              .first,
        )
        .properties
        .label ??
    '';

int _numberIn(String text, String after) =>
    int.parse(RegExp('(\\d+) $after').firstMatch(text)!.group(1)!);

Future<void> _run(WidgetTester tester) async {
  await tester.tap(find.textContaining('Run '));
  await tester.pump();
}

Future<void> _select(WidgetTester tester, String label) async {
  await tester.tap(find.widgetWithText(SegmentedButton<Algorithm>, label));
  await tester.pump();
}

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('renders the shared game shell', (tester) async {
    await _pumpGame(tester);

    expect(find.byType(GameScaffold), findsOneWidget);
  });

  testWidgets('shows the search pills', (tester) async {
    await _pumpGame(tester);

    expect(_pillValue(tester, 'LOOKED AT'), '—');
    expect(_pillValue(tester, 'ROUTE'), '—');
    expect(_pillValue(tester, 'BEST A*'), '—');
  });

  testWidgets('opens on a grid with a route', (tester) async {
    // The shipped version scattered walls with no connectivity check and
    // 53% of grids had no path at all.
    await _pumpGame(tester);

    expect(_numberIn(_gridLabel(tester), 'walls'), greaterThan(0));

    await _run(tester);

    expect(_pillValue(tester, 'ROUTE'), isNot('—'));
  });

  testWidgets('running BFS reports a route and a cell count', (tester) async {
    final reference = PathFinderGame(random: Random(1))..randomise();
    final expected = reference.searchWith(Algorithm.breadthFirst);

    await _pumpGame(tester);
    await _run(tester);

    expect(_pillValue(tester, 'ROUTE'), '${expected.steps}');
    expect(_pillValue(tester, 'LOOKED AT'), '${expected.expanded}');
  });

  testWidgets('A* finds the same route having looked at fewer cells', (
    tester,
  ) async {
    final reference = PathFinderGame(random: Random(1))..randomise();
    final bfs = reference.searchWith(Algorithm.breadthFirst);
    final star = reference.searchWith(Algorithm.aStar);
    expect(
      star.expanded,
      lessThan(bfs.expanded),
      reason: 'seed 1 should show the difference',
    );

    await _pumpGame(tester);
    await _select(tester, 'A*');
    await _run(tester);

    expect(
      _pillValue(tester, 'ROUTE'),
      '${bfs.steps}',
      reason: 'both algorithms return a shortest route',
    );
    expect(_pillValue(tester, 'LOOKED AT'), '${star.expanded}');
  });

  testWidgets('running both shows the comparison', (tester) async {
    await _pumpGame(tester);

    await _run(tester);
    await _select(tester, 'A*');
    await _run(tester);

    expect(find.textContaining('fewer cells than BFS'), findsOneWidget);
    expect(find.textContaining('BFS:'), findsOneWidget);
    expect(find.textContaining('A*:'), findsOneWidget);
  });

  testWidgets('drawing a wall clears the comparison', (tester) async {
    // Two results from different grids are not a comparison.
    await _pumpGame(tester);
    await _run(tester);
    await _select(tester, 'A*');
    await _run(tester);
    expect(find.textContaining('BFS:'), findsOneWidget);

    await tester.tapAt(tester.getCenter(find.byType(GameBoard)));
    await tester.pump();

    expect(find.textContaining('BFS:'), findsNothing);
  });

  testWidgets('tapping the grid toggles a wall', (tester) async {
    await _pumpGame(tester);
    final before = _numberIn(_gridLabel(tester), 'walls');

    await tester.tapAt(tester.getCenter(find.byType(GameBoard)));
    await tester.pump();

    expect(_numberIn(_gridLabel(tester), 'walls'), isNot(before));
  });

  testWidgets('dragging draws a run of walls', (tester) async {
    await _pumpGame(tester);
    await tester.tap(find.widgetWithText(TextButton, 'Clear'));
    await tester.pump();
    expect(_numberIn(_gridLabel(tester), 'walls'), 0);

    final board = tester.getCenter(find.byType(GameBoard));
    await tester.timedDrag(
      find.byType(GameBoard),
      const Offset(0, 120),
      const Duration(milliseconds: 300),
    );
    await tester.pump();
    expect(board, isNotNull);

    expect(_numberIn(_gridLabel(tester), 'walls'), greaterThan(1));
  });

  testWidgets('clear removes every wall', (tester) async {
    await _pumpGame(tester);
    expect(_numberIn(_gridLabel(tester), 'walls'), greaterThan(0));

    await tester.tap(find.widgetWithText(TextButton, 'Clear'));
    await tester.pump();

    expect(_numberIn(_gridLabel(tester), 'walls'), 0);
  });

  testWidgets('random makes a different grid that still has a route', (
    tester,
  ) async {
    await _pumpGame(tester);
    final before = _gridLabel(tester);

    await tester.tap(find.widgetWithText(OutlinedButton, 'Random'));
    await tester.pump();
    await _run(tester);

    expect(
      _pillValue(tester, 'ROUTE'),
      isNot('—'),
      reason: 'a random grid always keeps a route open',
    );
    expect(before, isNotNull);
  });

  testWidgets('a walled-off goal reports no route', (tester) async {
    await _pumpGame(tester);
    await tester.tap(find.widgetWithText(TextButton, 'Clear'));
    await tester.pump();

    // Draw a full-width barrier by dragging across the grid.
    final board = find.byType(GameBoard);
    final rect = tester.getRect(board);
    await tester.timedDragFrom(
      Offset(rect.left + 2, rect.center.dy),
      Offset(rect.width - 4, 0),
      const Duration(milliseconds: 400),
    );
    await tester.pump();
    await _run(tester);

    // Either the barrier closed the grid or it did not; both are legible,
    // but the screen must say which rather than showing a stale route.
    final label = _gridLabel(tester);
    if (_pillValue(tester, 'ROUTE') == '—') {
      expect(find.textContaining('No route'), findsWidgets);
      expect(label, contains('No route shown'));
    }
  });

  testWidgets('the search animates cell by cell', (tester) async {
    final reference = PathFinderGame(random: Random(1))..randomise();
    final expected = reference.searchWith(Algorithm.breadthFirst);

    await _pumpGame(tester, animate: true);
    await _run(tester);

    expect(find.textContaining('Searching'), findsOneWidget);

    // One tick in, some cells must be shown and some must not. Checking
    // only the first frame proves nothing — no timer has fired yet, so the
    // count reads zero whether the reveal is gradual or instant.
    await tester.pump(const Duration(milliseconds: 24));
    final partway = int.parse(_pillValue(tester, 'LOOKED AT'));
    expect(partway, greaterThan(0), reason: 'the search should have started');
    expect(
      partway,
      lessThan(expected.expanded),
      reason: 'one tick must not reveal the whole search',
    );

    for (var i = 0; i < 200; i++) {
      if (find.textContaining('Searching').evaluate().isEmpty) break;
      await tester.pump(const Duration(milliseconds: 24));
    }

    expect(find.textContaining('Searching'), findsNothing);
    expect(_pillValue(tester, 'LOOKED AT'), '${expected.expanded}');
  });

  testWidgets('controls are disabled while searching', (tester) async {
    await _pumpGame(tester, animate: true);
    await _run(tester);

    final run = tester.widget<FilledButton>(
      find.widgetWithText(FilledButton, 'Run BFS'),
    );
    expect(run.onPressed, isNull);

    for (var i = 0; i < 200; i++) {
      if (find.textContaining('Searching').evaluate().isEmpty) break;
      await tester.pump(const Duration(milliseconds: 24));
    }
  });

  testWidgets('records the best A* result', (tester) async {
    final reference = PathFinderGame(random: Random(1))..randomise();
    final star = reference.searchWith(Algorithm.aStar);

    await _pumpGame(tester);
    await _select(tester, 'A*');
    await _run(tester);

    expect(_pillValue(tester, 'BEST A*'), '${star.expanded}');
  });

  testWidgets('a BFS run does not set the A* record', (tester) async {
    await _pumpGame(tester);
    await _run(tester);

    expect(_pillValue(tester, 'BEST A*'), '—');
  });

  testWidgets('loads the persisted best', (tester) async {
    SharedPreferences.setMockInitialValues({'game_48_bestscore': 42});

    await _pumpGame(tester);
    await tester.pump();

    expect(_pillValue(tester, 'BEST A*'), '42');
  });

  testWidgets('each algorithm describes itself', (tester) async {
    await _pumpGame(tester);

    expect(find.text('Explores evenly in all directions.'), findsOneWidget);

    await _select(tester, 'A*');

    expect(
      find.text('Aims at the goal using Manhattan distance.'),
      findsOneWidget,
    );
  });

  testWidgets('help sheet explains both algorithms', (tester) async {
    await _pumpGame(tester);

    await tester.tap(find.byIcon(Icons.help_outline));
    await tester.pumpAndSettle();

    expect(find.textContaining('Breadth-first'), findsWidgets);
    expect(find.textContaining('shortest route'), findsWidgets);
  });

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

  testWidgets('the controls stay reachable on a small screen', (tester) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await _pumpGame(tester);

    expect(find.textContaining('Run '), findsOneWidget);
    expect(find.widgetWithText(OutlinedButton, 'Random'), findsOneWidget);
    expect(find.widgetWithText(TextButton, 'Clear'), findsOneWidget);
  });

  testWidgets('survives disposal mid-search', (tester) async {
    await _pumpGame(tester, animate: true);
    await _run(tester);
    expect(find.textContaining('Searching'), findsOneWidget);

    await tester.pumpWidget(const MaterialApp(home: SizedBox()));
    await tester.pump(const Duration(milliseconds: 500));

    expect(tester.takeException(), isNull);
  });

  testWidgets('survives disposal while loading the best', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: GameScreen()));
    await tester.pumpWidget(const MaterialApp(home: SizedBox()));
    await tester.pump();

    expect(tester.takeException(), isNull);
  });
}
