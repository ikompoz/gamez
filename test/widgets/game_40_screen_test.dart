// Widget tests for the Checkers screen — verifies wiring to CheckersGame.
//
// The computer replies after a delay and plays multi-jumps one hop at a
// time, so these pump generously.
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/core/design/design.dart';
import 'package:gamez/games/game_40_checkers/game_screen.dart';
import 'package:gamez/games/game_40_checkers/logic.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Long enough for the computer to finish a turn, multi-jumps included.
const _thinking = Duration(seconds: 5);

Future<void> _pumpGame(
  WidgetTester tester, {
  Difficulty difficulty = Difficulty.easy,
}) async {
  await tester.pumpWidget(
    MaterialApp(
      home: GameScreen(random: Random(3), difficulty: difficulty),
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

Finder _squareFinder(int row, int col) => find
    .byWidgetPredicate(
      (w) =>
          w is Semantics &&
          (w.properties.label ?? '').startsWith(
            'Row ${row + 1}, column ${col + 1},',
          ),
    )
    .first;

String _squareLabel(WidgetTester tester, int row, int col) =>
    tester.widget<Semantics>(_squareFinder(row, col)).properties.label ?? '';

/// Taps a square through its semantic action.
Future<void> _tapSquare(WidgetTester tester, int row, int col) async {
  final semantics = tester.widget<Semantics>(_squareFinder(row, col));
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

  testWidgets('shows both piece counts and the best pill', (tester) async {
    await _pumpGame(tester);

    expect(_pillValue(tester, 'YOU'), '12');
    expect(_pillValue(tester, 'CPU'), '12');
    expect(_pillValue(tester, 'BEST'), '0');
  });

  testWidgets('renders the opening position', (tester) async {
    await _pumpGame(tester);

    expect(_squareLabel(tester, 0, 1), contains('black piece'));
    expect(_squareLabel(tester, 5, 0), contains('red piece'));
    expect(_squareLabel(tester, 3, 0), contains('empty'));
  });

  testWidgets('marks the pieces that can move', (tester) async {
    await _pumpGame(tester);

    // A red piece on the front row can advance.
    expect(_squareLabel(tester, 5, 0), contains('movable'));
    // One behind it cannot, since it is blocked.
    expect(_squareLabel(tester, 7, 0), isNot(contains('movable')));
  });

  testWidgets('tapping a piece selects it and marks destinations', (
    tester,
  ) async {
    await _pumpGame(tester);

    await _tapSquare(tester, 5, 0);

    expect(_squareLabel(tester, 5, 0), contains('selected'));
    expect(_squareLabel(tester, 4, 1), contains('can move here'));
  });

  testWidgets('tapping a destination moves the piece', (tester) async {
    await _pumpGame(tester);

    await _tapSquare(tester, 5, 0);
    await _tapSquare(tester, 4, 1);

    expect(_squareLabel(tester, 4, 1), contains('red piece'));
    expect(_squareLabel(tester, 5, 0), contains('empty'));

    await tester.pump(_thinking);
  });

  testWidgets('tapping the selected piece puts it down', (tester) async {
    await _pumpGame(tester);

    await _tapSquare(tester, 5, 0);
    await _tapSquare(tester, 5, 0);

    expect(_squareLabel(tester, 5, 0), isNot(contains('selected')));
  });

  testWidgets('a piece that cannot move is not selectable', (tester) async {
    await _pumpGame(tester);

    await _tapSquare(tester, 7, 0);

    expect(_squareLabel(tester, 7, 0), isNot(contains('selected')));
  });

  testWidgets('the computer replies after a move', (tester) async {
    await _pumpGame(tester);

    await _tapSquare(tester, 5, 0);
    await _tapSquare(tester, 4, 1);

    expect(find.textContaining('thinking'), findsOneWidget);

    await tester.pump(_thinking);

    expect(find.textContaining('Your turn'), findsOneWidget);
  });

  testWidgets('squares are inert while the computer thinks', (tester) async {
    await _pumpGame(tester);

    await _tapSquare(tester, 5, 0);
    await _tapSquare(tester, 4, 1);
    await _tapSquare(tester, 5, 2);

    expect(_squareLabel(tester, 5, 2), isNot(contains('selected')));

    await tester.pump(_thinking);
  });

  testWidgets('a full game reaches a result', (tester) async {
    await _pumpGame(tester);

    var guard = 0;
    while (find.byType(WinBanner).evaluate().isEmpty && guard++ < 200) {
      // Find a movable piece and one of its destinations.
      String? fromLabel;
      var fromRow = 0, fromCol = 0;

      for (var r = 0; r < CheckersGame.size && fromLabel == null; r++) {
        for (var c = 0; c < CheckersGame.size; c++) {
          if (_squareLabel(tester, r, c).contains('movable')) {
            fromLabel = _squareLabel(tester, r, c);
            fromRow = r;
            fromCol = c;
            break;
          }
        }
      }
      if (fromLabel == null) break;

      await _tapSquare(tester, fromRow, fromCol);

      var moved = false;
      for (var r = 0; r < CheckersGame.size && !moved; r++) {
        for (var c = 0; c < CheckersGame.size && !moved; c++) {
          if (_squareLabel(tester, r, c).contains('can move here')) {
            await _tapSquare(tester, r, c);
            moved = true;
          }
        }
      }
      if (!moved) break;

      await tester.pump(_thinking);
    }

    expect(find.byType(WinBanner), findsOneWidget);

    // A real game, not an early bail-out: pieces were actually captured.
    final you = int.parse(_pillValue(tester, 'YOU'));
    final cpu = int.parse(_pillValue(tester, 'CPU'));
    expect(you + cpu, lessThan(24), reason: 'captures happened');
    expect(guard, greaterThan(5), reason: 'the loop ran a real game');
  });

  testWidgets('the difficulty menu starts a fresh game', (tester) async {
    await _pumpGame(tester);

    await _tapSquare(tester, 5, 0);
    await _tapSquare(tester, 4, 1);
    await tester.pump(_thinking);

    await tester.tap(find.byIcon(Icons.tune));
    await tester.pumpAndSettle();
    await tester.tap(find.text(Difficulty.hard.label).last);
    await tester.pumpAndSettle();

    expect(_pillValue(tester, 'YOU'), '12');
    expect(_pillValue(tester, 'CPU'), '12');
    expect(_squareLabel(tester, 5, 0), contains('red piece'));
  });

  testWidgets('play again clears the board', (tester) async {
    await _pumpGame(tester);

    await _tapSquare(tester, 5, 0);
    await _tapSquare(tester, 4, 1);
    await tester.pump(_thinking);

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

    expect(_pillValue(tester, 'YOU'), '12');
    expect(_squareLabel(tester, 5, 0), contains('red piece'));
  });

  testWidgets('help sheet explains compulsory capture', (tester) async {
    await _pumpGame(tester);

    await tester.tap(find.byIcon(Icons.help_outline));
    await tester.pumpAndSettle();

    expect(find.textContaining('compulsory'), findsWidgets);
  });

  testWidgets('loads the persisted best streak', (tester) async {
    SharedPreferences.setMockInitialValues({'game_40_bestscore': 4});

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

    await _tapSquare(tester, 5, 0);
    await _tapSquare(tester, 4, 1);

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
