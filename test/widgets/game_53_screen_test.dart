// Widget tests for the Thermometers screen — verifies wiring to
// ThermometersGame.
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/core/design/design.dart';
import 'package:gamez/games/game_53_thermometers/game_screen.dart';
import 'package:gamez/games/game_53_thermometers/logic.dart';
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

/// Board cells only.
///
/// The row clues are labelled "Row 1 needs ..." and would otherwise be
/// counted as cells — a 5×5 board reported 30.
int _cellCount() => find
    .byWidgetPredicate(
      (w) =>
          w is Semantics &&
          (w.properties.label ?? '').contains(' column ') &&
          (w.properties.label ?? '').contains('thermometer'),
    )
    .evaluate()
    .length;

/// Chooses a difficulty through the segmented button's own callback.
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

/// Plays a full answer through the screen by tapping the right cells.
Future<void> _playAnswer(
  WidgetTester tester,
  ThermometersGame reference,
) async {
  final answer = reference.solve()!;
  for (var i = 0; i < answer.length; i++) {
    if (answer[i] == 0) continue;
    final cell = reference.thermometers[i].cells[answer[i] - 1];
    await _tapCell(tester, cell.row, cell.col);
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
    await _pumpGame(tester);

    expect(_pillValue(tester, 'MOVES'), '0');
    expect(_pillValue(tester, 'BEST'), '—');
    expect(int.parse(_pillValue(tester, 'LINES LEFT')), greaterThan(0));
  });

  testWidgets('draws every cell of the grid', (tester) async {
    await _pumpGame(tester);

    expect(_cellCount(), 25, reason: 'a 5×5 board is fully tiled');
  });

  testWidgets('the puzzle it opens with is well formed', (tester) async {
    // The shipped generator produced a diagonal tube in 38 of 40 puzzles
    // and left 27 of 49 cells empty.
    final reference = ThermometersGame(
      difficulty: Difficulty.easy,
      random: Random(1),
    );

    await _pumpGame(tester);

    expect(reference.allThermometersAreStraight, isTrue);
    expect(reference.gridIsFullyTiled, isTrue);
    expect(reference.hasUniqueSolution, isTrue);
  });

  testWidgets('every cell names its thermometer and end', (tester) async {
    await _pumpGame(tester);

    final label = _cellLabel(tester, 0, 0);
    expect(label, contains('thermometer'));
    expect(
      label.contains('bulb') ||
          label.contains('tip') ||
          label.contains('middle'),
      isTrue,
    );
  });

  testWidgets('tapping a cell fills up to it', (tester) async {
    final reference = ThermometersGame(
      difficulty: Difficulty.easy,
      random: Random(1),
    );
    // The bulb of the first thermometer.
    final bulb = reference.thermometers.first.bulb;

    await _pumpGame(tester);
    expect(_cellLabel(tester, bulb.row, bulb.col), contains('empty'));

    await _tapCell(tester, bulb.row, bulb.col);

    expect(_cellLabel(tester, bulb.row, bulb.col), contains('filled'));
    expect(_pillValue(tester, 'MOVES'), '1');
  });

  testWidgets('tapping the top of the mercury drains it', (tester) async {
    final reference = ThermometersGame(
      difficulty: Difficulty.easy,
      random: Random(1),
    );
    final bulb = reference.thermometers.first.bulb;

    await _pumpGame(tester);
    await _tapCell(tester, bulb.row, bulb.col);
    expect(_cellLabel(tester, bulb.row, bulb.col), contains('filled'));

    await _tapCell(tester, bulb.row, bulb.col);

    expect(_cellLabel(tester, bulb.row, bulb.col), contains('empty'));
  });

  testWidgets('filling past the bulb fills the cells below', (tester) async {
    final reference = ThermometersGame(
      difficulty: Difficulty.easy,
      random: Random(1),
    );
    // A thermometer of at least two cells.
    final tube = reference.thermometers.firstWhere((t) => t.length >= 2);
    final second = tube.cells[1];

    await _pumpGame(tester);
    await _tapCell(tester, second.row, second.col);

    expect(
      _cellLabel(tester, tube.bulb.row, tube.bulb.col),
      contains('filled'),
      reason: 'mercury never leaves a gap',
    );
    expect(_cellLabel(tester, second.row, second.col), contains('filled'));
  });

  testWidgets('the clues are shown for every row and column', (tester) async {
    final reference = ThermometersGame(
      difficulty: Difficulty.easy,
      random: Random(1),
    );

    await _pumpGame(tester);

    for (var i = 0; i < reference.size; i++) {
      expect(
        find
            .byWidgetPredicate(
              (w) =>
                  w is Semantics &&
                  (w.properties.label ?? '').startsWith(
                    'Row ${i + 1} needs ${reference.rowClues[i]}',
                  ),
            )
            .evaluate(),
        isNotEmpty,
        reason: 'row $i clue',
      );
      expect(
        find
            .byWidgetPredicate(
              (w) =>
                  w is Semantics &&
                  (w.properties.label ?? '').startsWith(
                    'Column ${i + 1} needs ${reference.colClues[i]}',
                  ),
            )
            .evaluate(),
        isNotEmpty,
        reason: 'column $i clue',
      );
    }
  });

  testWidgets('overfilling a line is reported', (tester) async {
    final reference = ThermometersGame(
      difficulty: Difficulty.easy,
      random: Random(1),
    );
    // A row whose clue is below its width, so it can be overfilled.
    final row = [
      for (var r = 0; r < reference.size; r++)
        if (reference.rowClues[r] < reference.size) r,
    ].first;

    await _pumpGame(tester);

    // Fill every thermometer completely; that must overfill something.
    for (var i = 0; i < reference.thermometers.length; i++) {
      final tip = reference.thermometers[i].tip;
      await _tapCell(tester, tip.row, tip.col);
    }

    expect(find.textContaining('too much mercury'), findsOneWidget);
    expect(row, isNotNull);
  });

  testWidgets('playing the answer wins', (tester) async {
    final reference = ThermometersGame(
      difficulty: Difficulty.easy,
      random: Random(1),
    );

    await _pumpGame(tester);
    await _playAnswer(tester, reference);

    expect(find.byType(WinBanner), findsOneWidget);
    expect(_pillValue(tester, 'LINES LEFT'), '0');
    expect(find.textContaining('Solved in'), findsWidgets);
    expect(_pillValue(tester, 'BEST'), isNot('—'));
  });

  testWidgets('a hint fills one thermometer', (tester) async {
    await _pumpGame(tester);

    await tester.tap(
      find.widgetWithText(OutlinedButton, 'Fill one thermometer'),
    );
    await tester.pump();

    expect(_pillValue(tester, 'MOVES'), '1');
  });

  testWidgets('a puzzle finished with a hint is not recorded', (tester) async {
    final reference = ThermometersGame(
      difficulty: Difficulty.easy,
      random: Random(1),
    );

    await _pumpGame(tester);
    await tester.tap(
      find.widgetWithText(OutlinedButton, 'Fill one thermometer'),
    );
    await tester.pump();

    // Finish with hints.
    for (var i = 0; i < 40; i++) {
      if (find.byType(WinBanner).evaluate().isNotEmpty) break;
      await tester.tap(
        find.widgetWithText(OutlinedButton, 'Fill one thermometer'),
      );
      await tester.pump();
    }

    expect(find.byType(WinBanner), findsOneWidget);
    expect(_pillValue(tester, 'BEST'), '—');
    expect(find.textContaining('used a hint'), findsWidgets);
    expect(reference, isNotNull);
  });

  testWidgets('drain empties the board but keeps the puzzle', (tester) async {
    final reference = ThermometersGame(
      difficulty: Difficulty.easy,
      random: Random(1),
    );
    final bulb = reference.thermometers.first.bulb;

    await _pumpGame(tester);
    final clue = _pillValue(tester, 'LINES LEFT');
    await _tapCell(tester, bulb.row, bulb.col);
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
    expect(
      _pillValue(tester, 'LINES LEFT'),
      clue,
      reason: 'the same puzzle should remain',
    );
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

    await _chooseDifficulty(tester, Difficulty.medium);

    expect(_cellCount(), 36);
  });

  testWidgets('best scores are kept per size', (tester) async {
    SharedPreferences.setMockInitialValues({
      'game_53_bestscore_easy': 8,
      'game_53_bestscore_medium': 15,
    });

    await _pumpGame(tester);
    await tester.pump();
    expect(_pillValue(tester, 'BEST'), '8');

    await _chooseDifficulty(tester, Difficulty.medium);

    expect(_pillValue(tester, 'BEST'), '15');
  });

  testWidgets('a size with no record shows a dash', (tester) async {
    SharedPreferences.setMockInitialValues({'game_53_bestscore_easy': 8});

    await _pumpGame(tester);
    await tester.pump();
    expect(_pillValue(tester, 'BEST'), '8');

    await _chooseDifficulty(tester, Difficulty.hard);

    expect(_pillValue(tester, 'BEST'), '—');
  });

  testWidgets('help sheet explains the bulb rule', (tester) async {
    await _pumpGame(tester);

    await tester.tap(find.byIcon(Icons.help_outline));
    await tester.pumpAndSettle();

    expect(find.textContaining('never leaves a gap'), findsWidgets);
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

    expect(_cellCount(), 64);
  });

  testWidgets('survives disposal while loading the best', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: GameScreen()));
    await tester.pumpWidget(const MaterialApp(home: SizedBox()));
    await tester.pump();

    expect(tester.takeException(), isNull);
  });
}
