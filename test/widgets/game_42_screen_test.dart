// Widget tests for the Klondike Solitaire screen — verifies wiring to
// SolitaireGame.
//
// The board is a Stack of overlapping cards, so these drive piles through
// their semantic action rather than by tapping coordinates.
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/core/design/design.dart';
import 'package:gamez/games/game_42_solitaire/game_screen.dart';
import 'package:gamez/games/game_42_solitaire/logic.dart';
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

/// Every semantics label on the board, in tree order.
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

/// Taps whatever carries a semantics label starting with [prefix].
Future<void> _tapLabel(WidgetTester tester, String prefix) async {
  final semantics = tester.widget<Semantics>(_byLabelPrefix(prefix));
  semantics.properties.onTap!();
  await tester.pump();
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

    expect(_pillValue(tester, 'HOME'), '0');
    expect(_pillValue(tester, 'MOVES'), '0');
    expect(_pillValue(tester, 'BEST'), '—');
  });

  testWidgets('deals seven columns with one card face up each', (tester) async {
    await _pumpGame(tester);

    for (var col = 1; col <= 7; col++) {
      final faceUp = _labels()
          .where(
            (l) =>
                l.startsWith('Column $col card ') && !l.contains('face down'),
          )
          .toList();

      expect(faceUp, hasLength(1), reason: 'column $col');
    }
  });

  testWidgets('deals 24 cards to the stock', (tester) async {
    await _pumpGame(tester);

    expect(_label(tester, 'Stock'), contains('24 cards'));
    expect(_label(tester, 'Waste'), contains('empty'));
  });

  testWidgets('all four foundations start empty', (tester) async {
    await _pumpGame(tester);

    for (final suit in Suit.values) {
      expect(_label(tester, 'Foundation ${suit.name}'), contains('empty'));
    }
  });

  testWidgets('tapping the stock turns a card onto the waste', (tester) async {
    await _pumpGame(tester);

    await _tapLabel(tester, 'Stock');

    expect(_label(tester, 'Stock'), contains('23 cards'));
    expect(_label(tester, 'Waste'), isNot(contains('empty')));
    expect(_pillValue(tester, 'MOVES'), '1');
  });

  testWidgets('the stock recycles once exhausted', (tester) async {
    await _pumpGame(tester);

    for (var i = 0; i < 24; i++) {
      await _tapLabel(tester, 'Stock');
    }
    expect(_label(tester, 'Stock'), contains('empty'));

    await _tapLabel(tester, 'Stock');

    expect(_label(tester, 'Stock'), contains('24 cards'));
    expect(_label(tester, 'Waste'), contains('empty'));
  });

  testWidgets('tapping a face-up card selects it', (tester) async {
    await _pumpGame(tester);

    // The single card in column 1 is face up.
    await _tapLabel(tester, 'Column 1 card 1');

    expect(_label(tester, 'Column 1 card 1'), contains('selected'));
  });

  testWidgets('tapping the selected card puts it down', (tester) async {
    await _pumpGame(tester);

    await _tapLabel(tester, 'Column 1 card 1');
    await _tapLabel(tester, 'Column 1 card 1');

    expect(_label(tester, 'Column 1 card 1'), isNot(contains('selected')));
  });

  testWidgets('a face-down card cannot be selected or revealed', (
    tester,
  ) async {
    // The shipped version turned a face-down card up when tapped, which
    // let the player reveal a column for free.
    await _pumpGame(tester);

    final before = _label(tester, 'Column 7 card 1');
    expect(before, contains('face down'));

    await _tapLabel(tester, 'Column 7 card 1');

    expect(_label(tester, 'Column 7 card 1'), contains('face down'));
    expect(_label(tester, 'Column 7 card 1'), isNot(contains('selected')));
  });

  testWidgets('a legal move relocates the card', (tester) async {
    await _pumpGame(tester);

    // Find any column whose face-up card can go onto another column, by
    // asking a reference game built from the same seed.
    final reference = SolitaireGame(random: Random(1));

    int? from;
    int? to;
    for (var src = 0; src < 7 && from == null; src++) {
      final column = reference.column(src);
      if (column.isEmpty) continue;

      reference.select(PileRef(PileKind.tableau, src));
      for (var dst = 0; dst < 7; dst++) {
        if (dst == src) continue;
        if (reference.canDropOn(PileRef(PileKind.tableau, dst))) {
          from = src;
          to = dst;
          break;
        }
      }
      reference.clearSelection();
    }

    expect(from, isNotNull, reason: 'this deal should offer a tableau move');
    expect(to, isNotNull);

    final source = from!;
    final target = to!;
    final topIndex = reference.column(source).length;

    final movingLabel = _label(tester, 'Column ${source + 1} card $topIndex');
    final card = movingLabel.split(', ')[1];

    await _tapLabel(tester, 'Column ${source + 1} card $topIndex');
    await _tapLabel(tester, 'Column ${target + 1} card 1');

    // The card now sits at the bottom of the destination column.
    final destination = _labels()
        .where((l) => l.startsWith('Column ${target + 1} card '))
        .toList();

    expect(destination.last, contains(card));
    expect(_pillValue(tester, 'MOVES'), '1');
  });

  testWidgets('an illegal move does not count', (tester) async {
    await _pumpGame(tester);

    // Select a card, then tap a foundation it cannot go to.
    await _tapLabel(tester, 'Column 1 card 1');
    final label = _label(tester, 'Column 1 card 1');

    // Only an ace can start a foundation, so pick a non-ace column.
    if (label.contains('A of')) return;

    await _tapLabel(tester, 'Foundation spades');

    expect(_pillValue(tester, 'MOVES'), '0');
    expect(_pillValue(tester, 'HOME'), '0');
  });

  testWidgets('finish is hidden until every card is face up', (tester) async {
    await _pumpGame(tester);

    expect(find.byIcon(Icons.fast_forward), findsNothing);
  });

  testWidgets('a new deal resets the board', (tester) async {
    await _pumpGame(tester);

    await _tapLabel(tester, 'Stock');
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
    expect(_label(tester, 'Stock'), contains('24 cards'));
  });

  testWidgets('help sheet explains the tableau rule', (tester) async {
    await _pumpGame(tester);

    await tester.tap(find.byIcon(Icons.help_outline));
    await tester.pumpAndSettle();

    expect(find.textContaining('alternating'), findsWidgets);
  });

  testWidgets('loads the persisted best', (tester) async {
    SharedPreferences.setMockInitialValues({'game_42_bestscore': 120});

    await _pumpGame(tester);
    await tester.pump();

    expect(_pillValue(tester, 'BEST'), '120');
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

  testWidgets('draw three can be chosen, with its own best', (tester) async {
    SharedPreferences.setMockInitialValues({
      'game_42_bestscore': 120,
      'game_42_bestscore_draw3': 200,
    });
    await tester.pumpWidget(MaterialApp(home: GameScreen(random: Random(1))));
    await tester.pump();
    await tester.pump();

    await tester.tap(find.byTooltip('Draw'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Draw three — harder'));
    await tester.pumpAndSettle();

    expect(find.text('200'), findsWidgets);
    expect(
      tester
          .widget<PopupMenuButton<int>>(find.byType(PopupMenuButton<int>))
          .initialValue,
      3,
    );
  });
}
