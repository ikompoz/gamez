// Widget tests for the Logic Jigsaw screen.
//
// The shipped screen let the player only turn pieces that were already in
// their right squares. These tests cover turning by tap, swapping by
// long-press and by drag, mismatch marking, hints, and solving to a best.
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/core/design/design.dart';
import 'package:gamez/games/game_79_logic_jigsaw/game_screen.dart';
import 'package:gamez/games/game_79_logic_jigsaw/logic.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> _pumpGame(
  WidgetTester tester, {
  int seed = 1,
  Difficulty difficulty = Difficulty.medium,
}) async {
  await tester.pumpWidget(
    MaterialApp(
      home: GameScreen(
        key: ValueKey('$seed$difficulty'),
        random: Random(seed),
        difficulty: difficulty,
      ),
    ),
  );
  await tester.pump();
}

Finder _square(int r, int c) => find.byWidgetPredicate(
  (w) =>
      w is Semantics &&
      (w.properties.label ?? '').startsWith('Row ${r + 1}, column ${c + 1},'),
);

String _label(WidgetTester tester, int r, int c) =>
    tester.widgetList<Semantics>(_square(r, c)).first.properties.label!;

ScorePill _pill(WidgetTester tester, String label) => tester.widget<ScorePill>(
  find.byWidgetPredicate(
    (w) => w is ScorePill && w.label.toUpperCase().contains(label),
  ),
);

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('renders the shared game shell', (tester) async {
    await _pumpGame(tester);

    expect(find.byType(GameScaffold), findsOneWidget);
    expect(find.text('Logic Jigsaw'), findsOneWidget);
  });

  testWidgets('deals a 4×4 by default, each piece described', (tester) async {
    await _pumpGame(tester);

    expect(_label(tester, 3, 3), contains('north'));
    expect(_square(3, 3), findsWidgets);
    expect(_square(4, 0), findsNothing);
  });

  testWidgets('a tap turns a piece a quarter clockwise', (tester) async {
    final ref = JigsawGame(random: Random(1));
    final before = ref.edgesAt(0, 0);
    await _pumpGame(tester);

    await tester.tap(_square(0, 0).first);
    await tester.pump();

    ref.rotate(0, 0);
    expect(ref.edgesAt(0, 0), turned(before, 1));
    expect(_pill(tester, 'MOVES').value, '1');
  });

  testWidgets('a long-press then a tap swaps two pieces', (tester) async {
    await _pumpGame(tester);
    final a = _label(tester, 0, 0).split(', piece').last;
    final b = _label(tester, 2, 3).split(', piece').last;

    await tester.longPress(_square(0, 0).first);
    await tester.pump();
    expect(_label(tester, 0, 0), contains('picked up'));
    await tester.tap(_square(2, 3).first);
    await tester.pump();

    expect(_label(tester, 0, 0), endsWith(b));
    expect(_label(tester, 2, 3), endsWith(a));
  });

  testWidgets('a drag swaps two pieces', (tester) async {
    await _pumpGame(tester);
    final a = _label(tester, 1, 1).split(', piece').last;
    final target = tester.getCenter(_square(3, 0).first);

    final g = await tester.startGesture(tester.getCenter(_square(1, 1).first));
    await g.moveBy(const Offset(10, 10));
    await tester.pump();
    await g.moveTo(target);
    await tester.pump();
    await g.up();
    await tester.pump();

    expect(_label(tester, 3, 0), endsWith(a));
  });

  testWidgets('mismatches are listed and can be hidden', (tester) async {
    await _pumpGame(tester);

    expect(find.textContaining('do not match'), findsOneWidget);
    await tester.tap(find.byTooltip('Hide mismatches'));
    await tester.pump();
    expect(find.textContaining('do not match'), findsNothing);
  });

  testWidgets('placing and turning every piece wins and records the moves', (
    tester,
  ) async {
    final ref = JigsawGame(random: Random(1));
    final n = ref.size;
    final solved = JigsawGame(random: Random(1))..fillFromSolution();
    await _pumpGame(tester);

    for (var r = 0; r < n && !ref.isSolved; r++) {
      for (var c = 0; c < n && !ref.isSolved; c++) {
        final want = solved.at(r, c).$1;
        if (ref.at(r, c).$1 != want) {
          final from = [
            for (var rr = 0; rr < n; rr++)
              for (var cc = 0; cc < n; cc++)
                if (ref.at(rr, cc).$1 == want) (rr, cc),
          ].single;
          await tester.longPress(_square(from.$1, from.$2).first);
          await tester.pump();
          await tester.tap(_square(r, c).first);
          await tester.pump();
          ref.swap(from, (r, c));
        }
        while (ref.at(r, c).$2 != 0 && !ref.isSolved) {
          await tester.tap(_square(r, c).first);
          await tester.pump();
          ref.rotate(r, c);
        }
      }
    }
    await tester.pumpAndSettle();

    expect(find.byType(WinBanner), findsOneWidget);
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getInt('game_79_bestscore_medium'), ref.moves);
  });

  testWidgets('hints place the pieces, unrecorded', (tester) async {
    await _pumpGame(tester, difficulty: Difficulty.easy);
    for (var i = 0; i < 9; i++) {
      if (find.byType(WinBanner).evaluate().isNotEmpty) break;
      await tester.tap(find.text('Place a piece'));
      await tester.pump();
    }
    await tester.pumpAndSettle();

    expect(find.byType(WinBanner), findsOneWidget);
    expect(find.textContaining('used a hint'), findsOneWidget);
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getInt('game_79_bestscore_easy'), isNull);
  });

  testWidgets('each size has its own best', (tester) async {
    SharedPreferences.setMockInitialValues({'game_79_bestscore_hard': 40});

    await _pumpGame(tester, difficulty: Difficulty.hard);
    await tester.pump();

    expect(_pill(tester, 'BEST').value, '40');
    expect(_square(4, 4), findsWidgets);
  });

  testWidgets('fits a small screen at every size', (tester) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    for (final d in Difficulty.values) {
      await _pumpGame(tester, difficulty: d);
      expect(tester.takeException(), isNull);
    }
  });

  testWidgets('survives disposal while loading the best', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: GameScreen()));
    await tester.pumpWidget(const MaterialApp(home: SizedBox()));
    await tester.pump();

    expect(tester.takeException(), isNull);
  });
}
