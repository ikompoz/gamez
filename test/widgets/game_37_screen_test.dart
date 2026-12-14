// Widget tests for the Gomoku screen — verifies wiring to GomokuGame.
//
// The board is one painted surface, so intersections have no hit area of
// their own; the semantics carry the tap handler. The computer replies
// after a delay, so these pump that duration.
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/core/design/design.dart';
import 'package:gamez/games/game_37_gomoku/game_screen.dart';
import 'package:gamez/games/game_37_gomoku/logic.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Long enough for the computer to reply.
const _thinking = Duration(milliseconds: 600);

Future<void> _pumpGame(
  WidgetTester tester, {
  Difficulty difficulty = Difficulty.medium,
}) async {
  await tester.pumpWidget(
    MaterialApp(
      home: GameScreen(random: Random(1), difficulty: difficulty),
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

Finder _cellFinder(int row, int col) => find
    .byWidgetPredicate(
      (w) =>
          w is Semantics &&
          (w.properties.label ?? '').startsWith(
            'Row ${row + 1}, column ${col + 1},',
          ),
    )
    .first;

String _cellLabel(WidgetTester tester, int row, int col) =>
    tester.widget<Semantics>(_cellFinder(row, col)).properties.label ?? '';

/// Places a stone through the intersection's semantic action.
Future<void> _tapCell(WidgetTester tester, int row, int col) async {
  final semantics = tester.widget<Semantics>(_cellFinder(row, col));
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

  testWidgets('shows streak, tally and best pills', (tester) async {
    await _pumpGame(tester);

    expect(_pillValue(tester, 'STREAK'), '0');
    expect(_pillValue(tester, 'W/L'), '0/0');
    expect(_pillValue(tester, 'BEST'), '0');
  });

  testWidgets('every intersection of the 15x15 board is addressable', (
    tester,
  ) async {
    await _pumpGame(tester);

    // Corners and centre stand in for the whole lattice.
    for (final (row, col) in const [
      (0, 0),
      (0, 14),
      (14, 0),
      (14, 14),
      (7, 7),
    ]) {
      expect(_cellFinder(row, col), findsOneWidget, reason: '($row,$col)');
      expect(_cellLabel(tester, row, col), endsWith('empty'));
    }
  });

  testWidgets('tapping places a black stone and the computer replies', (
    tester,
  ) async {
    await _pumpGame(tester);

    await _tapCell(tester, 7, 7);

    expect(_cellLabel(tester, 7, 7), contains('black'));
    expect(find.textContaining('thinking'), findsOneWidget);

    await tester.pump(_thinking);

    expect(find.textContaining('Your turn'), findsOneWidget);
  });

  testWidgets('an occupied intersection cannot be taken', (tester) async {
    await _pumpGame(tester);

    await _tapCell(tester, 7, 7);
    await tester.pump(_thinking);
    await _tapCell(tester, 7, 7);

    expect(_cellLabel(tester, 7, 7), contains('black'));
  });

  testWidgets('intersections are inert while the computer thinks', (
    tester,
  ) async {
    await _pumpGame(tester);

    await _tapCell(tester, 7, 7);
    await _tapCell(tester, 0, 0);

    expect(_cellLabel(tester, 0, 0), endsWith('empty'));

    await tester.pump(_thinking);
  });

  testWidgets('tapping the painted board places a stone', (tester) async {
    // The other tests drive intersections through semantics; this one
    // exercises the coordinate hit-testing the player actually uses.
    await _pumpGame(tester);

    final board = tester.getRect(
      find
          .descendant(
            of: find.byType(GameBoard),
            matching: find.byType(AspectRatio),
          )
          .last,
    );
    final step = board.width / GomokuGame.size;

    await tester.tapAt(Offset(board.left + step * 7.5, board.top + step * 7.5));
    await tester.pump();

    expect(_cellLabel(tester, 7, 7), contains('black'));

    await tester.pump(_thinking);
  });

  testWidgets('a finished game shows the banner and marks the line', (
    tester,
  ) async {
    // Plays until somebody makes five. The computer defends well, so
    // which side wins is not fixed — but a finished game must always show
    // the banner and mark the line that ended it.
    await _pumpGame(tester, difficulty: Difficulty.easy);

    var guard = 0;
    while (find.byType(WinBanner).evaluate().isEmpty && guard++ < 120) {
      var played = false;
      for (var row = 0; row < GomokuGame.size && !played; row++) {
        for (var col = 0; col < GomokuGame.size && !played; col++) {
          if (_cellLabel(tester, row, col).endsWith('empty')) {
            await _tapCell(tester, row, col);
            played = true;
          }
        }
      }
      if (!played) break;
      await tester.pump(_thinking);
    }

    expect(
      find.byType(WinBanner),
      findsOneWidget,
      reason: 'the game has to reach a result',
    );

    final marked = find.byWidgetPredicate(
      (w) =>
          w is Semantics && (w.properties.label ?? '').contains('winning line'),
    );
    expect(
      marked,
      findsWidgets,
      reason: 'the five stones that ended it are highlighted',
    );
  });

  testWidgets('undo takes back the move and the reply', (tester) async {
    await _pumpGame(tester);

    await _tapCell(tester, 7, 7);
    await tester.pump(_thinking);

    await tester.tap(find.byIcon(Icons.undo));
    await tester.pump();

    expect(_cellLabel(tester, 7, 7), endsWith('empty'));
    expect(find.textContaining('Your turn'), findsOneWidget);
  });

  testWidgets('undo is disabled on an empty board', (tester) async {
    await _pumpGame(tester);

    final button = tester.widget<IconButton>(
      find.ancestor(
        of: find.byIcon(Icons.undo),
        matching: find.byType(IconButton),
      ),
    );

    expect(button.onPressed, isNull);
  });

  testWidgets('the difficulty menu starts a fresh game', (tester) async {
    await _pumpGame(tester);

    await _tapCell(tester, 7, 7);
    await tester.pump(_thinking);

    await tester.tap(find.byIcon(Icons.tune));
    await tester.pumpAndSettle();
    await tester.tap(find.text(Difficulty.hard.label).last);
    await tester.pumpAndSettle();

    expect(_cellLabel(tester, 7, 7), endsWith('empty'));
    expect(_pillValue(tester, 'STREAK'), '0');
  });

  testWidgets('play again clears the board', (tester) async {
    await _pumpGame(tester);

    await _tapCell(tester, 7, 7);
    await tester.pump(_thinking);

    await tester.tap(find.byIcon(Icons.refresh));
    await tester.pumpAndSettle();
    if (find.text('New Game').evaluate().isNotEmpty) {
      await tester.tap(find.text('New Game'));
      await tester.pump();
    }

    expect(_cellLabel(tester, 7, 7), endsWith('empty'));
  });

  testWidgets('help sheet explains the rules', (tester) async {
    await _pumpGame(tester);

    await tester.tap(find.byIcon(Icons.help_outline));
    await tester.pumpAndSettle();

    expect(find.textContaining('five'), findsWidgets);
  });

  testWidgets('loads the persisted best streak', (tester) async {
    SharedPreferences.setMockInitialValues({'game_37_bestscore': 6});

    await _pumpGame(tester);
    await tester.pump();

    expect(_pillValue(tester, 'BEST'), '6');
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

    await _tapCell(tester, 7, 7);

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
