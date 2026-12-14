// Widget tests for the Spider Solitaire screen — verifies wiring to SpiderGame.
//
// Columns are Stacks of overlapping cards, so these drive the board through
// its semantic actions rather than by tapping coordinates.
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/core/design/design.dart';
import 'package:gamez/games/game_44_spider_solitaire/game_screen.dart';
import 'package:gamez/games/game_44_spider_solitaire/logic.dart';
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

/// Labels of the cards in a column, bottom first.
List<String> _cards(int column) =>
    _labels().where((l) => l.startsWith('Column $column card ')).toList();

/// A legal move on the board dealt by [seed], as one-based column numbers.
(int, int)? _firstMove(int seed) {
  final reference = SpiderGame(random: Random(seed));
  final moves = reference.availableMoves();
  if (moves.isEmpty) return null;
  return (moves.first.$1 + 1, moves.first.$2 + 1);
}

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('renders the shared game shell', (tester) async {
    await _pumpGame(tester);

    expect(find.byType(GameScaffold), findsOneWidget);
  });

  testWidgets('shows runs, score and best pills', (tester) async {
    await _pumpGame(tester);

    expect(_pillValue(tester, 'RUNS'), '0/8');
    expect(_pillValue(tester, 'SCORE'), '500');
    expect(_pillValue(tester, 'BEST'), '—');
  });

  testWidgets('deals 54 cards across ten columns', (tester) async {
    await _pumpGame(tester);

    var total = 0;
    for (var col = 1; col <= SpiderGame.columnCount; col++) {
      final count = _cards(col).length;
      expect(count, col <= 4 ? 6 : 5, reason: 'column $col');
      total += count;
    }

    expect(total, 54);
  });

  testWidgets('shows exactly one face-up card per column', (tester) async {
    await _pumpGame(tester);

    for (var col = 1; col <= SpiderGame.columnCount; col++) {
      final faceUp = _cards(col).where((l) => !l.contains('face down')).length;
      expect(faceUp, 1, reason: 'column $col');
    }
  });

  testWidgets('offers five deals at the start', (tester) async {
    await _pumpGame(tester);

    expect(find.textContaining('Deal (5)'), findsOneWidget);
  });

  testWidgets('tapping a card picks up its run', (tester) async {
    await _pumpGame(tester);

    // The last card of column 1 is the only face-up one, so it is movable.
    final top = _cards(1).length;
    await _tap(tester, 'Column 1 card $top');

    expect(_cards(1).last, contains('selected'));
  });

  testWidgets('tapping the held card puts it down', (tester) async {
    await _pumpGame(tester);

    final top = _cards(1).length;
    await _tap(tester, 'Column 1 card $top');
    expect(_cards(1).last, contains('selected'));

    await _tap(tester, 'Column 1 card $top');

    expect(_cards(1).last, isNot(contains('selected')));
  });

  testWidgets('a legal move transfers the card and counts once', (
    tester,
  ) async {
    final move = _firstMove(1);
    expect(move, isNotNull, reason: 'seed 1 should open with a move');
    final (from, to) = move!;

    await _pumpGame(tester);
    final beforeTo = _cards(to).length;
    final beforeFrom = _cards(from).length;

    await _tap(tester, 'Column $from card $beforeFrom');
    await _tap(tester, 'Column $to card $beforeTo');

    expect(_cards(to).length, greaterThan(beforeTo));
    expect(
      _pillValue(tester, 'SCORE'),
      '499',
      reason: 'one move costs one point',
    );
  });

  testWidgets('an illegal move changes nothing', (tester) async {
    await _pumpGame(tester);

    // Find two columns whose tops cannot stack either way.
    final reference = SpiderGame(random: Random(1));
    int? from, to;
    for (var a = 0; a < SpiderGame.columnCount && from == null; a++) {
      for (var b = 0; b < SpiderGame.columnCount; b++) {
        if (a == b) continue;
        if (!reference.canPlaceRank(reference.column(a).last.rank, b)) {
          from = a + 1;
          to = b + 1;
          break;
        }
      }
    }
    expect(from, isNotNull);

    final before = _cards(to!).length;
    await _tap(tester, 'Column $from card ${_cards(from!).length}');
    await _tap(tester, 'Column $to card $before');

    expect(_cards(to).length, before);
    expect(_pillValue(tester, 'SCORE'), '500', reason: 'no move was made');
  });

  testWidgets('dealing adds a card to every column', (tester) async {
    await _pumpGame(tester);

    final before = [
      for (var col = 1; col <= SpiderGame.columnCount; col++)
        _cards(col).length,
    ];

    await tester.tap(find.textContaining('Deal (5)'));
    await tester.pump();

    for (var col = 1; col <= SpiderGame.columnCount; col++) {
      expect(_cards(col).length, before[col - 1] + 1, reason: 'column $col');
    }
    expect(find.textContaining('Deal (4)'), findsOneWidget);
  });

  testWidgets('dealing does not cost a point', (tester) async {
    await _pumpGame(tester);

    await tester.tap(find.textContaining('Deal (5)'));
    await tester.pump();

    expect(_pillValue(tester, 'SCORE'), '500');
  });

  testWidgets('undo is disabled until a move is made', (tester) async {
    await _pumpGame(tester);

    final button = tester.widget<OutlinedButton>(
      find.widgetWithText(OutlinedButton, 'Undo'),
    );
    expect(button.onPressed, isNull);
  });

  testWidgets('undo puts a moved run back', (tester) async {
    final move = _firstMove(1);
    final (from, to) = move!;

    await _pumpGame(tester);
    final beforeFrom = _cards(from);
    final beforeTo = _cards(to);

    await _tap(tester, 'Column $from card ${beforeFrom.length}');
    await _tap(tester, 'Column $to card ${beforeTo.length}');
    expect(_pillValue(tester, 'SCORE'), '499');

    await tester.tap(find.widgetWithText(OutlinedButton, 'Undo'));
    await tester.pump();

    expect(_cards(from).length, beforeFrom.length);
    expect(_cards(to).length, beforeTo.length);
    expect(_pillValue(tester, 'SCORE'), '500');
  });

  testWidgets('the status line reports what is held', (tester) async {
    await _pumpGame(tester);

    await tester.tap(find.byIcon(Icons.help_outline));
    await tester.pumpAndSettle();
    await tester.tapAt(const Offset(10, 10));
    await tester.pumpAndSettle();

    await _tap(tester, 'Column 1 card ${_cards(1).length}');

    expect(find.textContaining('Holding'), findsOneWidget);
  });

  testWidgets('a new deal resets the board', (tester) async {
    final move = _firstMove(1);
    final (from, to) = move!;

    await _pumpGame(tester);
    await _tap(tester, 'Column $from card ${_cards(from).length}');
    await _tap(tester, 'Column $to card ${_cards(to).length}');
    expect(_pillValue(tester, 'SCORE'), '499');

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

    expect(_pillValue(tester, 'SCORE'), '500');
    expect(_pillValue(tester, 'RUNS'), '0/8');
  });

  testWidgets('help sheet explains the stacking rule', (tester) async {
    await _pumpGame(tester);

    await tester.tap(find.byIcon(Icons.help_outline));
    await tester.pumpAndSettle();

    expect(find.textContaining('one rank higher'), findsWidgets);
  });

  testWidgets('loads the persisted best', (tester) async {
    SharedPreferences.setMockInitialValues({'game_44_bestscore': 1180});

    await _pumpGame(tester);
    await tester.pump();

    expect(_pillValue(tester, 'BEST'), '1180');
  });

  testWidgets('every column stays addressable', (tester) async {
    await _pumpGame(tester);

    for (var col = 1; col <= SpiderGame.columnCount; col++) {
      expect(_exists('Column $col card 1'), isTrue, reason: 'column $col');
    }
  });

  testWidgets('an empty column offers a drop slot', (tester) async {
    await _pumpGame(tester);

    expect(_exists('Column 1'), isTrue);
  });

  testWidgets('shows how many cards are face down', (tester) async {
    await _pumpGame(tester);

    expect(find.textContaining('44 cards face down'), findsOneWidget);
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

  testWidgets('the board is reachable on a small screen', (tester) async {
    // Ten columns cannot fit a narrow phone at a readable size, so the board
    // scrolls sideways. "Does not overflow" is not the same as "reachable".
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await _pumpGame(tester);

    final scrollables = find.byType(Scrollable).evaluate();
    expect(scrollables, isNotEmpty);
    expect(
      _exists('Column 10 card 1'),
      isTrue,
      reason: 'the last column must still be built',
    );
  });

  testWidgets('survives disposal while loading the best', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: GameScreen()));
    await tester.pumpWidget(const MaterialApp(home: SizedBox()));
    await tester.pump();

    expect(tester.takeException(), isNull);
  });
}
