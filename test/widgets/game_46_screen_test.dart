// Widget tests for the Towers of Hanoi screen — verifies wiring to HanoiGame.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/core/design/design.dart';
import 'package:gamez/games/game_46_towers_of_hanoi/game_screen.dart';
import 'package:gamez/games/game_46_towers_of_hanoi/logic.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> _pumpGame(WidgetTester tester, {int discs = 3}) async {
  await tester.pumpWidget(MaterialApp(home: GameScreen(discs: discs)));
  await tester.pump();
}

String _pillValue(WidgetTester tester, String label) {
  final pill = tester.widget<ScorePill>(
    find.byWidgetPredicate(
      (w) => w is ScorePill && w.label.toUpperCase() == label.toUpperCase(),
    ),
  );
  return pill.value;
}

Finder _byLabelPrefix(String prefix) => find
    .byWidgetPredicate(
      (w) => w is Semantics && (w.properties.label ?? '').startsWith(prefix),
    )
    .first;

String _label(WidgetTester tester, String prefix) =>
    tester.widget<Semantics>(_byLabelPrefix(prefix)).properties.label ?? '';

/// Taps whatever carries a semantics label starting with [prefix].
Future<void> _tap(WidgetTester tester, String prefix) async {
  final semantics = tester.widget<Semantics>(_byLabelPrefix(prefix));
  semantics.properties.onTap!();
  await tester.pump();
}

/// Plays the puzzle out optimally through the UI.
Future<void> _solve(WidgetTester tester, int discs) async {
  final reference = HanoiGame(discs: discs);
  for (final move in reference.solution()) {
    await _tap(tester, 'Peg ${HanoiMove.pegName(move.from)}');
    await _tap(tester, 'Peg ${HanoiMove.pegName(move.to)}');
  }
}

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('renders the shared game shell', (tester) async {
    await _pumpGame(tester);

    expect(find.byType(GameScaffold), findsOneWidget);
  });

  testWidgets('shows moves, the optimum and best', (tester) async {
    await _pumpGame(tester);

    expect(_pillValue(tester, 'MOVES'), '0');
    expect(_pillValue(tester, 'BEST POSSIBLE'), '7');
    expect(_pillValue(tester, 'BEST'), '—');
  });

  testWidgets('stacks every disc on peg A', (tester) async {
    await _pumpGame(tester);

    expect(_label(tester, 'Peg A'), contains('discs 1, 2, 3'));
    expect(_label(tester, 'Peg B'), contains('empty'));
    expect(_label(tester, 'Peg C'), contains('empty'));
  });

  testWidgets('draws the largest disc at the bottom', (tester) async {
    // A Column lays its first child out highest while the peg stores its
    // bottom disc first, so getting this backwards renders the tower upside
    // down — which is what it did before this test existed.
    await _pumpGame(tester);

    double yOf(String disc) {
      final box =
          find
                  .descendant(
                    of: find.byType(GameBoard),
                    matching: find.text(disc),
                  )
                  .evaluate()
                  .first
                  .renderObject!
              as RenderBox;
      return box.localToGlobal(Offset.zero).dy;
    }

    expect(yOf('3'), greaterThan(yOf('2')));
    expect(yOf('2'), greaterThan(yOf('1')));
  });

  testWidgets('a tap picks a peg up and a second one moves the disc', (
    tester,
  ) async {
    await _pumpGame(tester);

    await _tap(tester, 'Peg A');
    expect(_label(tester, 'Peg A'), contains('selected'));

    await _tap(tester, 'Peg C');

    expect(_label(tester, 'Peg C'), contains('discs 1'));
    expect(_pillValue(tester, 'MOVES'), '1');
  });

  testWidgets('tapping the held peg puts it down', (tester) async {
    await _pumpGame(tester);

    await _tap(tester, 'Peg A');
    await _tap(tester, 'Peg A');

    expect(_label(tester, 'Peg A'), isNot(contains('selected')));
    expect(_pillValue(tester, 'MOVES'), '0');
  });

  testWidgets('a larger disc will not go onto a smaller one', (tester) async {
    await _pumpGame(tester);

    await _tap(tester, 'Peg A');
    await _tap(tester, 'Peg C'); // disc 1 to C
    expect(_pillValue(tester, 'MOVES'), '1');

    await _tap(tester, 'Peg A'); // hold disc 2
    await _tap(tester, 'Peg C'); // refused

    expect(_pillValue(tester, 'MOVES'), '1', reason: 'the move was illegal');
    expect(_label(tester, 'Peg C'), contains('discs 1'));
  });

  testWidgets('undo is disabled until a move is made', (tester) async {
    await _pumpGame(tester);

    final button = tester.widget<OutlinedButton>(
      find.widgetWithText(OutlinedButton, 'Undo'),
    );
    expect(button.onPressed, isNull);
  });

  testWidgets('undo takes the move back off the count', (tester) async {
    await _pumpGame(tester);

    await _tap(tester, 'Peg A');
    await _tap(tester, 'Peg C');
    expect(_pillValue(tester, 'MOVES'), '1');

    await tester.tap(find.widgetWithText(OutlinedButton, 'Undo'));
    await tester.pump();

    expect(_pillValue(tester, 'MOVES'), '0');
    expect(_label(tester, 'Peg A'), contains('discs 1, 2, 3'));
    expect(_label(tester, 'Peg C'), contains('empty'));
  });

  testWidgets('the hint names a legal move', (tester) async {
    await _pumpGame(tester);

    await tester.tap(find.widgetWithText(FilledButton, 'Hint'));
    await tester.pump();

    expect(find.textContaining('Try disc'), findsOneWidget);
  });

  testWidgets('following the hint solves the puzzle', (tester) async {
    await _pumpGame(tester);

    for (var step = 0; step < 20; step++) {
      if (find.byType(WinBanner).evaluate().isNotEmpty) break;
      await tester.tap(find.widgetWithText(FilledButton, 'Hint'));
      await tester.pump();

      final status = tester
          .widgetList<Text>(find.textContaining('Try disc'))
          .first
          .data!;
      final pegs = RegExp(r'([ABC]) → ([ABC])').firstMatch(status)!;
      await _tap(tester, 'Peg ${pegs.group(1)}');
      await _tap(tester, 'Peg ${pegs.group(2)}');
    }

    expect(find.byType(WinBanner), findsOneWidget);
    expect(_pillValue(tester, 'MOVES'), '7');
  });

  testWidgets('solving shows a banner and records the best', (tester) async {
    await _pumpGame(tester);

    await _solve(tester, 3);

    expect(find.byType(WinBanner), findsOneWidget);
    expect(find.textContaining('Perfect'), findsWidgets);
    expect(_pillValue(tester, 'BEST'), '7');
  });

  testWidgets('finishing on peg B counts as solved', (tester) async {
    // The shipped version accepted only peg C, so this was ignored.
    await _pumpGame(tester);

    // The optimal seven-move route that finishes on B rather than C.
    const route = [
      [0, 1],
      [0, 2],
      [1, 2],
      [0, 1],
      [2, 0],
      [2, 1],
      [0, 1],
    ];
    for (final step in route) {
      await _tap(tester, 'Peg ${HanoiMove.pegName(step[0])}');
      await _tap(tester, 'Peg ${HanoiMove.pegName(step[1])}');
    }

    expect(_label(tester, 'Peg B'), contains('discs 1, 2, 3'));
    expect(find.byType(WinBanner), findsOneWidget);
  });

  testWidgets('a longer solve is not called perfect', (tester) async {
    await _pumpGame(tester);

    // Waste two moves, then solve.
    await _tap(tester, 'Peg A');
    await _tap(tester, 'Peg B');
    await _tap(tester, 'Peg B');
    await _tap(tester, 'Peg A');

    await _solve(tester, 3);

    expect(find.byType(WinBanner), findsOneWidget);
    expect(_pillValue(tester, 'MOVES'), '9');
    expect(find.textContaining('Perfect'), findsNothing);
  });

  testWidgets('changing the disc count restarts and rescales', (tester) async {
    await _pumpGame(tester);

    await _tap(tester, 'Peg A');
    await _tap(tester, 'Peg C');
    expect(_pillValue(tester, 'MOVES'), '1');

    await tester.tap(find.widgetWithText(ChoiceChip, '5'));
    await tester.pump();

    expect(_pillValue(tester, 'MOVES'), '0');
    expect(_pillValue(tester, 'BEST POSSIBLE'), '31');
    expect(_label(tester, 'Peg A'), contains('discs 1, 2, 3, 4, 5'));
  });

  testWidgets('best scores are kept separately per disc count', (tester) async {
    // The shipped version shared one key, so a 7-move three-disc win became
    // a record a six-disc game could never beat — its own optimum is 63.
    SharedPreferences.setMockInitialValues({
      'game_46_bestscore_3': 7,
      'game_46_bestscore_5': 31,
    });

    await _pumpGame(tester, discs: 3);
    await tester.pump();
    expect(_pillValue(tester, 'BEST'), '7');

    await tester.tap(find.widgetWithText(ChoiceChip, '5'));
    await tester.pumpAndSettle();

    expect(
      _pillValue(tester, 'BEST'),
      '31',
      reason: 'the five-disc record, not the three-disc one',
    );
  });

  testWidgets('a disc count with no record shows a dash', (tester) async {
    SharedPreferences.setMockInitialValues({'game_46_bestscore_3': 7});

    await _pumpGame(tester, discs: 3);
    await tester.pump();
    expect(_pillValue(tester, 'BEST'), '7');

    await tester.tap(find.widgetWithText(ChoiceChip, '6'));
    await tester.pumpAndSettle();

    expect(_pillValue(tester, 'BEST'), '—');
  });

  testWidgets('a new game resets the board', (tester) async {
    await _pumpGame(tester);

    await _tap(tester, 'Peg A');
    await _tap(tester, 'Peg C');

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

    expect(_pillValue(tester, 'MOVES'), '0');
    expect(_label(tester, 'Peg A'), contains('discs 1, 2, 3'));
  });

  testWidgets('help sheet explains the stacking rule', (tester) async {
    await _pumpGame(tester);

    await tester.tap(find.byIcon(Icons.help_outline));
    await tester.pumpAndSettle();

    expect(find.textContaining('smaller'), findsWidgets);
  });

  testWidgets('shows how many moves are left at best', (tester) async {
    await _pumpGame(tester);

    expect(find.textContaining('7 moves from here'), findsOneWidget);

    await _tap(tester, 'Peg A');
    await _tap(tester, 'Peg C');

    expect(find.textContaining('6 moves from here'), findsOneWidget);
  });

  testWidgets('does not overflow on a small screen', (tester) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await _pumpGame(tester, discs: 7);

    expect(tester.takeException(), isNull);
  });

  testWidgets('does not overflow on a wide screen', (tester) async {
    tester.view.physicalSize = const Size(1024, 768);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await _pumpGame(tester, discs: 7);

    expect(tester.takeException(), isNull);
  });

  testWidgets('every peg stays reachable on a small screen', (tester) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await _pumpGame(tester, discs: 7);

    for (final peg in ['A', 'B', 'C']) {
      expect(
        find
            .byWidgetPredicate(
              (w) =>
                  w is Semantics &&
                  (w.properties.label ?? '').startsWith('Peg $peg'),
            )
            .evaluate(),
        isNotEmpty,
        reason: 'peg $peg',
      );
    }
  });

  testWidgets('survives disposal while loading the best', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: GameScreen()));
    await tester.pumpWidget(const MaterialApp(home: SizedBox()));
    await tester.pump();

    expect(tester.takeException(), isNull);
  });
}
