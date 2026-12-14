// Widget tests for the Mancala screen — verifies wiring to MancalaGame.
//
// The opponent replies on a timer so a chain of free turns is legible.
// These pass animateOpponent: false so its reply resolves in the same frame
// and a test does not have to guess how many timers to pump.
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/core/design/design.dart';
import 'package:gamez/games/game_45_mancala/game_screen.dart';
import 'package:gamez/games/game_45_mancala/logic.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> _pumpGame(
  WidgetTester tester, {
  int seed = 1,
  bool animate = false,
}) async {
  await tester.pumpWidget(
    MaterialApp(
      home: GameScreen(random: Random(seed), animateOpponent: animate),
    ),
  );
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

bool _exists(String prefix) => find
    .byWidgetPredicate(
      (w) => w is Semantics && (w.properties.label ?? '').startsWith(prefix),
    )
    .evaluate()
    .isNotEmpty;

/// Taps whatever carries a semantics label starting with [prefix].
Future<void> _tap(WidgetTester tester, String prefix) async {
  final semantics = tester.widget<Semantics>(_byLabelPrefix(prefix));
  semantics.properties.onTap!();
  await tester.pump();
}

/// The stone count read out of a pit's semantics label.
int _stones(WidgetTester tester, String prefix) {
  final label = _label(tester, prefix);
  return int.parse(RegExp(r'(\d+) stone').firstMatch(label)!.group(1)!);
}

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('renders the shared game shell', (tester) async {
    await _pumpGame(tester);

    expect(find.byType(GameScaffold), findsOneWidget);
  });

  testWidgets('shows your score, the opponent score and best', (tester) async {
    await _pumpGame(tester);

    expect(_pillValue(tester, 'YOU'), '0');
    expect(_pillValue(tester, 'OPPONENT'), '0');
    expect(_pillValue(tester, 'BEST'), '—');
  });

  testWidgets('lays out twelve pits and two stores', (tester) async {
    await _pumpGame(tester);

    for (var i = 1; i <= MancalaGame.pitsPerSide; i++) {
      expect(_exists('Your pit $i'), isTrue, reason: 'your pit $i');
      expect(_exists('Opponent pit $i'), isTrue, reason: 'opponent pit $i');
    }
    expect(_exists('Your store'), isTrue);
    expect(_exists('Opponent store'), isTrue);
  });

  testWidgets('every pit starts with four stones', (tester) async {
    await _pumpGame(tester);

    for (var i = 1; i <= MancalaGame.pitsPerSide; i++) {
      expect(_stones(tester, 'Your pit $i'), 4, reason: 'your pit $i');
      expect(_stones(tester, 'Opponent pit $i'), 4, reason: 'opponent pit $i');
    }
    expect(_stones(tester, 'Your store'), 0);
    expect(_stones(tester, 'Opponent store'), 0);
  });

  testWidgets('your pits are playable and the opponent pits are not', (
    tester,
  ) async {
    await _pumpGame(tester);

    expect(_label(tester, 'Your pit 1'), contains('playable'));
    expect(_label(tester, 'Opponent pit 1'), isNot(contains('playable')));
  });

  testWidgets('sowing empties the tapped pit and fills the next ones', (
    tester,
  ) async {
    // Pit 3 lands in the store, so south keeps the move and the board can
    // be read before the opponent sows anything back into it.
    await _pumpGame(tester);

    await _tap(tester, 'Your pit 3');

    expect(_stones(tester, 'Your pit 3'), 0);
    expect(_stones(tester, 'Your pit 4'), 5);
    expect(_stones(tester, 'Your pit 5'), 5);
    expect(_stones(tester, 'Your pit 6'), 5);
  });

  testWidgets('a reply from the opponent reaches your side of the board', (
    tester,
  ) async {
    // Sowing pit 1 passes the turn, and the opponent's answer wraps round
    // into the south pits — so the board after a tap is not simply the
    // board the tap produced.
    await _pumpGame(tester);

    await _tap(tester, 'Your pit 1');

    expect(_pillValue(tester, 'OPPONENT'), isNot('0'));
    expect(
      _stones(tester, 'Your pit 1'),
      greaterThan(0),
      reason: 'the opponent sowed back into the pit that was emptied',
    );
  });

  testWidgets('landing in your store gives a free turn', (tester) async {
    // Pit 3 holds four stones, reaching pits 4, 5, 6 and the store.
    await _pumpGame(tester);

    await _tap(tester, 'Your pit 3');

    expect(_stones(tester, 'Your store'), 1);
    expect(find.textContaining('Free turn'), findsOneWidget);
    expect(
      _label(tester, 'Your pit 1'),
      contains('playable'),
      reason: 'it is still your move',
    );
  });

  testWidgets('a move that does not reach the store passes the turn', (
    tester,
  ) async {
    await _pumpGame(tester);

    await _tap(tester, 'Your pit 1');

    // The opponent replies in the same frame, so the turn is back with you
    // and its store has stones.
    expect(_pillValue(tester, 'OPPONENT'), isNot('0'));
  });

  testWidgets('an opponent pit cannot be tapped', (tester) async {
    await _pumpGame(tester);

    final before = _stones(tester, 'Opponent pit 1');
    final semantics = tester.widget<Semantics>(
      _byLabelPrefix('Opponent pit 1'),
    );

    expect(semantics.properties.onTap, isNull);
    expect(_stones(tester, 'Opponent pit 1'), before);
  });

  testWidgets('an empty pit is not playable', (tester) async {
    await _pumpGame(tester);

    await _tap(tester, 'Your pit 3');
    expect(_stones(tester, 'Your pit 3'), 0);

    expect(_label(tester, 'Your pit 3'), isNot(contains('playable')));
  });

  testWidgets('the score pill tracks your store', (tester) async {
    await _pumpGame(tester);

    await _tap(tester, 'Your pit 3');

    expect(_pillValue(tester, 'YOU'), '1');
    expect(_stones(tester, 'Your store'), 1);
  });

  testWidgets('a new game resets the board', (tester) async {
    await _pumpGame(tester);

    await _tap(tester, 'Your pit 3');
    expect(_stones(tester, 'Your pit 3'), 0);
    expect(_pillValue(tester, 'YOU'), '1');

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

    expect(_stones(tester, 'Your pit 1'), 4);
    expect(_pillValue(tester, 'YOU'), '0');
    expect(_pillValue(tester, 'OPPONENT'), '0');
  });

  testWidgets('difficulty can be changed', (tester) async {
    await _pumpGame(tester);

    await tester.tap(find.byIcon(Icons.tune));
    await tester.pumpAndSettle();

    expect(find.text('Easy'), findsOneWidget);
    expect(find.text('Hard'), findsOneWidget);

    await tester.tap(find.text('Hard'));
    await tester.pumpAndSettle();

    // The board still plays after the change.
    await _tap(tester, 'Your pit 3');
    expect(_stones(tester, 'Your store'), 1);
  });

  testWidgets('help sheet explains the free turn', (tester) async {
    await _pumpGame(tester);

    await tester.tap(find.byIcon(Icons.help_outline));
    await tester.pumpAndSettle();

    expect(find.textContaining('play again'), findsWidgets);
  });

  testWidgets('loads the persisted best', (tester) async {
    SharedPreferences.setMockInitialValues({'game_45_bestscore': 31});

    await _pumpGame(tester);
    await tester.pump();

    expect(_pillValue(tester, 'BEST'), '31');
  });

  testWidgets('a finished game shows a banner', (tester) async {
    await _pumpGame(tester, seed: 3);

    // Play until someone runs out. Each tap is followed by the opponent's
    // whole reply because animateOpponent is false.
    for (var step = 0; step < 200; step++) {
      if (find.byType(WinBanner).evaluate().isNotEmpty) break;
      var played = false;
      for (var pit = 1; pit <= MancalaGame.pitsPerSide; pit++) {
        if (!_label(tester, 'Your pit $pit').contains('playable')) continue;
        await _tap(tester, 'Your pit $pit');
        played = true;
        break;
      }
      if (!played) break;
    }

    expect(find.byType(WinBanner), findsOneWidget);
    final total =
        _stones(tester, 'Your store') + _stones(tester, 'Opponent store');
    expect(
      total,
      MancalaGame.totalStones,
      reason: 'every stone should end in a store',
    );
  });

  testWidgets('the opponent replies on a timer when animated', (tester) async {
    await _pumpGame(tester, animate: true);

    await _tap(tester, 'Your pit 1');

    expect(find.textContaining('thinking'), findsOneWidget);

    // Each opponent move schedules the next from inside its own timer
    // callback, which pumpAndSettle does not reliably drain — so the clock
    // is advanced explicitly until the reply is over.
    for (var i = 0; i < 20; i++) {
      if (find.textContaining('thinking').evaluate().isEmpty) break;
      await tester.pump(Motion.slow);
    }

    expect(find.textContaining('thinking'), findsNothing);
    expect(_pillValue(tester, 'OPPONENT'), isNot('0'));
  });

  testWidgets('taps are ignored while the opponent is thinking', (
    tester,
  ) async {
    await _pumpGame(tester, animate: true);

    await _tap(tester, 'Your pit 1');
    expect(find.textContaining('thinking'), findsOneWidget);

    // No pit should offer an action mid-reply.
    expect(_label(tester, 'Your pit 2'), isNot(contains('playable')));

    for (var i = 0; i < 20; i++) {
      if (find.textContaining('thinking').evaluate().isEmpty) break;
      await tester.pump(Motion.slow);
    }
  });

  testWidgets('does not overflow on a small screen', (tester) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await _pumpGame(tester);

    expect(tester.takeException(), isNull);
  });

  testWidgets('does not overflow on a wide screen', (tester) async {
    tester.view.physicalSize = const Size(1024, 768);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await _pumpGame(tester);

    expect(tester.takeException(), isNull);
  });

  testWidgets('every pit stays reachable on a small screen', (tester) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await _pumpGame(tester);

    for (var i = 1; i <= MancalaGame.pitsPerSide; i++) {
      expect(_exists('Your pit $i'), isTrue, reason: 'your pit $i');
    }
    expect(_exists('Your store'), isTrue);
  });

  testWidgets('survives disposal while the opponent is pending', (
    tester,
  ) async {
    await _pumpGame(tester, animate: true);

    await _tap(tester, 'Your pit 1');
    expect(find.textContaining('thinking'), findsOneWidget);

    // The pending timer must not fire into a disposed State.
    await tester.pumpWidget(const MaterialApp(home: SizedBox()));
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
  });

  testWidgets('survives disposal while loading the best', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: GameScreen()));
    await tester.pumpWidget(const MaterialApp(home: SizedBox()));
    await tester.pump();

    expect(tester.takeException(), isNull);
  });
}
