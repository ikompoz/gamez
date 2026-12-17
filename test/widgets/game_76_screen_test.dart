// Widget tests for the Rush Hour screen, and through it the TrafficScreen
// shared with Unblock Me and Parking Jam.
//
// The shipped screen had two puzzles, the first illegal from the start,
// and no undo, par or hint. These tests cover sliding by tap and by drag,
// refused moves, solving to par, hints, levels and best scores.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/core/design/design.dart';
import 'package:gamez/games/game_76_rush_hour/game_screen.dart';
import 'package:gamez/games/game_76_rush_hour/logic.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> _pumpGame(WidgetTester tester, {int level = 0}) async {
  await tester.pumpWidget(
    MaterialApp(
      home: GameScreen(key: ValueKey(level), level: level),
    ),
  );
  await tester.pump();
}

TrafficGame _reference(int level) => TrafficGame(
  TrafficPuzzle.parse(kRushHourLevels[level].$2, TrafficGoal.escape),
);

Finder _vehicle(String letter) => find.byWidgetPredicate(
  (w) =>
      w is Semantics &&
      RegExp('^(Target|Vehicle) $letter,').hasMatch(w.properties.label ?? ''),
);

String _vehicleLabel(WidgetTester tester, String letter) =>
    tester.widgetList<Semantics>(_vehicle(letter)).first.properties.label!;

Finder _square(int r, int c) => find.byWidgetPredicate(
  (w) =>
      w is Semantics &&
      (w.properties.label ?? '').startsWith('Row ${r + 1}, column ${c + 1}'),
);

ScorePill _pill(WidgetTester tester, String label) => tester.widget<ScorePill>(
  find.byWidgetPredicate(
    (w) => w is ScorePill && w.label.toUpperCase().contains(label),
  ),
);

/// Makes a solver move through the UI: tap the vehicle, then the square
/// at the far end of where it should go.
Future<void> _play(
  WidgetTester tester,
  TrafficGame ref,
  TrafficMove move,
) async {
  final (i, offset) = move;
  final v = ref.vehicle(i)!;
  final letter = ref.puzzle.letters[i];
  final end = offset! > v.offset ? offset + v.length - 1 : offset;
  final (r, c) = v.horizontal ? (v.row, end) : (end, v.col);
  await tester.tap(_vehicle(letter).first);
  await tester.pump();
  await tester.tap(_square(r, c).first);
  // Let the slide finish: until it does, the vehicle is still drawn over
  // the squares it is leaving, and a tap there would land on it.
  await tester.pumpAndSettle();
  ref.apply(move);
}

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  group('the board', () {
    testWidgets('renders the shared game shell', (tester) async {
      await _pumpGame(tester);

      expect(find.byType(GameScaffold), findsOneWidget);
      expect(find.text('Traffic Jam'), findsOneWidget);
    });

    testWidgets('shows level 1, its par and every vehicle', (tester) async {
      final ref = _reference(0);
      await _pumpGame(tester);

      expect(find.text('Level 1'), findsOneWidget);
      expect(_pill(tester, 'PAR').value, '${kRushHourLevels[0].$1}');
      for (final letter in ref.puzzle.letters) {
        expect(_vehicle(letter), findsWidgets, reason: letter);
      }
      expect(_vehicleLabel(tester, 'A'), startsWith('Target A'));
    });
  });

  group('sliding', () {
    testWidgets('a tapped car then a tapped square slides it', (tester) async {
      final ref = _reference(0);
      final plan = ref.solve()!;
      await _pumpGame(tester);

      await _play(tester, ref, plan.first);

      final moved = ref.puzzle.letters[plan.first.$1];
      final v = ref.vehicle(plan.first.$1)!;
      expect(
        _vehicleLabel(tester, moved),
        contains('from row ${v.row + 1} column ${v.col + 1}'),
      );
      expect(_pill(tester, 'MOVES').value, '1');
    });

    testWidgets('a car can be dragged along its lane', (tester) async {
      final ref = _reference(0);
      // A vertical vehicle with room to slide.
      final i = [
        for (var k = 1; k < ref.vehicleCount; k++)
          if (!ref.vehicle(k)!.horizontal && ref.reachable(k).isNotEmpty) k,
      ].first;
      final v = ref.vehicle(i)!;
      final to = ref.reachable(i).first;
      await _pumpGame(tester);
      final cell = tester.getRect(_square(0, 0).first).height;

      await tester.drag(
        _vehicle(ref.puzzle.letters[i]).first,
        Offset(0, (to - v.row) * cell),
      );
      await tester.pumpAndSettle();

      expect(
        _vehicleLabel(tester, ref.puzzle.letters[i]),
        contains('from row ${to + 1} column ${v.col + 1}'),
      );
    });

    testWidgets('a slide through another vehicle is refused', (tester) async {
      final ref = _reference(0);
      // The target is boxed in: its lane is blocked within the board.
      final target = ref.vehicle(0)!;
      final blockedCol = [
        for (var c = target.col + target.length; c < 6; c++)
          if (ref.vehicleAt(target.row, c) != null) c,
      ].first;
      await _pumpGame(tester);

      await tester.tap(_vehicle('A').first);
      await tester.pump();
      // An empty square beyond the blocker, if there is one; else the last.
      final beyond = [
        for (var c = blockedCol + 1; c < 6; c++)
          if (ref.vehicleAt(target.row, c) == null) c,
      ];
      if (beyond.isEmpty) return; // nothing to tap beyond
      await tester.tap(_square(target.row, beyond.first).first);
      await tester.pump();

      expect(find.text('That block cannot slide there.'), findsOneWidget);
      expect(_pill(tester, 'MOVES').value, '0');
    });

    testWidgets('undo puts a car back', (tester) async {
      final ref = _reference(0);
      final plan = ref.solve()!;
      final before = _reference(0).vehicle(plan.first.$1)!;
      await _pumpGame(tester);
      await _play(tester, ref, plan.first);

      await tester.tap(find.byTooltip('Undo'));
      await tester.pump();

      expect(
        _vehicleLabel(tester, ref.puzzle.letters[plan.first.$1]),
        contains('from row ${before.row + 1} column ${before.col + 1}'),
      );
    });
  });

  group('winning', () {
    testWidgets('freeing the red car in par moves wins and records it', (
      tester,
    ) async {
      final ref = _reference(0);
      final plan = ref.solve()!;
      await _pumpGame(tester);
      for (final m in plan) {
        await _play(tester, ref, m);
      }
      await tester.pumpAndSettle();

      expect(find.byType(WinBanner), findsOneWidget);
      expect(find.textContaining('A perfect solve'), findsOneWidget);
      final prefs = await SharedPreferences.getInstance();
      expect(prefs.getInt('game_76_bestscore_1'), kRushHourLevels[0].$1);

      await tester.tap(find.text('Next Level'));
      await tester.pumpAndSettle();
      expect(find.text('Level 2'), findsOneWidget);
    });

    testWidgets('hints solve the level in par, unrecorded', (tester) async {
      await _pumpGame(tester);
      for (var i = 0; i < kRushHourLevels[0].$1; i++) {
        await tester.tap(find.text('Hint'));
        await tester.pump();
      }
      await tester.pumpAndSettle();

      expect(find.byType(WinBanner), findsOneWidget);
      expect(_pill(tester, 'MOVES').value, '${kRushHourLevels[0].$1}');
      expect(find.textContaining('used a hint'), findsOneWidget);
      final prefs = await SharedPreferences.getInstance();
      expect(prefs.getInt('game_76_bestscore_1'), isNull);
    });
  });

  group('levels and bests', () {
    testWidgets('the arrows step through twenty levels', (tester) async {
      await _pumpGame(tester, level: 19);

      expect(find.text('Level 20'), findsOneWidget);
      expect(_pill(tester, 'PAR').value, '${kRushHourLevels[19].$1}');
      await tester.tap(find.byTooltip('Previous level'));
      await tester.pump();
      expect(find.text('Level 19'), findsOneWidget);
    });

    testWidgets('stored bests show per level', (tester) async {
      SharedPreferences.setMockInitialValues({'game_76_bestscore_1': 7});

      await _pumpGame(tester);
      await tester.pump();

      expect(_pill(tester, 'BEST').value, '7');
      expect(_pill(tester, 'SOLVED').value, '1/20');
    });

    testWidgets('fits a small screen', (tester) async {
      tester.view.physicalSize = const Size(320, 568);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      await _pumpGame(tester, level: 19);

      expect(tester.takeException(), isNull);
    });

    testWidgets('survives disposal while loading the bests', (tester) async {
      await tester.pumpWidget(const MaterialApp(home: GameScreen()));
      await tester.pumpWidget(const MaterialApp(home: SizedBox()));
      await tester.pump();

      expect(tester.takeException(), isNull);
    });
  });
}
