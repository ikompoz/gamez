// Widget tests for the Slitherlink screen — verifies wiring to
// SlitherlinkGame.
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/core/design/design.dart';
import 'package:gamez/games/game_26_slitherlink/game_screen.dart';
import 'package:gamez/games/game_26_slitherlink/logic.dart';
import 'package:shared_preferences/shared_preferences.dart';

const int _seed = 2;

/// The board the seeded screen will deal.
SlitherlinkGame get _reference =>
    SlitherlinkGame(level: SlitherLevel.easy, random: Random(_seed));

Future<void> _pumpGame(WidgetTester tester) async {
  await tester.pumpWidget(
    MaterialApp(home: GameScreen(random: Random(_seed))),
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

/// Finds an edge by its semantic prefix.
Finder _edgeFinder(Edge edge) {
  final orientation = edge.kind == EdgeKind.horizontal ? 'across' : 'down';
  final prefix = 'Edge $orientation from row ${edge.from.$1 + 1}, '
      'column ${edge.from.$2 + 1},';

  return find
      .byWidgetPredicate(
        (w) => w is Semantics && (w.properties.label ?? '').startsWith(prefix),
      )
      .first;
}

String _edgeLabel(WidgetTester tester, Edge edge) =>
    tester.widget<Semantics>(_edgeFinder(edge)).properties.label ?? '';

/// Taps an edge through its semantic action.
///
/// The lattice is one painted surface, so the edges have no hit area of
/// their own; the semantics carry the tap handler.
Future<void> _tapEdge(WidgetTester tester, Edge edge) async {
  final semantics = tester.widget<Semantics>(_edgeFinder(edge));
  semantics.properties.onTap!();
  await tester.pump();
}

/// Solves the board with repeated hints.
Future<void> _solve(WidgetTester tester) async {
  for (var i = 0; i < 80; i++) {
    if (find.byType(WinBanner).evaluate().isNotEmpty) return;
    await tester.tap(find.byIcon(Icons.lightbulb_outline));
    await tester.pump();
  }
}

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('renders the shared game shell', (tester) async {
    await _pumpGame(tester);

    expect(find.byType(GameScaffold), findsOneWidget);
    expect(find.byType(GameBoard), findsOneWidget);
  });

  testWidgets('shows lines, needed and solved pills', (tester) async {
    await _pumpGame(tester);

    expect(_pillValue(tester, 'LINES'), '0');
    expect(_pillValue(tester, 'NEEDED'), '${_reference.requiredCount}');
    expect(_pillValue(tester, 'SOLVED'), '0');
  });

  testWidgets('every lattice edge is addressable', (tester) async {
    await _pumpGame(tester);

    for (final edge in _reference.allEdges) {
      expect(_edgeFinder(edge), findsOneWidget, reason: '$edge');
    }
  });

  testWidgets('edges start blank', (tester) async {
    await _pumpGame(tester);

    expect(_edgeLabel(tester, _reference.allEdges.first), endsWith('blank'));
  });

  testWidgets('tapping an edge cycles line, cross, blank', (tester) async {
    await _pumpGame(tester);
    final edge = _reference.allEdges.first;

    await _tapEdge(tester, edge);
    expect(_edgeLabel(tester, edge), endsWith('line'));

    await _tapEdge(tester, edge);
    expect(_edgeLabel(tester, edge), endsWith('crossed'));

    await _tapEdge(tester, edge);
    expect(_edgeLabel(tester, edge), endsWith('blank'));
  });

  testWidgets('the line count follows the board', (tester) async {
    await _pumpGame(tester);

    await _tapEdge(tester, _reference.allEdges.first);

    expect(_pillValue(tester, 'LINES'), '1');
  });

  testWidgets('a crossed edge does not count as a line', (tester) async {
    await _pumpGame(tester);
    final edge = _reference.allEdges.first;

    await _tapEdge(tester, edge);
    await _tapEdge(tester, edge);

    expect(_pillValue(tester, 'LINES'), '0');
  });

  testWidgets('the footer invites a first line', (tester) async {
    await _pumpGame(tester);

    expect(find.textContaining('Tap between two dots'), findsOneWidget);
  });

  testWidgets('a loose end is reported', (tester) async {
    await _pumpGame(tester);

    await _tapEdge(tester, _reference.allEdges.first);

    // One edge on its own has two loose ends. A clue may also be wrong,
    // which outranks it in the status line, so accept either message.
    final status = tester
        .widgetList<Text>(find.byType(Text))
        .map((t) => t.data ?? '')
        .join(' ');
    expect(
      status.contains('loose end') || status.contains('does not match'),
      isTrue,
      reason: 'the status should name a broken rule, got: $status',
    );
  });

  testWidgets('tapping the board hits the nearest edge', (tester) async {
    // The other tests drive edges through their semantic action; this one
    // exercises the coordinate hit-testing the player actually uses.
    await _pumpGame(tester);

    final lattice = tester.getRect(
      find
          .descendant(
            of: find.byType(GameBoard),
            matching: find.byType(AspectRatio),
          )
          .last,
    );
    final step = lattice.width / _reference.size;

    // Midpoint of a cell's top edge: right on the line.
    await tester.tapAt(Offset(lattice.left + step * 0.5, lattice.top));
    await tester.pump();

    expect(_pillValue(tester, 'LINES'), '1');
  });

  testWidgets('tapping a cell centre draws nothing', (tester) async {
    // A stray touch in open space must not draw a line the player did not
    // mean to draw.
    await _pumpGame(tester);

    final lattice = tester.getRect(
      find
          .descendant(
            of: find.byType(GameBoard),
            matching: find.byType(AspectRatio),
          )
          .last,
    );
    final step = lattice.width / _reference.size;

    await tester.tapAt(
      Offset(lattice.left + step * 1.5, lattice.top + step * 1.5),
    );
    await tester.pump();

    expect(_pillValue(tester, 'LINES'), '0');
  });

  testWidgets('a hint draws a line', (tester) async {
    await _pumpGame(tester);

    await tester.tap(find.byIcon(Icons.lightbulb_outline));
    await tester.pump();

    expect(_pillValue(tester, 'LINES'), '1');
  });

  testWidgets('repeated hints solve the board', (tester) async {
    await _pumpGame(tester);

    await _solve(tester);

    expect(find.byType(WinBanner), findsOneWidget);
    expect(find.textContaining('One clean loop'), findsOneWidget);
    expect(
      _pillValue(tester, 'LINES'),
      '${_reference.requiredCount}',
    );
  });

  testWidgets('solving records a completed board', (tester) async {
    await _pumpGame(tester);

    await _solve(tester);

    expect(_pillValue(tester, 'SOLVED'), '1');
  });

  testWidgets('the size menu switches board', (tester) async {
    await _pumpGame(tester);

    await tester.tap(find.byIcon(Icons.tune));
    await tester.pumpAndSettle();
    await tester.tap(find.textContaining('Medium').last);
    await tester.pumpAndSettle();

    // Medium is 5x5, so a horizontal edge starting at row 6 exists.
    expect(
      _edgeFinder(const Edge(EdgeKind.horizontal, (5, 4))),
      findsOneWidget,
    );
  });

  testWidgets('a new board clears the drawing', (tester) async {
    await _pumpGame(tester);
    await _solve(tester);

    await tester.tap(find.text('New Board'));
    await tester.pump();

    expect(find.byType(WinBanner), findsNothing);
    expect(_pillValue(tester, 'LINES'), '0');
  });

  testWidgets('help sheet explains the rules', (tester) async {
    await _pumpGame(tester);

    await tester.tap(find.byIcon(Icons.help_outline));
    await tester.pumpAndSettle();

    expect(find.textContaining('single closed loop'), findsWidgets);
  });

  testWidgets('loads the persisted solve count', (tester) async {
    SharedPreferences.setMockInitialValues({'game_26_bestscore': 7});

    await _pumpGame(tester);
    await tester.pump();

    expect(_pillValue(tester, 'SOLVED'), '7');
  });

  testWidgets('does not overflow on a small screen', (tester) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await _pumpGame(tester);
    await tester.tap(find.byIcon(Icons.tune));
    await tester.pumpAndSettle();
    await tester.tap(find.textContaining('Medium').last);
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
  });

  testWidgets('survives disposal while loading the count', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: GameScreen()));
    await tester.pumpWidget(const MaterialApp(home: SizedBox()));
    await tester.pump();

    expect(tester.takeException(), isNull);
  });
}
