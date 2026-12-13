// Widget tests for the Target Numbers screen.
//
// The shipped screen read expressions left to right, let division leave
// fractions and kept the smallest miss ever as its best. These tests
// cover dealing, combining, refused steps, hitting the target, finishing
// short of it, the five-round game and its best.
import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/core/design/design.dart';
import 'package:gamez/games/game_92_countdown_numbers/game_screen.dart';
import 'package:gamez/games/game_92_countdown_numbers/logic.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _seed = 5;

Future<Round> _now(int seed) async => dealRound(seed);

Future<void> _pumpGame(WidgetTester tester, {RoundMaker maker = _now}) async {
  await tester.pumpWidget(
    MaterialApp(
      home: GameScreen(random: Random(_seed), maker: maker),
    ),
  );
  await tester.pump();
  await tester.pump();
}

/// The rounds the screen deals, in order.
List<Round> _rounds(int count) {
  final r = Random(_seed);
  return [for (var i = 0; i < count; i++) dealRound(r.nextInt(1 << 30))];
}

typedef _Step = (int, IntOp, int);

/// Steps that hit the round's target.
List<_Step> _plan(Round round) {
  final game = TargetGame(round);
  final steps = <_Step>[];
  bool search() {
    if (game.isExact) return true;
    final live = [
      for (var i = 0; i < 6; i++)
        if (game.tiles[i] != null) i,
    ];
    for (final a in live) {
      for (final b in live) {
        if (a == b) continue;
        for (final op in IntOp.values) {
          game
            ..tapTile(a)
            ..tapOp(op);
          if (!game.tapTile(b)) {
            game.tapTile(a);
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
  IntOp.add: 'Add',
  IntOp.sub: 'Subtract',
  IntOp.mul: 'Multiply',
  IntOp.div: 'Divide',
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

Future<void> _done(WidgetTester tester) async {
  await tester.tap(find.textContaining('Done'));
  await tester.pump();
}

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('renders the shared game shell', (tester) async {
    await _pumpGame(tester);

    expect(find.byType(GameScaffold), findsOneWidget);
    expect(find.text('Target Numbers'), findsOneWidget);
  });

  testWidgets('shows a loading state while dealing', (tester) async {
    final pending = Completer<Round>();
    await _pumpGame(tester, maker: (_) => pending.future);

    expect(find.text('Dealing…'), findsOneWidget);

    pending.complete(dealRound(1));
    await tester.pump();
    expect(find.bySemanticsLabel('Target ${dealRound(1).target}'), findsOne);
  });

  testWidgets('shows the target and six numbers', (tester) async {
    await _pumpGame(tester);
    final round = _rounds(1).first;

    expect(find.bySemanticsLabel('Target ${round.target}'), findsOneWidget);
    for (var i = 0; i < 6; i++) {
      expect(_label(tester, i), 'Place ${i + 1}, ${round.numbers[i]}');
    }
    expect(_pill(tester, 'ROUND').value, '1/5');
  });

  testWidgets('two numbers combine into the second place', (tester) async {
    await _pumpGame(tester);
    final n = _rounds(1).first.numbers;

    await _step(tester, (0, IntOp.add, 1));

    expect(_label(tester, 0), 'Place 1, used');
    expect(_label(tester, 1), contains('${n[0] + n[1]}, made from'));
  });

  testWidgets('a step below one is refused with a reason', (tester) async {
    await _pumpGame(tester);
    final n = _rounds(1).first.numbers;
    final small = n.indexOf(n.reduce(min));
    final large = n.indexOf(n.reduce(max));

    await _step(tester, (small, IntOp.sub, large));

    expect(find.textContaining('results stay above zero'), findsOneWidget);
    expect(_label(tester, small), isNot('Place ${small + 1}, used'));
  });

  testWidgets('undo splits them again', (tester) async {
    await _pumpGame(tester);
    final n = _rounds(1).first.numbers;

    await _step(tester, (0, IntOp.add, 1));
    await tester.tap(find.byTooltip('Undo'));
    await tester.pump();

    expect(_label(tester, 0), 'Place 1, ${n[0]}');
  });

  testWidgets('hitting the target ends the round with 10', (tester) async {
    await _pumpGame(tester);

    for (final s in _plan(_rounds(1).first)) {
      await _step(tester, s);
    }

    expect(find.textContaining('Exact!'), findsOneWidget);
    expect(_pill(tester, 'SCORE').value, '10');
    expect(find.text('Next Round'), findsOneWidget);
  });

  testWidgets('done scores the closest number and shows a way', (tester) async {
    await _pumpGame(tester);
    final round = _rounds(1).first;
    final closest = round.numbers.reduce(
      (a, b) => (a - round.target).abs() <= (b - round.target).abs() ? a : b,
    );
    final off = (closest - round.target).abs();

    await _done(tester);

    expect(find.textContaining('Closest: $closest, $off away'), findsOne);
    expect(
      find.textContaining('One way: ${round.answer} = ${round.target}'),
      findsOneWidget,
    );
    expect(_pill(tester, 'SCORE').value, '${pointsFor(off)}');
  });

  testWidgets('five rounds make a game, and the best total is kept', (
    tester,
  ) async {
    await _pumpGame(tester);
    final rounds = _rounds(5);

    for (var k = 0; k < 5; k++) {
      expect(_pill(tester, 'ROUND').value, '${k + 1}/5');
      if (k == 0) {
        for (final s in _plan(rounds[0])) {
          await _step(tester, s);
        }
      } else {
        await _done(tester);
      }
      if (k < 4) {
        await tester.tap(find.text('Next Round'));
        await tester.pump();
        await tester.pump();
      }
    }
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.byType(WinBanner), findsOneWidget);
    final total = int.parse(_pill(tester, 'SCORE').value);
    expect(total, greaterThanOrEqualTo(10));
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getInt('game_92_bestscore'), total);
    expect(_pill(tester, 'BEST').value, '$total');
  });

  testWidgets('the best total is shown', (tester) async {
    SharedPreferences.setMockInitialValues({'game_92_bestscore': 37});
    await _pumpGame(tester);
    await tester.pump();

    expect(_pill(tester, 'BEST').value, '37');
  });

  testWidgets('a new game mid-way asks first, then starts over', (
    tester,
  ) async {
    await _pumpGame(tester);
    await _done(tester);
    await tester.tap(find.text('Next Round'));
    await tester.pump();
    await tester.pump();

    await tester.tap(find.byTooltip('New game'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('New Game'));
    await tester.pumpAndSettle();

    expect(_pill(tester, 'ROUND').value, '1/5');
    expect(_pill(tester, 'SCORE').value, '0');
  });

  testWidgets('fits a small phone', (tester) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await _pumpGame(tester);

    expect(tester.takeException(), isNull);
    expect(tester.getRect(find.textContaining('Done')).bottom, lessThan(568));
    await _done(tester);
    expect(tester.takeException(), isNull);
    expect(tester.getRect(find.text('Next Round')).bottom, lessThan(568));
  });
}
