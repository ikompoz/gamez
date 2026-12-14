// Widget tests for the Color Sort screen, and through it the SortScreen
// shared with Water Sort and Ball Sort.
//
// The shipped screen dealt four colours with one spare tube and no check
// that the deal could be solved — 153 of 300 such deals cannot be — and
// had no undo, no move count and no way to tell a lost position. These
// tests cover choosing and pouring, undo and restart, hints that say when
// a position is lost, and best moves per difficulty.
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/core/design/design.dart';
import 'package:gamez/games/game_71_color_sort/game_screen.dart';
import 'package:gamez/games/game_71_color_sort/logic.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> _pumpGame(
  WidgetTester tester, {
  int seed = 2,
  int difficulty = 0,
}) async {
  await tester.pumpWidget(
    MaterialApp(
      home: GameScreen(
        key: ValueKey('$seed/$difficulty'),
        random: Random(seed),
        difficulty: difficulty,
      ),
    ),
  );
  await tester.pump();
}

SortGame _reference({int seed = 2, int difficulty = 0}) =>
    SortGame(GameScreen.levels[difficulty].config, random: Random(seed));

List<String> _tubeLabels(WidgetTester tester) => tester
    .widgetList<Semantics>(find.byType(Semantics))
    .map((w) => w.properties.label)
    .whereType<String>()
    .where((l) => l.startsWith('Tube '))
    .toList();

Finder _tube(int i) => find.byWidgetPredicate(
  (w) =>
      w is Semantics &&
      (w.properties.label ?? '').startsWith('Tube ${i + 1} of'),
);

String _label(WidgetTester tester, int i) =>
    _tubeLabels(tester).firstWhere((l) => l.startsWith('Tube ${i + 1} of'));

/// The colours a reference tube holds, as the screen names them.
String _contents(SortGame game, int i) {
  const names = [
    'red', 'orange', 'yellow', 'green', 'teal', 'blue', //
    'indigo', 'purple', 'pink', 'brown', 'silver', 'lime',
  ];
  final units = game.tube(i);
  return units.isEmpty
      ? 'empty'
      : 'bottom to top: ${units.map((c) => names[c]).join(", ")}';
}

ScorePill _pill(WidgetTester tester, String label) => tester.widget<ScorePill>(
  find.byWidgetPredicate(
    (w) => w is ScorePill && w.label.toUpperCase().contains(label),
  ),
);

Future<void> _move(WidgetTester tester, int from, int to) async {
  await tester.tap(_tube(from).first);
  await tester.pump();
  await tester.tap(_tube(to).first);
  await tester.pump();
}

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  group('the screen', () {
    testWidgets('renders the shared game shell', (tester) async {
      await _pumpGame(tester);

      expect(find.byType(GameScaffold), findsOneWidget);
      expect(find.byType(ScoreBar), findsOneWidget);
      expect(find.text('Color Sort'), findsOneWidget);
    });

    testWidgets('shows the deal it was dealt', (tester) async {
      final reference = _reference();
      await _pumpGame(tester);

      expect(_tubeLabels(tester).length, reference.tubeCount);
      for (var i = 0; i < reference.tubeCount; i++) {
        expect(_label(tester, i), contains(_contents(reference, i)));
      }
    });

    testWidgets('each difficulty deals its own size', (tester) async {
      for (final (difficulty, tubes) in [(0, 6), (1, 8), (2, 7)]) {
        await _pumpGame(tester, difficulty: difficulty);
        expect(
          _tubeLabels(tester).length,
          tubes,
          reason: GameScreen.levels[difficulty].label,
        );
      }
    });

    testWidgets('the picker changes difficulty', (tester) async {
      await _pumpGame(tester);

      await tester.tap(find.text('Hard'));
      await tester.pumpAndSettle();

      expect(_tubeLabels(tester).length, 7, reason: 'six colours, one spare');
    });
  });

  group('pouring', () {
    testWidgets('a tap chooses a tube and a second tap lets it go', (
      tester,
    ) async {
      await _pumpGame(tester);

      await tester.tap(_tube(0).first);
      await tester.pump();
      expect(_label(tester, 0), contains('selected'));

      await tester.tap(_tube(0).first);
      await tester.pump();
      expect(_label(tester, 0), isNot(contains('selected')));
    });

    testWidgets('an empty tube cannot be chosen first', (tester) async {
      final reference = _reference();
      await _pumpGame(tester);
      final empty = reference.tubeCount - 1;

      await tester.tap(_tube(empty).first);
      await tester.pump();

      expect(_label(tester, empty), isNot(contains('selected')));
    });

    testWidgets('a pour moves the top colour as the rules say', (tester) async {
      final reference = _reference();
      final (from, to) = reference.usefulMoves.first;
      reference.move(from, to);

      await _pumpGame(tester);
      await _move(tester, from, to);

      for (var i = 0; i < reference.tubeCount; i++) {
        expect(_label(tester, i), contains(_contents(reference, i)));
      }
      expect(_pill(tester, 'MOVES').value, '1');
    });

    testWidgets('tapping a tube that cannot take the pour chooses it instead', (
      tester,
    ) async {
      final reference = _reference();
      (int, int)? pair;
      for (var a = 0; a < reference.tubeCount && pair == null; a++) {
        for (var b = 0; b < reference.tubeCount; b++) {
          if (a != b &&
              reference.tube(a).isNotEmpty &&
              reference.tube(b).isNotEmpty &&
              reference.amount(a, b) == 0) {
            pair = (a, b);
            break;
          }
        }
      }
      final (a, b) = pair!;

      await _pumpGame(tester);
      await _move(tester, a, b);

      expect(_label(tester, b), contains('selected'));
      expect(_pill(tester, 'MOVES').value, '0');
    });
  });

  group('undo and restart', () {
    testWidgets('undo takes back the last pour', (tester) async {
      final reference = _reference();
      final before = [
        for (var i = 0; i < reference.tubeCount; i++) _contents(reference, i),
      ];
      final (from, to) = reference.usefulMoves.first;

      await _pumpGame(tester);
      await _move(tester, from, to);
      await tester.tap(find.byTooltip('Undo'));
      await tester.pump();

      for (var i = 0; i < reference.tubeCount; i++) {
        expect(_label(tester, i), contains(before[i]));
      }
      expect(_pill(tester, 'MOVES').value, '0');
    });

    testWidgets('start again returns to the same deal', (tester) async {
      final reference = _reference();
      final moves = reference.solve()!.take(3).toList();

      await _pumpGame(tester);
      for (final (a, b) in moves) {
        await _move(tester, a, b);
      }
      await tester.tap(find.byTooltip('Start this deal again'));
      await tester.pump();

      for (var i = 0; i < reference.tubeCount; i++) {
        expect(_label(tester, i), contains(_contents(reference, i)));
      }
    });
  });

  group('winning', () {
    testWidgets('a fresh deal is not sorted', (tester) async {
      await _pumpGame(tester);

      expect(find.byType(WinBanner), findsNothing);
    });

    testWidgets('sorting the tubes wins and records the moves', (tester) async {
      final plan = _reference().solve()!;
      await _pumpGame(tester);
      for (final (a, b) in plan) {
        await _move(tester, a, b);
      }
      await tester.pumpAndSettle();

      expect(find.byType(WinBanner), findsOneWidget);
      expect(find.text('Every tube is sorted.'), findsOneWidget);
      final prefs = await SharedPreferences.getInstance();
      expect(prefs.getInt('game_71_bestscore_easy'), plan.length);
      expect(_label(tester, plan.last.$2), contains('complete'));
    });

    testWidgets('a hint means the solve is not recorded', (tester) async {
      await _pumpGame(tester);
      for (var i = 0; i < 200; i++) {
        if (find.byType(WinBanner).evaluate().isNotEmpty) break;
        await tester.tap(find.text('Hint'));
        await tester.pump();
      }
      await tester.pumpAndSettle();

      expect(find.byType(WinBanner), findsOneWidget);
      expect(find.textContaining('used a hint'), findsOneWidget);
      final prefs = await SharedPreferences.getInstance();
      expect(prefs.getInt('game_71_bestscore_easy'), isNull);
    });

    testWidgets('a hint says when the position is lost', (tester) async {
      // Find, with the logic, a short run of moves that loses the deal.
      List<(int, int)>? losing;
      for (var seed = 0; seed < 40 && losing == null; seed++) {
        final random = Random(seed);
        final game = _reference(difficulty: 2);
        final path = <(int, int)>[];
        for (var i = 0; i < 12; i++) {
          final options = game.usefulMoves;
          if (options.isEmpty) break;
          final m = options[random.nextInt(options.length)];
          game.move(m.$1, m.$2);
          path.add(m);
          if (game.hint().$1 == SortHint.deadEnd) {
            losing = path;
            break;
          }
        }
      }
      expect(losing, isNotNull);

      await _pumpGame(tester, difficulty: 2);
      for (final (a, b) in losing!) {
        await _move(tester, a, b);
      }
      await tester.tap(find.text('Hint'));
      await tester.pump();

      expect(find.textContaining('cannot be solved'), findsOneWidget);
    });
  });

  group('best moves', () {
    testWidgets('are shown per difficulty', (tester) async {
      SharedPreferences.setMockInitialValues({
        'game_71_bestscore_easy': 9,
        'game_71_bestscore_hard': 31,
      });

      await _pumpGame(tester, difficulty: 2);
      await tester.pump();

      expect(_pill(tester, 'BEST').value, '31');
    });

    testWidgets('none yet shows a dash', (tester) async {
      await _pumpGame(tester);
      await tester.pump();

      expect(_pill(tester, 'BEST').value, '—');
    });
  });

  group('layout', () {
    testWidgets('fits a small screen at every difficulty', (tester) async {
      tester.view.physicalSize = const Size(320, 568);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      for (var d = 0; d < 3; d++) {
        await _pumpGame(tester, difficulty: d);
        expect(tester.takeException(), isNull);
        for (var i = 0; i < _tubeLabels(tester).length; i++) {
          expect(tester.getRect(_tube(i).first).right, lessThanOrEqualTo(320));
        }
      }
    });

    testWidgets('does not overflow on a wide screen', (tester) async {
      tester.view.physicalSize = const Size(1024, 768);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      await _pumpGame(tester);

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
