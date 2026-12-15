// Widget tests for the N-Queens screen.
//
// The shipped screen offered sizes 6–8 and showed no solution count.
// These tests cover every size 4–8, placing and removing queens, attacks
// shown, collecting distinct answers, hints, and the queens' drawing.
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/core/design/design.dart';
import 'package:gamez/games/game_86_queens_puzzle/game_screen.dart';
import 'package:gamez/games/game_86_queens_puzzle/logic.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> _pumpGame(WidgetTester tester, {int size = 4}) async {
  await tester.pumpWidget(
    MaterialApp(
      home: GameScreen(key: ValueKey(size), size: size),
    ),
  );
  await tester.pump();
}

Finder _sq(int r, int c) => find.byWidgetPredicate(
  (w) =>
      w is Semantics &&
      (w.properties.label ?? '').startsWith('Row ${r + 1}, column ${c + 1},'),
);

String _label(WidgetTester tester, int r, int c) =>
    tester.widgetList<Semantics>(_sq(r, c)).first.properties.label!;

ScorePill _pill(WidgetTester tester, String label) => tester.widget<ScorePill>(
  find.byWidgetPredicate(
    (w) => w is ScorePill && w.label.toUpperCase().contains(label),
  ),
);

Future<void> _play(WidgetTester tester, List<int> answer) async {
  for (var r = 0; r < answer.length; r++) {
    await tester.tap(_sq(r, answer[r]).first);
    await tester.pump();
  }
}

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('renders the shared game shell', (tester) async {
    await _pumpGame(tester);

    expect(find.byType(GameScaffold), findsOneWidget);
    expect(find.text('N-Queens'), findsOneWidget);
  });

  testWidgets('offers every size from 4 to 8, with its answer count', (
    tester,
  ) async {
    for (final (n, total) in [(4, 2), (5, 10), (6, 4), (7, 40), (8, 92)]) {
      await _pumpGame(tester, size: n);
      expect(_sq(n - 1, n - 1), findsWidgets, reason: '$n');
      expect(_pill(tester, 'FOUND').value, '0/$total');
    }
  });

  testWidgets('a queen fills its square when drawn', (tester) async {
    // A painted queen once took no height and collapsed to a line.
    await _pumpGame(tester);
    await tester.tap(_sq(1, 1).first);
    await tester.pump();

    final paint = tester.renderObject<RenderCustomPaint>(
      find.descendant(of: _sq(1, 1).first, matching: find.byType(CustomPaint)),
    );
    expect(paint.size.height, greaterThan(20));
  });

  testWidgets('attacking queens and attacked squares are marked', (
    tester,
  ) async {
    await _pumpGame(tester, size: 8);
    await tester.tap(_sq(0, 0).first);
    await tester.pump();
    await tester.tap(_sq(2, 2).first);
    await tester.pump();

    expect(_label(tester, 0, 0), contains('under attack'));
    expect(_label(tester, 0, 3), contains('attacked'));
    expect(_label(tester, 1, 5), isNot(contains('attacked')));
  });

  testWidgets('a new answer is collected and counted', (tester) async {
    await _pumpGame(tester);
    await _play(tester, allSolutions(4).first);

    expect(find.text('A new answer!'), findsOneWidget);
    expect(_pill(tester, 'FOUND').value, '1/2');
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getStringList('game_86_solutions_4'), ['1,3,0,2']);
    expect(prefs.getInt('game_86_bestscore_4'), 1);
  });

  testWidgets('finding the same answer again is not counted twice', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({
      'game_86_solutions_4': ['1,3,0,2'],
    });
    await _pumpGame(tester);
    await tester.pump();
    await _play(tester, allSolutions(4).first);

    expect(find.text('A new answer!'), findsNothing);
    expect(find.textContaining('found this one before'), findsOneWidget);
    expect(_pill(tester, 'FOUND').value, '1/2');
  });

  testWidgets('hints find an answer, but it is not collected', (tester) async {
    await _pumpGame(tester);
    for (var i = 0; i < 4; i++) {
      await tester.tap(find.text('Hint'));
      await tester.pump();
    }

    expect(find.textContaining('not added to your collection'), findsOneWidget);
    expect(_pill(tester, 'FOUND').value, '0/2');
  });

  testWidgets('a hint says when the queens down are in no answer', (
    tester,
  ) async {
    await _pumpGame(tester);
    await tester.tap(_sq(0, 0).first);
    await tester.pump();

    await tester.tap(find.text('Hint'));
    await tester.pump();

    expect(find.textContaining('No answer keeps these queens'), findsOneWidget);
  });

  testWidgets('clear empties the board', (tester) async {
    await _pumpGame(tester);
    await tester.tap(_sq(1, 1).first);
    await tester.pump();

    await tester.tap(find.text('Clear'));
    await tester.pump();

    expect(_pill(tester, 'QUEENS').value, '0/4');
  });

  testWidgets('fits a small screen at every size', (tester) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    for (final n in kQueenSizes) {
      await _pumpGame(tester, size: n);
      expect(tester.takeException(), isNull);
    }
  });

  testWidgets('survives disposal while loading', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: GameScreen()));
    await tester.pumpWidget(const MaterialApp(home: SizedBox()));
    await tester.pump();

    expect(tester.takeException(), isNull);
  });
}
