// Widget tests for the Mochikoro screen.
//
// The shipped screen could not be completed at all: a clue cell was
// untappable while the board began entirely undecided, so a clue cell
// stayed undecided forever and the win check returned on it. **0 of 200
// boards were winnable.** Its generator was separately broken, and its
// win check ended by comparing the board against a stored solution that
// itself broke the rules on 199 of 200 boards.
//
// These tests cover what the player touches: numbers rendered on the
// board, clue cells already decided, a tap that cycles, mistakes
// reported, and a win that arrives on a correct layout.
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/core/design/design.dart';
import 'package:gamez/games/game_66_mochikoro/game_screen.dart';
import 'package:gamez/games/game_66_mochikoro/logic.dart';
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

List<String> _cellLabels(WidgetTester tester) => tester
    .widgetList<Semantics>(find.byType(Semantics))
    .map((w) => w.properties.label)
    .whereType<String>()
    .where((label) => label.startsWith('Row '))
    .toList();

Finder _cellAt(int row, int col) => find.byWidgetPredicate(
  (w) =>
      w is Semantics &&
      (w.properties.label ?? '').startsWith(
        'Row ${row + 1} column ${col + 1},',
      ),
);

String _labelAt(WidgetTester tester, int row, int col) => _cellLabels(
  tester,
).firstWhere((l) => l.startsWith('Row ${row + 1} column ${col + 1},'));

/// Taps a cell until it shows the state wanted.
Future<void> _setCell(WidgetTester tester, int row, int col, int state) async {
  final wanted = state == kIsland ? 'shaded' : 'water';
  for (var taps = 0; taps < 4; taps++) {
    if (_labelAt(tester, row, col).contains(', $wanted')) return;
    await tester.tap(_cellAt(row, col).first, warnIfMissed: false);
    await tester.pump();
  }
}

/// Plays the generator's layout through the UI.
Future<void> _solveThroughUi(
  WidgetTester tester,
  MochikoroGame reference,
) async {
  for (var r = 0; r < reference.size; r++) {
    for (var c = 0; c < reference.size; c++) {
      if (reference.isClue(r, c)) continue;
      await _setCell(tester, r, c, reference.solutionAt(r, c));
    }
  }
}

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  group('the board', () {
    testWidgets('renders the shared game shell', (tester) async {
      await _pumpGame(tester);

      expect(find.byType(GameScaffold), findsOneWidget);
      expect(find.text('Mochikoro'), findsOneWidget);
      expect(find.byType(GameBoard), findsOneWidget);
    });

    testWidgets('draws one cell per square', (tester) async {
      await _pumpGame(tester, difficulty: Difficulty.easy);

      expect(_cellLabels(tester).length, 36, reason: '6×6');
    });

    testWidgets('shows the numbers it was dealt', (tester) async {
      final reference = MochikoroGame(
        difficulty: Difficulty.easy,
        random: Random(1),
      );
      expect(reference.clueCount, greaterThan(1));

      await _pumpGame(tester);

      final numbered = _cellLabels(
        tester,
      ).where((l) => l.contains('numbered ')).length;
      expect(numbered, reference.clueCount);
    });

    testWidgets('a numbered cell starts shaded, not undecided', (tester) async {
      // The defect that made every board unwinnable: a clue cell could
      // not be tapped yet began undecided, so the win check returned on
      // it forever.
      await _pumpGame(tester);

      for (final label in _cellLabels(
        tester,
      ).where((l) => l.contains('numbered '))) {
        expect(
          label,
          contains(', shaded'),
          reason: 'a number is part of its island by definition',
        );
      }
    });

    testWidgets('the undecided count excludes numbered cells', (tester) async {
      final reference = MochikoroGame(
        difficulty: Difficulty.easy,
        random: Random(1),
      );

      await _pumpGame(tester);

      final pill = tester.widget<ScorePill>(
        find.byWidgetPredicate(
          (w) => w is ScorePill && w.label.toUpperCase().contains('LEFT'),
        ),
      );
      expect(pill.value, '${36 - reference.clueCount}');
    });
  });

  group('marking cells', () {
    testWidgets('a tap cycles blank, water, shaded, blank', (tester) async {
      final reference = MochikoroGame(
        difficulty: Difficulty.easy,
        random: Random(1),
      );
      final open = [
        for (var r = 0; r < reference.size; r++)
          for (var c = 0; c < reference.size; c++)
            if (!reference.isClue(r, c)) (r, c),
      ].first;

      await _pumpGame(tester);
      expect(_labelAt(tester, open.$1, open.$2), contains('blank'));

      await tester.tap(_cellAt(open.$1, open.$2).first, warnIfMissed: false);
      await tester.pump();
      expect(_labelAt(tester, open.$1, open.$2), contains('water'));

      await tester.tap(_cellAt(open.$1, open.$2).first, warnIfMissed: false);
      await tester.pump();
      expect(_labelAt(tester, open.$1, open.$2), contains('shaded'));

      await tester.tap(_cellAt(open.$1, open.$2).first, warnIfMissed: false);
      await tester.pump();
      expect(_labelAt(tester, open.$1, open.$2), contains('blank'));
    });

    testWidgets('a numbered cell cannot be changed', (tester) async {
      final reference = MochikoroGame(
        difficulty: Difficulty.easy,
        random: Random(1),
      );
      final clue = [
        for (var r = 0; r < reference.size; r++)
          for (var c = 0; c < reference.size; c++)
            if (reference.isClue(r, c)) (r, c),
      ].first;

      await _pumpGame(tester);
      final before = _labelAt(tester, clue.$1, clue.$2);

      await tester.tap(_cellAt(clue.$1, clue.$2).first, warnIfMissed: false);
      await tester.pump();

      expect(_labelAt(tester, clue.$1, clue.$2), before);
    });

    testWidgets('the move count rises as cells are marked', (tester) async {
      final reference = MochikoroGame(
        difficulty: Difficulty.easy,
        random: Random(1),
      );
      final open = [
        for (var r = 0; r < reference.size; r++)
          for (var c = 0; c < reference.size; c++)
            if (!reference.isClue(r, c)) (r, c),
      ].first;

      await _pumpGame(tester);
      await tester.tap(_cellAt(open.$1, open.$2).first, warnIfMissed: false);
      await tester.pump();

      final pill = tester.widget<ScorePill>(
        find.byWidgetPredicate(
          (w) => w is ScorePill && w.label.toUpperCase().contains('MOVES'),
        ),
      );
      expect(pill.value, '1');
    });
  });

  group('mistakes', () {
    testWidgets('a 2x2 block of water is reported', (tester) async {
      final reference = MochikoroGame(
        difficulty: Difficulty.easy,
        random: Random(1),
      );

      // Four open cells forming a 2×2.
      (int, int)? corner;
      for (var r = 0; r + 1 < reference.size && corner == null; r++) {
        for (var c = 0; c + 1 < reference.size; c++) {
          if (reference.isClue(r, c)) continue;
          if (reference.isClue(r + 1, c)) continue;
          if (reference.isClue(r, c + 1)) continue;
          if (reference.isClue(r + 1, c + 1)) continue;
          corner = (r, c);
          break;
        }
      }
      expect(corner, isNotNull, reason: 'the board needs an open 2×2');

      await _pumpGame(tester);
      for (final (r, c) in [
        corner!,
        (corner.$1 + 1, corner.$2),
        (corner.$1, corner.$2 + 1),
        (corner.$1 + 1, corner.$2 + 1),
      ]) {
        await _setCell(tester, r, c, kSea);
      }

      expect(find.textContaining('all water'), findsOneWidget);
      expect(
        _cellLabels(tester).where((l) => l.contains('breaks a rule')).length,
        greaterThanOrEqualTo(4),
      );
    });

    testWidgets('an untouched board is not reported as wrong', (tester) async {
      // A half-marked rectangle is the wrong shape by definition, so
      // flagging shape faults during play would be constant noise.
      await _pumpGame(tester);

      expect(
        _cellLabels(tester).where((l) => l.contains('breaks a rule')),
        isEmpty,
      );
      expect(find.textContaining('cells left to decide'), findsOneWidget);
    });

    testWidgets('mistake marking can be turned off', (tester) async {
      final reference = MochikoroGame(
        difficulty: Difficulty.easy,
        random: Random(1),
      );

      (int, int)? corner;
      for (var r = 0; r + 1 < reference.size && corner == null; r++) {
        for (var c = 0; c + 1 < reference.size; c++) {
          if (reference.isClue(r, c)) continue;
          if (reference.isClue(r + 1, c)) continue;
          if (reference.isClue(r, c + 1)) continue;
          if (reference.isClue(r + 1, c + 1)) continue;
          corner = (r, c);
          break;
        }
      }

      await _pumpGame(tester);
      for (final (r, c) in [
        corner!,
        (corner.$1 + 1, corner.$2),
        (corner.$1, corner.$2 + 1),
        (corner.$1 + 1, corner.$2 + 1),
      ]) {
        await _setCell(tester, r, c, kSea);
      }
      expect(
        _cellLabels(tester).where((l) => l.contains('breaks a rule')),
        isNotEmpty,
      );

      await tester.tap(find.byIcon(Icons.visibility));
      await tester.pump();

      expect(
        _cellLabels(tester).where((l) => l.contains('breaks a rule')),
        isEmpty,
      );
    });
  });

  group('winning', () {
    testWidgets('a fresh board is not already won', (tester) async {
      await _pumpGame(tester);

      expect(find.byType(WinBanner), findsNothing);
    });

    testWidgets('completing the layout wins', (tester) async {
      // The shipped screen could never reach this state at all.
      final reference = MochikoroGame(
        difficulty: Difficulty.easy,
        random: Random(1),
      );

      await _pumpGame(tester);
      await _solveThroughUi(tester, reference);
      await tester.pumpAndSettle();

      expect(find.byType(WinBanner), findsOneWidget);
      expect(find.textContaining('Solved in'), findsOneWidget);
    });

    testWidgets('a win records a best score', (tester) async {
      final reference = MochikoroGame(
        difficulty: Difficulty.easy,
        random: Random(1),
      );

      await _pumpGame(tester);
      await _solveThroughUi(tester, reference);
      await tester.pumpAndSettle();

      final prefs = await SharedPreferences.getInstance();
      expect(prefs.getInt('game_66_bestscore_easy'), isNotNull);
    });

    testWidgets('solving after a hint does not record a best', (tester) async {
      final reference = MochikoroGame(
        difficulty: Difficulty.easy,
        random: Random(1),
      );

      await _pumpGame(tester);
      await tester.tap(find.text('Reveal a cell'));
      await tester.pump();
      await _solveThroughUi(tester, reference);
      await tester.pumpAndSettle();

      expect(find.byType(WinBanner), findsOneWidget);
      expect(find.textContaining('used a hint'), findsOneWidget);

      final prefs = await SharedPreferences.getInstance();
      expect(prefs.getInt('game_66_bestscore_easy'), isNull);
    });
  });

  group('best scores', () {
    testWidgets('a stored best is shown', (tester) async {
      SharedPreferences.setMockInitialValues({'game_66_bestscore_easy': 22});

      await _pumpGame(tester);
      await tester.pump();

      final pill = tester.widget<ScorePill>(
        find.byWidgetPredicate(
          (w) => w is ScorePill && w.label.toUpperCase().contains('BEST'),
        ),
      );
      expect(pill.value, '22');
    });

    testWidgets('bests are kept per size', (tester) async {
      SharedPreferences.setMockInitialValues({
        'game_66_bestscore_easy': 22,
        'game_66_bestscore_hard': 71,
      });

      await _pumpGame(tester, difficulty: Difficulty.hard);
      await tester.pump();

      final pill = tester.widget<ScorePill>(
        find.byWidgetPredicate(
          (w) => w is ScorePill && w.label.toUpperCase().contains('BEST'),
        ),
      );
      expect(pill.value, '71');
    });

    testWidgets('no best yet shows a dash', (tester) async {
      await _pumpGame(tester);
      await tester.pump();

      final pill = tester.widget<ScorePill>(
        find.byWidgetPredicate(
          (w) => w is ScorePill && w.label.toUpperCase().contains('BEST'),
        ),
      );
      expect(pill.value, '—');
    });
  });

  group('controls', () {
    testWidgets('the hint button decides a cell', (tester) async {
      await _pumpGame(tester);
      final before = _cellLabels(
        tester,
      ).where((l) => l.contains(', blank')).length;

      await tester.tap(find.text('Reveal a cell'));
      await tester.pump();

      expect(
        _cellLabels(tester).where((l) => l.contains(', blank')).length,
        before - 1,
      );
    });

    testWidgets('clearing empties the board but keeps the numbers', (
      tester,
    ) async {
      final reference = MochikoroGame(
        difficulty: Difficulty.easy,
        random: Random(1),
      );
      final open = [
        for (var r = 0; r < reference.size; r++)
          for (var c = 0; c < reference.size; c++)
            if (!reference.isClue(r, c)) (r, c),
      ].first;

      await _pumpGame(tester);
      await tester.tap(_cellAt(open.$1, open.$2).first, warnIfMissed: false);
      await tester.pump();

      await tester.tap(find.byIcon(Icons.restart_alt));
      await tester.pump();

      expect(_labelAt(tester, open.$1, open.$2), contains('blank'));

      final numbered = _cellLabels(
        tester,
      ).where((l) => l.contains('numbered ')).length;
      expect(numbered, reference.clueCount, reason: 'the numbers stay');

      final pill = tester.widget<ScorePill>(
        find.byWidgetPredicate(
          (w) => w is ScorePill && w.label.toUpperCase().contains('MOVES'),
        ),
      );
      expect(pill.value, '0');
    });

    testWidgets('changing difficulty deals a board of the new size', (
      tester,
    ) async {
      await _pumpGame(tester, difficulty: Difficulty.easy);
      expect(_cellLabels(tester).length, 36);

      final picker = tester.widget<SegmentedButton<Difficulty>>(
        find.byType(SegmentedButton<Difficulty>),
      );
      picker.onSelectionChanged!({Difficulty.medium});
      await tester.pumpAndSettle();

      expect(_cellLabels(tester).length, 64, reason: '8×8');
    });

    testWidgets('a new puzzle replaces the board', (tester) async {
      await _pumpGame(tester);
      final reference = MochikoroGame(
        difficulty: Difficulty.easy,
        random: Random(1),
      );
      final open = [
        for (var r = 0; r < reference.size; r++)
          for (var c = 0; c < reference.size; c++)
            if (!reference.isClue(r, c)) (r, c),
      ].first;
      await tester.tap(_cellAt(open.$1, open.$2).first, warnIfMissed: false);
      await tester.pump();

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

      final pill = tester.widget<ScorePill>(
        find.byWidgetPredicate(
          (w) => w is ScorePill && w.label.toUpperCase().contains('MOVES'),
        ),
      );
      expect(pill.value, '0', reason: 'a fresh board is untouched');
    });

    testWidgets('the help sheet explains the rectangle rule', (tester) async {
      await _pumpGame(tester);

      await tester.tap(find.byIcon(Icons.help_outline));
      await tester.pumpAndSettle();

      expect(find.textContaining('rectangle'), findsWidgets);
      expect(find.textContaining('2×2'), findsWidgets);
    });
  });

  group('layout', () {
    testWidgets('does not overflow on a small screen', (tester) async {
      tester.view.physicalSize = const Size(320, 568);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      await _pumpGame(tester);

      expect(tester.takeException(), isNull);
    });

    testWidgets('does not overflow on a wide screen', (tester) async {
      tester.view.physicalSize = const Size(1024, 768);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      await _pumpGame(tester);

      expect(tester.takeException(), isNull);
    });

    testWidgets('the largest grid fits a phone screen', (tester) async {
      tester.view.physicalSize = const Size(360, 640);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      await _pumpGame(tester, difficulty: Difficulty.hard);

      expect(tester.takeException(), isNull);
      expect(_cellLabels(tester).length, 100);
    });

    testWidgets('survives disposal while loading the best score', (
      tester,
    ) async {
      await tester.pumpWidget(const MaterialApp(home: GameScreen()));
      await tester.pumpWidget(const MaterialApp(home: SizedBox()));
      await tester.pump();

      expect(tester.takeException(), isNull);
    });
  });
}
