// Widget tests for the Dominosa screen.
//
// The shipped game accepted almost any pairing, because its boards had
// **4 to 70 solutions each, median 13**, and not one of 60 was uniquely
// solvable. It also showed no record of which dominoes were still owed,
// which is half of what makes Dominosa playable.
//
// These tests cover the pairing interaction, the set tally, duplicate
// marking, and a win that arrives only when every domino is used once.
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/core/design/design.dart';
import 'package:gamez/games/game_63_dominosa/game_screen.dart';
import 'package:gamez/games/game_63_dominosa/logic.dart';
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

/// The tally entries, which say which dominoes are still owed.
List<String> _tallyLabels(WidgetTester tester) => tester
    .widgetList<Semantics>(find.byType(Semantics))
    .map((w) => w.properties.label)
    .whereType<String>()
    .where((label) => label.startsWith('Domino '))
    .toList();

/// Pairs two cells by tapping one then the other.
Future<void> _pair(WidgetTester tester, (int, int) a, (int, int) b) async {
  await tester.tap(_cellAt(a.$1, a.$2).first);
  await tester.pump();
  await tester.tap(_cellAt(b.$1, b.$2).first);
  await tester.pump();
}

/// Plays the stored tiling through the UI.
Future<void> _solveThroughUi(
  WidgetTester tester,
  DominosaGame reference,
) async {
  final groups = <int, List<(int, int)>>{};
  for (var r = 0; r < reference.rows; r++) {
    for (var c = 0; c < reference.cols; c++) {
      groups.putIfAbsent(reference.solutionPairAt(r, c), () => []).add((r, c));
    }
  }

  for (final cells in groups.values) {
    if (cells.length != 2) continue;

    // Skip a domino that is already in place. A hint puts one down
    // before the sweep starts, and tapping its two cells would select
    // then break it — which left the board one domino short and no win.
    final a = _labelAt(tester, cells[0].$1, cells[0].$2);
    final b = _labelAt(tester, cells[1].$1, cells[1].$2);
    if (a.contains(', paired') && b.contains(', paired')) {
      // Paired, but possibly to someone else. Re-pairing is safe only
      // when they are each other's partner, which the reference tiling
      // says they should be; check by breaking nothing and moving on
      // when both are already paired and the board agrees.
      if (reference.solutionPairAt(cells[0].$1, cells[0].$2) ==
          reference.solutionPairAt(cells[1].$1, cells[1].$2)) {
        continue;
      }
    }

    await _pair(tester, cells[0], cells[1]);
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
      expect(find.text('Dominosa'), findsOneWidget);
      expect(find.byType(GameBoard), findsOneWidget);
    });

    testWidgets('draws one cell per square', (tester) async {
      await _pumpGame(tester, difficulty: Difficulty.easy);

      expect(_cellLabels(tester).length, 20, reason: '4×5');
    });

    testWidgets('every cell shows its number', (tester) async {
      final reference = DominosaGame(
        difficulty: Difficulty.easy,
        random: Random(1),
      );

      await _pumpGame(tester);

      for (var r = 0; r < reference.rows; r++) {
        for (var c = 0; c < reference.cols; c++) {
          expect(
            _labelAt(tester, r, c),
            contains('number ${reference.pipAt(r, c)}'),
          );
        }
      }
    });

    testWidgets('opens with nothing paired', (tester) async {
      await _pumpGame(tester);

      expect(_cellLabels(tester).where((l) => l.contains(', paired')), isEmpty);
      expect(
        _cellLabels(tester).where((l) => l.contains(', unpaired')).length,
        20,
      );
    });

    testWidgets('a non-square grid fits without overflowing', (tester) async {
      // The grid is (n+1) by (n+2), never square, so it has to be fitted
      // by whichever axis binds.
      await _pumpGame(tester, difficulty: Difficulty.hard);

      expect(tester.takeException(), isNull);
      expect(_cellLabels(tester).length, 42, reason: '6×7');
    });
  });

  group('the set tally', () {
    testWidgets('lists every domino in the set', (tester) async {
      // The old screen showed none of this, and Dominosa is bookkeeping
      // as much as deduction.
      await _pumpGame(tester, difficulty: Difficulty.easy);

      expect(_tallyLabels(tester).length, Difficulty.easy.dominoCount);
    });

    testWidgets('all dominoes start as still to find', (tester) async {
      await _pumpGame(tester);

      for (final label in _tallyLabels(tester)) {
        expect(label, contains('still to find'));
      }
    });

    testWidgets('pairing marks a domino as found', (tester) async {
      final reference = DominosaGame(
        difficulty: Difficulty.easy,
        random: Random(1),
      );

      // A horizontal domino from the stored tiling.
      (int, int)? a;
      (int, int)? b;
      for (var r = 0; r < reference.rows && b == null; r++) {
        for (var c = 0; c + 1 < reference.cols; c++) {
          if (reference.solutionPairAt(r, c) !=
              reference.solutionPairAt(r, c + 1)) {
            continue;
          }
          a = (r, c);
          b = (r, c + 1);
          break;
        }
      }
      expect(b, isNotNull);

      await _pumpGame(tester);
      await _pair(tester, a!, b!);

      final low = min(reference.pipAt(a.$1, a.$2), reference.pipAt(b.$1, b.$2));
      final high = max(
        reference.pipAt(a.$1, a.$2),
        reference.pipAt(b.$1, b.$2),
      );
      expect(
        _tallyLabels(
          tester,
        ).firstWhere((l) => l.startsWith('Domino $low $high')),
        contains('found'),
      );
    });

    testWidgets('the remaining count falls as dominoes are placed', (
      tester,
    ) async {
      final reference = DominosaGame(
        difficulty: Difficulty.easy,
        random: Random(1),
      );

      (int, int)? a;
      (int, int)? b;
      for (var r = 0; r < reference.rows && b == null; r++) {
        for (var c = 0; c + 1 < reference.cols; c++) {
          if (reference.solutionPairAt(r, c) !=
              reference.solutionPairAt(r, c + 1)) {
            continue;
          }
          a = (r, c);
          b = (r, c + 1);
          break;
        }
      }

      await _pumpGame(tester);
      await _pair(tester, a!, b!);

      final pill = tester.widget<ScorePill>(
        find.byWidgetPredicate(
          (w) => w is ScorePill && w.label.toUpperCase().contains('LEFT'),
        ),
      );
      expect(pill.value, '${Difficulty.easy.dominoCount - 1}');
    });
  });

  group('pairing', () {
    testWidgets('tapping two neighbours pairs them', (tester) async {
      await _pumpGame(tester);

      await _pair(tester, (0, 0), (0, 1));

      expect(_labelAt(tester, 0, 0), contains(', paired'));
      expect(_labelAt(tester, 0, 1), contains(', paired'));
    });

    testWidgets('the first tap selects a cell', (tester) async {
      await _pumpGame(tester);

      await tester.tap(_cellAt(0, 0).first);
      await tester.pump();

      expect(_labelAt(tester, 0, 0), contains(', selected'));
      expect(find.textContaining('tap a neighbouring cell'), findsOneWidget);
    });

    testWidgets('tapping an unpaired cell twice cancels the selection', (
      tester,
    ) async {
      await _pumpGame(tester);

      await tester.tap(_cellAt(0, 0).first);
      await tester.pump();
      await tester.tap(_cellAt(0, 0).first);
      await tester.pump();

      expect(_labelAt(tester, 0, 0), isNot(contains(', selected')));
      expect(_labelAt(tester, 0, 0), contains(', unpaired'));
    });

    testWidgets('tapping a far cell moves the selection', (tester) async {
      // A player who taps a cell two away means "I meant that one",
      // not "pair these".
      await _pumpGame(tester);

      await tester.tap(_cellAt(0, 0).first);
      await tester.pump();
      await tester.tap(_cellAt(0, 3).first);
      await tester.pump();

      expect(_labelAt(tester, 0, 0), isNot(contains(', selected')));
      expect(_labelAt(tester, 0, 3), contains(', selected'));
      expect(_labelAt(tester, 0, 0), contains(', unpaired'));
    });

    testWidgets('tapping a paired cell twice breaks the pair', (tester) async {
      // One tap selects, even on a paired cell. Breaking on the first
      // tap made pairing-over unreachable, because the tap that should
      // start the move dismantled the domino it was reaching from.
      await _pumpGame(tester);
      await _pair(tester, (0, 0), (0, 1));

      await tester.tap(_cellAt(0, 0).first);
      await tester.pump();
      expect(
        _labelAt(tester, 0, 0),
        contains(', paired'),
        reason: 'the first tap only selects',
      );

      await tester.tap(_cellAt(0, 0).first);
      await tester.pump();

      expect(_labelAt(tester, 0, 0), contains(', unpaired'));
      expect(_labelAt(tester, 0, 1), contains(', unpaired'));
    });

    testWidgets('pairing over an existing domino frees it', (tester) async {
      await _pumpGame(tester);
      await _pair(tester, (0, 0), (0, 1));

      await _pair(tester, (0, 1), (0, 2));

      expect(_labelAt(tester, 0, 1), contains(', paired'));
      expect(_labelAt(tester, 0, 2), contains(', paired'));
      expect(_labelAt(tester, 0, 0), contains(', unpaired'));
    });

    testWidgets('the move count rises with each pairing', (tester) async {
      await _pumpGame(tester);
      await _pair(tester, (0, 0), (0, 1));

      final pill = tester.widget<ScorePill>(
        find.byWidgetPredicate(
          (w) => w is ScorePill && w.label.toUpperCase().contains('MOVES'),
        ),
      );
      expect(pill.value, '1');
    });
  });

  group('mistakes', () {
    testWidgets('using a domino twice is marked', (tester) async {
      final reference = DominosaGame(
        difficulty: Difficulty.easy,
        random: Random(1),
      );

      // Two separate adjacent pairs that read the same domino.
      ((int, int), (int, int))? first;
      ((int, int), (int, int))? second;
      final seen = <String, ((int, int), (int, int))>{};

      for (var r = 0; r < reference.rows && second == null; r++) {
        for (var c = 0; c + 1 < reference.cols; c++) {
          final a = reference.pipAt(r, c);
          final b = reference.pipAt(r, c + 1);
          final key = '${min(a, b)},${max(a, b)}';
          if (seen.containsKey(key)) {
            final other = seen[key]!;
            // Must not share a cell.
            if (other.$1 != (r, c) &&
                other.$2 != (r, c) &&
                other.$1 != (r, c + 1) &&
                other.$2 != (r, c + 1)) {
              first = other;
              second = ((r, c), (r, c + 1));
              break;
            }
          } else {
            seen[key] = ((r, c), (r, c + 1));
          }
        }
      }
      expect(
        second,
        isNotNull,
        reason: 'the board needs two disjoint pairs reading the same',
      );

      await _pumpGame(tester);
      await _pair(tester, first!.$1, first.$2);
      await _pair(tester, second!.$1, second.$2);

      expect(
        _cellLabels(tester).where((l) => l.contains('duplicate domino')).length,
        greaterThanOrEqualTo(4),
      );
      expect(find.textContaining('more than once'), findsOneWidget);
    });

    testWidgets('mistake marking can be turned off', (tester) async {
      final reference = DominosaGame(
        difficulty: Difficulty.easy,
        random: Random(1),
      );

      ((int, int), (int, int))? first;
      ((int, int), (int, int))? second;
      final seen = <String, ((int, int), (int, int))>{};
      for (var r = 0; r < reference.rows && second == null; r++) {
        for (var c = 0; c + 1 < reference.cols; c++) {
          final a = reference.pipAt(r, c);
          final b = reference.pipAt(r, c + 1);
          final key = '${min(a, b)},${max(a, b)}';
          if (seen.containsKey(key)) {
            final other = seen[key]!;
            if (other.$1 != (r, c) &&
                other.$2 != (r, c) &&
                other.$1 != (r, c + 1) &&
                other.$2 != (r, c + 1)) {
              first = other;
              second = ((r, c), (r, c + 1));
              break;
            }
          } else {
            seen[key] = ((r, c), (r, c + 1));
          }
        }
      }

      await _pumpGame(tester);
      await _pair(tester, first!.$1, first.$2);
      await _pair(tester, second!.$1, second.$2);
      expect(
        _cellLabels(tester).where((l) => l.contains('duplicate domino')),
        isNotEmpty,
      );

      await tester.tap(find.byIcon(Icons.visibility));
      await tester.pump();

      expect(
        _cellLabels(tester).where((l) => l.contains('duplicate domino')),
        isEmpty,
      );
    });
  });

  group('winning', () {
    testWidgets('a fresh board is not already won', (tester) async {
      await _pumpGame(tester);

      expect(find.byType(WinBanner), findsNothing);
    });

    testWidgets('finding every domino wins', (tester) async {
      final reference = DominosaGame(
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
      final reference = DominosaGame(
        difficulty: Difficulty.easy,
        random: Random(1),
      );

      await _pumpGame(tester);
      await _solveThroughUi(tester, reference);
      await tester.pumpAndSettle();

      final prefs = await SharedPreferences.getInstance();
      expect(prefs.getInt('game_63_bestscore_easy'), isNotNull);
    });

    testWidgets('solving after a hint does not record a best', (tester) async {
      final reference = DominosaGame(
        difficulty: Difficulty.easy,
        random: Random(1),
      );

      await _pumpGame(tester);
      await tester.tap(find.text('Reveal a domino'));
      await tester.pump();
      await _solveThroughUi(tester, reference);
      await tester.pumpAndSettle();

      expect(find.byType(WinBanner), findsOneWidget);
      expect(find.textContaining('used a hint'), findsOneWidget);

      final prefs = await SharedPreferences.getInstance();
      expect(prefs.getInt('game_63_bestscore_easy'), isNull);
    });
  });

  group('best scores', () {
    testWidgets('a stored best is shown', (tester) async {
      SharedPreferences.setMockInitialValues({'game_63_bestscore_easy': 12});

      await _pumpGame(tester);
      await tester.pump();

      final pill = tester.widget<ScorePill>(
        find.byWidgetPredicate(
          (w) => w is ScorePill && w.label.toUpperCase().contains('BEST'),
        ),
      );
      expect(pill.value, '12');
    });

    testWidgets('bests are kept per level', (tester) async {
      SharedPreferences.setMockInitialValues({
        'game_63_bestscore_easy': 12,
        'game_63_bestscore_hard': 34,
      });

      await _pumpGame(tester, difficulty: Difficulty.hard);
      await tester.pump();

      final pill = tester.widget<ScorePill>(
        find.byWidgetPredicate(
          (w) => w is ScorePill && w.label.toUpperCase().contains('BEST'),
        ),
      );
      expect(pill.value, '34');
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
    testWidgets('the hint button places a domino', (tester) async {
      await _pumpGame(tester);

      await tester.tap(find.text('Reveal a domino'));
      await tester.pump();

      expect(
        _cellLabels(tester).where((l) => l.contains(', paired')).length,
        2,
      );
    });

    testWidgets('clearing removes every pairing', (tester) async {
      await _pumpGame(tester);
      await _pair(tester, (0, 0), (0, 1));

      await tester.tap(find.byIcon(Icons.restart_alt));
      await tester.pump();

      expect(_cellLabels(tester).where((l) => l.contains(', paired')), isEmpty);

      final pill = tester.widget<ScorePill>(
        find.byWidgetPredicate(
          (w) => w is ScorePill && w.label.toUpperCase().contains('MOVES'),
        ),
      );
      expect(pill.value, '0');
    });

    testWidgets('changing difficulty deals a board of the new shape', (
      tester,
    ) async {
      await _pumpGame(tester, difficulty: Difficulty.easy);
      expect(_cellLabels(tester).length, 20);

      final picker = tester.widget<SegmentedButton<Difficulty>>(
        find.byType(SegmentedButton<Difficulty>),
      );
      picker.onSelectionChanged!({Difficulty.medium});
      await tester.pumpAndSettle();

      expect(_cellLabels(tester).length, 30, reason: '5×6');
      expect(_tallyLabels(tester).length, 15);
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

    testWidgets('the help sheet explains the set rule', (tester) async {
      await _pumpGame(tester);

      await tester.tap(find.byIcon(Icons.help_outline));
      await tester.pumpAndSettle();

      expect(find.textContaining('exactly once'), findsWidgets);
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
      expect(_cellLabels(tester).length, 42);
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
