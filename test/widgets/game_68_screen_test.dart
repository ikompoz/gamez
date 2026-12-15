// Widget tests for the Block Puzzle screen.
//
// The shipped screen chose where every piece went: a tap on the tray put
// the piece at the first position that fitted, scanning from the top
// left. These tests cover the player's own placement — dragging a piece
// onto the board, or tapping a piece and then a square — together with
// scoring, line clears, the end of the game and the best score.
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/core/design/design.dart';
import 'package:gamez/games/game_68_block_puzzle/game_screen.dart';
import 'package:gamez/games/game_68_block_puzzle/logic.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> _pumpGame(WidgetTester tester, {int seed = 3}) async {
  await tester.pumpWidget(MaterialApp(home: GameScreen(random: Random(seed))));
  await tester.pump();
}

List<String> _labels(WidgetTester tester, String prefix) => tester
    .widgetList<Semantics>(find.byType(Semantics))
    .map((w) => w.properties.label)
    .whereType<String>()
    .where((label) => label.startsWith(prefix))
    .toList();

int _filled(WidgetTester tester) =>
    _labels(tester, 'Row ').where((l) => l.endsWith('filled')).length;

Finder _piece(int index) => find.byWidgetPredicate(
  (w) =>
      w is Semantics &&
      (w.properties.label ?? '').startsWith('Piece ${index + 1} of 3,'),
);

String _pieceLabel(WidgetTester tester, int index) =>
    _labels(tester, 'Piece ${index + 1} of 3,').single;

Finder _square(int row, int col) => find.byWidgetPredicate(
  (w) =>
      w is Semantics &&
      (w.properties.label ?? '').startsWith(
        'Row ${row + 1}, column ${col + 1},',
      ),
);

bool _isFilled(WidgetTester tester, int row, int col) => _labels(
  tester,
  'Row ${row + 1}, column ${col + 1},',
).single.endsWith('filled');

ScorePill _pill(WidgetTester tester, String label) => tester.widget<ScorePill>(
  find.byWidgetPredicate(
    (w) => w is ScorePill && w.label.toUpperCase().contains(label),
  ),
);

/// Places a hand piece through the UI by tapping it, then the square its
/// middle should land on.
Future<void> _placeByTap(
  WidgetTester tester,
  Piece piece,
  int index,
  int top,
  int left,
) async {
  await tester.tap(_piece(index).first);
  await tester.pump();
  await tester.tap(
    _square(top + (piece.height - 1) ~/ 2, left + (piece.width - 1) ~/ 2).first,
  );
  await tester.pump();
}

/// A deterministic game played by a simple bot on the logic alone:
/// clear the most lines it can, otherwise take the first fit. Returns
/// each move with the piece it used.
List<(Piece, int, int, int)> _botGame(
  int seed, {
  bool Function(BlockPuzzleGame game, PlaceResult last)? stopAfter,
}) {
  final game = BlockPuzzleGame(random: Random(seed));
  final moves = <(Piece, int, int, int)>[];
  while (!game.isGameOver) {
    (int, int, int)? best;
    var bestLines = -1;
    for (var i = 0; i < 3; i++) {
      final piece = game.pieceAt(i);
      if (piece == null) continue;
      for (var r = 0; r < 10; r++) {
        for (var c = 0; c < 10; c++) {
          if (!game.canPlace(piece, r, c)) continue;
          final trial = BlockPuzzleGame.fromRows(
            [
              for (var rr = 0; rr < 10; rr++)
                [
                  for (var cc = 0; cc < 10; cc++)
                    game.isFilled(rr, cc) ? '#' : '.',
                ].join(),
            ],
            hand: [piece],
          );
          final lines = trial.place(0, r, c)!.linesCleared;
          if (lines > bestLines) {
            bestLines = lines;
            best = (i, r, c);
          }
        }
      }
    }
    final (i, r, c) = best!;
    final piece = game.pieceAt(i)!;
    final result = game.place(i, r, c)!;
    moves.add((piece, i, r, c));
    if (stopAfter != null && stopAfter(game, result)) break;
  }
  return moves;
}

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  group('the board', () {
    testWidgets('renders the shared game shell', (tester) async {
      await _pumpGame(tester);

      expect(find.byType(GameScaffold), findsOneWidget);
      expect(find.byType(ScoreBar), findsOneWidget);
      expect(find.text('Block Puzzle'), findsOneWidget);
    });

    testWidgets('is a 10×10 grid, as specified', (tester) async {
      // The shipped board was 8×8.
      await _pumpGame(tester);

      expect(_labels(tester, 'Row ').length, 100);
    });

    testWidgets('opens empty with three pieces to place', (tester) async {
      await _pumpGame(tester);

      expect(_filled(tester), 0);
      expect(_labels(tester, 'Piece ').length, 3);
      expect(_pill(tester, 'SCORE').value, '0');
    });
  });

  group('placing by tap', () {
    testWidgets('a tap selects a piece and a second tap lets it go', (
      tester,
    ) async {
      await _pumpGame(tester);

      await tester.tap(_piece(1).first);
      await tester.pump();
      expect(_pieceLabel(tester, 1), contains('selected'));

      await tester.tap(_piece(1).first);
      await tester.pump();
      expect(_pieceLabel(tester, 1), isNot(contains('selected')));
    });

    testWidgets('the piece lands where the player chooses', (tester) async {
      // The headline defect: the old screen chose the position itself,
      // always the first fit from the top-left.
      final reference = BlockPuzzleGame(random: Random(3));
      final piece = reference.pieceAt(0)!;
      const top = 6, left = 4;

      await _pumpGame(tester);
      await _placeByTap(tester, piece, 0, top, left);

      for (final (r, c) in piece.cells) {
        expect(_isFilled(tester, top + r, left + c), isTrue);
      }
      expect(_filled(tester), piece.size);
      expect(
        _isFilled(tester, 0, 0),
        isFalse,
        reason: 'not dropped at the first fit',
      );
      expect(_pieceLabel(tester, 0), contains('placed'));
      expect(_pill(tester, 'SCORE').value, '${piece.size}');
    });

    testWidgets('a square tapped with no piece chosen asks for one', (
      tester,
    ) async {
      await _pumpGame(tester);

      await tester.tap(_square(4, 4).first);
      await tester.pump();

      expect(find.text('Pick a piece first.'), findsOneWidget);
      expect(_filled(tester), 0);
    });

    testWidgets('a piece that does not fit there is refused', (tester) async {
      final reference = BlockPuzzleGame(random: Random(3));
      final first = reference.pieceAt(0)!;
      final second = reference.pieceAt(1)!;

      await _pumpGame(tester);
      await _placeByTap(tester, first, 0, 4, 4);
      final before = _filled(tester);

      // Aim the second piece straight at the first.
      await tester.tap(_piece(1).first);
      await tester.pump();
      final (r0, c0) = first.cells.first;
      await tester.tap(_square(4 + r0, 4 + c0).first);
      await tester.pump();

      reference.place(0, 4, 4);
      final (top, left) = BlockPuzzleGame.originFor(second, 4 + r0, 4 + c0);
      expect(
        reference.canPlace(second, top, left),
        isFalse,
        reason: 'the fixture really overlaps',
      );
      expect(_filled(tester), before);
      expect(find.text('That piece does not fit there.'), findsOneWidget);
      expect(
        _pieceLabel(tester, 1),
        contains('selected'),
        reason: 'the piece stays in hand to try again',
      );
    });
  });

  group('placing by drag', () {
    testWidgets('a dragged piece lands under where it is dropped', (
      tester,
    ) async {
      final reference = BlockPuzzleGame(random: Random(3));
      final piece = reference.pieceAt(2)!;
      const top = 2, left = 3;

      await _pumpGame(tester);
      final corner = tester.getRect(_square(0, 0).first);
      final cell = corner.width;
      // The piece rides above the finger: its top-left is offset from the
      // pointer by half its width and its height plus a cell and a half.
      final anchor = Offset(
        piece.width * cell / 2,
        piece.height * cell + cell * 1.5,
      );
      final drop = corner.topLeft + Offset(left * cell, top * cell) + anchor;

      final gesture = await tester.startGesture(
        tester.getCenter(_piece(2).first),
      );
      await gesture.moveBy(const Offset(0, -30));
      await tester.pump();
      await gesture.moveTo(drop);
      await tester.pump();
      await gesture.up();
      await tester.pump();

      for (final (r, c) in piece.cells) {
        expect(
          _isFilled(tester, top + r, left + c),
          isTrue,
          reason: 'square ${top + r},${left + c}',
        );
      }
      expect(_filled(tester), piece.size);
    });

    testWidgets('a dragged piece can land on the bottom row', (tester) async {
      // The piece rides above the finger, so a drop on the bottom row is
      // made with the finger below the board. With only the board as the
      // drop zone it was ignored.
      final reference = BlockPuzzleGame(random: Random(3));
      final piece = reference.pieceAt(0)!;
      final top = BlockPuzzleGame.boardSize - piece.height;
      const left = 0;

      await _pumpGame(tester);
      final corner = tester.getRect(_square(0, 0).first);
      final cell = corner.width;
      final drop =
          corner.topLeft +
          Offset(left * cell, top * cell) +
          Offset(piece.width * cell / 2, piece.height * cell + cell * 1.5);

      final gesture = await tester.startGesture(
        tester.getCenter(_piece(0).first),
      );
      await gesture.moveBy(const Offset(0, -30));
      await tester.pump();
      await gesture.moveTo(drop);
      await tester.pump();
      await gesture.up();
      await tester.pump();

      for (final (r, c) in piece.cells) {
        expect(_isFilled(tester, top + r, left + c), isTrue);
      }
    });

    testWidgets('a piece dropped off the board stays in hand', (tester) async {
      await _pumpGame(tester);

      final gesture = await tester.startGesture(
        tester.getCenter(_piece(0).first),
      );
      await gesture.moveBy(const Offset(0, -10));
      await tester.pump();
      await gesture.moveBy(const Offset(0, 20));
      await tester.pump();
      await gesture.up();
      await tester.pump();

      expect(_filled(tester), 0);
      expect(_pieceLabel(tester, 0), isNot(contains('placed')));
    });
  });

  group('scoring', () {
    testWidgets('a cleared line empties its squares and counts', (
      tester,
    ) async {
      var cleared = false;
      final moves = _botGame(
        3,
        stopAfter: (game, last) {
          cleared = last.linesCleared > 0;
          return cleared;
        },
      );
      expect(cleared, isTrue, reason: 'the bot should clear a line');

      await _pumpGame(tester);
      for (final (piece, i, r, c) in moves) {
        await _placeByTap(tester, piece, i, r, c);
      }

      expect(int.parse(_pill(tester, 'LINES').value), greaterThan(0));
      final replay = BlockPuzzleGame(random: Random(3));
      for (final (_, i, r, c) in moves) {
        replay.place(i, r, c);
      }
      expect(_filled(tester), replay.filledCount);
      expect(_pill(tester, 'SCORE').value, '${replay.score}');
    });

    testWidgets('a new hand arrives after the third piece', (tester) async {
      final moves = _botGame(3).take(3).toList();

      await _pumpGame(tester);
      for (final (piece, i, r, c) in moves) {
        await _placeByTap(tester, piece, i, r, c);
      }

      for (var i = 0; i < 3; i++) {
        expect(_pieceLabel(tester, i), isNot(contains('placed')));
      }
    });
  });

  group('the end of the game', () {
    testWidgets('a fresh game is not over', (tester) async {
      await _pumpGame(tester);

      expect(find.byType(WinBanner), findsNothing);
    });

    testWidgets('running out of room ends the game and records the best', (
      tester,
    ) async {
      final moves = _botGame(3);

      await _pumpGame(tester);
      for (final (piece, i, r, c) in moves) {
        await _placeByTap(tester, piece, i, r, c);
      }
      await tester.pumpAndSettle();

      final banner = tester.widget<WinBanner>(find.byType(WinBanner));
      expect(banner.outcome, GameOutcome.lost);
      expect(banner.isNewRecord, isTrue);
      expect(find.text('No room left for any piece.'), findsOneWidget);

      final score = int.parse(_pill(tester, 'SCORE').value);
      final prefs = await SharedPreferences.getInstance();
      expect(prefs.getInt('game_68_bestscore'), score);
    });

    testWidgets('play again starts a fresh board', (tester) async {
      final moves = _botGame(3);

      await _pumpGame(tester);
      for (final (piece, i, r, c) in moves) {
        await _placeByTap(tester, piece, i, r, c);
      }
      await tester.pumpAndSettle();

      final banner = tester.widget<WinBanner>(find.byType(WinBanner));
      banner.onPlayAgain!();
      await tester.pumpAndSettle();

      expect(find.byType(WinBanner), findsNothing);
      expect(_filled(tester), 0);
      expect(_pill(tester, 'SCORE').value, '0');
    });
  });

  group('best score', () {
    testWidgets('a stored best is shown', (tester) async {
      SharedPreferences.setMockInitialValues({'game_68_bestscore': 412});

      await _pumpGame(tester);
      await tester.pump();

      expect(_pill(tester, 'BEST').value, '412');
    });

    testWidgets('the best rises with the score once passed', (tester) async {
      final reference = BlockPuzzleGame(random: Random(3));
      final piece = reference.pieceAt(0)!;

      await _pumpGame(tester);
      await _placeByTap(tester, piece, 0, 0, 0);

      expect(_pill(tester, 'BEST').value, '${piece.size}');
      final prefs = await SharedPreferences.getInstance();
      expect(prefs.getInt('game_68_bestscore'), piece.size);
    });

    testWidgets('a score below the old best is not a new record', (
      tester,
    ) async {
      final moves = _botGame(3);
      final replay = BlockPuzzleGame(random: Random(3));
      for (final (_, i, r, c) in moves) {
        replay.place(i, r, c);
      }
      SharedPreferences.setMockInitialValues({
        'game_68_bestscore': replay.score + 100,
      });

      await _pumpGame(tester);
      await tester.pump();
      for (final (piece, i, r, c) in moves) {
        await _placeByTap(tester, piece, i, r, c);
      }
      await tester.pumpAndSettle();

      final banner = tester.widget<WinBanner>(find.byType(WinBanner));
      expect(banner.isNewRecord, isFalse);
      expect(_pill(tester, 'BEST').value, '${replay.score + 100}');
    });
  });

  group('controls', () {
    testWidgets('a new game clears the board', (tester) async {
      final reference = BlockPuzzleGame(random: Random(3));
      await _pumpGame(tester);
      await _placeByTap(tester, reference.pieceAt(0)!, 0, 0, 0);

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

      expect(_filled(tester), 0);
      expect(_pill(tester, 'SCORE').value, '0');
    });

    testWidgets('the help sheet explains rows, columns and dragging', (
      tester,
    ) async {
      await _pumpGame(tester);

      await tester.tap(find.byIcon(Icons.help_outline));
      await tester.pumpAndSettle();

      expect(find.textContaining('row'), findsWidgets);
      expect(find.textContaining('Drag'), findsWidgets);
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

    testWidgets('the tray fits a narrow screen', (tester) async {
      // The widest pieces are five squares across; three must sit side
      // by side inside 320px.
      tester.view.physicalSize = const Size(320, 568);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      for (var seed = 0; seed < 8; seed++) {
        await _pumpGame(tester, seed: seed);
        for (var i = 0; i < 3; i++) {
          final rect = tester.getRect(_piece(i).first);
          expect(rect.left, greaterThanOrEqualTo(0));
          expect(rect.right, lessThanOrEqualTo(320));
          expect(rect.bottom, lessThanOrEqualTo(568));
        }
      }
    });

    testWidgets('does not overflow on a wide screen', (tester) async {
      tester.view.physicalSize = const Size(1024, 768);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      await _pumpGame(tester);

      expect(tester.takeException(), isNull);
    });

    testWidgets('survives disposal while loading the best score', (
      tester,
    ) async {
      // The shipped screen called setState after an await with no
      // mounted check.
      await tester.pumpWidget(const MaterialApp(home: GameScreen()));
      await tester.pumpWidget(const MaterialApp(home: SizedBox()));
      await tester.pump();

      expect(tester.takeException(), isNull);
    });
  });
}
