// Widget tests for the Tic-Tac-Toe screen — verifies wiring to
// TicTacToeGame.
//
// The computer replies after a delay, so these pump that duration.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/core/design/design.dart';
import 'package:gamez/games/game_36_tic_tac_toe/game_screen.dart';
import 'package:gamez/games/game_36_tic_tac_toe/logic.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Long enough for the computer to reply.
const _thinking = Duration(milliseconds: 600);

Future<void> _pumpGame(
  WidgetTester tester, {
  Variant variant = Variant.classic,
}) async {
  await tester.pumpWidget(MaterialApp(home: GameScreen(variant: variant)));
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

Future<void> _tapCell(WidgetTester tester, int row, int col) async {
  await tester.tap(_cellFinder(row, col));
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

  testWidgets('shows streak, record and best pills', (tester) async {
    await _pumpGame(tester);

    expect(_pillValue(tester, 'STREAK'), '0');
    expect(_pillValue(tester, 'W/D/L'), '0/0/0');
    expect(_pillValue(tester, 'BEST'), '0');
  });

  testWidgets('renders a 3x3 grid of empty cells', (tester) async {
    await _pumpGame(tester);

    for (var r = 0; r < 3; r++) {
      for (var c = 0; c < 3; c++) {
        expect(
          _cellLabel(tester, r, c),
          endsWith('empty'),
          reason: 'cell ($r,$c)',
        );
      }
    }
  });

  testWidgets('tapping places an X and the computer replies', (tester) async {
    await _pumpGame(tester);

    await _tapCell(tester, 1, 1);

    expect(_cellLabel(tester, 1, 1), contains('X'));
    expect(find.textContaining('thinking'), findsOneWidget);

    await tester.pump(_thinking);

    // The computer has now placed an O somewhere.
    var found = false;
    for (var r = 0; r < 3 && !found; r++) {
      for (var c = 0; c < 3; c++) {
        if (_cellLabel(tester, r, c).contains('O')) found = true;
      }
    }
    expect(found, isTrue);
    expect(find.textContaining('Your turn'), findsOneWidget);
  });

  testWidgets('an occupied cell cannot be taken', (tester) async {
    await _pumpGame(tester);

    await _tapCell(tester, 0, 0);
    await tester.pump(_thinking);
    await _tapCell(tester, 0, 0);

    expect(_cellLabel(tester, 0, 0), contains('X'));
  });

  testWidgets('cells cannot be tapped while the computer thinks', (
    tester,
  ) async {
    await _pumpGame(tester);

    await _tapCell(tester, 0, 0);
    await _tapCell(tester, 1, 1);

    expect(_cellLabel(tester, 1, 1), endsWith('empty'));

    await tester.pump(_thinking);
  });

  testWidgets('the player never wins at 3x3', (tester) async {
    // The AI is unbeatable, so playing it out always ends in a draw or a
    // loss. This drives a whole game rather than asserting a single move.
    await _pumpGame(tester);

    for (var i = 0; i < 9; i++) {
      if (find.byType(WinBanner).evaluate().isNotEmpty) break;

      var played = false;
      for (var r = 0; r < 3 && !played; r++) {
        for (var c = 0; c < 3 && !played; c++) {
          if (_cellLabel(tester, r, c).endsWith('empty')) {
            await _tapCell(tester, r, c);
            played = true;
          }
        }
      }
      if (!played) break;
      await tester.pump(_thinking);
    }

    expect(find.byType(WinBanner), findsOneWidget);
    expect(find.textContaining('You win'), findsNothing);
    expect(_pillValue(tester, 'STREAK'), '0');
  });

  testWidgets('the winning line is highlighted', (tester) async {
    await _pumpGame(tester);

    for (var i = 0; i < 9; i++) {
      if (find.byType(WinBanner).evaluate().isNotEmpty) break;

      var played = false;
      for (var r = 0; r < 3 && !played; r++) {
        for (var c = 0; c < 3 && !played; c++) {
          if (_cellLabel(tester, r, c).endsWith('empty')) {
            await _tapCell(tester, r, c);
            played = true;
          }
        }
      }
      if (!played) break;
      await tester.pump(_thinking);
    }

    // If the computer won, its line is marked. A draw marks nothing.
    final marked = find.byWidgetPredicate(
      (w) =>
          w is Semantics && (w.properties.label ?? '').contains('winning line'),
    );
    final drew = find.textContaining('draw').evaluate().isNotEmpty;

    expect(drew || marked.evaluate().isNotEmpty, isTrue);
  });

  testWidgets('the variant menu switches to Gomoku', (tester) async {
    await _pumpGame(tester);

    await tester.tap(find.byIcon(Icons.grid_view));
    await tester.pumpAndSettle();
    await tester.tap(find.text(Variant.gomoku.label).last);
    await tester.pumpAndSettle();

    // A 5x5 board has a row 5.
    expect(_cellFinder(4, 4), findsOneWidget);
  });

  testWidgets('Gomoku plays on the larger board', (tester) async {
    await _pumpGame(tester, variant: Variant.gomoku);

    await _tapCell(tester, 2, 2);
    await tester.pump(_thinking);

    expect(_cellLabel(tester, 2, 2), contains('X'));
    expect(find.textContaining('Your turn'), findsOneWidget);
  });

  testWidgets('play again clears the board', (tester) async {
    await _pumpGame(tester);

    for (var i = 0; i < 9; i++) {
      if (find.byType(WinBanner).evaluate().isNotEmpty) break;

      var played = false;
      for (var r = 0; r < 3 && !played; r++) {
        for (var c = 0; c < 3 && !played; c++) {
          if (_cellLabel(tester, r, c).endsWith('empty')) {
            await _tapCell(tester, r, c);
            played = true;
          }
        }
      }
      if (!played) break;
      await tester.pump(_thinking);
    }

    await tester.tap(find.text('Play Again'));
    await tester.pump();

    expect(find.byType(WinBanner), findsNothing);
    expect(_cellLabel(tester, 0, 0), endsWith('empty'));
  });

  testWidgets('help sheet explains the rules', (tester) async {
    await _pumpGame(tester);

    await tester.tap(find.byIcon(Icons.help_outline));
    await tester.pumpAndSettle();

    expect(find.textContaining('You are X'), findsWidgets);
  });

  testWidgets('loads the persisted best streak', (tester) async {
    SharedPreferences.setMockInitialValues({'game_36_bestscore': 3});

    await _pumpGame(tester);
    await tester.pump();

    expect(_pillValue(tester, 'BEST'), '3');
  });

  testWidgets('does not overflow on a small screen', (tester) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await _pumpGame(tester, variant: Variant.gomoku);

    expect(tester.takeException(), isNull);
  });

  testWidgets('survives disposal mid-think', (tester) async {
    await _pumpGame(tester);

    await _tapCell(tester, 0, 0);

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
