// Widget tests for the Hidato screen — verifies wiring to HidatoGame.
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/core/design/design.dart';
import 'package:gamez/games/game_57_hidato/game_screen.dart';
import 'package:gamez/games/game_57_hidato/logic.dart';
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

Future<void> _tapCell(WidgetTester tester, int row, int col) async {
  tester.widget<Semantics>(_cellFinder(row, col)).properties.onTap!();
  await tester.pump();
}

/// Taps a number on the pad.
///
/// The pad is a lazy horizontal list, so a number far along it is not
/// built until scrolled to — a finder alone reports it missing.
bool _isNumberLabel(String label, int value) {
  // The label is "Number 5" with no comma when nothing follows, and
  // "Number 5, already placed" when something does. Matching on
  // "Number 5," alone finds neither; matching on "Number 5" alone would
  // also match "Number 50".
  const prefix = 'Number ';
  if (!label.startsWith(prefix)) return false;
  final rest = label.substring(prefix.length);
  final text = '$value';
  if (!rest.startsWith(text)) return false;
  final after = rest.substring(text.length);
  return after.isEmpty || after.startsWith(',');
}

Future<void> _tapNumber(WidgetTester tester, int value) async {
  Finder finder() => find.byWidgetPredicate(
    (w) => w is Semantics && _isNumberLabel(w.properties.label ?? '', value),
  );

  if (finder().evaluate().isEmpty) {
    await tester.scrollUntilVisible(
      finder(),
      60,
      scrollable: find.descendant(
        of: find.byType(ListView),
        matching: find.byType(Scrollable),
      ),
    );
    await tester.pump();
  }
  tester.widget<Semantics>(finder().first).properties.onTap!();
  await tester.pump();
}

int _cellCount() => find
    .byWidgetPredicate(
      (w) => w is Semantics && (w.properties.label ?? '').startsWith('Row '),
    )
    .evaluate()
    .length;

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
(int, int) _firstEmpty(HidatoGame game) {
  for (var r = 0; r < game.size; r++) {
    for (var c = 0; c < game.size; c++) {
      if (game.isBlocked(r, c)) continue;
      if (!game.isFixed(r, c)) return (r, c);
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
    final reference = HidatoGame(
      difficulty: Difficulty.easy,
      random: Random(1),
    );
    await _pumpGame(tester);

    expect(_pillValue(tester, 'LEFT'), '${reference.emptyCount}');
    expect(_pillValue(tester, 'MOVES'), '0');
    expect(_pillValue(tester, 'BEST'), '—');
  });

  testWidgets('draws every cell of the grid', (tester) async {
    await _pumpGame(tester);

    expect(_cellCount(), 25);
  });

  testWidgets('the path covers the whole grid', (tester) async {
    // The failure this replaced: zero of 200 greedy walks covered a 6×6,
    // and the median left 15 cells dead.
    final reference = HidatoGame(
      difficulty: Difficulty.easy,
      random: Random(1),
    );

    await _pumpGame(tester);

    expect(reference.highest, 25);
    expect(reference.solutionIsValid, isTrue);
  });

  testWidgets('the puzzle it opens with has exactly one answer', (
    tester,
  ) async {
    final reference = HidatoGame(
      difficulty: Difficulty.easy,
      random: Random(1),
    );

    await _pumpGame(tester);

    expect(reference.hasUniqueSolution, isTrue);
  });

  testWidgets('the first and last numbers are given', (tester) async {
    final reference = HidatoGame(
      difficulty: Difficulty.easy,
      random: Random(1),
    );
    final one = reference.cellOf(1)!;
    final top = reference.cellOf(reference.highest)!;

    await _pumpGame(tester);

    expect(_cellLabel(tester, one.row, one.col), contains('number 1'));
    expect(_cellLabel(tester, one.row, one.col), contains('given'));
    expect(
      _cellLabel(tester, top.row, top.col),
      contains('number ${reference.highest}'),
    );
  });

  testWidgets('a number can only be entered after picking a cell', (
    tester,
  ) async {
    await _pumpGame(tester);

    final pad = find
        .byWidgetPredicate(
          (w) => w is Semantics && _isNumberLabel(w.properties.label ?? '', 1),
        )
        .evaluate();
    if (pad.isEmpty) return;
    expect(
      (pad.first.widget as Semantics).properties.label,
      contains('pick a cell first'),
    );
  });

  testWidgets('selecting a cell then a number fills it', (tester) async {
    final reference = HidatoGame(
      difficulty: Difficulty.easy,
      random: Random(1),
    );
    final empty = _firstEmpty(reference);

    await _pumpGame(tester);
    await _tapCell(tester, empty.$1, empty.$2);
    expect(_cellLabel(tester, empty.$1, empty.$2), contains('selected'));

    await _tapNumber(tester, 2);

    expect(_cellLabel(tester, empty.$1, empty.$2), contains('number 2'));
    expect(_pillValue(tester, 'MOVES'), '1');
  });

  testWidgets('tapping the same number clears the cell', (tester) async {
    final reference = HidatoGame(
      difficulty: Difficulty.easy,
      random: Random(1),
    );
    final empty = _firstEmpty(reference);

    await _pumpGame(tester);
    await _tapCell(tester, empty.$1, empty.$2);
    await _tapNumber(tester, 3);
    expect(_cellLabel(tester, empty.$1, empty.$2), contains('number 3'));

    await _tapNumber(tester, 3);

    expect(_cellLabel(tester, empty.$1, empty.$2), contains('empty'));
  });

  testWidgets('the status line names the next number needed', (tester) async {
    // Read from the board rather than assumed to be 2: which numbers are
    // given varies with the puzzle, so the lowest missing one does too.
    final reference = HidatoGame(
      difficulty: Difficulty.easy,
      random: Random(1),
    );
    var wanted = reference.highest;
    for (var value = 1; value <= reference.highest; value++) {
      if (reference.cellOf(value) == null) {
        wanted = value;
        break;
      }
    }

    await _pumpGame(tester);

    expect(find.textContaining('next is $wanted'), findsOneWidget);
  });

  testWidgets('a given cell cannot be selected', (tester) async {
    final reference = HidatoGame(
      difficulty: Difficulty.easy,
      random: Random(1),
    );
    final one = reference.cellOf(1)!;

    await _pumpGame(tester);
    await _tapCell(tester, one.row, one.col);

    expect(_cellLabel(tester, one.row, one.col), isNot(contains('selected')));
  });

  testWidgets('a repeated number is flagged', (tester) async {
    final reference = HidatoGame(
      difficulty: Difficulty.easy,
      random: Random(1),
    );
    // A number the puzzle has not already placed, so entering it twice is
    // the player's own duplicate rather than a clash with a clue.
    final spare = _firstMissing(reference);
    // Two free cells.
    final free = <(int, int)>[];
    for (var r = 0; r < reference.size && free.length < 2; r++) {
      for (var c = 0; c < reference.size; c++) {
        if (reference.isBlocked(r, c) || reference.isFixed(r, c)) continue;
        free.add((r, c));
        if (free.length == 2) break;
      }
    }
    expect(free, hasLength(2));

    await _pumpGame(tester);
    await _tapCell(tester, free[0].$1, free[0].$2);
    await _tapNumber(tester, spare);
    await _tapCell(tester, free[1].$1, free[1].$2);
    await _tapNumber(tester, spare);

    expect(_cellLabel(tester, free[0].$1, free[0].$2), contains('repeated'));
    expect(find.textContaining('more than once'), findsOneWidget);
  });

  testWidgets('mistakes can be hidden', (tester) async {
    final reference = HidatoGame(
      difficulty: Difficulty.easy,
      random: Random(1),
    );
    final free = <(int, int)>[];
    for (var r = 0; r < reference.size && free.length < 2; r++) {
      for (var c = 0; c < reference.size; c++) {
        if (reference.isBlocked(r, c) || reference.isFixed(r, c)) continue;
        free.add((r, c));
        if (free.length == 2) break;
      }
    }

    await _pumpGame(tester);
    await _tapCell(tester, free[0].$1, free[0].$2);
    await _tapNumber(tester, 5);
    await _tapCell(tester, free[1].$1, free[1].$2);
    await _tapNumber(tester, 5);
    expect(_cellLabel(tester, free[0].$1, free[0].$2), contains('repeated'));

    await tester.tap(find.byIcon(Icons.visibility));
    await tester.pump();

    expect(
      _cellLabel(tester, free[0].$1, free[0].$2),
      isNot(contains('repeated')),
    );
  });

  testWidgets('solving the puzzle wins', (tester) async {
    // Filled through the hint button, which plays the stored chain — the
    // number pad would need a scroll per entry on a 25-cell board.
    await _pumpGame(tester);

    for (var i = 0; i < 40; i++) {
      if (find.byType(WinBanner).evaluate().isNotEmpty) break;
      await tester.tap(find.widgetWithText(OutlinedButton, 'Reveal a cell'));
      await tester.pump();
    }

    expect(find.byType(WinBanner), findsOneWidget);
    expect(_pillValue(tester, 'LEFT'), '0');
    expect(find.textContaining('Solved in'), findsWidgets);
  });

  testWidgets('a puzzle finished with hints is not recorded', (tester) async {
    await _pumpGame(tester);

    for (var i = 0; i < 40; i++) {
      if (find.byType(WinBanner).evaluate().isNotEmpty) break;
      await tester.tap(find.widgetWithText(OutlinedButton, 'Reveal a cell'));
      await tester.pump();
    }

    expect(find.byType(WinBanner), findsOneWidget);
    expect(_pillValue(tester, 'BEST'), '—');
    expect(find.textContaining('used a hint'), findsWidgets);
  });

  testWidgets('revealing a cell fills it', (tester) async {
    final reference = HidatoGame(
      difficulty: Difficulty.easy,
      random: Random(1),
    );
    final before = reference.emptyCount;

    await _pumpGame(tester);
    await tester.tap(find.widgetWithText(OutlinedButton, 'Reveal a cell'));
    await tester.pump();

    expect(_pillValue(tester, 'LEFT'), '${before - 1}');
  });

  testWidgets('clear removes my entries but keeps the clues', (tester) async {
    final reference = HidatoGame(
      difficulty: Difficulty.easy,
      random: Random(1),
    );
    final empty = _firstEmpty(reference);

    await _pumpGame(tester);
    await _tapCell(tester, empty.$1, empty.$2);
    await _tapNumber(tester, 2);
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
    expect(_cellLabel(tester, empty.$1, empty.$2), contains('empty'));
    expect(_pillValue(tester, 'LEFT'), '${reference.emptyCount}');
  });

  testWidgets('a new puzzle replaces the board', (tester) async {
    await _pumpGame(tester);
    final before = [
      for (var r = 0; r < 5; r++)
        for (var c = 0; c < 5; c++) _cellLabel(tester, r, c),
    ];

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

    final after = [
      for (var r = 0; r < 5; r++)
        for (var c = 0; c < 5; c++) _cellLabel(tester, r, c),
    ];
    expect(after, isNot(equals(before)));
    expect(_pillValue(tester, 'MOVES'), '0');
  });

  testWidgets('changing size makes a bigger grid', (tester) async {
    await _pumpGame(tester);
    expect(_cellCount(), 25);

    await _chooseDifficulty(tester, Difficulty.hard);

    expect(_cellCount(), 49);
  });

  testWidgets('best scores are kept per size', (tester) async {
    SharedPreferences.setMockInitialValues({
      'game_57_bestscore_easy': 20,
      'game_57_bestscore_hard': 50,
    });

    await _pumpGame(tester);
    await tester.pump();
    expect(_pillValue(tester, 'BEST'), '20');

    await _chooseDifficulty(tester, Difficulty.hard);

    expect(_pillValue(tester, 'BEST'), '50');
  });

  testWidgets('a size with no record shows a dash', (tester) async {
    SharedPreferences.setMockInitialValues({'game_57_bestscore_easy': 20});

    await _pumpGame(tester);
    await tester.pump();
    expect(_pillValue(tester, 'BEST'), '20');

    await _chooseDifficulty(tester, Difficulty.medium);

    expect(_pillValue(tester, 'BEST'), '—');
  });

  testWidgets('help sheet explains diagonal adjacency', (tester) async {
    await _pumpGame(tester);

    await tester.tap(find.byIcon(Icons.help_outline));
    await tester.pumpAndSettle();

    expect(find.textContaining('includes diagonals'), findsWidgets);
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

    expect(_cellCount(), 49);
  });

  testWidgets('the number pad scrolls to reach the far numbers', (
    tester,
  ) async {
    // A 7×7 needs 49 buttons; the pad is a lazy list, so the high numbers
    // only exist once scrolled to.
    await _pumpGame(tester, difficulty: Difficulty.hard);

    expect(
      find
          .byWidgetPredicate(
            (w) =>
                w is Semantics && _isNumberLabel(w.properties.label ?? '', 49),
          )
          .evaluate(),
      isEmpty,
      reason: 'not built until scrolled to',
    );

    await tester.scrollUntilVisible(
      find.byWidgetPredicate(
        (w) => w is Semantics && _isNumberLabel(w.properties.label ?? '', 49),
      ),
      60,
      scrollable: find.descendant(
        of: find.byType(ListView),
        matching: find.byType(Scrollable),
      ),
    );
    await tester.pump();

    expect(
      find
          .byWidgetPredicate(
            (w) =>
                w is Semantics && _isNumberLabel(w.properties.label ?? '', 49),
          )
          .evaluate(),
      isNotEmpty,
    );
  });

  testWidgets('survives disposal while loading the best', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: GameScreen()));
    await tester.pumpWidget(const MaterialApp(home: SizedBox()));
    await tester.pump();

    expect(tester.takeException(), isNull);
  });
}

/// The lowest number the puzzle has not already placed.
int _firstMissing(HidatoGame game) {
  for (var value = 1; value <= game.highest; value++) {
    if (game.cellOf(value) == null) return value;
  }
  throw StateError('every number is already placed');
}
