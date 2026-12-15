// Widget tests for the Mirror Maze screen.
//
// The shipped screen gave unlimited mirrors and won only when the target
// was the beam's last square. These tests cover placing and turning
// mirrors, the mirror limit, targets lighting, solving to a best, hints
// and the level ladder.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/core/design/design.dart';
import 'package:gamez/games/game_80_mirror_maze/game_screen.dart';
import 'package:gamez/games/game_80_mirror_maze/logic.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> _pumpGame(WidgetTester tester, {int level = 0}) async {
  await tester.pumpWidget(
    MaterialApp(
      home: GameScreen(key: ValueKey(level), level: level),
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

/// Plays a fewest-mirror answer through the UI.
Future<void> _solve(WidgetTester tester, int level) async {
  final (_, answer) = MirrorGame.solve(levelAt(level))!;
  for (final MapEntry(:key, :value) in answer.entries) {
    final taps = value == Cell.slash ? 1 : 2;
    for (var t = 0; t < taps; t++) {
      await tester.tap(_square(key.$1, key.$2).first);
      await tester.pump();
    }
  }
  await tester.pumpAndSettle();
}

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('renders the shared game shell', (tester) async {
    await _pumpGame(tester);

    expect(find.byType(GameScaffold), findsOneWidget);
    expect(find.text('Mirror Maze'), findsOneWidget);
  });

  testWidgets('shows the level, its mirrors and its targets', (tester) async {
    final level = levelAt(0);
    await _pumpGame(tester);

    expect(find.text('Level 1'), findsOneWidget);
    expect(_pill(tester, 'MIRRORS').value, '${level.mirrors}');
    final (tr, tc) = MirrorGame(level).targets.first;
    expect(_label(tester, tr, tc), contains('target'));
  });

  testWidgets('a tap places a mirror, turns it, then takes it away', (
    tester,
  ) async {
    final game = MirrorGame(levelAt(0));
    final (r, c) = [
      for (var r = 0; r < game.size; r++)
        for (var c = 0; c < game.size; c++)
          if (game.isFree(r, c) && !game.beam.contains((r, c))) (r, c),
    ].first;
    await _pumpGame(tester);

    await tester.tap(_square(r, c).first);
    await tester.pump();
    expect(_label(tester, r, c), contains('your mirror /'));
    expect(_pill(tester, 'MIRRORS').value, '${game.level.mirrors - 1}');

    await tester.tap(_square(r, c).first);
    await tester.pump();
    expect(_label(tester, r, c), contains(r'your mirror \'));

    await tester.tap(_square(r, c).first);
    await tester.pump();
    expect(_label(tester, r, c), contains('empty'));
  });

  testWidgets('no more mirrors than the level gives', (tester) async {
    final game = MirrorGame(levelAt(0));
    final free = [
      for (var r = 0; r < game.size; r++)
        for (var c = 0; c < game.size; c++)
          if (game.isFree(r, c) && !game.beam.contains((r, c))) (r, c),
    ];
    await _pumpGame(tester);
    for (final (r, c) in free.take(game.level.mirrors + 1)) {
      await tester.tap(_square(r, c).first);
      await tester.pump();
    }

    expect(_pill(tester, 'MIRRORS').value, '0');
    expect(find.textContaining('No mirrors left'), findsOneWidget);
  });

  testWidgets('lighting every target wins, records the moves and moves on', (
    tester,
  ) async {
    await _pumpGame(tester, level: 9);
    await _solve(tester, 9);

    expect(find.byType(WinBanner), findsOneWidget);
    expect(find.text('Every target is lit.'), findsOneWidget);
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getInt('game_80_bestscore_10'), isNotNull);

    await tester.tap(find.text('Next Level'));
    await tester.pumpAndSettle();
    expect(find.text('Level 11'), findsOneWidget);
  });

  testWidgets('hints solve a level, unrecorded', (tester) async {
    await _pumpGame(tester, level: 4);
    for (var i = 0; i < 10; i++) {
      if (find.byType(WinBanner).evaluate().isNotEmpty) break;
      await tester.tap(find.text('Hint'));
      await tester.pump();
    }
    await tester.pumpAndSettle();

    expect(find.byType(WinBanner), findsOneWidget);
    expect(find.textContaining('used a hint'), findsOneWidget);
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getInt('game_80_bestscore_5'), isNull);
  });

  testWidgets('stored bests show per level', (tester) async {
    SharedPreferences.setMockInitialValues({'game_80_bestscore_20': 9});

    await _pumpGame(tester, level: 19);
    await tester.pump();

    expect(_pill(tester, 'BEST').value, '9');
  });

  testWidgets('the largest level fits a small screen', (tester) async {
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
}
