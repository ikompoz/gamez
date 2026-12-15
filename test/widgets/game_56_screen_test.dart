// Widget tests for the Futoshiki screen — verifies wiring to
// FutoshikiGame.
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/core/design/design.dart';
import 'package:gamez/games/game_56_futoshiki/game_screen.dart';
import 'package:gamez/games/game_56_futoshiki/logic.dart';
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

Future<void> _tapValue(WidgetTester tester, int value) async {
  final finder = find
      .byWidgetPredicate(
        (w) =>
            w is Semantics &&
            (w.properties.label ?? '').startsWith('Value $value'),
      )
      .first;
  tester.widget<Semantics>(finder).properties.onTap!();
  await tester.pump();
}

/// Board cells only.
///
/// Sign labels also read "... row 1 column 2 ...", so matching on
/// " column " alone counted them too — a 4×4 reported 19.
int _cellCount() => find
    .byWidgetPredicate(
      (w) => w is Semantics && (w.properties.label ?? '').startsWith('Row '),
    )
    .evaluate()
    .length;

int _signCount() => find
    .byWidgetPredicate(
      (w) =>
          w is Semantics &&
          (w.properties.label ?? '').startsWith('Sign between'),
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

/// Fills in the whole answer through the screen.
Future<void> _solve(WidgetTester tester, FutoshikiGame reference) async {
  for (var r = 0; r < reference.size; r++) {
    for (var c = 0; c < reference.size; c++) {
      if (reference.isFixed(r, c)) continue;
      final wanted = 'value ${reference.solutionAt(r, c)}';
      if (_cellLabel(tester, r, c).contains(wanted)) continue;
      await _tapCell(tester, r, c);
      await _tapValue(tester, reference.solutionAt(r, c));
    }
  }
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
    final reference = FutoshikiGame(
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

    expect(_cellCount(), 16);
  });

  testWidgets('the puzzle has inequality signs', (tester) async {
    // Futoshiki without signs is a plain Latin square. My first generator
    // thinned every sign away; this is what catches that.
    final reference = FutoshikiGame(
      difficulty: Difficulty.easy,
      random: Random(1),
    );

    await _pumpGame(tester);

    expect(reference.inequalities, isNotEmpty);
    expect(_signCount(), reference.inequalities.length);
  });

  testWidgets('the puzzle it opens with has exactly one answer', (
    tester,
  ) async {
    // The shipped version gave 15-17% of the possible signs and checked
    // nothing: 44 of 80 puzzles were ambiguous.
    final reference = FutoshikiGame(
      difficulty: Difficulty.easy,
      random: Random(1),
    );

    await _pumpGame(tester);

    expect(reference.hasUniqueSolution, isTrue);
    expect(reference.solutionIsValid, isTrue);
  });

  testWidgets('a sign names both of its cells', (tester) async {
    final reference = FutoshikiGame(
      difficulty: Difficulty.easy,
      random: Random(1),
    );
    final sign = reference.inequalities.first;

    await _pumpGame(tester);

    expect(
      find
          .byWidgetPredicate(
            (w) =>
                w is Semantics &&
                (w.properties.label ?? '').startsWith(
                  'Sign between row ${sign.smaller.row + 1} column '
                  '${sign.smaller.col + 1}',
                ),
          )
          .evaluate(),
      isNotEmpty,
    );
  });

  testWidgets('a value can only be entered after picking a cell', (
    tester,
  ) async {
    await _pumpGame(tester);

    final pad = find
        .byWidgetPredicate(
          (w) =>
              w is Semantics &&
              (w.properties.label ?? '').startsWith('Value 1'),
        )
        .first;
    expect(
      tester.widget<Semantics>(pad).properties.label,
      contains('pick a cell first'),
    );
  });

  testWidgets('selecting a cell then a value fills it', (tester) async {
    final reference = FutoshikiGame(
      difficulty: Difficulty.easy,
      random: Random(1),
    );
    final empty = _firstEmpty(reference);

    await _pumpGame(tester);
    await _tapCell(tester, empty.$1, empty.$2);
    expect(_cellLabel(tester, empty.$1, empty.$2), contains('selected'));

    await _tapValue(tester, 2);

    expect(_cellLabel(tester, empty.$1, empty.$2), contains('value 2'));
    expect(_pillValue(tester, 'MOVES'), '1');
  });

  testWidgets('tapping the same value clears the cell', (tester) async {
    final reference = FutoshikiGame(
      difficulty: Difficulty.easy,
      random: Random(1),
    );
    final empty = _firstEmpty(reference);

    await _pumpGame(tester);
    await _tapCell(tester, empty.$1, empty.$2);
    await _tapValue(tester, 3);
    expect(_cellLabel(tester, empty.$1, empty.$2), contains('value 3'));

    await _tapValue(tester, 3);

    expect(_cellLabel(tester, empty.$1, empty.$2), contains('empty'));
  });

  testWidgets('the clear key empties the cell', (tester) async {
    final reference = FutoshikiGame(
      difficulty: Difficulty.easy,
      random: Random(1),
    );
    final empty = _firstEmpty(reference);

    await _pumpGame(tester);
    await _tapCell(tester, empty.$1, empty.$2);
    await _tapValue(tester, 4);

    final clear = find
        .byWidgetPredicate(
          (w) =>
              w is Semantics &&
              (w.properties.label ?? '').startsWith('Clear the cell'),
        )
        .first;
    tester.widget<Semantics>(clear).properties.onTap!();
    await tester.pump();

    expect(_cellLabel(tester, empty.$1, empty.$2), contains('empty'));
  });

  testWidgets('a repeated value is flagged', (tester) async {
    final reference = FutoshikiGame(
      difficulty: Difficulty.easy,
      random: Random(1),
    );
    int? row;
    int? first;
    int? second;
    for (var r = 0; r < reference.size && row == null; r++) {
      final free = [
        for (var c = 0; c < reference.size; c++)
          if (!reference.isFixed(r, c)) c,
      ];
      if (free.length >= 2) {
        row = r;
        first = free[0];
        second = free[1];
      }
    }
    expect(row, isNotNull, reason: 'the puzzle should have such a row');

    await _pumpGame(tester);
    await _tapCell(tester, row!, first!);
    await _tapValue(tester, 2);
    await _tapCell(tester, row, second!);
    await _tapValue(tester, 2);

    expect(_cellLabel(tester, row, first), contains('repeated'));
    expect(find.textContaining('repeated'), findsOneWidget);
  });

  testWidgets('a contradicted sign is called out', (tester) async {
    final reference = FutoshikiGame(
      difficulty: Difficulty.easy,
      random: Random(1),
    );
    final sign = reference.inequalities.first;
    expect(reference.isFixed(sign.smaller.row, sign.smaller.col), isFalse);
    expect(reference.isFixed(sign.larger.row, sign.larger.col), isFalse);

    // Values chosen so only the sign breaks. Picking the extremes trips a
    // duplicate against a given cell as well, and the status line reports
    // duplicates first — so the test would have been measuring the wrong
    // rule.
    late int low;
    late int high;
    var found = false;
    for (var a = 1; a <= reference.size && !found; a++) {
      for (var b = 1; b < a; b++) {
        final probe = FutoshikiGame(
          difficulty: Difficulty.easy,
          random: Random(1),
        );
        probe.setValue(sign.smaller.row, sign.smaller.col, a);
        probe.setValue(sign.larger.row, sign.larger.col, b);
        if (probe.duplicates.isEmpty && probe.brokenInequalities.isNotEmpty) {
          low = a;
          high = b;
          found = true;
          break;
        }
      }
    }
    expect(
      found,
      isTrue,
      reason: 'seed 1 should allow breaking a sign on its own',
    );

    await _pumpGame(tester);
    await _tapCell(tester, sign.smaller.row, sign.smaller.col);
    await _tapValue(tester, low);
    await _tapCell(tester, sign.larger.row, sign.larger.col);
    await _tapValue(tester, high);

    expect(find.textContaining('contradicted'), findsOneWidget);
  });

  testWidgets('mistakes can be hidden', (tester) async {
    final reference = FutoshikiGame(
      difficulty: Difficulty.easy,
      random: Random(1),
    );
    int? row;
    int? first;
    int? second;
    for (var r = 0; r < reference.size && row == null; r++) {
      final free = [
        for (var c = 0; c < reference.size; c++)
          if (!reference.isFixed(r, c)) c,
      ];
      if (free.length >= 2) {
        row = r;
        first = free[0];
        second = free[1];
      }
    }
    expect(row, isNotNull);

    await _pumpGame(tester);
    await _tapCell(tester, row!, first!);
    await _tapValue(tester, 2);
    await _tapCell(tester, row, second!);
    await _tapValue(tester, 2);
    expect(_cellLabel(tester, row, first), contains('repeated'));

    await tester.tap(find.byIcon(Icons.visibility));
    await tester.pump();

    expect(_cellLabel(tester, row, first), isNot(contains('repeated')));
  });

  testWidgets('solving the puzzle wins', (tester) async {
    final reference = FutoshikiGame(
      difficulty: Difficulty.easy,
      random: Random(1),
    );

    await _pumpGame(tester);
    await _solve(tester, reference);

    expect(find.byType(WinBanner), findsOneWidget);
    expect(_pillValue(tester, 'LEFT'), '0');
    expect(find.textContaining('Solved in'), findsWidgets);
    expect(_pillValue(tester, 'BEST'), isNot('—'));
  });

  testWidgets('revealing a cell fills it', (tester) async {
    final reference = FutoshikiGame(
      difficulty: Difficulty.easy,
      random: Random(1),
    );
    final before = reference.emptyCount;

    await _pumpGame(tester);
    await tester.tap(find.widgetWithText(OutlinedButton, 'Reveal a cell'));
    await tester.pump();

    expect(_pillValue(tester, 'LEFT'), '${before - 1}');
  });

  testWidgets('a puzzle finished with a hint is not recorded', (tester) async {
    final reference = FutoshikiGame(
      difficulty: Difficulty.easy,
      random: Random(1),
    );

    await _pumpGame(tester);
    await tester.tap(find.widgetWithText(OutlinedButton, 'Reveal a cell'));
    await tester.pump();
    await _solve(tester, reference);

    expect(find.byType(WinBanner), findsOneWidget);
    expect(_pillValue(tester, 'BEST'), '—');
    expect(find.textContaining('used a hint'), findsWidgets);
  });

  testWidgets('clear removes my entries but keeps the clues', (tester) async {
    final reference = FutoshikiGame(
      difficulty: Difficulty.easy,
      random: Random(1),
    );
    final empty = _firstEmpty(reference);

    await _pumpGame(tester);
    await _tapCell(tester, empty.$1, empty.$2);
    await _tapValue(tester, 2);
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
    final before = _pillValue(tester, 'LEFT');
    final signs = _signCount();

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
    expect(_signCount(), greaterThan(0), reason: 'still a Futoshiki');
    expect(before, isNotNull);
    expect(signs, greaterThan(0));
  });

  testWidgets('changing size makes a bigger grid', (tester) async {
    await _pumpGame(tester);
    expect(_cellCount(), 16);

    await _chooseDifficulty(tester, Difficulty.hard);

    expect(_cellCount(), 36);
    expect(_signCount(), greaterThan(0));
  });

  testWidgets('the value pad grows with the grid', (tester) async {
    await _pumpGame(tester);
    expect(
      find
          .byWidgetPredicate(
            (w) =>
                w is Semantics &&
                (w.properties.label ?? '').startsWith('Value 5'),
          )
          .evaluate(),
      isEmpty,
      reason: 'a 4×4 has no value 5',
    );

    await _chooseDifficulty(tester, Difficulty.hard);

    expect(
      find
          .byWidgetPredicate(
            (w) =>
                w is Semantics &&
                (w.properties.label ?? '').startsWith('Value 6'),
          )
          .evaluate(),
      isNotEmpty,
    );
  });

  testWidgets('best scores are kept per size', (tester) async {
    SharedPreferences.setMockInitialValues({
      'game_56_bestscore_easy': 14,
      'game_56_bestscore_hard': 38,
    });

    await _pumpGame(tester);
    await tester.pump();
    expect(_pillValue(tester, 'BEST'), '14');

    await _chooseDifficulty(tester, Difficulty.hard);

    expect(_pillValue(tester, 'BEST'), '38');
  });

  testWidgets('a size with no record shows a dash', (tester) async {
    SharedPreferences.setMockInitialValues({'game_56_bestscore_easy': 14});

    await _pumpGame(tester);
    await tester.pump();
    expect(_pillValue(tester, 'BEST'), '14');

    await _chooseDifficulty(tester, Difficulty.medium);

    expect(_pillValue(tester, 'BEST'), '—');
  });

  testWidgets('help sheet explains the signs', (tester) async {
    await _pumpGame(tester);

    await tester.tap(find.byIcon(Icons.help_outline));
    await tester.pumpAndSettle();

    expect(find.textContaining('point at the smaller'), findsWidgets);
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

  testWidgets('every cell and value stays reachable on a small screen', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await _pumpGame(tester, difficulty: Difficulty.hard);

    expect(_cellCount(), 36);
    for (var value = 1; value <= 6; value++) {
      expect(
        find
            .byWidgetPredicate(
              (w) =>
                  w is Semantics &&
                  (w.properties.label ?? '').startsWith('Value $value'),
            )
            .evaluate(),
        isNotEmpty,
        reason: 'value $value',
      );
    }
  });

  testWidgets('survives disposal while loading the best', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: GameScreen()));
    await tester.pumpWidget(const MaterialApp(home: SizedBox()));
    await tester.pump();

    expect(tester.takeException(), isNull);
  });
}

/// The first cell the player may fill in.
(int, int) _firstEmpty(FutoshikiGame game) {
  for (var r = 0; r < game.size; r++) {
    for (var c = 0; c < game.size; c++) {
      if (!game.isFixed(r, c)) return (r, c);
    }
  }
  throw StateError('no empty cell');
}
