// Widget tests for the Memory Match screen — verifies wiring to MemoryGame.
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/core/design/design.dart';
import 'package:gamez/games/game_17_memory_match/game_screen.dart';
import 'package:gamez/games/game_17_memory_match/logic.dart';
import 'package:shared_preferences/shared_preferences.dart';

const int _seed = 5;

/// The deal the screen will produce, computed up front so tests can target
/// a real pair instead of guessing.
List<int> get _deal =>
    MemoryGame(random: Random(_seed)).cards.map((c) => c.symbol).toList();

/// The two card indices holding symbol 0.
(int, int) get _firstPair {
  final deal = _deal;
  final matches = [
    for (var i = 0; i < deal.length; i++)
      if (deal[i] == deal[0]) i,
  ];
  return (matches[0], matches[1]);
}

/// Two card indices holding different symbols.
(int, int) get _mismatch {
  final deal = _deal;
  return (0, deal.indexWhere((s) => s != deal[0]));
}

Future<void> _pumpGame(WidgetTester tester) async {
  await tester.pumpWidget(MaterialApp(home: GameScreen(random: Random(_seed))));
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

/// Taps the card at [index] via its semantic label.
Future<void> _tapCard(WidgetTester tester, int index) async {
  await tester.tap(
    find
        .byWidgetPredicate(
          (w) =>
              w is Semantics &&
              (w.properties.label ?? '').startsWith('Card ${index + 1},'),
        )
        .first,
  );
  await tester.pump();
}

/// True when the card at [index] currently reads as face down.
bool _isFaceDown(WidgetTester tester, int index) {
  return find
      .byWidgetPredicate(
        (w) =>
            w is Semantics &&
            (w.properties.label ?? '').startsWith(
              'Card ${index + 1}, face down',
            ),
      )
      .evaluate()
      .isNotEmpty;
}

/// Plays every pair, leaving the board won.
Future<void> _solve(WidgetTester tester) async {
  final deal = _deal;
  final pairs = <int, List<int>>{};
  for (var i = 0; i < deal.length; i++) {
    pairs.putIfAbsent(deal[i], () => []).add(i);
  }

  for (final indices in pairs.values) {
    await _tapCard(tester, indices[0]);
    await _tapCard(tester, indices[1]);
    await tester.pump(const Duration(milliseconds: 50));
  }
}

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('renders the shared game shell', (tester) async {
    await _pumpGame(tester);

    expect(find.byType(GameScaffold), findsOneWidget);
    expect(find.byType(GameBoard), findsOneWidget);
  });

  testWidgets('shows moves, time, pairs and best pills', (tester) async {
    await _pumpGame(tester);

    expect(_pillValue(tester, 'MOVES'), '0');
    expect(_pillValue(tester, 'TIME'), '0:00');
    expect(_pillValue(tester, 'PAIRS'), '0/8');
    expect(_pillValue(tester, 'BEST'), '—');
  });

  testWidgets('deals every card face down', (tester) async {
    await _pumpGame(tester);

    for (var i = 0; i < MemoryLevel.easy.cardCount; i++) {
      expect(_isFaceDown(tester, i), isTrue, reason: 'card $i');
    }
  });

  testWidgets('tapping a card turns it face up', (tester) async {
    await _pumpGame(tester);

    await _tapCard(tester, 0);

    expect(_isFaceDown(tester, 0), isFalse);
    expect(
      _pillValue(tester, 'MOVES'),
      '0',
      reason: 'one card is not yet a move',
    );
  });

  testWidgets('a matching pair stays up and scores', (tester) async {
    await _pumpGame(tester);
    final (a, b) = _firstPair;

    await _tapCard(tester, a);
    await _tapCard(tester, b);

    expect(_pillValue(tester, 'PAIRS'), '1/8');
    expect(_pillValue(tester, 'MOVES'), '1');

    // Still up after the mismatch delay would have elapsed.
    await tester.pump(const Duration(milliseconds: 1000));
    expect(_isFaceDown(tester, a), isFalse);
    expect(_isFaceDown(tester, b), isFalse);
  });

  testWidgets('a mismatched pair turns back over', (tester) async {
    await _pumpGame(tester);
    final (a, b) = _mismatch;

    await _tapCard(tester, a);
    await _tapCard(tester, b);

    expect(_isFaceDown(tester, a), isFalse, reason: 'shown briefly');
    expect(_pillValue(tester, 'MOVES'), '1');

    await tester.pump(const Duration(milliseconds: 1000));

    expect(_isFaceDown(tester, a), isTrue);
    expect(_isFaceDown(tester, b), isTrue);
    expect(_pillValue(tester, 'PAIRS'), '0/8');
  });

  testWidgets('a third card is refused while two are showing', (tester) async {
    await _pumpGame(tester);
    final (a, b) = _mismatch;
    final third = List.generate(
      16,
      (i) => i,
    ).firstWhere((i) => i != a && i != b);

    await _tapCard(tester, a);
    await _tapCard(tester, b);
    await _tapCard(tester, third);

    expect(_isFaceDown(tester, third), isTrue);

    await tester.pump(const Duration(milliseconds: 1000));
  });

  testWidgets('the board is not ticking before the first flip', (tester) async {
    // Staring at the board is free. Note that a real Stopwatch reads
    // wall-clock time, so pumping fake durations cannot prove the clock
    // *advances* — only that no ticker was scheduled. The elapsed-time
    // arithmetic itself is covered by ScorePill.formatDuration's tests.
    await _pumpGame(tester);

    await tester.pump(const Duration(seconds: 3));

    expect(_pillValue(tester, 'TIME'), '0:00');
  });

  testWidgets('flipping a card starts the clock', (tester) async {
    await _pumpGame(tester);

    await _tapCard(tester, 0);

    // Stopwatch reads the wall clock, so real time must pass; the pump then
    // lets the periodic ticker rebuild with the new elapsed value.
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 1100)),
    );
    await tester.pump(const Duration(seconds: 1));

    expect(_pillValue(tester, 'TIME'), '0:01');
  });

  testWidgets('matching every pair wins', (tester) async {
    await _pumpGame(tester);

    await _solve(tester);

    expect(find.byType(WinBanner), findsOneWidget);
    expect(_pillValue(tester, 'PAIRS'), '8/8');
    expect(find.textContaining('All pairs found'), findsOneWidget);
  });

  testWidgets('winning records a best move count', (tester) async {
    await _pumpGame(tester);

    await _solve(tester);

    expect(_pillValue(tester, 'BEST'), '8');
  });

  testWidgets('the clock stops once won', (tester) async {
    await _pumpGame(tester);
    await _solve(tester);

    final atWin = _pillValue(tester, 'TIME');

    // Real time passes; a running clock would show it.
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 1100)),
    );
    await tester.pump(const Duration(seconds: 1));

    expect(_pillValue(tester, 'TIME'), atWin);
  });

  testWidgets('a new deal resets the board', (tester) async {
    await _pumpGame(tester);
    await _solve(tester);

    await tester.tap(find.text('New Deal'));
    await tester.pump();

    expect(find.byType(WinBanner), findsNothing);
    expect(_pillValue(tester, 'MOVES'), '0');
    expect(_pillValue(tester, 'PAIRS'), '0/8');
    expect(_pillValue(tester, 'TIME'), '0:00');
  });

  testWidgets('the size menu switches board', (tester) async {
    await _pumpGame(tester);

    await tester.tap(find.byIcon(Icons.tune));
    await tester.pumpAndSettle();
    await tester.tap(find.textContaining('Hard').last);
    await tester.pumpAndSettle();

    // Hard is 5x6 = 30 cards = 15 pairs.
    expect(_pillValue(tester, 'PAIRS'), '0/15');
  });

  testWidgets('help sheet explains the rules', (tester) async {
    await _pumpGame(tester);

    await tester.tap(find.byIcon(Icons.help_outline));
    await tester.pumpAndSettle();

    expect(find.textContaining('matching pair'), findsWidgets);
  });

  testWidgets('loads the persisted bests', (tester) async {
    SharedPreferences.setMockInitialValues({
      'game_17_bestscore': 11,
      'game_17_besttime': 95,
    });

    await _pumpGame(tester);
    await tester.pump();

    expect(_pillValue(tester, 'BEST'), '11');
    expect(find.textContaining('1:35'), findsOneWidget);
  });

  testWidgets('does not overflow on a small screen', (tester) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await _pumpGame(tester);
    await tester.tap(find.byIcon(Icons.tune));
    await tester.pumpAndSettle();
    await tester.tap(find.textContaining('Hard').last);
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
  });

  testWidgets('survives disposal with a peek pending', (tester) async {
    await _pumpGame(tester);
    final (a, b) = _mismatch;

    await _tapCard(tester, a);
    await _tapCard(tester, b);
    await tester.pumpWidget(const MaterialApp(home: SizedBox()));
    await tester.pump(const Duration(milliseconds: 1000));

    expect(tester.takeException(), isNull);
  });

  testWidgets('survives disposal while loading the best', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: GameScreen()));
    await tester.pumpWidget(const MaterialApp(home: SizedBox()));
    await tester.pump();

    expect(tester.takeException(), isNull);
  });
}
