// Widget tests for the Yin-Yang screen.
//
// The screen this replaces was unwinnable: its generator never checked
// connectivity, so every board fell back to a checkerboard and **37 of
// 40 puzzles had zero solutions**. These tests cover what the player
// sees — clues on the board, a tap that cycles, 2×2 blocks marked, a
// split region reported, and a win that arrives when the grid is full
// and legal.
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/core/design/design.dart';
import 'package:gamez/games/game_62_yin_yang/game_screen.dart';
import 'package:gamez/games/game_62_yin_yang/logic.dart';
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

/// Taps a cell until it shows the colour wanted.
///
/// A tap cycles blank → light → dark → blank, so reaching a colour takes
/// at most three taps. Returns how many it took.
Future<int> _colour(WidgetTester tester, int row, int col, int colour) async {
  final wanted = colour == kWhite ? 'light' : 'dark';
  for (var taps = 1; taps <= 4; taps++) {
    await tester.tap(_cellAt(row, col).first);
    await tester.pump();
    final label = _labelAt(tester, row, col);
    // "light" is not a prefix of any other word used here, but the
    // comma-terminated form keeps it unambiguous.
    if (label.contains(', $wanted,') || label.endsWith(', $wanted')) {
      return taps;
    }
  }
  return -1;
}

/// Plays the stored solution through the UI.
Future<void> _solveThroughUi(WidgetTester tester, YinYangGame reference) async {
  for (var r = 0; r < reference.size; r++) {
    for (var c = 0; c < reference.size; c++) {
      if (reference.isGiven(r, c)) continue;
      await _colour(tester, r, c, reference.solutionAt(r, c));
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
      expect(find.text('Yin-Yang'), findsOneWidget);
      expect(find.byType(GameBoard), findsOneWidget);
    });

    testWidgets('draws one cell per square', (tester) async {
      await _pumpGame(tester, difficulty: Difficulty.easy);

      expect(_cellLabels(tester).length, 36, reason: '6×6');
    });

    testWidgets('shows the clues it was dealt', (tester) async {
      final reference = YinYangGame(
        difficulty: Difficulty.easy,
        random: Random(1),
      );
      expect(reference.clueCount, greaterThan(0));

      await _pumpGame(tester);

      final given = _cellLabels(
        tester,
      ).where((l) => l.contains(', given')).length;
      expect(given, reference.clueCount);
    });

    testWidgets('opens with cells still to colour', (tester) async {
      await _pumpGame(tester);

      expect(
        _cellLabels(tester).where((l) => l.contains(', blank')),
        isNotEmpty,
      );
    });

    testWidgets('a clue names its colour', (tester) async {
      await _pumpGame(tester);

      for (final label in _cellLabels(
        tester,
      ).where((l) => l.contains(', given'))) {
        expect(label, anyOf(contains('light'), contains('dark')));
      }
    });
  });

  group('colouring cells', () {
    testWidgets('a tap cycles blank, light, dark, blank', (tester) async {
      final reference = YinYangGame(
        difficulty: Difficulty.easy,
        random: Random(1),
      );
      final open = [
        for (var r = 0; r < reference.size; r++)
          for (var c = 0; c < reference.size; c++)
            if (!reference.isGiven(r, c)) (r, c),
      ].first;

      await _pumpGame(tester);
      expect(_labelAt(tester, open.$1, open.$2), contains('blank'));

      await tester.tap(_cellAt(open.$1, open.$2).first);
      await tester.pump();
      expect(_labelAt(tester, open.$1, open.$2), contains('light'));

      await tester.tap(_cellAt(open.$1, open.$2).first);
      await tester.pump();
      expect(_labelAt(tester, open.$1, open.$2), contains('dark'));

      await tester.tap(_cellAt(open.$1, open.$2).first);
      await tester.pump();
      expect(_labelAt(tester, open.$1, open.$2), contains('blank'));
    });

    testWidgets('a clue cannot be changed', (tester) async {
      final reference = YinYangGame(
        difficulty: Difficulty.easy,
        random: Random(1),
      );
      final clue = [
        for (var r = 0; r < reference.size; r++)
          for (var c = 0; c < reference.size; c++)
            if (reference.isGiven(r, c)) (r, c),
      ].first;

      await _pumpGame(tester);
      final before = _labelAt(tester, clue.$1, clue.$2);

      await tester.tap(_cellAt(clue.$1, clue.$2).first);
      await tester.pump();

      expect(_labelAt(tester, clue.$1, clue.$2), before);
    });

    testWidgets('the move count rises as cells are coloured', (tester) async {
      final reference = YinYangGame(
        difficulty: Difficulty.easy,
        random: Random(1),
      );
      final open = [
        for (var r = 0; r < reference.size; r++)
          for (var c = 0; c < reference.size; c++)
            if (!reference.isGiven(r, c)) (r, c),
      ].first;

      await _pumpGame(tester);
      await tester.tap(_cellAt(open.$1, open.$2).first);
      await tester.pump();

      final pill = tester.widget<ScorePill>(
        find.byWidgetPredicate(
          (w) => w is ScorePill && w.label.toUpperCase().contains('MOVES'),
        ),
      );
      expect(pill.value, '1');
    });

    testWidgets('the cells-left count falls', (tester) async {
      final reference = YinYangGame(
        difficulty: Difficulty.easy,
        random: Random(1),
      );
      final open = [
        for (var r = 0; r < reference.size; r++)
          for (var c = 0; c < reference.size; c++)
            if (!reference.isGiven(r, c)) (r, c),
      ].first;

      await _pumpGame(tester);
      await tester.tap(_cellAt(open.$1, open.$2).first);
      await tester.pump();

      final pill = tester.widget<ScorePill>(
        find.byWidgetPredicate(
          (w) => w is ScorePill && w.label.toUpperCase().contains('LEFT'),
        ),
      );
      expect(pill.value, '${reference.emptyCount - 1}');
    });
  });

  group('mistakes', () {
    testWidgets('a 2x2 square of one colour is marked', (tester) async {
      final reference = YinYangGame(
        difficulty: Difficulty.easy,
        random: Random(1),
      );

      // Four open cells forming a 2×2 block.
      (int, int)? corner;
      for (var r = 0; r + 1 < reference.size && corner == null; r++) {
        for (var c = 0; c + 1 < reference.size; c++) {
          if (reference.isGiven(r, c)) continue;
          if (reference.isGiven(r + 1, c)) continue;
          if (reference.isGiven(r, c + 1)) continue;
          if (reference.isGiven(r + 1, c + 1)) continue;
          corner = (r, c);
          break;
        }
      }
      expect(corner, isNotNull, reason: 'the board needs an open 2×2 block');

      await _pumpGame(tester);
      for (final (r, c) in [
        corner!,
        (corner.$1 + 1, corner.$2),
        (corner.$1, corner.$2 + 1),
        (corner.$1 + 1, corner.$2 + 1),
      ]) {
        await _colour(tester, r, c, kWhite);
      }

      expect(
        _cellLabels(tester).where((l) => l.contains('2 by 2 square')).length,
        greaterThanOrEqualTo(4),
      );
      expect(find.textContaining('all one colour'), findsOneWidget);
    });

    testWidgets('mistake marking can be turned off', (tester) async {
      final reference = YinYangGame(
        difficulty: Difficulty.easy,
        random: Random(1),
      );

      (int, int)? corner;
      for (var r = 0; r + 1 < reference.size && corner == null; r++) {
        for (var c = 0; c + 1 < reference.size; c++) {
          if (reference.isGiven(r, c)) continue;
          if (reference.isGiven(r + 1, c)) continue;
          if (reference.isGiven(r, c + 1)) continue;
          if (reference.isGiven(r + 1, c + 1)) continue;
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
        await _colour(tester, r, c, kWhite);
      }
      expect(
        _cellLabels(tester).where((l) => l.contains('2 by 2 square')),
        isNotEmpty,
      );

      await tester.tap(find.byIcon(Icons.visibility));
      await tester.pump();

      expect(
        _cellLabels(tester).where((l) => l.contains('2 by 2 square')),
        isEmpty,
      );
    });

    testWidgets('a split region is only reported once the grid is full', (
      tester,
    ) async {
      // A half-coloured region is split by definition, so saying so
      // while the player is still working would be noise.
      await _pumpGame(tester);

      expect(find.textContaining('more than one piece'), findsNothing);
      expect(find.textContaining('cells left to colour'), findsOneWidget);
    });
  });

  group('winning', () {
    testWidgets('a fresh board is not already won', (tester) async {
      await _pumpGame(tester);

      expect(find.byType(WinBanner), findsNothing);
    });

    testWidgets('colouring the grid correctly wins', (tester) async {
      // The shipped game could not reach this state at all: 37 of 40 of
      // its boards had no legal completion.
      final reference = YinYangGame(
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
      final reference = YinYangGame(
        difficulty: Difficulty.easy,
        random: Random(1),
      );

      await _pumpGame(tester);
      await _solveThroughUi(tester, reference);
      await tester.pumpAndSettle();

      final prefs = await SharedPreferences.getInstance();
      expect(prefs.getInt('game_62_bestscore_easy'), isNotNull);
    });

    testWidgets('solving after a hint does not record a best', (tester) async {
      final reference = YinYangGame(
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
      expect(prefs.getInt('game_62_bestscore_easy'), isNull);
    });
  });

  group('best scores', () {
    testWidgets('a stored best is shown', (tester) async {
      SharedPreferences.setMockInitialValues({'game_62_bestscore_easy': 27});

      await _pumpGame(tester);
      await tester.pump();

      final pill = tester.widget<ScorePill>(
        find.byWidgetPredicate(
          (w) => w is ScorePill && w.label.toUpperCase().contains('BEST'),
        ),
      );
      expect(pill.value, '27');
    });

    testWidgets('bests are kept per size', (tester) async {
      SharedPreferences.setMockInitialValues({
        'game_62_bestscore_easy': 27,
        'game_62_bestscore_medium': 58,
      });

      await _pumpGame(tester, difficulty: Difficulty.medium);
      await tester.pump();

      final pill = tester.widget<ScorePill>(
        find.byWidgetPredicate(
          (w) => w is ScorePill && w.label.toUpperCase().contains('BEST'),
        ),
      );
      expect(pill.value, '58');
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
    testWidgets('the hint button colours a cell', (tester) async {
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

    testWidgets('clearing empties the board but keeps the clues', (
      tester,
    ) async {
      final reference = YinYangGame(
        difficulty: Difficulty.easy,
        random: Random(1),
      );
      final open = [
        for (var r = 0; r < reference.size; r++)
          for (var c = 0; c < reference.size; c++)
            if (!reference.isGiven(r, c)) (r, c),
      ].first;

      await _pumpGame(tester);
      await tester.tap(_cellAt(open.$1, open.$2).first);
      await tester.pump();

      await tester.tap(find.byIcon(Icons.restart_alt));
      await tester.pump();

      expect(_labelAt(tester, open.$1, open.$2), contains('blank'));

      final given = _cellLabels(
        tester,
      ).where((l) => l.contains(', given')).length;
      expect(given, reference.clueCount, reason: 'clues stay');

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

    testWidgets('the help sheet explains both rules', (tester) async {
      await _pumpGame(tester);

      await tester.tap(find.byIcon(Icons.help_outline));
      await tester.pumpAndSettle();

      expect(find.textContaining('connected'), findsWidgets);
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
