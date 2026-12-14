// Widget tests for the Reversi screen — verifies wiring to ReversiGame.
//
// The computer replies after a delay and may move several times in a row
// when the player has to pass, so these pump generously.
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/core/design/design.dart';
import 'package:gamez/games/game_38_reversi/game_screen.dart';
import 'package:gamez/games/game_38_reversi/logic.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Long enough for the computer to finish its turn.
const _thinking = Duration(seconds: 3);

Future<void> _pumpGame(
  WidgetTester tester, {
  Difficulty difficulty = Difficulty.easy,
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

/// Plays a square through its semantic action.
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

  testWidgets('shows both disc counts and the best pill', (tester) async {
    await _pumpGame(tester);

    expect(_pillValue(tester, 'YOU ●'), '2');
    expect(_pillValue(tester, 'CPU ○'), '2');
    expect(_pillValue(tester, 'BEST'), '0');
  });

  testWidgets('renders the standard opening position', (tester) async {
    await _pumpGame(tester);

    expect(_cellLabel(tester, 3, 3), contains('white'));
    expect(_cellLabel(tester, 3, 4), contains('black'));
    expect(_cellLabel(tester, 4, 3), contains('black'));
    expect(_cellLabel(tester, 4, 4), contains('white'));
    expect(_cellLabel(tester, 0, 0), endsWith('empty'));
  });

  testWidgets('marks the four legal opening moves', (tester) async {
    await _pumpGame(tester);

    for (final (row, col) in const [(2, 3), (3, 2), (4, 5), (5, 4)]) {
      expect(
        _cellLabel(tester, row, col),
        endsWith('playable'),
        reason: '($row,$col) is a legal opening move',
      );
    }
    expect(_cellLabel(tester, 0, 0), endsWith('empty'));
  });

  testWidgets('playing flips the sandwiched disc', (tester) async {
    await _pumpGame(tester);

    await _tapCell(tester, 2, 3);

    expect(_cellLabel(tester, 2, 3), contains('black'));
    expect(
      _cellLabel(tester, 3, 3),
      contains('black'),
      reason: 'the white disc between two black ones flips',
    );
    expect(_pillValue(tester, 'YOU ●'), '4');

    await tester.pump(_thinking);
  });

  testWidgets('the computer replies after a move', (tester) async {
    await _pumpGame(tester);

    await _tapCell(tester, 2, 3);
    expect(find.textContaining('thinking'), findsOneWidget);

    await tester.pump(_thinking);

    expect(find.textContaining('Your turn'), findsOneWidget);
    // Black played one disc and the computer answered, so both sides have
    // discs on the board.
    expect(int.parse(_pillValue(tester, 'CPU ○')), greaterThan(0));
  });

  testWidgets('an illegal square does nothing', (tester) async {
    await _pumpGame(tester);

    await _tapCell(tester, 0, 0);

    expect(_cellLabel(tester, 0, 0), endsWith('empty'));
    expect(find.textContaining('thinking'), findsNothing);
  });

  testWidgets('squares are inert while the computer thinks', (tester) async {
    await _pumpGame(tester);

    await _tapCell(tester, 2, 3);
    await _tapCell(tester, 5, 4);

    expect(_cellLabel(tester, 5, 4), isNot(contains('black')));

    await tester.pump(_thinking);
  });

  testWidgets('a full game reaches a result', (tester) async {
    await _pumpGame(tester);

    var guard = 0;
    while (find.byType(WinBanner).evaluate().isEmpty && guard++ < 80) {
      var played = false;
      for (var r = 0; r < ReversiGame.size && !played; r++) {
        for (var c = 0; c < ReversiGame.size && !played; c++) {
          if (_cellLabel(tester, r, c).endsWith('playable')) {
            await _tapCell(tester, r, c);
            played = true;
          }
        }
      }
      if (!played) break;
      await tester.pump(_thinking);
    }

    expect(find.byType(WinBanner), findsOneWidget);

    // Every disc is accounted for on a finished board.
    final you = int.parse(_pillValue(tester, 'YOU ●'));
    final cpu = int.parse(_pillValue(tester, 'CPU ○'));
    expect(you + cpu, greaterThan(55));
  });

  testWidgets('the difficulty menu starts a fresh game', (tester) async {
    await _pumpGame(tester);

    await _tapCell(tester, 2, 3);
    await tester.pump(_thinking);

    await tester.tap(find.byIcon(Icons.tune));
    await tester.pumpAndSettle();
    await tester.tap(find.text(Difficulty.hard.label).last);
    await tester.pumpAndSettle();

    expect(_pillValue(tester, 'YOU ●'), '2');
    expect(_pillValue(tester, 'CPU ○'), '2');
  });

  testWidgets('play again clears the board', (tester) async {
    await _pumpGame(tester);

    await _tapCell(tester, 2, 3);
    await tester.pump(_thinking);

    await tester.tap(find.byIcon(Icons.refresh));
    await tester.pumpAndSettle();
    if (find.text('New Game').evaluate().isNotEmpty) {
      await tester.tap(find.text('New Game'));
      await tester.pump();
    }

    expect(_pillValue(tester, 'YOU ●'), '2');
    expect(_cellLabel(tester, 2, 3), endsWith('playable'));
  });

  testWidgets('help sheet explains the rules', (tester) async {
    await _pumpGame(tester);

    await tester.tap(find.byIcon(Icons.help_outline));
    await tester.pumpAndSettle();

    expect(find.textContaining('flips'), findsWidgets);
  });

  testWidgets('loads the persisted best streak', (tester) async {
    SharedPreferences.setMockInitialValues({'game_38_bestscore': 5});

    await _pumpGame(tester);
    await tester.pump();

    expect(_pillValue(tester, 'BEST'), '5');
  });

  testWidgets('does not overflow on a small screen', (tester) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await _pumpGame(tester);

    expect(tester.takeException(), isNull);
  });

  testWidgets('survives disposal mid-think', (tester) async {
    // The shipped version had no dispose() and no mounted guard, so this
    // threw "setState() called after dispose()".
    await _pumpGame(tester);

    await _tapCell(tester, 2, 3);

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
