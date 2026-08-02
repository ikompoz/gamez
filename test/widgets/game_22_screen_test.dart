// Widget tests for the 8 Puzzle screen — verifies wiring to SlidingPuzzle
// and EightPuzzleSolver.
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/core/design/design.dart';
import 'package:gamez/games/game_22_number_puzzle/game_screen.dart';
import 'package:gamez/games/game_22_number_puzzle/logic.dart';
import 'package:shared_preferences/shared_preferences.dart';

const int _seed = 4;

/// The board the seeded screen will deal.
SlidingPuzzle get _reference =>
    SlidingPuzzle(size: kEightPuzzleSize, random: Random(_seed));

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

/// Taps the tile showing [value].
Future<void> _tapTile(WidgetTester tester, int value) async {
  await tester.tap(
    find
        .byWidgetPredicate(
          (w) =>
              w is Semantics &&
              (w.properties.label ?? '').startsWith('Tile $value,'),
        )
        .first,
  );
  await tester.pump();
}

/// Solves the board by following the optimal path.
Future<void> _solve(WidgetTester tester) async {
  final board = _reference;
  final taps = EightPuzzleSolver.solve(board.tiles)!;

  for (final index in taps) {
    // The path is in tile indices; translate to the value sitting there.
    final value = board.tiles[index];
    board.move(index);
    await _tapTile(tester, value);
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

  testWidgets('shows moves, target and best pills', (tester) async {
    await _pumpGame(tester);

    expect(_pillValue(tester, 'MOVES'), '0');
    expect(_pillValue(tester, 'BEST'), '—');
  });

  testWidgets('the target is the optimal move count', (tester) async {
    // The spec asks for the BFS-optimal count alongside the player's own.
    await _pumpGame(tester);

    final optimal = EightPuzzleSolver.optimalMoves(_reference.tiles)!;

    expect(_pillValue(tester, 'TARGET'), '$optimal');
    expect(optimal, greaterThan(0));
  });

  testWidgets('renders eight tiles and one gap', (tester) async {
    await _pumpGame(tester);

    for (var value = 1; value <= 8; value++) {
      expect(
        find.byWidgetPredicate(
          (w) =>
              w is Semantics &&
              (w.properties.label ?? '').startsWith('Tile $value,'),
        ),
        findsOneWidget,
        reason: 'tile $value',
      );
    }

    expect(
      find.byWidgetPredicate(
        (w) => w is Semantics && (w.properties.label ?? '') == 'Gap',
      ),
      findsOneWidget,
    );
  });

  testWidgets('the board does not start solved', (tester) async {
    await _pumpGame(tester);

    expect(find.byType(WinBanner), findsNothing);
  });

  testWidgets('tapping a movable tile counts a move', (tester) async {
    await _pumpGame(tester);

    final board = _reference;
    final movable = List.generate(9, (i) => i)
        .firstWhere((i) => board.tiles[i] != 0 && board.canMove(i));

    await _tapTile(tester, board.tiles[movable]);

    expect(_pillValue(tester, 'MOVES'), '1');
  });

  testWidgets('tapping a stuck tile does nothing', (tester) async {
    await _pumpGame(tester);

    final board = _reference;
    final stuck = List.generate(9, (i) => i)
        .where((i) => board.tiles[i] != 0 && !board.canMove(i))
        .toList();

    expect(stuck, isNotEmpty, reason: 'some tile should be unreachable');
    await _tapTile(tester, board.tiles[stuck.first]);

    expect(_pillValue(tester, 'MOVES'), '0');
  });

  testWidgets('movable tiles are marked in semantics', (tester) async {
    await _pumpGame(tester);

    expect(
      find.byWidgetPredicate(
        (w) =>
            w is Semantics &&
            (w.properties.label ?? '').contains('can move'),
      ),
      findsWidgets,
    );
  });

  testWidgets('solving optimally wins with a perfect message',
      (tester) async {
    await _pumpGame(tester);

    await _solve(tester);

    expect(find.byType(WinBanner), findsOneWidget);
    expect(find.textContaining('Perfect'), findsOneWidget);
  });

  testWidgets('solving records a best move count', (tester) async {
    await _pumpGame(tester);

    await _solve(tester);

    final optimal = EightPuzzleSolver.optimalMoves(_reference.tiles)!;
    expect(_pillValue(tester, 'BEST'), '$optimal');
    expect(_pillValue(tester, 'MOVES'), '$optimal');
  });

  testWidgets('a new board resets and recomputes the target',
      (tester) async {
    await _pumpGame(tester);
    await _solve(tester);

    await tester.tap(find.text('New Board'));
    await tester.pump();

    expect(find.byType(WinBanner), findsNothing);
    expect(_pillValue(tester, 'MOVES'), '0');
    // A fresh deal has its own optimal count, still a real solvable board.
    expect(int.parse(_pillValue(tester, 'TARGET')), greaterThan(0));
  });

  testWidgets('help sheet explains the rules', (tester) async {
    await _pumpGame(tester);

    await tester.tap(find.byIcon(Icons.help_outline));
    await tester.pumpAndSettle();

    expect(find.textContaining('1 to 8'), findsWidgets);
  });

  testWidgets('loads the persisted best', (tester) async {
    SharedPreferences.setMockInitialValues({'game_22_bestscore': 14});

    await _pumpGame(tester);
    await tester.pump();

    expect(_pillValue(tester, 'BEST'), '14');
  });

  testWidgets('does not overflow on a small screen', (tester) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await _pumpGame(tester);

    expect(tester.takeException(), isNull);
  });

  testWidgets('survives disposal while loading the best', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: GameScreen()));
    await tester.pumpWidget(const MaterialApp(home: SizedBox()));
    await tester.pump();

    expect(tester.takeException(), isNull);
  });
}
