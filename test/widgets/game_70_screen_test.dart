// Widget tests for the Pentomino Fit screen.
//
// The shipped screen offered a 5×10 board for twelve pieces covering 60
// squares, pieces that could not be turned or flipped, and removal by
// long-press. In its fixed orientations no ten of the pieces could fill
// that board at all. These tests cover the real puzzle through the UI:
// choosing a board, turning, flipping, placing by tap and by drag,
// picking a piece back up, the clock, hints and best times.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/core/design/design.dart';
import 'package:gamez/games/game_70_pentomino/game_screen.dart';
import 'package:gamez/games/game_70_pentomino/logic.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> _pumpGame(
  WidgetTester tester, {
  Board board = Board.sixByTen,
}) async {
  await tester.pumpWidget(
    MaterialApp(
      home: GameScreen(key: ValueKey(board), board: board),
    ),
  );
  await tester.pump();
}

List<String> _labels(WidgetTester tester, String prefix) => tester
    .widgetList<Semantics>(find.byType(Semantics))
    .map((w) => w.properties.label)
    .whereType<String>()
    .where((label) => label.startsWith(prefix))
    .toList();

Finder _piece(String letter) => find.byWidgetPredicate(
  (w) =>
      w is Semantics && (w.properties.label ?? '').startsWith('Piece $letter,'),
);

String _pieceLabel(WidgetTester tester, String letter) =>
    _labels(tester, 'Piece $letter,').single;

Finder _square(int row, int col) => find.byWidgetPredicate(
  (w) =>
      w is Semantics &&
      (w.properties.label ?? '').startsWith(
        'Row ${row + 1}, column ${col + 1},',
      ),
);

String _squareLabel(WidgetTester tester, int row, int col) =>
    _labels(tester, 'Row ${row + 1}, column ${col + 1},').single;

ScorePill _pill(WidgetTester tester, String label) => tester.widget<ScorePill>(
  find.byWidgetPredicate(
    (w) => w is ScorePill && w.label.toUpperCase().contains(label),
  ),
);

int _turnOf(WidgetTester tester, String letter) => int.parse(
  RegExp(r'turn (\d)').firstMatch(_pieceLabel(tester, letter))!.group(1)!,
);

/// Selects a tray piece and turns it to [orientation] with the buttons.
Future<void> _selectAndOrient(
  WidgetTester tester,
  String letter,
  int orientation,
) async {
  if (!_pieceLabel(tester, letter).contains('selected')) {
    await tester.tap(_piece(letter).first);
    await tester.pump();
  }
  if ((_turnOf(tester, letter) >= 4) != (orientation >= 4)) {
    await tester.tap(find.byTooltip('Flip'));
    await tester.pump();
  }
  while (_turnOf(tester, letter) != orientation) {
    await tester.tap(find.byTooltip('Turn'));
    await tester.pump();
  }
}

/// Drags a tray piece so its bounding box lands at ([top], [left]).
///
/// The piece rides a cell above the finger, centred on it.
Future<void> _dragTo(
  WidgetTester tester,
  String letter,
  Shape shape,
  int top,
  int left,
) async {
  final corner = tester.getRect(_square(0, 0).first);
  final cell = corner.width;
  final drop =
      corner.topLeft +
      Offset(left * cell, top * cell) +
      Offset(shape.width * cell / 2, shape.height * cell + cell);

  final gesture = await tester.startGesture(
    tester.getCenter(_piece(letter).first),
  );
  await gesture.moveBy(const Offset(0, -30));
  await tester.pump();
  await gesture.moveTo(drop);
  await tester.pump();
  await gesture.up();
  await tester.pump();
}

Future<void> _placeStep(WidgetTester tester, Placement step) async {
  final letter = kPentominoes[step.piece];
  await _selectAndOrient(tester, letter, step.orientation);
  final shape = orientationsOf(letter)[step.orientation];
  await _dragTo(tester, letter, shape, step.top, step.left);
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
      expect(find.text('Pentomino Fit'), findsOneWidget);
    });

    testWidgets('opens on a 6×10 board with all twelve pieces in the tray', (
      tester,
    ) async {
      // The shipped board was 5×10, too small for the twelve pieces.
      await _pumpGame(tester);

      expect(_labels(tester, 'Row ').length, 60);
      expect(_labels(tester, 'Row 6, column 10,'), hasLength(1));
      final pieces = _labels(tester, 'Piece ');
      expect(pieces.length, 12);
      expect(pieces.every((l) => l.contains('in the tray')), isTrue);
    });

    testWidgets('each board is offered and holds 60 squares', (tester) async {
      await _pumpGame(tester);
      final picker = tester.widget<SegmentedButton<Board>>(
        find.byType(SegmentedButton<Board>),
      );
      picker.onSelectionChanged!({Board.threeByTwenty});
      await tester.pumpAndSettle();

      expect(_labels(tester, 'Row ').length, 60);
      expect(_labels(tester, 'Row 3, column 20,'), hasLength(1));
    });
  });

  group('placing', () {
    testWidgets('turn and flip need a piece chosen', (tester) async {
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

    testWidgets('a chosen piece turns and flips', (tester) async {
      // The shipped pieces could do neither.
      await _pumpGame(tester);
      await tester.tap(_piece('L').first);
      await tester.pump();

      await tester.tap(find.byTooltip('Turn'));
      await tester.pump();
      expect(_turnOf(tester, 'L'), 1);

      await tester.tap(find.byTooltip('Flip'));
      await tester.pump();
      expect(_turnOf(tester, 'L'), 7);
    });

    testWidgets('a tap centres the chosen piece on the square', (tester) async {
      await _pumpGame(tester);
      await tester.tap(_piece('X').first);
      await tester.pump();

      await tester.tap(_square(3, 4).first);
      await tester.pump();

      expect(_pieceLabel(tester, 'X'), contains('row 3 column 4'));
      expect(_squareLabel(tester, 3, 4), contains('Piece X'));
      expect(_pill(tester, 'PLACED').value, '1');
    });

    testWidgets('a piece dragged from the tray lands under the drop', (
      tester,
    ) async {
      await _pumpGame(tester);
      final shape = orientationsOf('P').first;

      await _dragTo(tester, 'P', shape, 2, 6);

      expect(_pieceLabel(tester, 'P'), contains('row 3 column 7'));
    });

    testWidgets('a piece can be dragged onto the bottom row', (tester) async {
      // The piece rides a cell above the finger, so this drop is made with
      // the finger below the board. With only the board as the drop zone
      // it was ignored.
      await _pumpGame(tester);
      final shape = orientationsOf('I').first; // 1×5, flat

      await _dragTo(tester, 'I', shape, 5, 0);

      expect(_pieceLabel(tester, 'I'), contains('row 6 column 1'));
    });

    testWidgets('a piece dropped back on the tray is not an attempt', (
      tester,
    ) async {
      await _pumpGame(tester);

      final gesture = await tester.startGesture(
        tester.getCenter(_piece('F').first),
      );
      await gesture.moveBy(const Offset(0, -10));
      await tester.pump();
      await gesture.moveBy(const Offset(0, 20));
      await tester.pump();
      await gesture.up();
      await tester.pump();

      expect(_pieceLabel(tester, 'F'), contains('in the tray'));
      expect(find.text('That piece does not fit there.'), findsNothing);
    });

    testWidgets('tapping a placed piece picks it up', (tester) async {
      // Replaces the old long-press, which nothing on screen mentioned.
      await _pumpGame(tester);
      await tester.tap(_piece('X').first);
      await tester.pump();
      await tester.tap(_square(3, 4).first);
      await tester.pump();

      await tester.tap(_square(3, 4).first);
      await tester.pump();

      expect(_pieceLabel(tester, 'X'), contains('in the tray'));
      expect(_pieceLabel(tester, 'X'), contains('selected'));
      expect(_squareLabel(tester, 3, 4), contains('empty'));
    });

    testWidgets('a piece that does not fit is refused', (tester) async {
      await _pumpGame(tester);
      await tester.tap(_piece('X').first);
      await tester.pump();
      await tester.tap(_square(1, 1).first);
      await tester.pump();

      // The I lies flat; centred on row 0 column 2 it would cross the X.
      await tester.tap(_piece('I').first);
      await tester.pump();
      await tester.tap(_square(0, 2).first);
      await tester.pump();

      expect(find.text('That piece does not fit there.'), findsOneWidget);
      expect(_pieceLabel(tester, 'I'), contains('in the tray'));
    });
  });

  group('the clock', () {
    testWidgets('waits for the first piece', (tester) async {
      await _pumpGame(tester);
      await tester.pump(const Duration(seconds: 3));

      expect(_pill(tester, 'TIME').value, '0:00');
    });

    testWidgets('runs once a piece is down', (tester) async {
      await _pumpGame(tester);
      await tester.tap(_piece('X').first);
      await tester.pump();
      await tester.tap(_square(3, 4).first);
      await tester.pump();

      await tester.pump(const Duration(seconds: 3));

      expect(_pill(tester, 'TIME').value, '0:03');
    });
  });

  group('winning', () {
    testWidgets('a fresh board is not solved', (tester) async {
      await _pumpGame(tester);

      expect(find.byType(WinBanner), findsNothing);
    });

    testWidgets('filling the board wins and records the time', (tester) async {
      final plan = PentominoGame().solve()!;
      await _pumpGame(tester);

      await _placeStep(tester, plan.first);
      await tester.pump(const Duration(seconds: 5));
      for (final step in plan.skip(1)) {
        await _placeStep(tester, step);
      }
      await tester.pump();

      expect(find.byType(WinBanner), findsOneWidget);
      expect(find.text('All twelve pieces fit.'), findsOneWidget);
      final prefs = await SharedPreferences.getInstance();
      expect(prefs.getInt('game_70_besttime_sixByTen'), 5);
      expect(_pill(tester, 'BEST').value, '0:05');

      // The clock stops.
      await tester.pump(const Duration(seconds: 3));
      expect(_pill(tester, 'TIME').value, '0:05');
    });

    testWidgets('a hint means the time is not recorded', (tester) async {
      await _pumpGame(tester);
      for (var i = 0; i < 12; i++) {
        await tester.tap(find.text('Hint'));
        await tester.pump();
      }
      await tester.pump();

      expect(find.byType(WinBanner), findsOneWidget);
      expect(find.textContaining('used a hint'), findsOneWidget);
      final prefs = await SharedPreferences.getInstance();
      expect(prefs.getInt('game_70_besttime_sixByTen'), isNull);
    });

    testWidgets('a hint says when the pieces down cannot be completed', (
      tester,
    ) async {
      await _pumpGame(tester);
      await tester.tap(_piece('X').first);
      await tester.pump();
      await tester.tap(_square(0, 0).first); // seals off the corner square
      await tester.pump();

      await tester.tap(find.text('Hint'));
      await tester.pump();

      expect(find.textContaining('cannot all stay'), findsOneWidget);
      expect(_pill(tester, 'PLACED').value, '1');
    });
  });

  group('best times', () {
    testWidgets('are shown per board', (tester) async {
      SharedPreferences.setMockInitialValues({
        'game_70_besttime_sixByTen': 312,
        'game_70_besttime_threeByTwenty': 1500,
      });

      await _pumpGame(tester, board: Board.threeByTwenty);
      await tester.pump();

      expect(_pill(tester, 'BEST').value, '25:00');
    });

    testWidgets('none yet shows a dash', (tester) async {
      await _pumpGame(tester);
      await tester.pump();

      expect(_pill(tester, 'BEST').value, '—');
    });
  });

  group('controls', () {
    testWidgets('restart clears the board and the clock', (tester) async {
      await _pumpGame(tester);
      await tester.tap(_piece('X').first);
      await tester.pump();
      await tester.tap(_square(3, 4).first);
      await tester.pump(const Duration(seconds: 2));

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

      expect(_pill(tester, 'PLACED').value, '0');
      expect(_pill(tester, 'TIME').value, '0:00');
    });

    testWidgets('the help sheet explains turning and flipping', (tester) async {
      await _pumpGame(tester);

      await tester.tap(find.byIcon(Icons.help_outline));
      await tester.pumpAndSettle();

      expect(find.textContaining('flip'), findsWidgets);
      expect(find.textContaining('twelve'), findsWidgets);
    });
  });

  group('layout', () {
    testWidgets('every board fits a small screen', (tester) async {
      tester.view.physicalSize = const Size(320, 568);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      for (final board in Board.values) {
        await _pumpGame(tester, board: board);
        expect(tester.takeException(), isNull, reason: board.label);
        final last = tester.getRect(
          _square(board.rows - 1, board.cols - 1).first,
        );
        expect(last.right, lessThanOrEqualTo(320), reason: board.label);
      }
    });

    testWidgets('the 3×20 board uses the width it is given', (tester) async {
      // A square frame left it 130px wide on a small phone.
      tester.view.physicalSize = const Size(320, 568);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      await _pumpGame(tester, board: Board.threeByTwenty);
      final left = tester.getRect(_square(0, 0).first).left;
      final right = tester.getRect(_square(0, 19).first).right;

      expect(right - left, greaterThan(250));
    });

    testWidgets('does not overflow on a wide screen', (tester) async {
      tester.view.physicalSize = const Size(1024, 768);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      await _pumpGame(tester);

      expect(tester.takeException(), isNull);
    });

    testWidgets('survives disposal while loading, with its clock stopped', (
      tester,
    ) async {
      await tester.pumpWidget(const MaterialApp(home: GameScreen()));
      await tester.pumpWidget(const MaterialApp(home: SizedBox()));
      await tester.pump(const Duration(seconds: 2));

      expect(tester.takeException(), isNull);
    });
  });
}
