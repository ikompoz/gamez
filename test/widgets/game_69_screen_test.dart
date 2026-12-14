// Widget tests for the Tangram screen.
//
// The shipped screen had square blocks for pieces, a silhouette scattered
// in separate islands, no rotation, and a win that demanded each block on
// one stored square. These tests cover the real thing through the UI:
// placing by tap and by drag, moving a placed piece, turning, flipping,
// sending back, hints, puzzle choice, and the best score per puzzle.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/core/design/design.dart';
import 'package:gamez/games/game_69_tangram/game_screen.dart';
import 'package:gamez/games/game_69_tangram/logic.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> _pumpGame(WidgetTester tester, {int puzzle = 0}) async {
  await tester.pumpWidget(MaterialApp(home: GameScreen(puzzle: puzzle)));
  await tester.pump();
}

List<String> _labels(WidgetTester tester, String prefix) => tester
    .widgetList<Semantics>(find.byType(Semantics))
    .map((w) => w.properties.label)
    .whereType<String>()
    .where((label) => label.startsWith(prefix))
    .toList();

Finder _piece(int i) => find.byWidgetPredicate(
  (w) =>
      w is Semantics &&
      (w.properties.label ?? '').startsWith('Piece ${i + 1},'),
);

String _pieceLabel(WidgetTester tester, int i) =>
    _labels(tester, 'Piece ${i + 1},').single;

Finder _board() => find.byWidgetPredicate(
  (w) => w is Semantics && (w.properties.label ?? '').startsWith('Board'),
);

Rect _boardRect(WidgetTester tester) => tester.getRect(_board().first);

ScorePill _pill(WidgetTester tester, String label) => tester.widget<ScorePill>(
  find.byWidgetPredicate(
    (w) => w is ScorePill && w.label.toUpperCase().contains(label),
  ),
);

/// Board point, in grid units, to screen position.
Offset _at(WidgetTester tester, double x, double y) {
  final rect = _boardRect(tester);
  final cell = rect.width / TangramGame.boardSize;
  return rect.topLeft + Offset(x * cell, y * cell);
}

/// Turns piece [i] through the buttons until it has [orientation].
Future<void> _orient(WidgetTester tester, int i, int orientation) async {
  int current() => int.parse(
    RegExp(r'turn (\d)').firstMatch(_pieceLabel(tester, i))!.group(1)!,
  );
  if ((current() >= 4) != (orientation >= 4)) {
    await tester.tap(find.byTooltip('Flip'));
    await tester.pump();
  }
  while (current() != orientation) {
    await tester.tap(find.byTooltip('Turn'));
    await tester.pump();
  }
}

/// Places piece [i] with the given orientation and top-left by selecting
/// it and tapping the board inside its own target area, within half a
/// cell of its centre so the screen centres it on the intended square.
Future<void> _placeByTap(WidgetTester tester, int i, Placement spot) async {
  await tester.tap(_piece(i).first);
  await tester.pump();
  if (!_pieceLabel(tester, i).contains('selected')) {
    await tester.tap(_piece(i).first);
    await tester.pump();
  }
  await _orient(tester, i, spot.orientation);

  // Any point inside the piece's own target area within half a cell of
  // its centre: the screen centres the piece on the tap, and the answer's
  // area cannot already be covered by another piece.
  final shape = orientationsOf(kTans[i])[spot.orientation];
  final corners = [
    for (final (x, y) in shape.corners) (x + spot.left, y + spot.top),
  ];
  final cx = spot.left + shape.width / 2;
  final cy = spot.top + shape.height / 2;
  (double, double)? aim;
  for (var dy = -0.4; dy <= 0.4 && aim == null; dy += 0.1) {
    for (var dx = -0.4; dx <= 0.4 && aim == null; dx += 0.1) {
      if (pointInPolygon(cx + dx, cy + dy, corners)) aim = (cx + dx, cy + dy);
    }
  }
  expect(aim, isNotNull, reason: 'piece $i has a usable aim');
  await tester.tapAt(_at(tester, aim!.$1, aim.$2));
  await tester.pump();
}

Future<void> _solveThroughUi(WidgetTester tester, int puzzle) async {
  final answer = TangramGame(index: puzzle).solution!;
  for (var i = 0; i < answer.length; i++) {
    await _placeByTap(tester, i, answer[i]);
  }
  await tester.pumpAndSettle();
}

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  group('the screen', () {
    testWidgets('renders the shared game shell', (tester) async {
      await _pumpGame(tester);

      expect(find.byType(GameScaffold), findsOneWidget);
      expect(find.byType(ScoreBar), findsOneWidget);
      expect(find.text('Tangram'), findsOneWidget);
    });

    testWidgets('opens on the first puzzle with all seven pieces in the tray', (
      tester,
    ) async {
      await _pumpGame(tester);

      expect(find.text('1. Square'), findsOneWidget);
      final pieces = _labels(tester, 'Piece ');
      expect(pieces.length, 7);
      expect(pieces.every((l) => l.contains('in the tray')), isTrue);
    });

    testWidgets('the tray holds the classic pieces', (tester) async {
      await _pumpGame(tester);
      final pieces = _labels(tester, 'Piece ').join(' ');

      expect('large triangle'.allMatches(pieces).length, 2);
      expect('small triangle'.allMatches(pieces).length, 2);
      expect(pieces, contains('medium triangle'));
      expect(pieces, contains('square'));
      expect(pieces, contains('parallelogram'));
    });
  });

  group('placing', () {
    testWidgets('a tap on a piece selects it and a second lets it go', (
      tester,
    ) async {
      await _pumpGame(tester);

      await tester.tap(_piece(2).first);
      await tester.pump();
      expect(_pieceLabel(tester, 2), contains('selected'));

      await tester.tap(_piece(2).first);
      await tester.pump();
      expect(_pieceLabel(tester, 2), isNot(contains('selected')));
    });

    testWidgets('a selected piece goes where the board is tapped', (
      tester,
    ) async {
      await _pumpGame(tester);

      await tester.tap(_piece(5).first); // the square, 1×1
      await tester.pump();
      await tester.tapAt(_at(tester, 3.5, 2.5));
      await tester.pump();

      expect(
        _pieceLabel(tester, 5),
        contains('on the board at row 3 column 4'),
      );
      expect(_pill(tester, 'MOVES').value, '1');
    });

    testWidgets('a piece dragged from the tray lands under the drop', (
      tester,
    ) async {
      await _pumpGame(tester);
      final rect = _boardRect(tester);
      final cell = rect.width / TangramGame.boardSize;
      // A large triangle, 2×2; it rides a cell above the finger.
      const top = 3, left = 1;
      final drop =
          _at(tester, left.toDouble(), top.toDouble()) +
          Offset(2 * cell / 2, 2 * cell + cell);

      final gesture = await tester.startGesture(
        tester.getCenter(_piece(0).first),
      );
      await gesture.moveBy(const Offset(0, -30));
      await tester.pump();
      await gesture.moveTo(drop);
      await tester.pump();
      await gesture.up();
      await tester.pump();

      expect(
        _pieceLabel(tester, 0),
        contains('on the board at row ${top + 1} column ${left + 1}'),
      );
    });

    testWidgets('a dragged piece can land on the bottom row', (tester) async {
      // The piece rides a cell above the finger, so this drop is made with
      // the finger below the board, which a board-only drop zone ignored.
      await _pumpGame(tester);
      final rect = _boardRect(tester);
      final cell = rect.width / TangramGame.boardSize;
      const top = TangramGame.boardSize - 2, left = 0; // a large triangle
      final drop =
          _at(tester, left.toDouble(), top.toDouble()) +
          Offset(2 * cell / 2, 2 * cell + cell);

      final gesture = await tester.startGesture(
        tester.getCenter(_piece(0).first),
      );
      await gesture.moveBy(const Offset(0, -30));
      await tester.pump();
      await gesture.moveTo(drop);
      await tester.pump();
      await gesture.up();
      await tester.pump();

      expect(
        _pieceLabel(tester, 0),
        contains('on the board at row ${top + 1} column ${left + 1}'),
      );
    });

    testWidgets('a placed piece can be dragged to a new spot', (tester) async {
      await _pumpGame(tester);
      await tester.tap(_piece(5).first);
      await tester.pump();
      await tester.tapAt(_at(tester, 1.5, 1.5));
      await tester.pump();
      expect(_pieceLabel(tester, 5), contains('row 2 column 2'));

      final rect = _boardRect(tester);
      final cell = rect.width / TangramGame.boardSize;
      await tester.dragFrom(_at(tester, 1.5, 1.5), Offset(3 * cell, 2 * cell));
      await tester.pump();

      expect(_pieceLabel(tester, 5), contains('row 4 column 5'));
    });

    testWidgets('tapping a placed piece selects it', (tester) async {
      await _pumpGame(tester);
      await tester.tap(_piece(5).first);
      await tester.pump();
      await tester.tapAt(_at(tester, 1.5, 1.5));
      await tester.pump();
      // Deselect via the tray, then pick it up from the board.
      await tester.tap(_piece(5).first);
      await tester.pump();
      expect(_pieceLabel(tester, 5), isNot(contains('selected')));

      await tester.tapAt(_at(tester, 1.5, 1.5));
      await tester.pump();
      expect(_pieceLabel(tester, 5), contains('selected'));
    });
  });

  group('turning and flipping', () {
    testWidgets('the buttons need a selected piece', (tester) async {
      await _pumpGame(tester);

      expect(
        tester
            .widget<IconButton>(
              find.widgetWithIcon(IconButton, Icons.rotate_right),
            )
            .onPressed,
        isNull,
      );
    });

    testWidgets('turn and flip change the selected piece', (tester) async {
      await _pumpGame(tester);
      await tester.tap(_piece(6).first);
      await tester.pump();

      await tester.tap(find.byTooltip('Turn'));
      await tester.pump();
      expect(_pieceLabel(tester, 6), contains('turn 1'));

      await tester.tap(find.byTooltip('Flip'));
      await tester.pump();
      expect(_pieceLabel(tester, 6), contains('turn 7'));
    });

    testWidgets('a placed piece can go back to the tray', (tester) async {
      await _pumpGame(tester);
      await tester.tap(_piece(5).first);
      await tester.pump();
      await tester.tapAt(_at(tester, 1.5, 1.5));
      await tester.pump();

      await tester.tap(find.byTooltip('Back to tray'));
      await tester.pump();

      expect(_pieceLabel(tester, 5), contains('in the tray'));
    });
  });

  group('feedback', () {
    testWidgets('overlapping pieces are reported', (tester) async {
      await _pumpGame(tester);
      // A small triangle in the corner of a cell, then the square tapped
      // into the open half of the same cell.
      await tester.tap(_piece(3).first);
      await tester.pump();
      await tester.tapAt(_at(tester, 6.5, 6.5));
      await tester.pump();
      await tester.tap(_piece(5).first);
      await tester.pump();
      await tester.tapAt(_at(tester, 6.8, 6.8));
      await tester.pump();

      expect(_pieceLabel(tester, 5), contains('row 7 column 7'));
      expect(find.text('Two pieces overlap.'), findsOneWidget);
    });

    testWidgets('a piece outside the silhouette is reported', (tester) async {
      await _pumpGame(tester);
      await tester.tap(_piece(5).first);
      await tester.pump();
      await tester.tapAt(_at(tester, 0.5, 0.5));
      await tester.pump();

      expect(find.text('A piece sticks out of the shape.'), findsOneWidget);
    });
  });

  group('winning', () {
    testWidgets('a fresh puzzle is not solved', (tester) async {
      await _pumpGame(tester);

      expect(find.byType(WinBanner), findsNothing);
    });

    testWidgets('filling the silhouette wins and records a best', (
      tester,
    ) async {
      await _pumpGame(tester);
      await _solveThroughUi(tester, 0);

      expect(find.byType(WinBanner), findsOneWidget);
      expect(find.text('The silhouette is filled.'), findsOneWidget);
      expect(_pill(tester, 'SOLVED').value, '1/20');

      final prefs = await SharedPreferences.getInstance();
      expect(
        prefs.getInt('game_69_bestscore_1'),
        int.parse(_pill(tester, 'MOVES').value),
      );
    });

    testWidgets('a hint means the solve is not recorded', (tester) async {
      await _pumpGame(tester, puzzle: 8);
      for (var i = 0; i < 7; i++) {
        await tester.tap(find.text('Hint'));
        await tester.pump();
      }
      await tester.pumpAndSettle();

      expect(find.byType(WinBanner), findsOneWidget);
      expect(find.textContaining('used a hint'), findsOneWidget);
      final prefs = await SharedPreferences.getInstance();
      expect(prefs.getInt('game_69_bestscore_9'), isNull);
    });

    testWidgets('the banner moves on to the next puzzle', (tester) async {
      await _pumpGame(tester);
      await _solveThroughUi(tester, 0);

      await tester.tap(find.text('Next Puzzle'));
      await tester.pumpAndSettle();

      expect(find.text('2. Rectangle'), findsOneWidget);
      expect(find.byType(WinBanner), findsNothing);
      expect(
        _labels(tester, 'Piece ').every((l) => l.contains('in the tray')),
        isTrue,
      );
    });
  });

  group('puzzles and bests', () {
    testWidgets('the arrows step through the puzzles', (tester) async {
      await _pumpGame(tester);
      expect(
        tester
            .widget<IconButton>(
              find.widgetWithIcon(IconButton, Icons.chevron_left),
            )
            .onPressed,
        isNull,
      );

      await tester.tap(find.byTooltip('Next puzzle'));
      await tester.pump();
      expect(find.text('2. Rectangle'), findsOneWidget);

      await tester.tap(find.byTooltip('Previous puzzle'));
      await tester.pump();
      expect(find.text('1. Square'), findsOneWidget);
    });

    testWidgets('stored bests are shown and counted', (tester) async {
      SharedPreferences.setMockInitialValues({
        'game_69_bestscore_1': 12,
        'game_69_bestscore_7': 20,
      });

      await _pumpGame(tester);
      await tester.pump();

      expect(_pill(tester, 'BEST').value, '12');
      expect(_pill(tester, 'SOLVED').value, '2/20');
      expect(find.byIcon(Icons.check_circle), findsOneWidget);
    });

    testWidgets('an unsolved puzzle shows a dash', (tester) async {
      await _pumpGame(tester, puzzle: 3);
      await tester.pump();

      expect(_pill(tester, 'BEST').value, '—');
    });
  });

  group('controls', () {
    testWidgets('restart sends every piece back', (tester) async {
      await _pumpGame(tester);
      await tester.tap(_piece(5).first);
      await tester.pump();
      await tester.tapAt(_at(tester, 1.5, 1.5));
      await tester.pump();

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
        await tester.pumpAndSettle();
      }

      expect(_pieceLabel(tester, 5), contains('in the tray'));
      expect(_pill(tester, 'MOVES').value, '0');
    });

    testWidgets('the help sheet names the pieces', (tester) async {
      await _pumpGame(tester);

      await tester.tap(find.byIcon(Icons.help_outline));
      await tester.pumpAndSettle();

      expect(find.textContaining('parallelogram'), findsWidgets);
      expect(find.textContaining('silhouette'), findsWidgets);
    });
  });

  group('layout', () {
    testWidgets('does not overflow on a small screen', (tester) async {
      tester.view.physicalSize = const Size(320, 568);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      for (final puzzle in [0, 6, 14]) {
        await _pumpGame(tester, puzzle: puzzle);
        expect(tester.takeException(), isNull);
      }
    });

    testWidgets('does not overflow on a wide screen', (tester) async {
      tester.view.physicalSize = const Size(1024, 768);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      await _pumpGame(tester);

      expect(tester.takeException(), isNull);
    });

    testWidgets('survives disposal while loading the bests', (tester) async {
      await tester.pumpWidget(const MaterialApp(home: GameScreen()));
      await tester.pumpWidget(const MaterialApp(home: SizedBox()));
      await tester.pump();

      expect(tester.takeException(), isNull);
    });
  });
}
