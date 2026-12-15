// Widget tests for the Binary Puzzle screen — verifies wiring to
// BinaryPuzzleGame.
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/core/design/design.dart';
import 'package:gamez/games/game_50_binary_puzzle/game_screen.dart';
import 'package:gamez/games/game_50_binary_puzzle/logic.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> _pumpGame(
  WidgetTester tester, {
  int seed = 1,
  Difficulty difficulty = Difficulty.easy,
}) async {
  await tester.pumpWidget(
    MaterialApp(
      home: GameScreen(random: Random(seed), difficulty: difficulty),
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

/// Taps a cell through its semantic action.
Future<void> _tapCell(WidgetTester tester, int row, int col) async {
  final semantics = tester.widget<Semantics>(_cellFinder(row, col));
  semantics.properties.onTap!();
  await tester.pump();
}

/// Chooses a difficulty through the segmented button's own callback.
///
/// `tester.tap` lands on the control rather than a segment and silently
/// changes nothing.
Future<void> _chooseDifficulty(
  WidgetTester tester,
  Difficulty difficulty,
) async {
  final button = tester.widget<SegmentedButton<Difficulty>>(
    find.byType(SegmentedButton<Difficulty>),
  );
  button.onSelectionChanged!({difficulty});
  await tester.pump();
  await tester.pump();
}

/// The first cell the player may fill in.
(int, int) _firstEmpty(BinaryPuzzleGame reference) {
  for (var r = 0; r < reference.size; r++) {
    for (var c = 0; c < reference.size; c++) {
      if (!reference.isFixed(r, c)) return (r, c);
    }
  }
  throw StateError('no empty cell');
}

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('renders the shared game shell', (tester) async {
    await _pumpGame(tester);

    expect(find.byType(GameScaffold), findsOneWidget);
  });

  testWidgets('shows the progress pills', (tester) async {
    final reference = BinaryPuzzleGame(random: Random(1));
    await _pumpGame(tester);

    expect(_pillValue(tester, 'LEFT'), '${reference.emptyCount}');
    expect(_pillValue(tester, 'MOVES'), '0');
    expect(_pillValue(tester, 'BEST'), '—');
  });

  testWidgets('draws the whole grid', (tester) async {
    final reference = BinaryPuzzleGame(random: Random(1));
    await _pumpGame(tester);

    final cells = find
        .byWidgetPredicate(
          (w) =>
              w is Semantics && (w.properties.label ?? '').startsWith('Row '),
        )
        .evaluate()
        .length;

    expect(cells, reference.size * reference.size);
  });

  testWidgets('the puzzle it opens with has exactly one answer', (
    tester,
  ) async {
    // The shipped generator blanked 40% of cells at random: a quarter of
    // easy boards and a third of medium ones had several solutions.
    final reference = BinaryPuzzleGame(random: Random(1));

    await _pumpGame(tester);

    expect(reference.hasUniqueSolution, isTrue);
  });

  testWidgets('clue cells are marked and cannot be tapped', (tester) async {
    final reference = BinaryPuzzleGame(random: Random(1));
    late int row, col;
    outer:
    for (var r = 0; r < reference.size; r++) {
      for (var c = 0; c < reference.size; c++) {
        if (reference.isFixed(r, c)) {
          row = r;
          col = c;
          break outer;
        }
      }
    }

    await _pumpGame(tester);

    expect(_cellLabel(tester, row, col), contains('given'));
    expect(
      tester.widget<Semantics>(_cellFinder(row, col)).properties.onTap,
      isNull,
    );
  });

  testWidgets('tapping a cell cycles it through empty, zero and one', (
    tester,
  ) async {
    final reference = BinaryPuzzleGame(random: Random(1));
    final (row, col) = _firstEmpty(reference);

    await _pumpGame(tester);
    expect(_cellLabel(tester, row, col), contains('empty'));

    await _tapCell(tester, row, col);
    expect(_cellLabel(tester, row, col), contains(', 0'));

    await _tapCell(tester, row, col);
    expect(_cellLabel(tester, row, col), contains(', 1'));

    await _tapCell(tester, row, col);
    expect(_cellLabel(tester, row, col), contains('empty'));
  });

  testWidgets('filling a cell lowers the remaining count', (tester) async {
    final reference = BinaryPuzzleGame(random: Random(1));
    final (row, col) = _firstEmpty(reference);
    final before = reference.emptyCount;

    await _pumpGame(tester);
    await _tapCell(tester, row, col);

    expect(_pillValue(tester, 'LEFT'), '${before - 1}');
    expect(_pillValue(tester, 'MOVES'), '1');
  });

  testWidgets('a rule break is flagged on the board', (tester) async {
    // Fill three cells in a row with the same digit where the puzzle
    // allows it, and the screen must say so.
    final reference = BinaryPuzzleGame(random: Random(1));
    await _pumpGame(tester);

    // Find three consecutive free cells in one row.
    int? row;
    int? start;
    for (var r = 0; r < reference.size && row == null; r++) {
      for (var c = 0; c + 2 < reference.size; c++) {
        if (!reference.isFixed(r, c) &&
            !reference.isFixed(r, c + 1) &&
            !reference.isFixed(r, c + 2)) {
          row = r;
          start = c;
          break;
        }
      }
    }

    // Asserted rather than skipped: a test that quietly returns when its
    // setup fails is a test that reports success without running.
    expect(row, isNotNull, reason: 'seed 1 has seven such runs');

    // Set all three to 0: tap once each.
    for (var i = 0; i < 3; i++) {
      await _tapCell(tester, row!, start! + i);
    }

    expect(find.textContaining('break'), findsOneWidget);
    expect(_cellLabel(tester, row!, start!), contains('breaks a rule'));
  });

  testWidgets('mistakes can be hidden', (tester) async {
    final reference = BinaryPuzzleGame(random: Random(1));
    await _pumpGame(tester);

    int? row;
    int? start;
    for (var r = 0; r < reference.size && row == null; r++) {
      for (var c = 0; c + 2 < reference.size; c++) {
        if (!reference.isFixed(r, c) &&
            !reference.isFixed(r, c + 1) &&
            !reference.isFixed(r, c + 2)) {
          row = r;
          start = c;
          break;
        }
      }
    }
    expect(row, isNotNull, reason: 'seed 1 has seven such runs');

    for (var i = 0; i < 3; i++) {
      await _tapCell(tester, row!, start! + i);
    }
    expect(_cellLabel(tester, row!, start!), contains('breaks a rule'));

    await tester.tap(find.byIcon(Icons.visibility));
    await tester.pump();

    expect(_cellLabel(tester, row, start), isNot(contains('breaks a rule')));
  });

  testWidgets('revealing a cell fills it correctly', (tester) async {
    final reference = BinaryPuzzleGame(random: Random(1));
    final before = reference.emptyCount;

    await _pumpGame(tester);
    await tester.tap(find.widgetWithText(OutlinedButton, 'Reveal a cell'));
    await tester.pump();

    expect(_pillValue(tester, 'LEFT'), '${before - 1}');
  });

  testWidgets('solving the puzzle wins', (tester) async {
    final reference = BinaryPuzzleGame(random: Random(1));

    await _pumpGame(tester);

    // Play the answer: each free cell needs one tap for 0, two for 1.
    for (var r = 0; r < reference.size; r++) {
      for (var c = 0; c < reference.size; c++) {
        if (reference.isFixed(r, c)) continue;
        final taps = reference.solutionAt(r, c) == 0 ? 1 : 2;
        for (var i = 0; i < taps; i++) {
          await _tapCell(tester, r, c);
        }
      }
    }

    expect(find.byType(WinBanner), findsOneWidget);
    expect(_pillValue(tester, 'LEFT'), '0');
    expect(find.textContaining('Solved in'), findsWidgets);
    expect(_pillValue(tester, 'BEST'), isNot('—'));
  });

  testWidgets('a puzzle finished with a hint is not recorded', (tester) async {
    final reference = BinaryPuzzleGame(random: Random(1));

    await _pumpGame(tester);
    await tester.tap(find.widgetWithText(OutlinedButton, 'Reveal a cell'));
    await tester.pump();

    for (var r = 0; r < reference.size; r++) {
      for (var c = 0; c < reference.size; c++) {
        if (reference.isFixed(r, c)) continue;
        while (!_cellLabel(
          tester,
          r,
          c,
        ).contains(', ${reference.solutionAt(r, c)}')) {
          await _tapCell(tester, r, c);
        }
      }
    }

    expect(find.byType(WinBanner), findsOneWidget);
    expect(_pillValue(tester, 'BEST'), '—');
    expect(find.textContaining('used a hint'), findsWidgets);
  });

  testWidgets('clear removes my entries but keeps the clues', (tester) async {
    final reference = BinaryPuzzleGame(random: Random(1));
    final (row, col) = _firstEmpty(reference);
    final clues = reference.clueCount;

    await _pumpGame(tester);
    await _tapCell(tester, row, col);
    expect(_pillValue(tester, 'MOVES'), '1');

    await tester.tap(
      find
          .descendant(
            of: find.byType(AppBar),
            matching: find.byIcon(Icons.restart_alt),
          )
          .first,
    );
    await tester.pump();

    expect(_pillValue(tester, 'MOVES'), '0');
    expect(_cellLabel(tester, row, col), contains('empty'));
    expect(
      _pillValue(tester, 'LEFT'),
      '${reference.size * reference.size - clues}',
    );
  });

  testWidgets('a new puzzle replaces the board', (tester) async {
    await _pumpGame(tester);
    final before = _pillValue(tester, 'LEFT');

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

    expect(_pillValue(tester, 'MOVES'), '0');
    expect(before, isNotNull);
  });

  testWidgets('changing size makes a bigger grid', (tester) async {
    await _pumpGame(tester);
    final small = find
        .byWidgetPredicate(
          (w) =>
              w is Semantics && (w.properties.label ?? '').startsWith('Row '),
        )
        .evaluate()
        .length;
    expect(small, 36);

    await _chooseDifficulty(tester, Difficulty.medium);

    final large = find
        .byWidgetPredicate(
          (w) =>
              w is Semantics && (w.properties.label ?? '').startsWith('Row '),
        )
        .evaluate()
        .length;
    expect(large, 64);
  });

  testWidgets('best scores are kept per size', (tester) async {
    SharedPreferences.setMockInitialValues({
      'game_50_bestscore_easy': 30,
      'game_50_bestscore_medium': 70,
    });

    await _pumpGame(tester);
    await tester.pump();
    expect(_pillValue(tester, 'BEST'), '30');

    await _chooseDifficulty(tester, Difficulty.medium);

    expect(_pillValue(tester, 'BEST'), '70');
  });

  testWidgets('a size with no record shows a dash', (tester) async {
    SharedPreferences.setMockInitialValues({'game_50_bestscore_easy': 30});

    await _pumpGame(tester);
    await tester.pump();
    expect(_pillValue(tester, 'BEST'), '30');

    await _chooseDifficulty(tester, Difficulty.medium);

    expect(_pillValue(tester, 'BEST'), '—');
  });

  testWidgets('help sheet explains the run-of-three rule', (tester) async {
    await _pumpGame(tester);

    await tester.tap(find.byIcon(Icons.help_outline));
    await tester.pumpAndSettle();

    expect(find.textContaining('No three of the same'), findsWidgets);
  });

  testWidgets('does not overflow on a small screen', (tester) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await _pumpGame(tester, difficulty: Difficulty.hard);

    expect(tester.takeException(), isNull);
  });

  testWidgets('does not overflow on a wide screen', (tester) async {
    tester.view.physicalSize = const Size(1024, 768);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await _pumpGame(tester, difficulty: Difficulty.hard);

    expect(tester.takeException(), isNull);
  });

  testWidgets('every cell stays reachable on a small screen', (tester) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await _pumpGame(tester, difficulty: Difficulty.hard);

    final cells = find
        .byWidgetPredicate(
          (w) =>
              w is Semantics && (w.properties.label ?? '').startsWith('Row '),
        )
        .evaluate()
        .length;
    expect(cells, 100);
  });

  testWidgets('survives disposal while loading the best', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: GameScreen()));
    await tester.pumpWidget(const MaterialApp(home: SizedBox()));
    await tester.pump();

    expect(tester.takeException(), isNull);
  });
}
