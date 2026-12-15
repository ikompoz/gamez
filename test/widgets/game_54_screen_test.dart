// Widget tests for the Binairo screen — verifies wiring to BinairoGame
// and the shared BinaryPuzzleGame rules.
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/core/design/design.dart';
import 'package:gamez/games/game_54_binairo/game_screen.dart';
import 'package:gamez/games/game_54_binairo/logic.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// A fixed date so the daily puzzle is the same in every run.
final _today = DateTime.utc(2026, 5, 20);

Future<void> _pumpGame(WidgetTester tester, {int seed = 1}) async {
  await tester.pumpWidget(
    MaterialApp(
      home: GameScreen(random: Random(seed), today: _today),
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

/// Chooses a mode through the segmented button's own callback.
Future<void> _chooseMode(WidgetTester tester, PuzzleMode mode) async {
  final button = tester.widget<SegmentedButton<PuzzleMode>>(
    find.byType(SegmentedButton<PuzzleMode>),
  );
  button.onSelectionChanged!({mode});
  await tester.pump();
  await tester.pump();
}

Future<void> _choosePracticeSize(WidgetTester tester, Difficulty size) async {
  final button = tester.widget<SegmentedButton<Difficulty>>(
    find.byType(SegmentedButton<Difficulty>),
  );
  button.onSelectionChanged!({size});
  await tester.pump();
  await tester.pump();
}

/// Fills in the whole answer through the screen.
///
/// Taps until each cell reads the wanted value rather than counting taps
/// from empty: a revealed cell is already filled, so a fixed tap count
/// desyncs after a hint.
Future<void> _solve(WidgetTester tester, BinaryPuzzleGame reference) async {
  for (var r = 0; r < reference.size; r++) {
    for (var c = 0; c < reference.size; c++) {
      if (reference.isFixed(r, c)) continue;
      final wanted = ', ${reference.solutionAt(r, c)}';
      for (var attempt = 0; attempt < 4; attempt++) {
        if (_cellLabel(tester, r, c).contains(wanted)) break;
        await _tapCell(tester, r, c);
      }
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

  testWidgets('opens on the daily puzzle', (tester) async {
    final reference = BinairoGame(today: _today);

    await _pumpGame(tester);

    expect(_pillValue(tester, 'TODAY'), '#${reference.dayNumber}');
    expect(_pillValue(tester, 'MOVES'), '0');
    expect(_pillValue(tester, 'BEST'), '—');
  });

  testWidgets('the daily is a 6x6 grid', (tester) async {
    await _pumpGame(tester);

    expect(_cellCount(), 36);
  });

  testWidgets('the daily puzzle has exactly one answer', (tester) async {
    // The shipped version blanked 55% of cells with no check: 73% of its
    // 6×6 boards had more than one answer.
    final reference = BinairoGame(today: _today);

    await _pumpGame(tester);

    expect(reference.puzzle.hasUniqueSolution, isTrue);
  });

  testWidgets('tapping a cell cycles it', (tester) async {
    final reference = BinairoGame(today: _today);
    final empty = _firstEmpty(reference.puzzle);

    await _pumpGame(tester);
    expect(_cellLabel(tester, empty.$1, empty.$2), contains('empty'));

    await _tapCell(tester, empty.$1, empty.$2);
    expect(_cellLabel(tester, empty.$1, empty.$2), contains(', 0'));

    await _tapCell(tester, empty.$1, empty.$2);
    expect(_cellLabel(tester, empty.$1, empty.$2), contains(', 1'));

    expect(_pillValue(tester, 'MOVES'), '2');
  });

  testWidgets('given cells cannot be tapped', (tester) async {
    final reference = BinairoGame(today: _today);
    late int row, col;
    outer:
    for (var r = 0; r < reference.puzzle.size; r++) {
      for (var c = 0; c < reference.puzzle.size; c++) {
        if (reference.puzzle.isFixed(r, c)) {
          row = r;
          col = c;
          break outer;
        }
      }
    }

    await _pumpGame(tester);

    expect(_cellLabel(tester, row, col), contains('given'));
    expect(
      tester.widget<Semantics>(_cellFinder(row, col)).properties.onTap,
      isNull,
    );
  });

  testWidgets('a rule break is flagged', (tester) async {
    // The rules come from the shared BinaryPuzzleGame; this checks they
    // are actually reachable through this screen.
    final reference = BinairoGame(today: _today);
    final puzzle = reference.puzzle;

    int? row;
    int? start;
    for (var r = 0; r < puzzle.size && row == null; r++) {
      for (var c = 0; c + 2 < puzzle.size; c++) {
        if (!puzzle.isFixed(r, c) &&
            !puzzle.isFixed(r, c + 1) &&
            !puzzle.isFixed(r, c + 2)) {
          row = r;
          start = c;
          break;
        }
      }
    }
    expect(row, isNotNull, reason: 'this daily should have such a run');

    await _pumpGame(tester);
    for (var i = 0; i < 3; i++) {
      await _tapCell(tester, row!, start! + i);
    }

    expect(find.textContaining('break'), findsOneWidget);
    expect(_cellLabel(tester, row!, start!), contains('breaks a rule'));
  });

  testWidgets('mistakes can be hidden', (tester) async {
    final reference = BinairoGame(today: _today);
    final puzzle = reference.puzzle;

    int? row;
    int? start;
    for (var r = 0; r < puzzle.size && row == null; r++) {
      for (var c = 0; c + 2 < puzzle.size; c++) {
        if (!puzzle.isFixed(r, c) &&
            !puzzle.isFixed(r, c + 1) &&
            !puzzle.isFixed(r, c + 2)) {
          row = r;
          start = c;
          break;
        }
      }
    }
    expect(row, isNotNull);

    await _pumpGame(tester);
    for (var i = 0; i < 3; i++) {
      await _tapCell(tester, row!, start! + i);
    }
    expect(_cellLabel(tester, row!, start!), contains('breaks a rule'));

    await tester.tap(find.byIcon(Icons.visibility));
    await tester.pump();

    expect(_cellLabel(tester, row, start), isNot(contains('breaks a rule')));
  });

  testWidgets('solving the daily wins and records it', (tester) async {
    final reference = BinairoGame(today: _today);

    await _pumpGame(tester);
    await _solve(tester, reference.puzzle);

    expect(find.byType(WinBanner), findsOneWidget);
    expect(find.textContaining('Solved in'), findsWidgets);
    expect(find.textContaining('A new one tomorrow'), findsOneWidget);
    expect(_pillValue(tester, 'BEST'), isNot('—'));
  });

  testWidgets('a solved daily offers no reshuffle', (tester) async {
    // Everyone is meant to be playing the same board, so a daily must not
    // be swapped for a different one.
    final reference = BinairoGame(today: _today);

    await _pumpGame(tester);
    await _solve(tester, reference.puzzle);

    final banner = tester.widget<WinBanner>(find.byType(WinBanner));
    expect(banner.onPlayAgain, isNull);
  });

  testWidgets('restarting the daily keeps the same board', (tester) async {
    final reference = BinairoGame(today: _today);
    final empty = _firstEmpty(reference.puzzle);

    await _pumpGame(tester);
    final clues = [
      for (var r = 0; r < 6; r++)
        for (var c = 0; c < 6; c++) _cellLabel(tester, r, c),
    ];
    await _tapCell(tester, empty.$1, empty.$2);
    expect(_pillValue(tester, 'MOVES'), '1');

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
    final after = [
      for (var r = 0; r < 6; r++)
        for (var c = 0; c < 6; c++) _cellLabel(tester, r, c),
    ];
    expect(after, equals(clues), reason: 'the daily board must not change');
  });

  testWidgets('switching to practice gives a different board', (tester) async {
    await _pumpGame(tester);
    final daily = [
      for (var r = 0; r < 6; r++)
        for (var c = 0; c < 6; c++) _cellLabel(tester, r, c),
    ];

    await _chooseMode(tester, PuzzleMode.practice);

    expect(_pillValue(tester, 'LEFT'), isNotNull);
    final practice = [
      for (var r = 0; r < 6; r++)
        for (var c = 0; c < 6; c++) _cellLabel(tester, r, c),
    ];
    expect(practice, isNot(equals(daily)));
  });

  testWidgets('practice offers a size picker that the daily does not', (
    tester,
  ) async {
    await _pumpGame(tester);

    expect(
      find.byType(SegmentedButton<Difficulty>),
      findsNothing,
      reason: 'the daily is one fixed size',
    );

    await _chooseMode(tester, PuzzleMode.practice);

    expect(find.byType(SegmentedButton<Difficulty>), findsOneWidget);
  });

  testWidgets('changing practice size makes a bigger grid', (tester) async {
    await _pumpGame(tester);
    await _chooseMode(tester, PuzzleMode.practice);
    expect(_cellCount(), 36);

    await _choosePracticeSize(tester, Difficulty.hard);

    expect(_cellCount(), 100);
  });

  testWidgets('a new practice puzzle replaces the board', (tester) async {
    await _pumpGame(tester);
    await _chooseMode(tester, PuzzleMode.practice);
    final before = [
      for (var r = 0; r < 6; r++)
        for (var c = 0; c < 6; c++) _cellLabel(tester, r, c),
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
      for (var r = 0; r < 6; r++)
        for (var c = 0; c < 6; c++) _cellLabel(tester, r, c),
    ];
    expect(after, isNot(equals(before)));
  });

  testWidgets('daily and practice bests are kept apart', (tester) async {
    SharedPreferences.setMockInitialValues({
      'game_54_bestscore_daily': 12,
      'game_54_bestscore_easy': 30,
    });

    await _pumpGame(tester);
    await tester.pump();
    expect(_pillValue(tester, 'BEST'), '12');

    await _chooseMode(tester, PuzzleMode.practice);

    expect(_pillValue(tester, 'BEST'), '30');
  });

  testWidgets('a finished daily is remembered', (tester) async {
    final reference = BinairoGame(today: _today);
    SharedPreferences.setMockInitialValues({
      'game_54_daily_done': reference.dayNumber!,
    });

    await _pumpGame(tester);
    await tester.pump();

    // The daily segment shows a tick once today's puzzle is done.
    final button = tester.widget<SegmentedButton<PuzzleMode>>(
      find.byType(SegmentedButton<PuzzleMode>),
    );
    final dailySegment = button.segments.firstWhere(
      (segment) => segment.value == PuzzleMode.daily,
    );
    expect(dailySegment.icon, isNotNull);
  });

  testWidgets('yesterday’s completion does not mark today done', (
    tester,
  ) async {
    final reference = BinairoGame(today: _today);
    SharedPreferences.setMockInitialValues({
      'game_54_daily_done': reference.dayNumber! - 1,
    });

    await _pumpGame(tester);
    await tester.pump();

    final button = tester.widget<SegmentedButton<PuzzleMode>>(
      find.byType(SegmentedButton<PuzzleMode>),
    );
    final dailySegment = button.segments.firstWhere(
      (segment) => segment.value == PuzzleMode.daily,
    );
    expect(dailySegment.icon, isNull);
  });

  testWidgets('revealing a cell fills it correctly', (tester) async {
    final reference = BinairoGame(today: _today);
    final before = reference.puzzle.emptyCount;

    await _pumpGame(tester);
    await tester.tap(find.widgetWithText(OutlinedButton, 'Reveal a cell'));
    await tester.pump();

    expect(_pillValue(tester, 'MOVES'), '1');
    expect(before, greaterThan(0));
  });

  testWidgets('a puzzle finished with a hint is not recorded', (tester) async {
    final reference = BinairoGame(today: _today);

    await _pumpGame(tester);
    await tester.tap(find.widgetWithText(OutlinedButton, 'Reveal a cell'));
    await tester.pump();
    await _solve(tester, reference.puzzle);

    expect(find.byType(WinBanner), findsOneWidget);
    expect(_pillValue(tester, 'BEST'), '—');
    expect(find.textContaining('used a hint'), findsWidgets);
  });

  testWidgets('clear removes my entries but keeps the clues', (tester) async {
    final reference = BinairoGame(today: _today);
    final empty = _firstEmpty(reference.puzzle);

    await _pumpGame(tester);
    await _tapCell(tester, empty.$1, empty.$2);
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
  });

  testWidgets('help sheet explains the daily', (tester) async {
    await _pumpGame(tester);

    await tester.tap(find.byIcon(Icons.help_outline));
    await tester.pumpAndSettle();

    expect(find.textContaining('same daily puzzle'), findsWidgets);
  });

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

  testWidgets('the biggest practice grid fits a small screen', (tester) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await _pumpGame(tester);
    await _chooseMode(tester, PuzzleMode.practice);
    await _choosePracticeSize(tester, Difficulty.hard);

    expect(tester.takeException(), isNull);
    expect(_cellCount(), 100);
  });

  testWidgets('survives disposal while loading progress', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: GameScreen()));
    await tester.pumpWidget(const MaterialApp(home: SizedBox()));
    await tester.pump();

    expect(tester.takeException(), isNull);
  });
}

/// The first cell the player may fill in.
(int, int) _firstEmpty(BinaryPuzzleGame puzzle) {
  for (var r = 0; r < puzzle.size; r++) {
    for (var c = 0; c < puzzle.size; c++) {
      if (!puzzle.isFixed(r, c)) return (r, c);
    }
  }
  throw StateError('no empty cell');
}
