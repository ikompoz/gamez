// Widget tests for the Star Battle screen — verifies wiring to
// StarBattleGame.
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/core/design/design.dart';
import 'package:gamez/games/game_52_star_battle/game_screen.dart';
import 'package:gamez/games/game_52_star_battle/logic.dart';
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

int _cellCount() => find
    .byWidgetPredicate(
      (w) => w is Semantics && (w.properties.label ?? '').startsWith('Row '),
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

/// Places every star of the answer through the screen.
Future<void> _playAnswer(WidgetTester tester, StarBattleGame reference) async {
  for (var r = 0; r < reference.size; r++) {
    for (var c = 0; c < reference.size; c++) {
      if (reference.solutionAt(r, c)) await _tapCell(tester, r, c);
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
    final reference = StarBattleGame(random: Random(1));
    await _pumpGame(tester);

    expect(_pillValue(tester, 'STARS'), '0/${reference.totalStars}');
    expect(_pillValue(tester, 'MOVES'), '0');
    expect(_pillValue(tester, 'BEST'), '—');
  });

  testWidgets('draws the whole grid', (tester) async {
    await _pumpGame(tester);

    expect(_cellCount(), 64);
  });

  testWidgets('the puzzle it opens with is well formed', (tester) async {
    // The shipped generator produced a region holding the wrong number of
    // stars in 38 of 40 puzzles.
    final reference = StarBattleGame(random: Random(1));

    await _pumpGame(tester);

    expect(reference.regionsAreWellFormed, isTrue);
    expect(reference.regionsAreConnected, isTrue);
    expect(reference.hasUniqueSolution, isTrue);
  });

  testWidgets('every cell names its region', (tester) async {
    await _pumpGame(tester);

    expect(_cellLabel(tester, 0, 0), contains('region'));
  });

  testWidgets('tapping cycles star, ruled out, empty', (tester) async {
    await _pumpGame(tester);

    expect(_cellLabel(tester, 0, 0), contains('empty'));

    await _tapCell(tester, 0, 0);
    expect(_cellLabel(tester, 0, 0), contains('star'));
    expect(_pillValue(tester, 'STARS'), '1/16');

    await _tapCell(tester, 0, 0);
    expect(_cellLabel(tester, 0, 0), contains('ruled out'));
    expect(_pillValue(tester, 'STARS'), '0/16');

    await _tapCell(tester, 0, 0);
    expect(_cellLabel(tester, 0, 0), contains('empty'));
  });

  testWidgets('touching stars are flagged', (tester) async {
    await _pumpGame(tester);

    await _tapCell(tester, 0, 0);
    await _tapCell(tester, 1, 1);

    expect(_cellLabel(tester, 0, 0), contains('breaks a rule'));
    expect(_cellLabel(tester, 1, 1), contains('breaks a rule'));
    expect(find.textContaining('break'), findsOneWidget);
  });

  testWidgets('a third star in one row is flagged', (tester) async {
    await _pumpGame(tester);

    await _tapCell(tester, 0, 0);
    await _tapCell(tester, 0, 2);
    expect(
      _cellLabel(tester, 0, 0),
      isNot(contains('breaks a rule')),
      reason: 'two stars in a row is the quota',
    );

    await _tapCell(tester, 0, 4);

    expect(_cellLabel(tester, 0, 0), contains('breaks a rule'));
  });

  testWidgets('ruled-out marks do not count as stars', (tester) async {
    await _pumpGame(tester);

    await _tapCell(tester, 0, 0);
    await _tapCell(tester, 0, 0);

    expect(_cellLabel(tester, 0, 0), contains('ruled out'));
    expect(_pillValue(tester, 'STARS'), '0/16');
  });

  testWidgets('playing the answer wins', (tester) async {
    // The failure this replaced: the shipped win check compared the board
    // to an arrangement that broke the region rule, so following the rules
    // as written never won.
    final reference = StarBattleGame(random: Random(1));

    await _pumpGame(tester);
    await _playAnswer(tester, reference);

    expect(find.byType(WinBanner), findsOneWidget);
    expect(_pillValue(tester, 'STARS'), '16/16');
    expect(find.textContaining('Solved in'), findsWidgets);
    expect(_pillValue(tester, 'BEST'), isNot('—'));
  });

  testWidgets('one star short does not win', (tester) async {
    final reference = StarBattleGame(random: Random(1));

    await _pumpGame(tester);

    var skipped = false;
    for (var r = 0; r < reference.size; r++) {
      for (var c = 0; c < reference.size; c++) {
        if (!reference.solutionAt(r, c)) continue;
        if (!skipped) {
          skipped = true;
          continue;
        }
        await _tapCell(tester, r, c);
      }
    }

    expect(find.byType(WinBanner), findsNothing);
    expect(_pillValue(tester, 'STARS'), '15/16');
  });

  testWidgets('revealing a star places one', (tester) async {
    await _pumpGame(tester);

    await tester.tap(find.widgetWithText(OutlinedButton, 'Reveal a star'));
    await tester.pump();

    expect(_pillValue(tester, 'STARS'), '1/16');
  });

  testWidgets('a puzzle finished with a hint is not recorded', (tester) async {
    final reference = StarBattleGame(random: Random(1));

    await _pumpGame(tester);
    await tester.tap(find.widgetWithText(OutlinedButton, 'Reveal a star'));
    await tester.pump();

    for (var r = 0; r < reference.size; r++) {
      for (var c = 0; c < reference.size; c++) {
        if (!reference.solutionAt(r, c)) continue;
        if (_cellLabel(tester, r, c).contains('star')) continue;
        await _tapCell(tester, r, c);
      }
    }

    expect(find.byType(WinBanner), findsOneWidget);
    expect(_pillValue(tester, 'BEST'), '—');
    expect(find.textContaining('used a hint'), findsWidgets);
  });

  testWidgets('clear removes my marks but keeps the puzzle', (tester) async {
    await _pumpGame(tester);
    final region = _cellLabel(tester, 3, 3);

    await _tapCell(tester, 0, 0);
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
    expect(_pillValue(tester, 'STARS'), '0/16');
    expect(
      _cellLabel(tester, 3, 3),
      region,
      reason: 'the same puzzle should remain',
    );
  });

  testWidgets('a new puzzle replaces the board', (tester) async {
    await _pumpGame(tester);
    final before = [
      for (var r = 0; r < 8; r++)
        for (var c = 0; c < 8; c++) _cellLabel(tester, r, c),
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
      for (var r = 0; r < 8; r++)
        for (var c = 0; c < 8; c++) _cellLabel(tester, r, c),
    ];
    expect(after, isNot(equals(before)));
    expect(_pillValue(tester, 'MOVES'), '0');
  });

  testWidgets('changing size makes a bigger grid', (tester) async {
    await _pumpGame(tester);
    expect(_cellCount(), 64);

    await _chooseDifficulty(tester, Difficulty.hard);

    expect(_cellCount(), 81);
    expect(_pillValue(tester, 'STARS'), '0/18');
  });

  testWidgets('best scores are kept per size', (tester) async {
    SharedPreferences.setMockInitialValues({
      'game_52_bestscore_easy': 20,
      'game_52_bestscore_hard': 44,
    });

    await _pumpGame(tester);
    await tester.pump();
    expect(_pillValue(tester, 'BEST'), '20');

    await _chooseDifficulty(tester, Difficulty.hard);

    expect(_pillValue(tester, 'BEST'), '44');
  });

  testWidgets('a size with no record shows a dash', (tester) async {
    SharedPreferences.setMockInitialValues({'game_52_bestscore_easy': 20});

    await _pumpGame(tester);
    await tester.pump();
    expect(_pillValue(tester, 'BEST'), '20');

    await _chooseDifficulty(tester, Difficulty.hard);

    expect(_pillValue(tester, 'BEST'), '—');
  });

  testWidgets('help sheet explains the touching rule', (tester) async {
    await _pumpGame(tester);

    await tester.tap(find.byIcon(Icons.help_outline));
    await tester.pumpAndSettle();

    expect(find.textContaining('not even diagonally'), findsWidgets);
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

    expect(_cellCount(), 81);
  });

  testWidgets('survives disposal while loading the best', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: GameScreen()));
    await tester.pumpWidget(const MaterialApp(home: SizedBox()));
    await tester.pump();

    expect(tester.takeException(), isNull);
  });
}
