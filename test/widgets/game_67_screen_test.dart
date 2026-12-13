// Widget tests for the Shakashaka screen.
//
// The shipped game never checked that the white space formed rectangles,
// which is the whole puzzle: its answer was a random triangle, or none,
// in every white cell, and **0 of 200** of those answers obeyed the
// rule. Its win check compared the board against that noise.
//
// These tests cover what the player touches: walls and numbers drawn,
// a tap whose position in the cell picks the triangle, mistakes marked
// only when no filling could fix them, and a win judged by the rules.
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/core/design/design.dart';
import 'package:gamez/games/game_67_shakashaka/game_screen.dart';
import 'package:gamez/games/game_67_shakashaka/logic.dart';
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

/// The same board the screen deals for [seed].
ShakashakaGame _reference({
  int seed = 1,
  Difficulty difficulty = Difficulty.easy,
}) =>
    ShakashakaGame(difficulty: difficulty, random: Random(seed));

List<String> _cellLabels(WidgetTester tester) => tester
    .widgetList<Semantics>(find.byType(Semantics))
    .map((w) => w.properties.label)
    .whereType<String>()
    .where((label) => label.startsWith('Row '))
    .toList();

Finder _cellAt(int row, int col) => find.byWidgetPredicate(
      (w) =>
          w is Semantics &&
          (w.properties.label ?? '')
              .startsWith('Row ${row + 1} column ${col + 1},'),
    );

String _labelAt(WidgetTester tester, int row, int col) => _cellLabels(tester)
    .firstWhere((l) => l.startsWith('Row ${row + 1} column ${col + 1},'));

/// Where in a cell to tap for [state].
const _aim = {
  kTriNW: Offset(0.15, 0.15),
  kTriNE: Offset(0.85, 0.15),
  kTriSE: Offset(0.85, 0.85),
  kTriSW: Offset(0.15, 0.85),
  kDot: Offset(0.5, 0.5),
};

const _words = {
  kTriNW: 'north-west',
  kTriNE: 'north-east',
  kTriSE: 'south-east',
  kTriSW: 'south-west',
  kDot: 'dotted',
};

Future<void> _tapFor(WidgetTester tester, int row, int col, int state) async {
  final rect = tester.getRect(_cellAt(row, col).first);
  final aim = _aim[state]!;
  await tester.tapAt(
    rect.topLeft + Offset(rect.width * aim.dx, rect.height * aim.dy),
  );
  await tester.pump();
}

/// Plays the stored answer through the UI, corner by corner.
Future<void> _solveThroughUi(
  WidgetTester tester,
  ShakashakaGame reference,
) async {
  for (var r = 0; r < reference.size; r++) {
    for (var c = 0; c < reference.size; c++) {
      if (reference.isWall(r, c)) continue;
      final answer = reference.solutionAt(r, c);
      if (isTriangle(answer)) await _tapFor(tester, r, c, answer);
    }
  }
}

(int, int) _firstWhiteCell(ShakashakaGame game) => [
      for (var r = 0; r < game.size; r++)
        for (var c = 0; c < game.size; c++)
          if (!game.isWall(r, c)) (r, c),
    ].first;

/// A triangle the logic says is wrong beyond repair once the white cells
/// around it are dotted: the cell, its triangle, and the dots.
((int, int), List<(int, int)>) _unfixableMove() {
  final reference = _reference();
  for (var r = 0; r < reference.size; r++) {
    for (var c = 0; c < reference.size; c++) {
      if (reference.isWall(r, c)) continue;
      final probe = _reference();
      probe.setState(r, c, kTriNW);
      final dots = <(int, int)>[];
      for (var dr = -1; dr <= 1; dr++) {
        for (var dc = -1; dc <= 1; dc++) {
          final nr = r + dr, nc = c + dc;
          if ((dr == 0 && dc == 0) ||
              nr < 0 ||
              nc < 0 ||
              nr >= probe.size ||
              nc >= probe.size ||
              probe.isWall(nr, nc)) {
            continue;
          }
          probe.setState(nr, nc, kDot);
          dots.add((nr, nc));
        }
      }
      if (probe.mistakes.contains((r, c))) return ((r, c), dots);
    }
  }
  throw StateError('no unfixable move on this board');
}

Future<void> _playUnfixable(
  WidgetTester tester,
  ((int, int), List<(int, int)>) move,
) async {
  final ((r, c), dots) = move;
  await _tapFor(tester, r, c, kTriNW);
  for (final (dr, dc) in dots) {
    await _tapFor(tester, dr, dc, kDot);
  }
}

ScorePill _pill(WidgetTester tester, String label) =>
    tester.widget<ScorePill>(
      find.byWidgetPredicate(
        (w) => w is ScorePill && w.label.toUpperCase().contains(label),
      ),
    );

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  group('the board', () {
    testWidgets('renders the shared game shell', (tester) async {
      await _pumpGame(tester);

      expect(find.byType(GameScaffold), findsOneWidget);
      expect(find.byType(ScoreBar), findsOneWidget);
      expect(find.text('Shakashaka'), findsOneWidget);
    });

    testWidgets('draws one square per cell', (tester) async {
      await _pumpGame(tester);

      expect(_cellLabels(tester).length, 36);
    });

    testWidgets('walls and their numbers match the puzzle', (tester) async {
      final reference = _reference();
      await _pumpGame(tester);

      for (var r = 0; r < reference.size; r++) {
        for (var c = 0; c < reference.size; c++) {
          final label = _labelAt(tester, r, c);
          expect(label.contains('wall'), reference.isWall(r, c),
              reason: label);
          if (reference.hasClue(r, c)) {
            expect(label, contains('numbered ${reference.clueAt(r, c)}'));
          }
        }
      }
    });

    testWidgets('opens with no triangles placed', (tester) async {
      await _pumpGame(tester);

      expect(_cellLabels(tester).where((l) => l.contains('triangle')),
          isEmpty);
    });

    testWidgets('every white cell answers in all four corners',
        (tester) async {
      // The corner decides the triangle, so each corner of each cell has
      // to reach that cell and no other.
      final reference = _reference();
      await _pumpGame(tester);

      for (var r = 0; r < reference.size; r++) {
        for (var c = 0; c < reference.size; c++) {
          if (reference.isWall(r, c)) continue;
          for (final state in kTriangles) {
            await _tapFor(tester, r, c, state);
            expect(_labelAt(tester, r, c), contains(_words[state]!),
                reason: 'row $r col $c');
          }
          // The last corner again takes it off.
          await _tapFor(tester, r, c, kTriangles.last);
          expect(_labelAt(tester, r, c), contains('empty'));
        }
      }
    });
  });

  group('placing triangles', () {
    testWidgets('the middle of a cell dots it', (tester) async {
      final (r, c) = _firstWhiteCell(_reference());
      await _pumpGame(tester);

      await _tapFor(tester, r, c, kDot);
      expect(_labelAt(tester, r, c), contains('dotted'));

      await _tapFor(tester, r, c, kDot);
      expect(_labelAt(tester, r, c), contains('empty'));
    });

    testWidgets('a screen reader tap cycles the cell', (tester) async {
      final (r, c) = _firstWhiteCell(_reference());
      await _pumpGame(tester);

      tester.widget<Semantics>(_cellAt(r, c).first).properties.onTap!();
      await tester.pump();

      expect(_labelAt(tester, r, c), contains('north-east'));
    });

    testWidgets('a tap on a wall does nothing', (tester) async {
      final reference = _reference();
      final wall = [
        for (var r = 0; r < reference.size; r++)
          for (var c = 0; c < reference.size; c++)
            if (reference.isWall(r, c)) (r, c),
      ].first;
      await _pumpGame(tester);

      await _tapFor(tester, wall.$1, wall.$2, kTriNE);

      expect(_pill(tester, 'MOVES').value, '0');
    });

    testWidgets('the counts rise as triangles go down', (tester) async {
      final (r, c) = _firstWhiteCell(_reference());
      await _pumpGame(tester);

      await _tapFor(tester, r, c, kTriSE);

      expect(_pill(tester, 'MOVES').value, '1');
      expect(_pill(tester, 'TRIANGLES').value, '1');
    });
  });

  group('feedback', () {
    testWidgets('an untouched board is not reported as wrong',
        (tester) async {
      await _pumpGame(tester);

      expect(
        _cellLabels(tester)
            .where((l) => l.contains('cannot') || l.contains('breaks')),
        isEmpty,
      );
    });

    testWidgets('a number given too many triangles is marked',
        (tester) async {
      // Find a numbered wall with more white neighbours than its number,
      // and fill them all.
      for (var seed = 1; seed < 30; seed++) {
        final reference = _reference(seed: seed);
        for (var r = 0; r < reference.size; r++) {
          for (var c = 0; c < reference.size; c++) {
            if (!reference.hasClue(r, c)) continue;
            final open = [
              for (final (dr, dc) in const [(-1, 0), (1, 0), (0, -1), (0, 1)])
                if (r + dr >= 0 &&
                    r + dr < reference.size &&
                    c + dc >= 0 &&
                    c + dc < reference.size &&
                    !reference.isWall(r + dr, c + dc))
                  (r + dr, c + dc),
            ];
            if (open.length <= reference.clueAt(r, c)) continue;

            await _pumpGame(tester, seed: seed);
            for (final (or, oc) in open) {
              await _tapFor(tester, or, oc, kTriNW);
            }
            expect(_labelAt(tester, r, c), contains('cannot be met'));
            return;
          }
        }
      }
      fail('no suitable number found');
    });

    testWidgets('a triangle no filling could fix is marked', (tester) async {
      final move = _unfixableMove();
      final (r, c) = move.$1;
      await _pumpGame(tester);
      await _playUnfixable(tester, move);

      expect(_labelAt(tester, r, c), contains('breaks a rectangle'));
      expect(find.textContaining('can no longer be a rectangle'),
          findsOneWidget);
    });

    testWidgets('mistake marking can be turned off', (tester) async {
      final move = _unfixableMove();
      final (r, c) = move.$1;
      await _pumpGame(tester);
      await _playUnfixable(tester, move);
      expect(_labelAt(tester, r, c), contains('breaks a rectangle'),
          reason: 'there is a mistake to hide');

      await tester.tap(find.byIcon(Icons.visibility));
      await tester.pump();

      expect(find.byIcon(Icons.visibility_off), findsOneWidget);
      expect(_labelAt(tester, r, c), isNot(contains('breaks')));
    });
  });

  group('winning', () {
    testWidgets('a fresh board is not already won', (tester) async {
      await _pumpGame(tester);

      expect(find.byType(WinBanner), findsNothing);
    });

    testWidgets('placing the answer wins', (tester) async {
      await _pumpGame(tester);
      await _solveThroughUi(tester, _reference());
      await tester.pumpAndSettle();

      expect(find.byType(WinBanner), findsOneWidget);
      expect(find.textContaining('Solved in'), findsOneWidget);
      expect(find.text('Every white area is a rectangle.'), findsOneWidget);
    });

    testWidgets('a solved board takes no more taps', (tester) async {
      final reference = _reference();
      await _pumpGame(tester);
      await _solveThroughUi(tester, reference);
      await tester.pumpAndSettle();
      final moves = _pill(tester, 'MOVES').value;

      final (r, c) = _firstWhiteCell(reference);
      await _tapFor(tester, r, c, kDot);

      expect(_pill(tester, 'MOVES').value, moves);
    });

    testWidgets('a win records a best score', (tester) async {
      await _pumpGame(tester);
      await _solveThroughUi(tester, _reference());
      await tester.pumpAndSettle();

      final prefs = await SharedPreferences.getInstance();
      expect(prefs.getInt('game_67_bestscore_easy'), isNotNull);
    });

    testWidgets('solving after a hint does not record a best',
        (tester) async {
      await _pumpGame(tester);
      await tester.tap(find.text('Reveal a cell'));
      await tester.pump();
      // The hint may already have placed one of these; tapping its
      // corner again would remove it, so skip cells that are done.
      final reference = _reference();
      for (var r = 0; r < reference.size; r++) {
        for (var c = 0; c < reference.size; c++) {
          if (reference.isWall(r, c)) continue;
          final answer = reference.solutionAt(r, c);
          if (!isTriangle(answer)) continue;
          if (_labelAt(tester, r, c).contains(_words[answer]!)) continue;
          await _tapFor(tester, r, c, answer);
        }
      }
      await tester.pumpAndSettle();

      expect(find.byType(WinBanner), findsOneWidget);
      expect(find.textContaining('used a hint'), findsOneWidget);
      final prefs = await SharedPreferences.getInstance();
      expect(prefs.getInt('game_67_bestscore_easy'), isNull);
    });
  });

  group('best scores', () {
    testWidgets('a stored best is shown', (tester) async {
      SharedPreferences.setMockInitialValues({'game_67_bestscore_easy': 14});

      await _pumpGame(tester);
      await tester.pump();

      expect(_pill(tester, 'BEST').value, '14');
    });

    testWidgets('bests are kept per size', (tester) async {
      SharedPreferences.setMockInitialValues({
        'game_67_bestscore_easy': 14,
        'game_67_bestscore_hard': 52,
      });

      await _pumpGame(tester, difficulty: Difficulty.hard);
      await tester.pump();

      expect(_pill(tester, 'BEST').value, '52');
    });

    testWidgets('no best yet shows a dash', (tester) async {
      await _pumpGame(tester);
      await tester.pump();

      expect(_pill(tester, 'BEST').value, '—');
    });
  });

  group('controls', () {
    testWidgets('the hint button settles a cell', (tester) async {
      await _pumpGame(tester);
      final before =
          _cellLabels(tester).where((l) => l.contains(', empty')).length;

      await tester.tap(find.text('Reveal a cell'));
      await tester.pump();

      expect(
        _cellLabels(tester).where((l) => l.contains(', empty')).length,
        before - 1,
      );
    });

    testWidgets('clearing empties the board', (tester) async {
      final (r, c) = _firstWhiteCell(_reference());
      await _pumpGame(tester);
      await _tapFor(tester, r, c, kTriNE);

      await tester.tap(find.byIcon(Icons.restart_alt));
      await tester.pump();

      expect(_cellLabels(tester).where((l) => l.contains('triangle')),
          isEmpty);
      expect(_pill(tester, 'MOVES').value, '0');
    });

    testWidgets('changing difficulty deals a board of the new size',
        (tester) async {
      await _pumpGame(tester);

      final picker = tester.widget<SegmentedButton<Difficulty>>(
        find.byType(SegmentedButton<Difficulty>),
      );
      picker.onSelectionChanged!({Difficulty.medium});
      await tester.pumpAndSettle();

      expect(_cellLabels(tester).length, 64, reason: '8×8');
    });

    testWidgets('a new puzzle replaces the board', (tester) async {
      final (r, c) = _firstWhiteCell(_reference());
      await _pumpGame(tester);
      await _tapFor(tester, r, c, kTriNE);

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

      expect(_cellLabels(tester).where((l) => l.contains('triangle')),
          isEmpty);
      expect(_pill(tester, 'MOVES').value, '0');
    });

    testWidgets('the help sheet explains the rectangle rule', (tester) async {
      await _pumpGame(tester);

      await tester.tap(find.byIcon(Icons.help_outline));
      await tester.pumpAndSettle();

      expect(find.textContaining('rectangle'), findsWidgets);
      expect(find.textContaining('corner'), findsWidgets);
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

    testWidgets('survives disposal while loading the best score',
        (tester) async {
      await tester.pumpWidget(const MaterialApp(home: GameScreen()));
      await tester.pumpWidget(const MaterialApp(home: SizedBox()));
      await tester.pump();

      expect(tester.takeException(), isNull);
    });
  });
}
