// Widget tests for the Chess Puzzles screen — verifies wiring to
// ChessPuzzleGame.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/core/design/design.dart';
import 'package:gamez/games/game_39_chess_puzzles/game_screen.dart';
import 'package:gamez/games/game_39_chess_puzzles/logic.dart';
import 'package:gamez/games/game_39_chess_puzzles/puzzles.dart';
import 'package:shared_preferences/shared_preferences.dart';

final _en = lookupAppLocalizations(const Locale('en'));

Future<void> _pumpGame(WidgetTester tester, {int puzzle = 0}) async {
  await tester.pumpWidget(MaterialApp(home: GameScreen(initialPuzzle: puzzle)));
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

Finder _squareFinder(String name) => find
    .byWidgetPredicate(
      (w) => w is Semantics && (w.properties.label ?? '').startsWith('$name,'),
    )
    .first;

String _squareLabel(WidgetTester tester, String name) =>
    tester.widget<Semantics>(_squareFinder(name)).properties.label ?? '';

/// Taps a square through its semantic action.
Future<void> _tapSquare(WidgetTester tester, String name) async {
  final semantics = tester.widget<Semantics>(_squareFinder(name));
  semantics.properties.onTap!();
  await tester.pump();
}

/// The mating move for the puzzle at [index].
ChessMove _solutionOf(int index) =>
    ChessMove.parse(kChessPuzzles[index].solution)!;

/// The first puzzle in the set that needs two moves.
int get _mateInTwoIndex => kChessPuzzles.indexWhere((p) => p.movesToMate == 2);

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('renders the shared game shell', (tester) async {
    await _pumpGame(tester);

    expect(find.byType(GameScaffold), findsOneWidget);
    expect(find.byType(GameBoard), findsOneWidget);
  });

  testWidgets('shows puzzle, solved and best pills', (tester) async {
    await _pumpGame(tester);

    expect(_pillValue(tester, 'PUZZLE'), '1/20');
    expect(_pillValue(tester, 'SOLVED'), '0');
    expect(_pillValue(tester, 'BEST'), '0');
  });

  testWidgets('shows the puzzle title and hint', (tester) async {
    await _pumpGame(tester);

    expect(
      find.text(chessPuzzleTitle(_en, kChessPuzzles.first)),
      findsOneWidget,
    );
    expect(
      find.text(chessPuzzleHint(_en, kChessPuzzles.first)),
      findsOneWidget,
    );
  });

  testWidgets('renders all 64 squares with the pieces in place', (
    tester,
  ) async {
    await _pumpGame(tester);

    final board = ChessBoard(kChessPuzzles.first.board);
    final king = board.kingSquare(Side.black)!;

    expect(_squareLabel(tester, king.name), contains('black king'));
    expect(_squareFinder('a1'), findsOneWidget);
    expect(_squareFinder('h8'), findsOneWidget);
  });

  testWidgets('tapping a piece marks it and its destinations', (tester) async {
    await _pumpGame(tester);
    final key = _solutionOf(0);

    await _tapSquare(tester, key.from.name);

    expect(_squareLabel(tester, key.from.name), contains('selected'));
    expect(_squareLabel(tester, key.to.name), contains('can move here'));
  });

  testWidgets('tapping a black piece selects nothing', (tester) async {
    await _pumpGame(tester);

    final board = ChessBoard(kChessPuzzles.first.board);
    final king = board.kingSquare(Side.black)!;

    await _tapSquare(tester, king.name);

    expect(_squareLabel(tester, king.name), isNot(contains('selected')));
  });

  testWidgets('playing the mating move solves the puzzle', (tester) async {
    await _pumpGame(tester);
    final key = _solutionOf(0);

    await _tapSquare(tester, key.from.name);
    await _tapSquare(tester, key.to.name);

    expect(find.byType(WinBanner), findsOneWidget);
    expect(_pillValue(tester, 'SOLVED'), '1');
    expect(find.textContaining('Checkmate'), findsOneWidget);
  });

  testWidgets('a wrong move is reported and play continues', (tester) async {
    await _pumpGame(tester);

    final board = ChessBoard(kChessPuzzles.first.board);
    final key = _solutionOf(0);
    final other = board.legalMoves(Side.white).firstWhere((m) => m != key);

    await _tapSquare(tester, other.from.name);
    await _tapSquare(tester, other.to.name);

    expect(find.byType(WinBanner), findsNothing);
    expect(find.textContaining('try again'), findsOneWidget);
    expect(_pillValue(tester, 'SOLVED'), '0');
  });

  testWidgets('a mate in two takes two moves', (tester) async {
    final index = _mateInTwoIndex;
    await _pumpGame(tester, puzzle: index);

    final key = _solutionOf(index);
    await _tapSquare(tester, key.from.name);
    await _tapSquare(tester, key.to.name);

    // Black has replied; mate is still one move away.
    expect(find.byType(WinBanner), findsNothing);
    expect(find.textContaining('Now finish it'), findsOneWidget);
  });

  testWidgets('reveal plays the solution out', (tester) async {
    await _pumpGame(tester);

    await tester.tap(find.byIcon(Icons.lightbulb_outline));
    await tester.pump();

    expect(find.byType(WinBanner), findsOneWidget);
    expect(
      _pillValue(tester, 'SOLVED'),
      '0',
      reason: 'being shown the answer is not solving it',
    );
  });

  testWidgets('the next arrow moves through the set', (tester) async {
    await _pumpGame(tester);

    await tester.tap(find.byTooltip('Next puzzle'));
    await tester.pump();

    expect(_pillValue(tester, 'PUZZLE'), '2/20');
    expect(find.text(chessPuzzleTitle(_en, kChessPuzzles[1])), findsOneWidget);
  });

  testWidgets('the previous arrow wraps to the last puzzle', (tester) async {
    await _pumpGame(tester);

    await tester.tap(find.byTooltip('Previous puzzle'));
    await tester.pump();

    expect(_pillValue(tester, 'PUZZLE'), '20/20');
  });

  testWidgets('next puzzle from the banner advances', (tester) async {
    await _pumpGame(tester);
    final key = _solutionOf(0);

    await _tapSquare(tester, key.from.name);
    await _tapSquare(tester, key.to.name);
    await tester.tap(find.text('Next Puzzle'));
    await tester.pump();

    expect(find.byType(WinBanner), findsNothing);
    expect(_pillValue(tester, 'PUZZLE'), '2/20');
  });

  testWidgets('restart puts the pieces back', (tester) async {
    await _pumpGame(tester);

    await tester.tap(find.byIcon(Icons.lightbulb_outline));
    await tester.pump();
    expect(find.byType(WinBanner), findsOneWidget);

    // The banner carries a refresh icon too, so target the app bar's.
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

    expect(find.byType(WinBanner), findsNothing);
  });

  testWidgets('help sheet explains the rules', (tester) async {
    await _pumpGame(tester);

    await tester.tap(find.byIcon(Icons.help_outline));
    await tester.pumpAndSettle();

    expect(find.textContaining('checkmate'), findsWidgets);
  });

  testWidgets('solving persists the best run', (tester) async {
    await _pumpGame(tester);
    final key = _solutionOf(0);

    await _tapSquare(tester, key.from.name);
    await _tapSquare(tester, key.to.name);
    await tester.pump();

    expect(_pillValue(tester, 'BEST'), '1');
  });

  testWidgets('loads the persisted best', (tester) async {
    SharedPreferences.setMockInitialValues({'game_39_bestscore': 7});

    await _pumpGame(tester);
    await tester.pump();

    expect(_pillValue(tester, 'BEST'), '7');
  });

  testWidgets('does not overflow on a small screen', (tester) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await _pumpGame(tester);

    expect(tester.takeException(), isNull);
  });

  testWidgets('the puzzle arrows are reachable on a small screen', (
    tester,
  ) async {
    // They were not: inside the scrolling body they rendered 400px below
    // the fold and every tap missed. "No overflow" does not imply
    // "reachable", so this taps them for real.
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await _pumpGame(tester);

    await tester.tap(find.byTooltip('Next puzzle'));
    await tester.pump();

    expect(_pillValue(tester, 'PUZZLE'), '2/20');
  });

  testWidgets('survives disposal while loading the best', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: GameScreen()));
    await tester.pumpWidget(const MaterialApp(home: SizedBox()));
    await tester.pump();

    expect(tester.takeException(), isNull);
  });

  testWidgets('the puzzle menu plays only mate in two', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: GameScreen()));
    await tester.pump();

    await tester.tap(find.byTooltip('Puzzles'));
    await tester.pumpAndSettle();
    await tester.tap(find.textContaining('Mate in two'));
    await tester.pumpAndSettle();

    final pill = tester.widget<ScorePill>(
      find.byWidgetPredicate((w) => w is ScorePill && w.label == 'Puzzle'),
    );
    expect(pill.value, '1/6');
  });
}
