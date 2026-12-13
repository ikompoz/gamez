// Widget tests for the 24 Game screen.
//
// The shipped screen read expressions left to right with no brackets,
// dealt unsolvable numbers and had no answer to show. These tests cover
// combining numbers, undo, dead ends, solving, the streak and its best,
// hints and showing the answer.
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/core/design/design.dart';
import 'package:gamez/games/game_91_math_24/game_screen.dart';
import 'package:gamez/games/game_91_math_24/logic.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _seed = 5;

Future<void> _pumpGame(
  WidgetTester tester, {
  Difficulty24 difficulty = Difficulty24.easy,
}) async {
  await tester.pumpWidget(
    MaterialApp(
      home: GameScreen(
        key: ValueKey(difficulty),
        difficulty: difficulty,
        random: Random(_seed),
      ),
    ),
  );
  await tester.pump();
}

/// The deals the screen makes, in order, with [_seed].
List<List<int>> _deals(int count, [Difficulty24 d = Difficulty24.easy]) {
  final r = Random(_seed);
  return [for (var i = 0; i < count; i++) deal(r, d)];
}

typedef _Step = (int, Op, int);

/// Steps that make 24 from [numbers].
List<_Step> _plan(List<int> numbers) {
  final game = Game24(numbers);
  final steps = <_Step>[];
  bool search() {
    if (game.isSolved) return true;
    final live = [
      for (var i = 0; i < 4; i++)
        if (game.cards[i] != null) i,
    ];
    for (final a in live) {
      for (final b in live) {
        if (a == b) continue;
        for (final op in Op.values) {
          game
            ..tapCard(a)
            ..tapOp(op);
          if (!game.tapCard(b)) {
            game.tapCard(a); // unpick
            continue;
          }
          steps.add((a, op, b));
          if (search()) return true;
          steps.removeLast();
          game.undo();
        }
      }
    }
    return false;
  }

  search();
  return steps;
}

Finder _place(int i) => find.byWidgetPredicate(
  (w) =>
      w is Semantics &&
      (w.properties.label ?? '').startsWith('Place ${i + 1},'),
);

String _label(WidgetTester tester, int i) =>
    tester.widget<Semantics>(_place(i)).properties.label!;

const _opNames = {
  Op.add: 'Add',
  Op.sub: 'Subtract',
  Op.mul: 'Multiply',
  Op.div: 'Divide',
};

Future<void> _step(WidgetTester tester, _Step s) async {
  await tester.tap(_place(s.$1));
  await tester.pump();
  await tester.tap(find.byTooltip(_opNames[s.$2]!));
  await tester.pump();
  await tester.tap(_place(s.$3));
  await tester.pump();
}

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
    expect(find.text('24 Game'), findsOneWidget);
  });

  testWidgets('deals four numbers that can make 24', (tester) async {
    await _pumpGame(tester);
    final numbers = _deals(1).first;

    for (var i = 0; i < 4; i++) {
      expect(_label(tester, i), startsWith('Place ${i + 1}, ${numbers[i]}'));
    }
    expect(solve(numbers), isNotNull);
  });

  testWidgets('operations wait for a picked number', (tester) async {
    await _pumpGame(tester);

    final add = tester.widget<OutlinedButton>(
      find.ancestor(of: find.text('+'), matching: find.byType(OutlinedButton)),
    );
    expect(add.onPressed, isNull);

    await tester.tap(_place(0));
    await tester.pump();
    final enabled = tester.widget<OutlinedButton>(
      find.ancestor(of: find.text('+'), matching: find.byType(OutlinedButton)),
    );
    expect(enabled.onPressed, isNotNull);
  });

  testWidgets('two numbers combine into the second place', (tester) async {
    await _pumpGame(tester);
    final n = _deals(1).first;

    await _step(tester, (0, Op.add, 1));

    expect(_label(tester, 0), 'Place 1, used');
    expect(_label(tester, 1), contains('${n[0] + n[1]}, made from'));
  });

  testWidgets('undo splits them again', (tester) async {
    await _pumpGame(tester);
    final n = _deals(1).first;

    await _step(tester, (0, Op.add, 1));
    await tester.tap(find.byTooltip('Undo'));
    await tester.pump();

    expect(_label(tester, 0), startsWith('Place 1, ${n[0]}'));
    expect(_label(tester, 1), startsWith('Place 2, ${n[1]}'));
  });

  testWidgets('making 24 scores the streak and records the best', (
    tester,
  ) async {
    await _pumpGame(tester);
    final deals = _deals(2);

    for (final s in _plan(deals[0])) {
      await _step(tester, s);
    }
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.byType(WinBanner), findsOneWidget);
    expect(find.text('24!'), findsOneWidget);
    expect(_pill(tester, 'STREAK').value, '1');
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getInt('game_91_bestscore'), 1);

    await tester.tap(find.text('Next Deal'));
    await tester.pump();
    for (final s in _plan(deals[1])) {
      await _step(tester, s);
    }
    expect(_pill(tester, 'STREAK').value, '2');
    expect(_pill(tester, 'BEST').value, '2');
  });

  testWidgets('a step that loses is flagged', (tester) async {
    await _pumpGame(tester);
    final n = _deals(1).first;
    _Step? losing;
    for (final a in [0, 1, 2, 3]) {
      for (final b in [0, 1, 2, 3]) {
        for (final op in Op.values) {
          if (a == b || losing != null) continue;
          final g = Game24(n)
            ..tapCard(a)
            ..tapOp(op);
          if (g.tapCard(b) && !g.canFinish) losing = (a, op, b);
        }
      }
    }
    expect(losing, isNotNull, reason: 'the fixture has a losing step');

    await _step(tester, losing!);

    expect(find.textContaining('can no longer be made'), findsOneWidget);
  });

  testWidgets('one number that is not 24 says so', (tester) async {
    await _pumpGame(tester);
    final n = _deals(1).first;

    await _step(tester, (0, Op.add, 1));
    await _step(tester, (1, Op.add, 2));
    await _step(tester, (2, Op.add, 3));

    final total = n.reduce((a, b) => a + b);
    expect(total, isNot(24), reason: 'the fixture must not add up to 24');
    expect(find.textContaining('That makes $total, not 24'), findsOneWidget);
    expect(find.byType(WinBanner), findsNothing);
  });

  testWidgets('hints solve it, but break the streak', (tester) async {
    await _pumpGame(tester);
    final deals = _deals(2);
    for (final s in _plan(deals[0])) {
      await _step(tester, s);
    }
    await tester.tap(find.text('Next Deal'));
    await tester.pump();
    expect(_pill(tester, 'STREAK').value, '1');

    for (var k = 0; k < 3; k++) {
      await tester.tap(find.text('Hint'));
      await tester.pump();
    }

    expect(find.text('24!'), findsOneWidget);
    expect(find.textContaining('with help'), findsOneWidget);
    expect(_pill(tester, 'STREAK').value, '0');
    expect(_pill(tester, 'SOLVED').value, '2');
    expect(_pill(tester, 'BEST').value, '1');
  });

  testWidgets('the answer can be shown', (tester) async {
    await _pumpGame(tester);

    await tester.tap(find.text('Answer'));
    await tester.pump();

    expect(find.text('One answer'), findsOneWidget);
    expect(find.textContaining('= 24'), findsOneWidget);
    expect(_pill(tester, 'STREAK').value, '0');
  });

  testWidgets('skipping an unsolved deal ends the streak', (tester) async {
    await _pumpGame(tester);
    for (final s in _plan(_deals(1).first)) {
      await _step(tester, s);
    }
    await tester.tap(find.text('Next Deal'));
    await tester.pump();

    await tester.tap(find.byTooltip('New game'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('New Game'));
    await tester.pumpAndSettle();

    expect(_pill(tester, 'STREAK').value, '0');
    expect(_pill(tester, 'BEST').value, '1');
  });

  testWidgets('the best streak is shown', (tester) async {
    SharedPreferences.setMockInitialValues({'game_91_bestscore': 7});
    await _pumpGame(tester);
    await tester.pump();

    expect(_pill(tester, 'BEST').value, '7');
  });

  testWidgets('hard deals rate hard', (tester) async {
    await _pumpGame(tester);

    await tester.tap(find.text('Hard'));
    await tester.pump();

    final numbers = [
      for (var i = 0; i < 4; i++) int.parse(_label(tester, i).split(', ')[1]),
    ];
    expect(rate(numbers), Difficulty24.hard);
  });

  testWidgets('fits a small phone', (tester) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await _pumpGame(tester);

    expect(tester.takeException(), isNull);
    expect(tester.getRect(find.text('Answer')).bottom, lessThan(568));
    expect(tester.getRect(_place(3)).height, greaterThan(50));
  });
}
