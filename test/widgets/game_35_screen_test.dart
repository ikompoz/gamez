// Widget tests for the Dots & Boxes screen — verifies wiring to
// DotsAndBoxesGame.
//
// The computer replies after a delay and may capture several boxes in a
// row, so these pump generously rather than assuming a single reply.
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/core/design/design.dart';
import 'package:gamez/games/game_35_dots_and_boxes/game_screen.dart';
import 'package:gamez/games/game_35_dots_and_boxes/logic.dart';
import 'package:shared_preferences/shared_preferences.dart';

const int _seed = 2;

/// Long enough for the computer to finish a turn.
const _thinking = Duration(seconds: 3);

Future<void> _pumpGame(WidgetTester tester) async {
  await tester.pumpWidget(MaterialApp(home: GameScreen(random: Random(_seed))));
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

Finder _edgeFinder(Edge edge) {
  final orientation = edge.kind == EdgeKind.horizontal ? 'across' : 'down';
  final prefix =
      'Edge $orientation from row ${edge.row + 1}, '
      'column ${edge.col + 1},';

  return find
      .byWidgetPredicate(
        (w) => w is Semantics && (w.properties.label ?? '').startsWith(prefix),
      )
      .first;
}

String _edgeLabel(WidgetTester tester, Edge edge) =>
    tester.widget<Semantics>(_edgeFinder(edge)).properties.label ?? '';

/// Draws an edge through its semantic action.
///
/// The board is one painted surface, so the edges have no hit area of their
/// own; the semantics carry the tap handler.
Future<void> _drawEdge(WidgetTester tester, Edge edge) async {
  final semantics = tester.widget<Semantics>(_edgeFinder(edge));
  semantics.properties.onTap!();
  await tester.pump();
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

  testWidgets('shows both scores and the best pill', (tester) async {
    await _pumpGame(tester);

    expect(_pillValue(tester, 'YOU'), '0');
    expect(_pillValue(tester, 'CPU'), '0');
    expect(_pillValue(tester, 'BEST'), '0');
  });

  testWidgets('every lattice edge is addressable', (tester) async {
    await _pumpGame(tester);
    final reference = DotsAndBoxesGame(random: Random(_seed));

    for (final edge in reference.allEdges) {
      expect(_edgeFinder(edge), findsOneWidget, reason: '$edge');
    }
  });

  testWidgets('edges start open', (tester) async {
    await _pumpGame(tester);

    expect(
      _edgeLabel(tester, const Edge(EdgeKind.horizontal, 0, 0)),
      endsWith('open'),
    );
  });

  testWidgets('drawing an edge marks it', (tester) async {
    await _pumpGame(tester);

    await _drawEdge(tester, const Edge(EdgeKind.horizontal, 0, 0));

    expect(
      _edgeLabel(tester, const Edge(EdgeKind.horizontal, 0, 0)),
      endsWith('drawn'),
    );

    // The computer's reply is now pending; drain it so the test does not
    // finish with a live timer.
    await tester.pump(_thinking);
  });

  testWidgets('the computer replies after a move', (tester) async {
    await _pumpGame(tester);

    await _drawEdge(tester, const Edge(EdgeKind.horizontal, 0, 0));
    expect(find.textContaining('thinking'), findsOneWidget);

    await tester.pump(_thinking);

    expect(find.textContaining('Your turn'), findsOneWidget);
  });

  testWidgets('the same edge cannot be drawn twice', (tester) async {
    await _pumpGame(tester);
    const edge = Edge(EdgeKind.horizontal, 0, 0);

    await _drawEdge(tester, edge);
    await tester.pump(_thinking);
    await _drawEdge(tester, edge);

    expect(_edgeLabel(tester, edge), endsWith('drawn'));
  });

  testWidgets('closing a box scores and keeps the turn', (tester) async {
    // Three sides first; the computer replies between each. Then the
    // fourth side closes the box and the turn stays with the player.
    await _pumpGame(tester);

    for (final edge in const [
      Edge(EdgeKind.horizontal, 0, 0),
      Edge(EdgeKind.vertical, 0, 0),
      Edge(EdgeKind.vertical, 0, 1),
    ]) {
      if (_edgeLabel(tester, edge).endsWith('open')) {
        await _drawEdge(tester, edge);
        await tester.pump(_thinking);
      }
    }

    const closing = Edge(EdgeKind.horizontal, 1, 0);
    if (_edgeLabel(tester, closing).endsWith('open')) {
      final before = int.parse(_pillValue(tester, 'YOU'));
      await _drawEdge(tester, closing);

      expect(int.parse(_pillValue(tester, 'YOU')), greaterThan(before));
      // A capture keeps the turn, so no thinking message appears.
      expect(find.textContaining('Your turn'), findsOneWidget);
    }
  });

  testWidgets('the difficulty menu switches opponent', (tester) async {
    await _pumpGame(tester);

    await tester.tap(find.byIcon(Icons.tune));
    await tester.pumpAndSettle();
    await tester.tap(find.text(Difficulty.hard.label).last);
    await tester.pumpAndSettle();

    // A fresh board.
    expect(_pillValue(tester, 'YOU'), '0');
    expect(
      _edgeLabel(tester, const Edge(EdgeKind.horizontal, 0, 0)),
      endsWith('open'),
    );
  });

  testWidgets('a full game reaches a result', (tester) async {
    await _pumpGame(tester);
    final reference = DotsAndBoxesGame(random: Random(_seed));

    for (final edge in reference.allEdges) {
      if (find.byType(WinBanner).evaluate().isNotEmpty) break;
      if (!_edgeLabel(tester, edge).endsWith('open')) continue;

      await _drawEdge(tester, edge);
      await tester.pump(_thinking);
    }

    expect(find.byType(WinBanner), findsOneWidget);

    // Every box is claimed by one side or the other.
    final you = int.parse(_pillValue(tester, 'YOU'));
    final cpu = int.parse(_pillValue(tester, 'CPU'));
    expect(you + cpu, reference.boxCount);
  });

  testWidgets('a new game clears the board', (tester) async {
    await _pumpGame(tester);

    await _drawEdge(tester, const Edge(EdgeKind.horizontal, 0, 0));
    await tester.pump(_thinking);

    await tester.tap(find.byIcon(Icons.refresh));
    await tester.pumpAndSettle();
    if (find.text('New Game').evaluate().isNotEmpty) {
      await tester.tap(find.text('New Game'));
      await tester.pump();
    }

    expect(_pillValue(tester, 'YOU'), '0');
    expect(
      _edgeLabel(tester, const Edge(EdgeKind.horizontal, 0, 0)),
      endsWith('open'),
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
    final step = lattice.width / DotsAndBoxesGame.defaultSize;

    // Midpoint of a box's top edge: right on the line.
    await tester.tapAt(Offset(lattice.left + step * 0.5, lattice.top));
    await tester.pump();

    expect(
      _edgeLabel(tester, const Edge(EdgeKind.horizontal, 0, 0)),
      endsWith('drawn'),
    );

    await tester.pump(_thinking);
  });

  testWidgets('tapping a box centre draws nothing', (tester) async {
    // A stray touch in open space must not draw an edge.
    await _pumpGame(tester);

    final lattice = tester.getRect(
      find
          .descendant(
            of: find.byType(GameBoard),
            matching: find.byType(AspectRatio),
          )
          .last,
    );
    final step = lattice.width / DotsAndBoxesGame.defaultSize;

    await tester.tapAt(
      Offset(lattice.left + step * 1.5, lattice.top + step * 1.5),
    );
    await tester.pump();

    expect(find.textContaining('Your turn'), findsOneWidget);
    expect(find.textContaining('thinking'), findsNothing);
  });

  testWidgets('help sheet explains the rules', (tester) async {
    await _pumpGame(tester);

    await tester.tap(find.byIcon(Icons.help_outline));
    await tester.pumpAndSettle();

    expect(find.textContaining('you go again'), findsWidgets);
  });

  testWidgets('loads the persisted best streak', (tester) async {
    SharedPreferences.setMockInitialValues({'game_35_bestscore': 4});

    await _pumpGame(tester);
    await tester.pump();

    expect(_pillValue(tester, 'BEST'), '4');
  });

  testWidgets('does not overflow on a small screen', (tester) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await _pumpGame(tester);

    expect(tester.takeException(), isNull);
  });

  testWidgets('survives disposal mid-think', (tester) async {
    await _pumpGame(tester);

    await _drawEdge(tester, const Edge(EdgeKind.horizontal, 0, 0));

    await tester.pumpWidget(const MaterialApp(home: SizedBox()));
    await tester.pump(_thinking);

    expect(tester.takeException(), isNull);
  });

  testWidgets('survives disposal while loading the best', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: GameScreen()));
    await tester.pumpWidget(const MaterialApp(home: SizedBox()));
    await tester.pump();

    expect(tester.takeException(), isNull);
  });
}
