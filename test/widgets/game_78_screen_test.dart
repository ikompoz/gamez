// Widget tests for the Parking Jam screen.
//
// The shipped screen's cars could all drive straight out, rightwards only.
// The TrafficScreen is shared with Rush Hour and tested there (game 76);
// these tests cover what Parking Jam adds: a tap drives a car forwards and
// out, a blocked car says so, a drag backs a car up, and the lot empties.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/core/design/design.dart';
import 'package:gamez/games/game_78_parking_jam/game_screen.dart';
import 'package:gamez/games/game_78_parking_jam/logic.dart';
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
  TrafficPuzzle.parse(kParkingLevels[level].$2, TrafficGoal.clearAll),
);

Finder _car(String letter) => find.byWidgetPredicate(
  (w) =>
      w is Semantics &&
      (w.properties.label ?? '').startsWith('Vehicle $letter,'),
);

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
    expect(find.text('Parking Chaos'), findsOneWidget);
  });

  testWidgets('each car says which way it faces', (tester) async {
    await _pumpGame(tester);
    final labels = tester
        .widgetList<Semantics>(find.byType(Semantics))
        .map((w) => w.properties.label ?? '')
        .where((l) => l.startsWith('Vehicle '));

    expect(labels, isNotEmpty);
    expect(labels.every((l) => l.contains('facing')), isTrue);
  });

  testWidgets('a tap drives a free car out of the lot', (tester) async {
    final ref = _reference(0);
    final free = [
      for (var i = 0; i < ref.vehicleCount; i++)
        if (ref.canLeave(i)) i,
    ].first;
    final letter = ref.puzzle.letters[free];
    await _pumpGame(tester);

    await tester.tap(_car(letter).first);
    await tester.pumpAndSettle();

    expect(_car(letter), findsNothing);
    expect(_pill(tester, 'MOVES').value, '1');
  });

  testWidgets('a car blocked ahead says so', (tester) async {
    final ref = _reference(0);
    final stuck = [
      for (var i = 0; i < ref.vehicleCount; i++)
        if (!ref.canLeave(i) &&
            !ref.reachable(i).any((o) {
              final v = ref.vehicle(i)!;
              return v.facing > 0 ? o > v.offset : o < v.offset;
            }))
          i,
    ].first;
    await _pumpGame(tester);

    await tester.tap(_car(ref.puzzle.letters[stuck]).first);
    await tester.pump();

    expect(find.textContaining('blocked ahead'), findsOneWidget);
    expect(_pill(tester, 'MOVES').value, '0');
  });

  testWidgets('a drag backs a car up along its lane', (tester) async {
    final ref = _reference(0);
    // A car that can move backwards.
    late int i;
    late int back;
    for (var k = 0; k < ref.vehicleCount; k++) {
      final v = ref.vehicle(k)!;
      final behind = ref
          .reachable(k)
          .where((o) => v.facing > 0 ? o < v.offset : o > v.offset);
      if (behind.isNotEmpty) {
        i = k;
        back = behind.first;
        break;
      }
    }
    final v = ref.vehicle(i)!;
    await _pumpGame(tester);
    final cell =
        tester.getRect(_car(ref.puzzle.letters[i]).first).shortestSide / 0.86;
    final shift = (back - v.offset) * cell;

    await tester.drag(
      _car(ref.puzzle.letters[i]).first,
      v.horizontal ? Offset(shift, 0) : Offset(0, shift),
    );
    await tester.pumpAndSettle();

    final label = tester
        .widgetList<Semantics>(_car(ref.puzzle.letters[i]))
        .first
        .properties
        .label!;
    final (r, c) = v.horizontal ? (v.row, back) : (back, v.col);
    expect(label, contains('from row ${r + 1} column ${c + 1}'));
  });

  testWidgets('hints empty the lot in par', (tester) async {
    await _pumpGame(tester);
    for (var k = 0; k < kParkingLevels[0].$1; k++) {
      await tester.tap(find.text('Hint'));
      await tester.pump();
    }
    await tester.pumpAndSettle();

    expect(find.byType(WinBanner), findsOneWidget);
    expect(find.text('The lot is empty!'), findsOneWidget);
    expect(_pill(tester, 'MOVES').value, '${kParkingLevels[0].$1}');
  });

  testWidgets('bests are its own, per level', (tester) async {
    SharedPreferences.setMockInitialValues({'game_78_bestscore_2': 13});

    await _pumpGame(tester, level: 1);
    await tester.pump();

    expect(_pill(tester, 'BEST').value, '13');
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
}
