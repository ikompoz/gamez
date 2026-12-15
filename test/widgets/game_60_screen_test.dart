// Widget tests for the Suguru screen.
//
// The screen this replaces drew a board from an all-zero solution grid,
// so it showed no clues at all, and its win check compared the player's
// board with that grid — which meant it declared a win on load, before
// any play. These tests cover what the player actually sees: clues on
// the board, region boundaries drawn, entry through the pad, mistakes
// marked, and a win that only arrives when the grid is correctly full.
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/core/design/design.dart';
import 'package:gamez/games/game_60_suguru/game_screen.dart';
import 'package:gamez/games/game_60_suguru/logic.dart';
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

/// The semantics labels of every cell currently on the board.
List<String> _cellLabels(WidgetTester tester) => tester
    .widgetList<Semantics>(find.byType(Semantics))
    .map((w) => w.properties.label)
    .whereType<String>()
    .where((label) => label.startsWith('Row '))
    .toList();

/// Whether a pad button label names exactly this number.
///
/// The label is "Number 5", or "Number 5, too large for this region" when
/// something follows. Matching "Number 5" alone would also match
/// "Number 50" if a grid ever grew that large.
bool _isNumberLabel(String label, int value) {
  const prefix = 'Number ';
  if (!label.startsWith(prefix)) return false;
  final rest = label.substring(prefix.length);
  final text = '$value';
  if (!rest.startsWith(text)) return false;
  final after = rest.substring(text.length);
  return after.isEmpty || after.startsWith(',');
}

Finder _padButton(int value) => find.byWidgetPredicate(
  (w) =>
      w is Semantics &&
      w.properties.label != null &&
      _isNumberLabel(w.properties.label!, value),
);

Finder _cellAt(int row, int col) => find.byWidgetPredicate(
  (w) =>
      w is Semantics &&
      (w.properties.label ?? '').startsWith(
        'Row ${row + 1}, column ${col + 1},',
      ),
);

/// Plays the whole solution through the UI, tapping cell then number.
///
/// Only cells the screen still shows as empty are filled. A revealed
/// cell already holds its answer, and tapping that number again would
/// toggle it back off — which left the grid one cell short and no win.
Future<void> _solveThroughUi(WidgetTester tester, SuguruGame reference) async {
  for (var r = 0; r < reference.size; r++) {
    for (var c = 0; c < reference.size; c++) {
      if (reference.isFixed(r, c)) continue;

      final label = _cellLabels(
        tester,
      ).firstWhere((l) => l.startsWith('Row ${r + 1}, column ${c + 1},'));
      if (!label.contains('empty')) continue;

      await tester.tap(_cellAt(r, c).first);
      await tester.pump();
      await tester.tap(_padButton(reference.solutionAt(r, c)).first);
      await tester.pump();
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
      expect(find.text('Suguru'), findsOneWidget);
      expect(find.byType(GameBoard), findsOneWidget);
    });

    testWidgets('draws one cell per square', (tester) async {
      await _pumpGame(tester, difficulty: Difficulty.easy);

      expect(_cellLabels(tester).length, 25, reason: '5×5');
    });

    testWidgets('shows the clues it was dealt', (tester) async {
      // The shipped screen showed none: its clues came off an all-zero
      // solution grid.
      final reference = SuguruGame(
        difficulty: Difficulty.easy,
        random: Random(1),
      );
      expect(reference.clueCount, greaterThan(0));

      await _pumpGame(tester);

      final given = _cellLabels(
        tester,
      ).where((label) => label.contains(', given')).length;
      expect(given, reference.clueCount);
    });

    testWidgets('every cell names its region and that region\'s size', (
      tester,
    ) async {
      // Region shape is most of the information in a Suguru, so it has to
      // reach a screen reader as well as the eye.
      await _pumpGame(tester);

      for (final label in _cellLabels(tester)) {
        expect(label, contains('region '));
        expect(label, contains(' cells, '));
      }
    });

    testWidgets('no region is a single cell', (tester) async {
      // The defect that made every shipped board unfillable.
      await _pumpGame(tester);

      for (final label in _cellLabels(tester)) {
        expect(label, isNot(contains('of 1 cells')));
      }
    });
  });

  group('entering numbers', () {
    testWidgets('a cell can be selected and filled', (tester) async {
      final reference = SuguruGame(
        difficulty: Difficulty.easy,
        random: Random(1),
      );
      final open = [
        for (var r = 0; r < reference.size; r++)
          for (var c = 0; c < reference.size; c++)
            if (!reference.isFixed(r, c)) (r, c),
      ].first;

      await _pumpGame(tester);
      await tester.tap(_cellAt(open.$1, open.$2).first);
      await tester.pump();

      expect(
        _cellLabels(tester).where((l) => l.contains(', selected')).length,
        1,
      );

      await tester.tap(_padButton(1).first);
      await tester.pump();

      expect(
        _cellLabels(tester)
            .where(
              (l) => l.startsWith('Row ${open.$1 + 1}, column ${open.$2 + 1},'),
            )
            .single,
        contains('number 1'),
      );
    });

    testWidgets('the pad is disabled until a cell is chosen', (tester) async {
      await _pumpGame(tester);

      final button = tester.widget<Semantics>(_padButton(1).first);
      expect(button.properties.enabled, isFalse);
    });

    testWidgets('a number too large for the region is disabled', (
      tester,
    ) async {
      // A two-cell region holds only 1 and 2, so the rest of the pad must
      // be unavailable while such a cell is selected.
      final reference = SuguruGame(
        difficulty: Difficulty.easy,
        random: Random(1),
      );

      (int, int)? small;
      for (var region = 0; region < reference.regionCount; region++) {
        if (reference.sizeOfRegion(region) != 2) continue;
        for (final cell in reference.cellsOf(region)) {
          if (reference.isFixed(cell.row, cell.col)) continue;
          small = (cell.row, cell.col);
          break;
        }
        if (small != null) break;
      }
      expect(small, isNotNull, reason: 'the board needs a two-cell region');

      await _pumpGame(tester);
      await tester.tap(_cellAt(small!.$1, small.$2).first);
      await tester.pump();

      expect(
        tester.widget<Semantics>(_padButton(2).first).properties.enabled,
        isTrue,
      );
      expect(
        tester.widget<Semantics>(_padButton(3).first).properties.enabled,
        isFalse,
      );
    });

    testWidgets('a clue cannot be selected', (tester) async {
      final reference = SuguruGame(
        difficulty: Difficulty.easy,
        random: Random(1),
      );
      final clue = [
        for (var r = 0; r < reference.size; r++)
          for (var c = 0; c < reference.size; c++)
            if (reference.isFixed(r, c)) (r, c),
      ].first;

      await _pumpGame(tester);
      await tester.tap(_cellAt(clue.$1, clue.$2).first);
      await tester.pump();

      expect(
        _cellLabels(tester).where((l) => l.contains(', selected')),
        isEmpty,
      );
    });

    testWidgets('tapping the same number twice clears the cell', (
      tester,
    ) async {
      final reference = SuguruGame(
        difficulty: Difficulty.easy,
        random: Random(1),
      );
      final open = [
        for (var r = 0; r < reference.size; r++)
          for (var c = 0; c < reference.size; c++)
            if (!reference.isFixed(r, c)) (r, c),
      ].first;

      await _pumpGame(tester);
      await tester.tap(_cellAt(open.$1, open.$2).first);
      await tester.pump();
      await tester.tap(_padButton(1).first);
      await tester.pump();
      await tester.tap(_padButton(1).first);
      await tester.pump();

      expect(
        _cellLabels(tester)
            .where(
              (l) => l.startsWith('Row ${open.$1 + 1}, column ${open.$2 + 1},'),
            )
            .single,
        contains('empty'),
      );
    });

    testWidgets('the move count rises as numbers go in', (tester) async {
      final reference = SuguruGame(
        difficulty: Difficulty.easy,
        random: Random(1),
      );
      final open = [
        for (var r = 0; r < reference.size; r++)
          for (var c = 0; c < reference.size; c++)
            if (!reference.isFixed(r, c)) (r, c),
      ].first;

      await _pumpGame(tester);
      await tester.tap(_cellAt(open.$1, open.$2).first);
      await tester.pump();
      await tester.tap(_padButton(1).first);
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
    testWidgets('two touching cells with the same number are marked', (
      tester,
    ) async {
      final reference = SuguruGame(
        difficulty: Difficulty.easy,
        random: Random(1),
      );

      // Two side-by-side open cells in different regions.
      (int, int)? first;
      (int, int)? second;
      for (var r = 0; r < reference.size && second == null; r++) {
        for (var c = 0; c + 1 < reference.size; c++) {
          if (reference.isFixed(r, c) || reference.isFixed(r, c + 1)) continue;
          if (reference.regionAt(r, c) == reference.regionAt(r, c + 1)) {
            continue;
          }
          first = (r, c);
          second = (r, c + 1);
          break;
        }
      }
      expect(
        second,
        isNotNull,
        reason: 'the board needs two adjacent open cells across a border',
      );

      await _pumpGame(tester);
      for (final cell in [first!, second!]) {
        await tester.tap(_cellAt(cell.$1, cell.$2).first);
        await tester.pump();
        await tester.tap(_padButton(1).first);
        await tester.pump();
      }

      expect(
        _cellLabels(tester).where((l) => l.contains('breaks a rule')).length,
        greaterThanOrEqualTo(2),
      );
    });

    testWidgets('mistake marking can be turned off', (tester) async {
      final reference = SuguruGame(
        difficulty: Difficulty.easy,
        random: Random(1),
      );

      (int, int)? first;
      (int, int)? second;
      for (var r = 0; r < reference.size && second == null; r++) {
        for (var c = 0; c + 1 < reference.size; c++) {
          if (reference.isFixed(r, c) || reference.isFixed(r, c + 1)) continue;
          if (reference.regionAt(r, c) == reference.regionAt(r, c + 1)) {
            continue;
          }
          first = (r, c);
          second = (r, c + 1);
          break;
        }
      }

      await _pumpGame(tester);
      for (final cell in [first!, second!]) {
        await tester.tap(_cellAt(cell.$1, cell.$2).first);
        await tester.pump();
        await tester.tap(_padButton(1).first);
        await tester.pump();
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
      // The shipped screen's actual behaviour: it compared the board with
      // an all-zero solution, so an untouched board was already solved.
      await _pumpGame(tester);

      expect(find.byType(WinBanner), findsNothing);
    });

    testWidgets('filling the grid correctly wins', (tester) async {
      final reference = SuguruGame(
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
      final reference = SuguruGame(
        difficulty: Difficulty.easy,
        random: Random(1),
      );

      await _pumpGame(tester);
      await _solveThroughUi(tester, reference);
      await tester.pumpAndSettle();

      final prefs = await SharedPreferences.getInstance();
      expect(prefs.getInt('game_60_bestscore_easy'), isNotNull);
    });

    testWidgets('solving with a hint does not record a best', (tester) async {
      final reference = SuguruGame(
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
      expect(prefs.getInt('game_60_bestscore_easy'), isNull);
    });
  });

  group('best scores', () {
    testWidgets('a stored best is shown', (tester) async {
      SharedPreferences.setMockInitialValues({'game_60_bestscore_easy': 19});

      await _pumpGame(tester);
      await tester.pump();

      final pill = tester.widget<ScorePill>(
        find.byWidgetPredicate(
          (w) => w is ScorePill && w.label.toUpperCase().contains('BEST'),
        ),
      );
      expect(pill.value, '19');
    });

    testWidgets('bests are kept per size', (tester) async {
      // A 7×7 has twice the cells of a 5×5, so one shared number would
      // only ever record the smallest grid.
      SharedPreferences.setMockInitialValues({
        'game_60_bestscore_easy': 19,
        'game_60_bestscore_hard': 44,
      });

      await _pumpGame(tester, difficulty: Difficulty.hard);
      await tester.pump();

      final pill = tester.widget<ScorePill>(
        find.byWidgetPredicate(
          (w) => w is ScorePill && w.label.toUpperCase().contains('BEST'),
        ),
      );
      expect(pill.value, '44');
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
    testWidgets('the hint button fills a cell', (tester) async {
      await _pumpGame(tester);
      final before = _cellLabels(
        tester,
      ).where((l) => l.contains('empty')).length;

      await tester.tap(find.text('Reveal a cell'));
      await tester.pump();

      expect(
        _cellLabels(tester).where((l) => l.contains('empty')).length,
        before - 1,
      );
    });

    testWidgets('clearing entries empties the board but keeps the clues', (
      tester,
    ) async {
      final reference = SuguruGame(
        difficulty: Difficulty.easy,
        random: Random(1),
      );
      final open = [
        for (var r = 0; r < reference.size; r++)
          for (var c = 0; c < reference.size; c++)
            if (!reference.isFixed(r, c)) (r, c),
      ].first;

      await _pumpGame(tester);
      await tester.tap(_cellAt(open.$1, open.$2).first);
      await tester.pump();
      await tester.tap(_padButton(1).first);
      await tester.pump();

      await tester.tap(find.byIcon(Icons.restart_alt));
      await tester.pump();

      final given = _cellLabels(
        tester,
      ).where((label) => label.contains(', given')).length;
      expect(given, reference.clueCount, reason: 'clues stay');

      final pill = tester.widget<ScorePill>(
        find.byWidgetPredicate(
          (w) => w is ScorePill && w.label.toUpperCase().contains('MOVES'),
        ),
      );
      expect(pill.value, '0');
    });

    testWidgets('the backspace button clears the selected cell', (
      tester,
    ) async {
      final reference = SuguruGame(
        difficulty: Difficulty.easy,
        random: Random(1),
      );
      final open = [
        for (var r = 0; r < reference.size; r++)
          for (var c = 0; c < reference.size; c++)
            if (!reference.isFixed(r, c)) (r, c),
      ].first;

      await _pumpGame(tester);
      await tester.tap(_cellAt(open.$1, open.$2).first);
      await tester.pump();
      await tester.tap(_padButton(1).first);
      await tester.pump();

      await tester.tap(
        find
            .byWidgetPredicate(
              (w) => w is Semantics && w.properties.label == 'Clear the cell',
            )
            .first,
      );
      await tester.pump();

      expect(
        _cellLabels(tester)
            .where(
              (l) => l.startsWith('Row ${open.$1 + 1}, column ${open.$2 + 1},'),
            )
            .single,
        contains('empty'),
      );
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

      expect(_cellLabels(tester).length, 36, reason: '6×6');
    });

    testWidgets('a new puzzle replaces the board', (tester) async {
      await _pumpGame(tester);
      final before = _cellLabels(tester);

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

      expect(_cellLabels(tester), isNot(equals(before)));
    });

    testWidgets('the help sheet explains the rules', (tester) async {
      await _pumpGame(tester);

      await tester.tap(find.byIcon(Icons.help_outline));
      await tester.pumpAndSettle();

      expect(find.textContaining('region'), findsWidgets);
    });
  });

  group('status line', () {
    testWidgets('counts the cells left', (tester) async {
      final reference = SuguruGame(
        difficulty: Difficulty.easy,
        random: Random(1),
      );

      await _pumpGame(tester);

      expect(
        find.textContaining('${reference.emptyCount} cells left'),
        findsOneWidget,
      );
    });

    testWidgets('names the range once a cell is chosen', (tester) async {
      final reference = SuguruGame(
        difficulty: Difficulty.easy,
        random: Random(1),
      );
      final open = [
        for (var r = 0; r < reference.size; r++)
          for (var c = 0; c < reference.size; c++)
            if (!reference.isFixed(r, c)) (r, c),
      ].first;
      final highest = reference.highestFor(open.$1, open.$2);

      await _pumpGame(tester);
      await tester.tap(_cellAt(open.$1, open.$2).first);
      await tester.pump();

      expect(find.textContaining('holds 1 to $highest'), findsOneWidget);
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
      expect(_cellLabels(tester).length, 49);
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
