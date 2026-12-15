// Widget tests for the Laser Box screen.
//
// The shipped screen showed its mirrors and asked the player to add more.
// These tests cover the black box: firing from ports, shots numbered at
// both ends, marking, checking right and wrong, hints and the best score.
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/core/design/design.dart';
import 'package:gamez/games/game_81_laser_logic/game_screen.dart';
import 'package:gamez/games/game_81_laser_logic/logic.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> _pumpGame(
  WidgetTester tester, {
  int seed = 2,
  Difficulty difficulty = Difficulty.easy,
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

const _sides = ['top', 'right', 'bottom', 'left'];

Finder _port(Port p) => find.byWidgetPredicate(
  (w) =>
      w is Semantics &&
      (w.properties.label ?? '').startsWith(
        'Port ${_sides[p.$1]} ${p.$2 + 1},',
      ),
);

String _portLabel(WidgetTester tester, Port p) =>
    tester.widgetList<Semantics>(_port(p)).first.properties.label!;

Finder _square(int r, int c) => find.byWidgetPredicate(
  (w) =>
      w is Semantics &&
      (w.properties.label ?? '').startsWith('Row ${r + 1}, column ${c + 1},'),
);

ScorePill _pill(WidgetTester tester, String label) => tester.widget<ScorePill>(
  find.byWidgetPredicate(
    (w) => w is ScorePill && w.label.toUpperCase().contains(label),
  ),
);

/// Marks every hidden mirror of the reference box through the UI.
Future<void> _markAll(WidgetTester tester, LaserBoxGame ref) async {
  for (final MapEntry(:key, :value) in ref.hidden.entries) {
    final taps = value == Mirror.slash ? 1 : 2;
    for (var t = 0; t < taps; t++) {
      await tester.tap(_square(key.$1, key.$2).first);
      await tester.pump();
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
    expect(find.text('Laser Box'), findsOneWidget);
  });

  testWidgets('the mirrors are hidden at the start', (tester) async {
    // The shipped board showed them.
    await _pumpGame(tester);
    final labels = tester
        .widgetList<Semantics>(find.byType(Semantics))
        .map((w) => w.properties.label ?? '')
        .where((l) => l.startsWith('Row '));

    expect(labels.length, 25);
    expect(labels.every((l) => l.endsWith('empty')), isTrue);
  });

  testWidgets('firing numbers the shot where it went in and came out', (
    tester,
  ) async {
    final ref = LaserBoxGame(random: Random(2));
    final shot = ref.fire((0, 1))!;
    await _pumpGame(tester);

    await tester.tap(_port((0, 1)).first);
    await tester.pump();

    expect(_portLabel(tester, (0, 1)), endsWith('shot 1'));
    expect(_portLabel(tester, shot.exit), endsWith('shot 1'));
    expect(_pill(tester, 'LASERS').value, '1');
  });

  testWidgets('firing a used port again is free', (tester) async {
    await _pumpGame(tester);
    await tester.tap(_port((3, 2)).first);
    await tester.pump();

    await tester.tap(_port((3, 2)).first);
    await tester.pump();

    expect(_pill(tester, 'LASERS').value, '1');
    expect(find.textContaining('Already fired'), findsOneWidget);
  });

  testWidgets('a wrong check costs and says how many lasers differ', (
    tester,
  ) async {
    await _pumpGame(tester);

    await tester.tap(find.text('Check'));
    await tester.pump();

    expect(find.textContaining('would come out differently'), findsOneWidget);
    expect(_pill(tester, 'SCORE').value, '${LaserBoxGame.wrongCheckCost}');
  });

  testWidgets('marking the mirrors and checking wins and records the score', (
    tester,
  ) async {
    final ref = LaserBoxGame(random: Random(2));
    await _pumpGame(tester);
    for (final p in [(0, 0), (1, 2), (2, 4)]) {
      await tester.tap(_port(p).first);
      await tester.pump();
    }
    await _markAll(tester, ref);

    await tester.tap(find.text('Check'));
    await tester.pumpAndSettle();

    expect(find.byType(WinBanner), findsOneWidget);
    final prefs = await SharedPreferences.getInstance();
    expect(
      prefs.getInt('game_81_bestscore_easy'),
      int.parse(_pill(tester, 'SCORE').value),
    );
  });

  testWidgets('hints reveal mirrors, and the win is not recorded', (
    tester,
  ) async {
    await _pumpGame(tester);
    for (var i = 0; i < 3; i++) {
      await tester.tap(find.text('Show a mirror'));
      await tester.pump();
    }
    await tester.tap(find.text('Check'));
    await tester.pumpAndSettle();

    expect(find.byType(WinBanner), findsOneWidget);
    expect(find.textContaining('used a hint'), findsOneWidget);
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getInt('game_81_bestscore_easy'), isNull);
  });

  testWidgets('each size has its own best', (tester) async {
    SharedPreferences.setMockInitialValues({'game_81_bestscore_hard': 21});

    await _pumpGame(tester, difficulty: Difficulty.hard);
    await tester.pump();

    expect(_pill(tester, 'BEST').value, '21');
    expect(_square(7, 7), findsWidgets);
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
