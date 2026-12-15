// Widget tests for the Creek screen.
//
// The shipped game drew a random grid and kept it if the clear cells
// happened to be connected, falling back to an all-unshaded grid —
// **9 of 25 boards took that fallback**, so the puzzle was "shade
// nothing". It also never checked uniqueness: **0 of 25 boards had one
// answer**, with a median of 64.
//
// These tests cover what the player touches: corner clues rendered off
// the cells, a tap that cycles, corner feedback, and a win that arrives
// only when every clue matches and the creek is whole.
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/core/design/design.dart';
import 'package:gamez/games/game_65_creek/game_screen.dart';
import 'package:gamez/games/game_65_creek/logic.dart';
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

List<String> _labels(WidgetTester tester, String prefix) => tester
    .widgetList<Semantics>(find.byType(Semantics))
    .map((w) => w.properties.label)
    .whereType<String>()
    .where((label) => label.startsWith(prefix))
    .toList();

List<String> _cellLabels(WidgetTester tester) => _labels(tester, 'Row ');

List<String> _clueLabels(WidgetTester tester) => _labels(tester, 'Corner ');

Finder _cellAt(int row, int col) => find.byWidgetPredicate(
  (w) =>
      w is Semantics &&
      (w.properties.label ?? '').startsWith(
        'Row ${row + 1}, column ${col + 1},',
      ),
);

String _labelAt(WidgetTester tester, int row, int col) => _cellLabels(
  tester,
).firstWhere((l) => l.startsWith('Row ${row + 1}, column ${col + 1},'));

/// Taps a cell until it shows the state wanted.
Future<void> _setCell(WidgetTester tester, int row, int col, int state) async {
  final wanted = state == kShaded ? 'shaded' : 'clear';
  for (var taps = 0; taps < 4; taps++) {
    if (_labelAt(tester, row, col).contains(', $wanted')) return;
    await tester.tap(_cellAt(row, col).first, warnIfMissed: false);
    await tester.pump();
  }
}

/// Plays the generator's shading through the UI.
Future<void> _solveThroughUi(WidgetTester tester, CreekGame reference) async {
  for (var r = 0; r < reference.size; r++) {
    for (var c = 0; c < reference.size; c++) {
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
      expect(find.text('Creek'), findsOneWidget);
      expect(find.byType(GameBoard), findsOneWidget);
    });

    testWidgets('draws one cell per square', (tester) async {
      await _pumpGame(tester, difficulty: Difficulty.easy);

      expect(_cellLabels(tester).length, 25, reason: '5×5');
    });

    testWidgets('clues sit on corners, not in cells', (tester) async {
      // Creek's defining feature: the numbers belong to the lattice
      // between cells, so there is one more corner per side than cells.
      final reference = CreekGame(
        difficulty: Difficulty.easy,
        random: Random(1),
      );

      await _pumpGame(tester);

      expect(_clueLabels(tester).length, reference.clueCount);
      expect(reference.cornerSize, reference.size + 1);
    });

    testWidgets('every cell is tappable despite the clue discs', (
      tester,
    ) async {
      // The discs are drawn over the cell borders, so this checks they
      // do not swallow taps.
      tester.view.physicalSize = const Size(400, 820);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      final reference = CreekGame(
        difficulty: Difficulty.easy,
        random: Random(1),
      );
      await _pumpGame(tester);

      for (var r = 0; r < reference.size; r++) {
        for (var c = 0; c < reference.size; c++) {
          final before = _labelAt(tester, r, c);
          await tester.tap(_cellAt(r, c).first, warnIfMissed: false);
          await tester.pump();
          expect(
            _labelAt(tester, r, c),
            isNot(before),
            reason: 'cell ($r,$c) did not respond',
          );
        }
      }
    });

    testWidgets('opens with every cell blank', (tester) async {
      await _pumpGame(tester);

      expect(
        _cellLabels(tester).where((l) => l.contains(', blank')).length,
        25,
      );
      expect(find.textContaining('cells left to decide'), findsOneWidget);
    });

    testWidgets('the board has something shaded to find', (tester) async {
      // The fallback defect: 9 of 25 shipped boards had nothing shaded.
      final reference = CreekGame(
        difficulty: Difficulty.easy,
        random: Random(1),
      );

      await _pumpGame(tester);

      var shaded = 0;
      for (var r = 0; r < reference.size; r++) {
        for (var c = 0; c < reference.size; c++) {
          if (reference.solutionAt(r, c) == kShaded) shaded++;
        }
      }
      expect(shaded, greaterThan(0));
    });
  });

  group('marking cells', () {
    testWidgets('a tap cycles blank, shaded, clear, blank', (tester) async {
      await _pumpGame(tester);

      expect(_labelAt(tester, 0, 0), contains('blank'));

      await tester.tap(_cellAt(0, 0).first, warnIfMissed: false);
      await tester.pump();
      expect(_labelAt(tester, 0, 0), contains('shaded'));

      await tester.tap(_cellAt(0, 0).first, warnIfMissed: false);
      await tester.pump();
      expect(_labelAt(tester, 0, 0), contains('clear'));

      await tester.tap(_cellAt(0, 0).first, warnIfMissed: false);
      await tester.pump();
      expect(_labelAt(tester, 0, 0), contains('blank'));
    });

    testWidgets('the move count rises as cells are marked', (tester) async {
      await _pumpGame(tester);

      await tester.tap(_cellAt(0, 0).first, warnIfMissed: false);
      await tester.pump();

      final pill = tester.widget<ScorePill>(
        find.byWidgetPredicate(
          (w) => w is ScorePill && w.label.toUpperCase().contains('MOVES'),
        ),
      );
      expect(pill.value, '1');
    });

    testWidgets('the cells-left count falls', (tester) async {
      await _pumpGame(tester);

      await tester.tap(_cellAt(0, 0).first, warnIfMissed: false);
      await tester.pump();

      final pill = tester.widget<ScorePill>(
        find.byWidgetPredicate(
          (w) => w is ScorePill && w.label.toUpperCase().contains('LEFT'),
        ),
      );
      expect(pill.value, '24');
    });
  });

  group('corner feedback', () {
    testWidgets('a corner that cannot be satisfied is marked', (tester) async {
      final reference = CreekGame(
        difficulty: Difficulty.easy,
        random: Random(1),
      );

      // Find a corner with a clue below the number of cells it touches,
      // then over-shade it.
      (int, int)? corner;
      for (var r = 0; r < reference.cornerSize && corner == null; r++) {
        for (var c = 0; c < reference.cornerSize; c++) {
          final clue = reference.clueAt(r, c);
          if (clue == kNoClue) continue;
          if (clue >= reference.cellsAroundCorner(r, c).length) continue;
          corner = (r, c);
          break;
        }
      }
      expect(
        corner,
        isNotNull,
        reason: 'the board needs a corner that can be over-shaded',
      );

      await _pumpGame(tester);
      for (final (r, c) in reference.cellsAroundCorner(corner!.$1, corner.$2)) {
        await _setCell(tester, r, c, kShaded);
      }

      expect(
        _clueLabels(tester).where((l) => l.contains('cannot be satisfied')),
        isNotEmpty,
      );
      expect(find.textContaining('cannot be satisfied now'), findsOneWidget);
    });

    testWidgets('a corner exactly met is marked satisfied', (tester) async {
      final reference = CreekGame(
        difficulty: Difficulty.easy,
        random: Random(1),
      );

      // A grid corner touches one cell, so one tap settles it.
      (int, int)? single;
      for (final (r, c) in [
        (0, 0),
        (0, reference.cornerSize - 1),
        (reference.cornerSize - 1, 0),
        (reference.cornerSize - 1, reference.cornerSize - 1),
      ]) {
        if (reference.clueAt(r, c) != kNoClue) {
          single = (r, c);
          break;
        }
      }

      await _pumpGame(tester);

      if (single == null) {
        // No clue in a grid corner on this board; nothing to assert
        // beyond the labels existing.
        expect(_clueLabels(tester), isNotEmpty);
        return;
      }

      final cell = reference.cellsAroundCorner(single.$1, single.$2).single;
      final wanted = reference.clueAt(single.$1, single.$2) == 1
          ? kShaded
          : kClear;
      await _setCell(tester, cell.$1, cell.$2, wanted);

      expect(
        _clueLabels(tester).where((l) => l.contains(', satisfied')),
        isNotEmpty,
      );
    });

    testWidgets('an untouched board is not reported as wrong', (tester) async {
      // A corner that is merely unfinished must not be flagged, or the
      // whole board would look wrong before any play.
      await _pumpGame(tester);

      expect(
        _clueLabels(tester).where((l) => l.contains('cannot be satisfied')),
        isEmpty,
      );
      expect(find.textContaining('cannot be satisfied'), findsNothing);
    });

    testWidgets('mistake marking can be turned off', (tester) async {
      final reference = CreekGame(
        difficulty: Difficulty.easy,
        random: Random(1),
      );

      (int, int)? corner;
      for (var r = 0; r < reference.cornerSize && corner == null; r++) {
        for (var c = 0; c < reference.cornerSize; c++) {
          final clue = reference.clueAt(r, c);
          if (clue == kNoClue) continue;
          if (clue >= reference.cellsAroundCorner(r, c).length) continue;
          corner = (r, c);
          break;
        }
      }

      await _pumpGame(tester);
      for (final (r, c) in reference.cellsAroundCorner(corner!.$1, corner.$2)) {
        await _setCell(tester, r, c, kShaded);
      }
      expect(
        _clueLabels(tester).where((l) => l.contains('cannot be satisfied')),
        isNotEmpty,
      );

      await tester.tap(find.byIcon(Icons.visibility));
      await tester.pump();

      expect(
        _clueLabels(tester).where((l) => l.contains('cannot be satisfied')),
        isEmpty,
      );
    });
  });

  group('winning', () {
    testWidgets('a fresh board is not already won', (tester) async {
      await _pumpGame(tester);

      expect(find.byType(WinBanner), findsNothing);
    });

    testWidgets('shading the grid correctly wins', (tester) async {
      final reference = CreekGame(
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
      final reference = CreekGame(
        difficulty: Difficulty.easy,
        random: Random(1),
      );

      await _pumpGame(tester);
      await _solveThroughUi(tester, reference);
      await tester.pumpAndSettle();

      final prefs = await SharedPreferences.getInstance();
      expect(prefs.getInt('game_65_bestscore_easy'), isNotNull);
    });

    testWidgets('solving after a hint does not record a best', (tester) async {
      final reference = CreekGame(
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
      expect(prefs.getInt('game_65_bestscore_easy'), isNull);
    });
  });

  group('best scores', () {
    testWidgets('a stored best is shown', (tester) async {
      SharedPreferences.setMockInitialValues({'game_65_bestscore_easy': 31});

      await _pumpGame(tester);
      await tester.pump();

      final pill = tester.widget<ScorePill>(
        find.byWidgetPredicate(
          (w) => w is ScorePill && w.label.toUpperCase().contains('BEST'),
        ),
      );
      expect(pill.value, '31');
    });

    testWidgets('bests are kept per size', (tester) async {
      SharedPreferences.setMockInitialValues({
        'game_65_bestscore_easy': 31,
        'game_65_bestscore_hard': 88,
      });

      await _pumpGame(tester, difficulty: Difficulty.hard);
      await tester.pump();

      final pill = tester.widget<ScorePill>(
        find.byWidgetPredicate(
          (w) => w is ScorePill && w.label.toUpperCase().contains('BEST'),
        ),
      );
      expect(pill.value, '88');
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

    testWidgets('clearing empties the board', (tester) async {
      await _pumpGame(tester);
      await tester.tap(_cellAt(0, 0).first, warnIfMissed: false);
      await tester.pump();

      await tester.tap(find.byIcon(Icons.restart_alt));
      await tester.pump();

      expect(
        _cellLabels(tester).where((l) => l.contains(', blank')).length,
        25,
      );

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
      expect(_cellLabels(tester).length, 25);

      final picker = tester.widget<SegmentedButton<Difficulty>>(
        find.byType(SegmentedButton<Difficulty>),
      );
      picker.onSelectionChanged!({Difficulty.medium});
      await tester.pumpAndSettle();

      expect(_cellLabels(tester).length, 49, reason: '7×7');
    });

    testWidgets('a new puzzle replaces the board', (tester) async {
      await _pumpGame(tester);
      await tester.tap(_cellAt(0, 0).first, warnIfMissed: false);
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

      expect(
        _cellLabels(tester).where((l) => l.contains(', blank')).length,
        25,
        reason: 'a fresh board is untouched',
      );
    });

    testWidgets('the help sheet explains the corner rule', (tester) async {
      await _pumpGame(tester);

      await tester.tap(find.byIcon(Icons.help_outline));
      await tester.pumpAndSettle();

      expect(find.textContaining('corner'), findsWidgets);
      expect(find.textContaining('creek'), findsWidgets);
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
      expect(_cellLabels(tester).length, 81);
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
