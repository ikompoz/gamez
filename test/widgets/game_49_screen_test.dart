// Widget tests for the Bridges screen — verifies wiring to BridgesGame.
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/core/design/design.dart';
import 'package:gamez/games/game_49_bridges/game_screen.dart';
import 'package:gamez/games/game_49_bridges/logic.dart';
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

List<String> _islandLabels() => find
    .byWidgetPredicate(
      (w) =>
          w is Semantics && (w.properties.label ?? '').startsWith('Island at '),
    )
    .evaluate()
    .map((e) => (e.widget as Semantics).properties.label!)
    .toList();

/// The semantics label of the island at a puzzle index.
String _islandLabel(WidgetTester tester, BridgesGame reference, int index) {
  final island = reference.islands[index];
  final prefix = 'Island at row ${island.row + 1} column ${island.col + 1}';
  return _islandLabels().firstWhere((l) => l.startsWith(prefix));
}

/// Taps the island at a puzzle index.
Future<void> _tapIsland(
  WidgetTester tester,
  BridgesGame reference,
  int index,
) async {
  final island = reference.islands[index];
  final prefix = 'Island at row ${island.row + 1} column ${island.col + 1}';
  final finder = find
      .byWidgetPredicate(
        (w) => w is Semantics && (w.properties.label ?? '').startsWith(prefix),
      )
      .first;
  tester.widget<Semantics>(finder).properties.onTap!();
  await tester.pump();
}

int _has(String label) =>
    int.parse(RegExp(r'has (\d+)').firstMatch(label)!.group(1)!);

/// Chooses a difficulty through the segmented button's own callback.
///
/// `tester.tap` on the button lands on the control rather than the segment
/// and silently changes nothing, which made a test pass while measuring
/// the wrong board.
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

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('renders the shared game shell', (tester) async {
    await _pumpGame(tester);

    expect(find.byType(GameScaffold), findsOneWidget);
  });

  testWidgets('shows the progress pills', (tester) async {
    final reference = BridgesGame(random: Random(1));
    await _pumpGame(tester);

    expect(_pillValue(tester, 'LEFT'), '${reference.islands.length}');
    expect(_pillValue(tester, 'MOVES'), '0');
    expect(_pillValue(tester, 'BEST'), '—');
  });

  testWidgets('draws every island', (tester) async {
    final reference = BridgesGame(random: Random(1));
    await _pumpGame(tester);

    expect(_islandLabels().length, reference.islands.length);
  });

  testWidgets('the puzzle it opens with is solvable', (tester) async {
    // The shipped game hardcoded three puzzles, none of which had any
    // solution at all.
    final reference = BridgesGame(random: Random(1));

    await _pumpGame(tester);

    expect(reference.isSolvable, isTrue);
    expect(reference.hasUniqueSolution, isTrue);
    expect(_islandLabels(), isNotEmpty);
  });

  testWidgets('tapping an island selects it', (tester) async {
    final reference = BridgesGame(random: Random(1));
    await _pumpGame(tester);

    await _tapIsland(tester, reference, 0);

    expect(_islandLabel(tester, reference, 0), contains('selected'));
  });

  testWidgets('tapping the selected island lets go', (tester) async {
    final reference = BridgesGame(random: Random(1));
    await _pumpGame(tester);

    await _tapIsland(tester, reference, 0);
    await _tapIsland(tester, reference, 0);

    expect(_islandLabel(tester, reference, 0), isNot(contains('selected')));
  });

  testWidgets('tapping two facing islands builds a bridge', (tester) async {
    final reference = BridgesGame(random: Random(1));
    final span = reference.spans.first;

    await _pumpGame(tester);
    await _tapIsland(tester, reference, span.a);
    await _tapIsland(tester, reference, span.b);

    expect(_has(_islandLabel(tester, reference, span.a)), 1);
    expect(_has(_islandLabel(tester, reference, span.b)), 1);
    expect(_pillValue(tester, 'MOVES'), '1');
  });

  testWidgets('a second bridge doubles the pair', (tester) async {
    final reference = BridgesGame(random: Random(1));
    // A span whose islands can both take two bridges.
    final span = reference.spans.firstWhere(
      (s) =>
          reference.islands[s.a].required >= 2 &&
          reference.islands[s.b].required >= 2,
    );

    await _pumpGame(tester);
    await _tapIsland(tester, reference, span.a);
    await _tapIsland(tester, reference, span.b);
    await _tapIsland(tester, reference, span.a);
    await _tapIsland(tester, reference, span.b);

    expect(_has(_islandLabel(tester, reference, span.a)), 2);
  });

  testWidgets('an island reports when it is done', (tester) async {
    final reference = BridgesGame(random: Random(1));
    final span = reference.spans.firstWhere(
      (s) => reference.islands[s.a].required == 1,
    );

    await _pumpGame(tester);
    await _tapIsland(tester, reference, span.a);
    await _tapIsland(tester, reference, span.b);

    expect(_islandLabel(tester, reference, span.a), contains('done'));
  });

  testWidgets('finishing an island lowers the remaining count', (tester) async {
    final reference = BridgesGame(random: Random(1));
    final span = reference.spans.firstWhere(
      (s) => reference.islands[s.a].required == 1,
    );
    final before = reference.islands.length;

    await _pumpGame(tester);
    await _tapIsland(tester, reference, span.a);
    await _tapIsland(tester, reference, span.b);

    expect(int.parse(_pillValue(tester, 'LEFT')), lessThan(before));
  });

  testWidgets('playing the solution wins the game', (tester) async {
    // The solution is read off the logic and played through the screen, so
    // this asserts a win rather than checking whichever state a greedy
    // sweep happened to reach.
    final reference = BridgesGame(random: Random(1));
    final solution = reference.solve();
    expect(solution, isNotNull, reason: 'the puzzle must be solvable');

    await _pumpGame(tester);

    for (final entry in solution!.entries) {
      for (var i = 0; i < entry.value; i++) {
        await _tapIsland(tester, reference, entry.key.a);
        await _tapIsland(tester, reference, entry.key.b);
      }
    }

    expect(find.byType(WinBanner), findsOneWidget);
    expect(_pillValue(tester, 'LEFT'), '0');
    expect(find.textContaining('Solved in'), findsWidgets);
    expect(_pillValue(tester, 'BEST'), isNot('—'));
  });

  testWidgets('clear bridges resets the board without a new puzzle', (
    tester,
  ) async {
    final reference = BridgesGame(random: Random(1));
    final span = reference.spans.first;

    await _pumpGame(tester);
    await _tapIsland(tester, reference, span.a);
    await _tapIsland(tester, reference, span.b);
    expect(_pillValue(tester, 'MOVES'), '1');
    final islands = _islandLabels().length;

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
      _islandLabels().length,
      islands,
      reason: 'the same puzzle should remain',
    );
  });

  testWidgets('a new puzzle replaces the board', (tester) async {
    await _pumpGame(tester);
    final before = _islandLabels();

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

    expect(_islandLabels(), isNot(equals(before)));
    expect(_pillValue(tester, 'MOVES'), '0');
  });

  testWidgets('changing difficulty makes a bigger puzzle', (tester) async {
    await _pumpGame(tester);
    final easy = _islandLabels().length;

    await _chooseDifficulty(tester, Difficulty.hard);

    expect(_islandLabels().length, greaterThan(easy));
    expect(_pillValue(tester, 'MOVES'), '0');
  });

  testWidgets('best scores are kept per difficulty', (tester) async {
    SharedPreferences.setMockInitialValues({
      'game_49_bestscore_easy': 12,
      'game_49_bestscore_hard': 40,
    });

    await _pumpGame(tester);
    await tester.pump();
    expect(_pillValue(tester, 'BEST'), '12');

    await _chooseDifficulty(tester, Difficulty.hard);

    expect(_pillValue(tester, 'BEST'), '40');
  });

  testWidgets('a difficulty with no record shows a dash', (tester) async {
    SharedPreferences.setMockInitialValues({'game_49_bestscore_easy': 12});

    await _pumpGame(tester);
    await tester.pump();
    expect(_pillValue(tester, 'BEST'), '12');

    await _chooseDifficulty(tester, Difficulty.medium);

    expect(_pillValue(tester, 'BEST'), '—');
  });

  testWidgets('the status line explains what is needed', (tester) async {
    final reference = BridgesGame(random: Random(1));
    await _pumpGame(tester);

    expect(find.textContaining('still'), findsOneWidget);

    await _tapIsland(tester, reference, 0);

    expect(find.textContaining('needs'), findsOneWidget);
  });

  testWidgets('help sheet explains the crossing rule', (tester) async {
    await _pumpGame(tester);

    await tester.tap(find.byIcon(Icons.help_outline));
    await tester.pumpAndSettle();

    expect(find.textContaining('may not cross'), findsWidgets);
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

  testWidgets('every island stays reachable on a small screen', (tester) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    final reference = BridgesGame(
      difficulty: Difficulty.hard,
      random: Random(1),
    );
    await _pumpGame(tester, difficulty: Difficulty.hard);

    expect(_islandLabels().length, reference.islands.length);
  });

  testWidgets('survives disposal while loading the best', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: GameScreen()));
    await tester.pumpWidget(const MaterialApp(home: SizedBox()));
    await tester.pump();

    expect(tester.takeException(), isNull);
  });
}
