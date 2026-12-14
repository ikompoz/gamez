// Widget tests for the FreeCell screen — verifies wiring to FreeCellGame.
//
// The tableau is a Stack of overlapping cards, so these drive piles
// through their semantic action rather than by tapping coordinates.
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/core/design/design.dart';
import 'package:gamez/games/game_43_freecell/game_screen.dart';
import 'package:gamez/games/game_43_freecell/logic.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> _pumpGame(WidgetTester tester, {int seed = 1}) async {
  await tester.pumpWidget(MaterialApp(home: GameScreen(random: Random(seed))));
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

/// Every semantics label on the board.
List<String> _labels() => find
    .byWidgetPredicate((w) => w is Semantics && w.properties.label != null)
    .evaluate()
    .map((e) => (e.widget as Semantics).properties.label!)
    .toList();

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

/// The last card of a column, by its rendered label.
String _columnTop(int column) {
  final cards = _labels()
      .where((l) => l.startsWith('Column $column card '))
      .toList();
  return cards.isEmpty ? '' : cards.last;
}

/// A column whose top card cannot go straight home.
///
/// Auto-play sends safe cards up after every move, so a test that grabs
/// an ace measures auto-play rather than the move it meant to make.
int _ordinaryColumn(int seed) {
  final reference = FreeCellGame(random: Random(seed));
  for (var i = 0; i < FreeCellGame.columnCount; i++) {
    if (!reference.canPlaceOnFoundation(reference.column(i).last)) {
      return i + 1;
    }
  }
  return 1;
}

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('renders the shared game shell', (tester) async {
    await _pumpGame(tester);

    expect(find.byType(GameScaffold), findsOneWidget);
  });

  testWidgets('shows home, moves and best pills', (tester) async {
    await _pumpGame(tester);

    expect(_pillValue(tester, 'MOVES'), '0');
    expect(_pillValue(tester, 'BEST'), '—');
  });

  testWidgets('deals all 52 cards across eight columns', (tester) async {
    await _pumpGame(tester);

    var total = 0;
    for (var col = 1; col <= FreeCellGame.columnCount; col++) {
      final cards = _labels()
          .where((l) => l.startsWith('Column $col card '))
          .length;
      expect(cards, greaterThan(0), reason: 'column $col');
      total += cards;
    }

    expect(total, 52);
  });

  testWidgets('starts with four empty free cells', (tester) async {
    await _pumpGame(tester);

    for (var i = 1; i <= FreeCellGame.cellCount; i++) {
      expect(_label(tester, 'Free cell $i'), contains('empty'));
    }
  });

  testWidgets('all four foundations start empty', (tester) async {
    await _pumpGame(tester);

    for (final suit in Suit.values) {
      expect(_label(tester, 'Foundation ${suit.name}'), contains('empty'));
    }
  });

  testWidgets('shows how many cards can move at once', (tester) async {
    // The rule the shipped version did not have: it moved exactly one
    // card whatever the board looked like.
    await _pumpGame(tester);

    expect(find.textContaining('Can move 5 cards'), findsOneWidget);
  });

  testWidgets('tapping a column selects its run', (tester) async {
    await _pumpGame(tester);

    await _tap(tester, 'Column 1 card 1');

    expect(_columnTop(1), contains('selected'));
  });

  testWidgets('tapping the held column puts it down', (tester) async {
    await _pumpGame(tester);

    await _tap(tester, 'Column 1 card 1');
    await _tap(tester, 'Column 1 card 1');

    expect(_columnTop(1), isNot(contains('selected')));
  });

  testWidgets('a card moves into a free cell', (tester) async {
    await _pumpGame(tester);
    final col = _ordinaryColumn(1);

    final card = _columnTop(col).split(', ')[1];

    await _tap(tester, 'Column $col card 1');
    await _tap(tester, 'Free cell 1');

    expect(_label(tester, 'Free cell 1'), contains(card));
    expect(_pillValue(tester, 'MOVES'), '1');
  });

  testWidgets('a card comes back out of a free cell', (tester) async {
    await _pumpGame(tester);
    final col = _ordinaryColumn(1);

    await _tap(tester, 'Column $col card 1');
    await _tap(tester, 'Free cell 1');

    expect(_label(tester, 'Free cell 1'), isNot(contains('empty')));

    // A card in a cell can be picked up again. It usually cannot go back
    // to the column it came from — the card beneath it is what it was
    // sitting on, not something it stacks onto — so this checks the
    // pickup, and the logic tests cover a landing it can actually make.
    await _tap(tester, 'Free cell 1');

    expect(_label(tester, 'Free cell 1'), contains('selected'));
  });

  testWidgets('the move limit drops as cells fill', (tester) async {
    await _pumpGame(tester);

    expect(find.textContaining('Can move 5 cards'), findsOneWidget);

    final col = _ordinaryColumn(1);
    await _tap(tester, 'Column $col card 1');
    await _tap(tester, 'Free cell 1');

    expect(find.textContaining('Can move 4 cards'), findsOneWidget);
  });

  testWidgets('an illegal move does not count', (tester) async {
    await _pumpGame(tester);

    // Fill a cell, then try to put another card in the same one.
    final col = _ordinaryColumn(1);
    await _tap(tester, 'Column $col card 1');
    await _tap(tester, 'Free cell 1');
    final after = _pillValue(tester, 'MOVES');

    final other = col == 1 ? 2 : 1;
    await _tap(tester, 'Column $other card 1');
    await _tap(tester, 'Free cell 1');

    expect(
      _pillValue(tester, 'MOVES'),
      after,
      reason: 'the cell was already taken',
    );
  });

  testWidgets('aces go home by themselves without counting as moves', (
    tester,
  ) async {
    // Auto-play sends only cards that can never be needed again. Seed 1
    // deals an ace on top of a column, so it goes up after the first
    // move — but the player did not make that move, so it must not be
    // counted.
    final reference = FreeCellGame(random: Random(1));
    final aceOnTop = [
      for (var i = 0; i < FreeCellGame.columnCount; i++)
        if (reference.column(i).last.rank == 0) i,
    ];
    expect(aceOnTop, isNotEmpty, reason: 'seed 1 should deal a top ace');

    await _pumpGame(tester);
    final col = _ordinaryColumn(1);

    await _tap(tester, 'Column $col card 1');
    await _tap(tester, 'Free cell 1');

    expect(int.parse(_pillValue(tester, 'HOME')), greaterThan(0));
    expect(
      _pillValue(tester, 'MOVES'),
      '1',
      reason: 'only the player move counts',
    );
  });

  testWidgets('a new deal resets the board', (tester) async {
    await _pumpGame(tester);

    final col = _ordinaryColumn(1);
    await _tap(tester, 'Column $col card 1');
    await _tap(tester, 'Free cell 1');
    expect(_pillValue(tester, 'MOVES'), '1');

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
    expect(_label(tester, 'Free cell 1'), contains('empty'));
  });

  testWidgets('help sheet explains the move limit', (tester) async {
    await _pumpGame(tester);

    await tester.tap(find.byIcon(Icons.help_outline));
    await tester.pumpAndSettle();

    expect(find.textContaining('free cells'), findsWidgets);
  });

  testWidgets('loads the persisted best', (tester) async {
    SharedPreferences.setMockInitialValues({'game_43_bestscore': 90});

    await _pumpGame(tester);
    await tester.pump();

    expect(_pillValue(tester, 'BEST'), '90');
  });

  testWidgets('every column stays addressable', (tester) async {
    await _pumpGame(tester);

    for (var col = 1; col <= FreeCellGame.columnCount; col++) {
      expect(_exists('Column $col card 1'), isTrue, reason: 'column $col');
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

  testWidgets('survives disposal while loading the best', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: GameScreen()));
    await tester.pumpWidget(const MaterialApp(home: SizedBox()));
    await tester.pump();

    expect(tester.takeException(), isNull);
  });
}
