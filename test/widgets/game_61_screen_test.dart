// Widget tests for the Galaxies screen.
//
// The screen this replaces had two problems a player would hit at once.
// Its win check compared the board against one stored arrangement, and
// 17 of 20 boards had more than one valid answer, so most correct solves
// were refused. And a tap cycled a single cell through every galaxy on
// the board, which measured a **median of 142 taps and up to 240** to
// solve a 36-cell grid.
//
// So these tests cover the interaction as much as the rendering: a tap
// claims a symmetric pair, only the galaxies that could legally own a
// cell are offered, and a full solve costs about one tap per cell.
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/core/design/design.dart';
import 'package:gamez/games/game_61_galaxies/game_screen.dart';
import 'package:gamez/games/game_61_galaxies/logic.dart';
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

/// Selects a galaxy in the picker.
Finder _galaxyButton(int galaxy) => find.byWidgetPredicate(
  (w) =>
      w is Semantics &&
      (w.properties.label ?? '').startsWith('Galaxy ${galaxy + 1}'),
);

Future<void> _selectGalaxy(WidgetTester tester, int galaxy) async {
  // The picker is a horizontal list, so a galaxy may be off-screen. Its
  // own Scrollable has to be named: the screen has several, and
  // scrollUntilVisible without one throws "Too many elements".
  final list = find.descendant(
    of: find.byType(ListView),
    matching: find.byType(Scrollable),
  );

  var guard = 0;
  while (_galaxyButton(galaxy).evaluate().isEmpty && guard++ < 40) {
    await tester.drag(list.first, const Offset(-120, 0));
    await tester.pump();
  }

  await tester.tap(_galaxyButton(galaxy).first, warnIfMissed: false);
  await tester.pump();
}

/// Plays the stored arrangement through the UI, and reports the taps.
///
/// Selects each galaxy in turn and paints its cells. That is the whole
/// interaction model, and getting here took measuring that the obvious
/// alternative does not work: cycling a cell through its candidate
/// galaxies cannot reach a solution, because every claim also takes the
/// cell's mirror, so tapping the mirror later undoes the first cell. In
/// the logic alone, with no widgets involved, cycling left 5 of 25 cells
/// wrong and 10 breaking rules.
Future<int> _solveThroughUi(WidgetTester tester, GalaxiesGame reference) async {
  var taps = 0;

  for (var galaxy = 0; galaxy < reference.galaxyCount; galaxy++) {
    var needed = false;
    for (var r = 0; r < reference.size && !needed; r++) {
      for (var c = 0; c < reference.size; c++) {
        if (reference.solutionAt(r, c) != galaxy) continue;
        if (reference.isDotCell(r, c)) continue;
        needed = true;
        break;
      }
    }
    if (!needed) continue;

    await _selectGalaxy(tester, galaxy);

    for (var r = 0; r < reference.size; r++) {
      for (var c = 0; c < reference.size; c++) {
        if (reference.solutionAt(r, c) != galaxy) continue;
        if (reference.isDotCell(r, c)) continue;
        if (_labelAt(tester, r, c).contains('galaxy ${galaxy + 1}')) continue;

        await tester.tap(_cellAt(r, c).first);
        await tester.pump();
        taps++;
      }
    }
  }

  return taps;
}

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  group('the board', () {
    testWidgets('renders the shared game shell', (tester) async {
      await _pumpGame(tester);

      expect(find.byType(GameScaffold), findsOneWidget);
      expect(find.text('Galaxies'), findsOneWidget);
      expect(find.byType(GameBoard), findsOneWidget);
    });

    testWidgets('draws one cell per square', (tester) async {
      await _pumpGame(tester, difficulty: Difficulty.easy);

      expect(_cellLabels(tester).length, 25, reason: '5×5');
    });

    testWidgets('opens with only the dot cells claimed', (tester) async {
      final reference = GalaxiesGame(
        difficulty: Difficulty.easy,
        random: Random(1),
      );

      await _pumpGame(tester);

      // Matched on the claim field, not on "galaxy" anywhere in the
      // label: an unclaimed cell also says "out of reach for galaxy N".
      final claimed = _cellLabels(
        tester,
      ).where((l) => !l.contains(', unclaimed')).length;
      expect(claimed, 25 - reference.unclaimedCount);
      expect(claimed, greaterThan(0), reason: 'dots show their own galaxy');
      expect(claimed, lessThan(25), reason: 'there is something to solve');
    });

    testWidgets('every cell says how many galaxies could take it', (
      tester,
    ) async {
      // This is the information the old interface hid: it offered all of
      // them, so a tap meant nothing.
      await _pumpGame(tester);

      for (final label in _cellLabels(tester)) {
        expect(label, anyOf(contains('option'), contains('options')));
      }
    });

    testWidgets('the dots are painted', (tester) async {
      await _pumpGame(tester);

      expect(find.byType(CustomPaint), findsWidgets);
    });
  });

  group('claiming cells', () {
    testWidgets('a tap claims the cell and its mirror', (tester) async {
      final reference = GalaxiesGame(
        difficulty: Difficulty.easy,
        random: Random(1),
      );

      final open = [
        for (var r = 0; r < reference.size; r++)
          for (var c = 0; c < reference.size; c++)
            if (!reference.isDotCell(r, c)) (r, c),
      ].first;
      final galaxy = reference.candidatesFor(open.$1, open.$2).first;
      final (mirrorRow, mirrorCol) = reference.dots[galaxy].opposite(
        open.$1,
        open.$2,
      );

      await _pumpGame(tester);
      await _selectGalaxy(tester, galaxy);
      await tester.tap(_cellAt(open.$1, open.$2).first);
      await tester.pump();

      expect(
        _labelAt(tester, open.$1, open.$2),
        contains('galaxy ${galaxy + 1}'),
      );
      expect(
        _labelAt(tester, mirrorRow, mirrorCol),
        contains('galaxy ${galaxy + 1}'),
        reason: 'one tap places a symmetric pair',
      );
    });

    testWidgets('the picker chooses which galaxy a tap fills', (tester) async {
      final reference = GalaxiesGame(
        difficulty: Difficulty.easy,
        random: Random(1),
      );

      // A cell more than one galaxy could take, so the selection is
      // what decides, not the cell.
      (int, int)? choice;
      for (var r = 0; r < reference.size && choice == null; r++) {
        for (var c = 0; c < reference.size; c++) {
          if (reference.isDotCell(r, c)) continue;
          if (reference.candidatesFor(r, c).length < 2) continue;
          choice = (r, c);
          break;
        }
      }
      expect(choice, isNotNull, reason: 'the board needs an ambiguous cell');
      final options = reference.candidatesFor(choice!.$1, choice.$2);

      await _pumpGame(tester);

      await _selectGalaxy(tester, options[0]);
      await tester.tap(_cellAt(choice.$1, choice.$2).first);
      await tester.pump();
      expect(
        _labelAt(tester, choice.$1, choice.$2),
        contains('galaxy ${options[0] + 1}'),
      );

      await _selectGalaxy(tester, options[1]);
      await tester.tap(_cellAt(choice.$1, choice.$2).first);
      await tester.pump();
      expect(
        _labelAt(tester, choice.$1, choice.$2),
        contains('galaxy ${options[1] + 1}'),
      );
    });

    testWidgets('a cell the selected galaxy cannot reach is marked', (
      tester,
    ) async {
      final reference = GalaxiesGame(
        difficulty: Difficulty.easy,
        random: Random(1),
      );

      // Galaxy 0 cannot reach every cell: its mirror would be off-grid.
      (int, int)? unreachable;
      for (var r = 0; r < reference.size && unreachable == null; r++) {
        for (var c = 0; c < reference.size; c++) {
          if (reference.isDotCell(r, c)) continue;
          if (reference.candidatesFor(r, c).contains(0)) continue;
          unreachable = (r, c);
          break;
        }
      }
      expect(unreachable, isNotNull);

      await _pumpGame(tester);
      await _selectGalaxy(tester, 0);

      expect(
        _labelAt(tester, unreachable!.$1, unreachable.$2),
        contains('out of reach'),
      );

      // And tapping it changes nothing.
      final before = _labelAt(tester, unreachable.$1, unreachable.$2);
      await tester.tap(_cellAt(unreachable.$1, unreachable.$2).first);
      await tester.pump();
      expect(_labelAt(tester, unreachable.$1, unreachable.$2), before);
    });

    testWidgets('a long press clears a cell', (tester) async {
      final reference = GalaxiesGame(
        difficulty: Difficulty.easy,
        random: Random(1),
      );
      final open = [
        for (var r = 0; r < reference.size; r++)
          for (var c = 0; c < reference.size; c++)
            if (!reference.isDotCell(r, c)) (r, c),
      ].first;

      await _pumpGame(tester);
      await _selectGalaxy(
        tester,
        reference.candidatesFor(open.$1, open.$2).first,
      );
      await tester.tap(_cellAt(open.$1, open.$2).first);
      await tester.pump();
      expect(_labelAt(tester, open.$1, open.$2), contains('galaxy '));

      await tester.longPress(_cellAt(open.$1, open.$2).first);
      await tester.pump();

      expect(_labelAt(tester, open.$1, open.$2), contains('unclaimed'));
    });

    testWidgets('a dot cell cannot be reassigned', (tester) async {
      final reference = GalaxiesGame(
        difficulty: Difficulty.easy,
        random: Random(1),
      );
      final dotCell = [
        for (var r = 0; r < reference.size; r++)
          for (var c = 0; c < reference.size; c++)
            if (reference.isDotCell(r, c)) (r, c),
      ].first;

      await _pumpGame(tester);
      final before = _labelAt(tester, dotCell.$1, dotCell.$2);

      await tester.tap(_cellAt(dotCell.$1, dotCell.$2).first);
      await tester.pump();

      expect(_labelAt(tester, dotCell.$1, dotCell.$2), before);
    });

    testWidgets('a solve costs about one tap per cell', (tester) async {
      // The interface defect, measured. The old screen needed a median
      // of 142 taps and up to 240 for a 36-cell board; this one should
      // need no more than a couple per unclaimed cell.
      final reference = GalaxiesGame(
        difficulty: Difficulty.easy,
        random: Random(1),
      );
      final toClaim = reference.unclaimedCount;

      await _pumpGame(tester);
      final taps = await _solveThroughUi(tester, reference);
      await tester.pumpAndSettle();

      expect(
        find.byType(WinBanner),
        findsOneWidget,
        reason: 'the solve must actually finish',
      );
      expect(
        taps,
        lessThan(toClaim * 3),
        reason:
            '$taps taps for $toClaim cells — the old screen needed a '
            'median of 142 for 36',
      );
    });
  });

  group('mistakes', () {
    testWidgets('a disconnected galaxy is reported', (tester) async {
      final reference = GalaxiesGame(
        difficulty: Difficulty.medium,
        random: Random(2),
      );

      // A cell far from a galaxy it can still legally reach.
      (int, int)? far;
      int? galaxy;
      for (var r = 0; r < reference.size && far == null; r++) {
        for (var c = 0; c < reference.size; c++) {
          if (reference.isDotCell(r, c)) continue;
          for (final id in reference.candidatesFor(r, c)) {
            var touches = false;
            for (final (dr, dc) in const [(-1, 0), (1, 0), (0, -1), (0, 1)]) {
              final nr = r + dr;
              final nc = c + dc;
              if (nr < 0 || nr >= reference.size) continue;
              if (nc < 0 || nc >= reference.size) continue;
              if (reference.claimAt(nr, nc) == id) touches = true;
            }
            if (!touches) {
              far = (r, c);
              galaxy = id;
              break;
            }
          }
          if (far != null) break;
        }
      }
      expect(far, isNotNull, reason: 'need a cell detached from a candidate');

      await _pumpGame(tester, seed: 2, difficulty: Difficulty.medium);
      await _selectGalaxy(tester, galaxy!);
      await tester.tap(_cellAt(far!.$1, far.$2).first);
      await tester.pump();

      expect(find.textContaining('not joined up'), findsOneWidget);
    });

    testWidgets('mistake marking can be turned off', (tester) async {
      final reference = GalaxiesGame(
        difficulty: Difficulty.medium,
        random: Random(2),
      );

      (int, int)? far;
      int? galaxy;
      for (var r = 0; r < reference.size && far == null; r++) {
        for (var c = 0; c < reference.size; c++) {
          if (reference.isDotCell(r, c)) continue;
          for (final id in reference.candidatesFor(r, c)) {
            var touches = false;
            for (final (dr, dc) in const [(-1, 0), (1, 0), (0, -1), (0, 1)]) {
              final nr = r + dr;
              final nc = c + dc;
              if (nr < 0 || nr >= reference.size) continue;
              if (nc < 0 || nc >= reference.size) continue;
              if (reference.claimAt(nr, nc) == id) touches = true;
            }
            if (!touches) {
              far = (r, c);
              galaxy = id;
              break;
            }
          }
          if (far != null) break;
        }
      }

      await _pumpGame(tester, seed: 2, difficulty: Difficulty.medium);
      await _selectGalaxy(tester, galaxy!);
      await tester.tap(_cellAt(far!.$1, far.$2).first);
      await tester.pump();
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

    testWidgets('claiming the whole grid correctly wins', (tester) async {
      final reference = GalaxiesGame(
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
      final reference = GalaxiesGame(
        difficulty: Difficulty.easy,
        random: Random(1),
      );

      await _pumpGame(tester);
      await _solveThroughUi(tester, reference);
      await tester.pumpAndSettle();

      final prefs = await SharedPreferences.getInstance();
      expect(prefs.getInt('game_61_bestscore_easy'), isNotNull);
    });

    testWidgets('solving after a hint does not record a best', (tester) async {
      final reference = GalaxiesGame(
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
      expect(prefs.getInt('game_61_bestscore_easy'), isNull);
    });
  });

  group('best scores', () {
    testWidgets('a stored best is shown', (tester) async {
      SharedPreferences.setMockInitialValues({'game_61_bestscore_easy': 14});

      await _pumpGame(tester);
      await tester.pump();

      final pill = tester.widget<ScorePill>(
        find.byWidgetPredicate(
          (w) => w is ScorePill && w.label.toUpperCase().contains('BEST'),
        ),
      );
      expect(pill.value, '14');
    });

    testWidgets('bests are kept per size', (tester) async {
      SharedPreferences.setMockInitialValues({
        'game_61_bestscore_easy': 14,
        'game_61_bestscore_hard': 61,
      });

      await _pumpGame(tester, difficulty: Difficulty.hard);
      await tester.pump();

      final pill = tester.widget<ScorePill>(
        find.byWidgetPredicate(
          (w) => w is ScorePill && w.label.toUpperCase().contains('BEST'),
        ),
      );
      expect(pill.value, '61');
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
    testWidgets('the hint button claims a cell', (tester) async {
      await _pumpGame(tester);
      final before = _cellLabels(
        tester,
      ).where((l) => l.contains('unclaimed')).length;

      await tester.tap(find.text('Reveal a cell'));
      await tester.pump();

      expect(
        _cellLabels(tester).where((l) => l.contains('unclaimed')).length,
        lessThan(before),
      );
    });

    testWidgets('clearing resets the claims but keeps the dots', (
      tester,
    ) async {
      final reference = GalaxiesGame(
        difficulty: Difficulty.easy,
        random: Random(1),
      );
      final open = [
        for (var r = 0; r < reference.size; r++)
          for (var c = 0; c < reference.size; c++)
            if (!reference.isDotCell(r, c)) (r, c),
      ].first;

      await _pumpGame(tester);
      await _selectGalaxy(
        tester,
        reference.candidatesFor(open.$1, open.$2).first,
      );
      await tester.tap(_cellAt(open.$1, open.$2).first);
      await tester.pump();

      await tester.tap(find.byIcon(Icons.restart_alt));
      await tester.pump();

      expect(_labelAt(tester, open.$1, open.$2), contains('unclaimed'));

      final pill = tester.widget<ScorePill>(
        find.byWidgetPredicate(
          (w) => w is ScorePill && w.label.toUpperCase().contains('MOVES'),
        ),
      );
      expect(pill.value, '0');

      final dots = _cellLabels(tester).where((l) => l.contains(', dot'));
      expect(dots, isNotEmpty);
      for (final label in dots) {
        expect(label, contains('galaxy '), reason: 'a dot keeps its galaxy');
      }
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

    testWidgets('the help sheet explains the half turn', (tester) async {
      await _pumpGame(tester);

      await tester.tap(find.byIcon(Icons.help_outline));
      await tester.pumpAndSettle();

      expect(find.textContaining('half turn'), findsWidgets);
    });
  });

  group('status line', () {
    testWidgets('counts the cells left to claim', (tester) async {
      final reference = GalaxiesGame(
        difficulty: Difficulty.easy,
        random: Random(1),
      );

      await _pumpGame(tester);

      expect(
        find.textContaining('${reference.unclaimedCount} cells left'),
        findsOneWidget,
      );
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
