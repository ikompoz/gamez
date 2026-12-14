// Widget tests for the Mahjong Solitaire screen — verifies wiring to
// MahjongGame.
//
// The board is a Stack of 144 overlapping tiles, so these drive tiles
// through their semantic action rather than by tapping coordinates.
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/core/design/design.dart';
import 'package:gamez/games/game_41_mahjong_solitaire/game_screen.dart';
import 'package:gamez/games/game_41_mahjong_solitaire/layout.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> _pumpGame(
  WidgetTester tester, {
  TurtleLayout? layout,
  int seed = 1,
}) async {
  await tester.pumpWidget(
    MaterialApp(
      home: GameScreen(layout: layout, random: Random(seed)),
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

Finder _tileFinder(int slot) => find
    .byWidgetPredicate(
      (w) =>
          w is Semantics &&
          (w.properties.label ?? '').startsWith('Tile $slot,'),
    )
    .first;

String _tileLabel(WidgetTester tester, int slot) =>
    tester.widget<Semantics>(_tileFinder(slot)).properties.label ?? '';

bool _tileExists(int slot) => find
    .byWidgetPredicate(
      (w) =>
          w is Semantics &&
          (w.properties.label ?? '').startsWith('Tile $slot,'),
    )
    .evaluate()
    .isNotEmpty;

/// Taps a tile through its semantic action.
Future<void> _tapTile(WidgetTester tester, int slot) async {
  final semantics = tester.widget<Semantics>(_tileFinder(slot));
  semantics.properties.onTap!();
  await tester.pump();
}

/// A pair of free tiles on screen that share a kind.
///
/// Read off the rendered labels rather than from a second MahjongGame:
/// the deal retries internally until it verifies, so two games built with
/// the same seed do not necessarily agree.
(int, int)? _freePairOnScreen(WidgetTester tester) {
  final byKind = <String, List<int>>{};

  for (final element
      in find
          .byWidgetPredicate(
            (w) =>
                w is Semantics &&
                (w.properties.label ?? '').startsWith('Tile '),
          )
          .evaluate()) {
    final label = (element.widget as Semantics).properties.label ?? '';
    if (!label.contains(', free')) continue;

    final parts = label.split(', ');
    final slot = int.parse(parts[0].substring(5));
    final kind = parts[1];
    byKind.putIfAbsent(kind, () => []).add(slot);
  }

  for (final slots in byKind.values) {
    if (slots.length >= 2) return (slots[0], slots[1]);
  }
  return null;
}

/// Every free slot currently on screen.
List<int> _freeSlotsOnScreen(WidgetTester tester) => [
  for (final element
      in find
          .byWidgetPredicate(
            (w) =>
                w is Semantics &&
                (w.properties.label ?? '').startsWith('Tile '),
          )
          .evaluate())
    if (((element.widget as Semantics).properties.label ?? '').contains(
      ', free',
    ))
      int.parse(
        ((element.widget as Semantics).properties.label ?? '')
            .split(', ')[0]
            .substring(5),
      ),
];

/// Any blocked slot currently on screen.
int _blockedSlotOnScreen(WidgetTester tester) {
  for (final element
      in find
          .byWidgetPredicate(
            (w) =>
                w is Semantics &&
                (w.properties.label ?? '').startsWith('Tile '),
          )
          .evaluate()) {
    final label = (element.widget as Semantics).properties.label ?? '';
    if (label.contains(', blocked')) {
      return int.parse(label.split(', ')[0].substring(5));
    }
  }
  return -1;
}

/// The app bar's copy of an action icon.
///
/// Some of these icons also appear inside score pills, so a bare
/// find.byIcon is ambiguous.
Finder _action(IconData icon) =>
    find.descendant(of: find.byType(AppBar), matching: find.byIcon(icon));

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('renders the shared game shell', (tester) async {
    await _pumpGame(tester, layout: kSmallLayout);

    expect(find.byType(GameScaffold), findsOneWidget);
    expect(find.byType(GameBoard), findsOneWidget);
  });

  testWidgets('shows tiles left, pairs and shuffles', (tester) async {
    await _pumpGame(tester, layout: kSmallLayout);

    expect(_pillValue(tester, 'LEFT'), '${kSmallLayout.tileCount}');
    expect(_pillValue(tester, 'PAIRS'), '0');
    expect(_pillValue(tester, 'SHUFFLES'), '0');
  });

  testWidgets('renders the full turtle', (tester) async {
    await _pumpGame(tester);

    expect(_pillValue(tester, 'LEFT'), '144');
    // A tile from the top layer and one from the base.
    expect(_tileExists(0), isTrue);
    expect(_tileExists(kTurtleLayout.tileCount - 1), isTrue);
  });

  testWidgets('marks free and blocked tiles', (tester) async {
    await _pumpGame(tester, layout: kSmallLayout);

    final free = _freeSlotsOnScreen(tester);
    final blocked = _blockedSlotOnScreen(tester);

    expect(free, isNotEmpty);
    expect(blocked, greaterThanOrEqualTo(0));
    expect(_tileLabel(tester, free.first), contains('free'));
    expect(_tileLabel(tester, blocked), contains('blocked'));
  });

  testWidgets('tapping a free tile selects it', (tester) async {
    await _pumpGame(tester, layout: kSmallLayout);

    final slot = _freeSlotsOnScreen(tester).first;
    await _tapTile(tester, slot);

    expect(_tileLabel(tester, slot), contains('selected'));
  });

  testWidgets('a matching pair is removed from the board', (tester) async {
    await _pumpGame(tester, layout: kSmallLayout);

    final pair = _freePairOnScreen(tester)!;
    await _tapTile(tester, pair.$1);
    await _tapTile(tester, pair.$2);

    expect(_tileExists(pair.$1), isFalse);
    expect(_tileExists(pair.$2), isFalse);
    expect(_pillValue(tester, 'LEFT'), '${kSmallLayout.tileCount - 2}');
    expect(_pillValue(tester, 'PAIRS'), '1');
  });

  testWidgets('a blocked tile cannot be selected', (tester) async {
    await _pumpGame(tester, layout: kSmallLayout);

    final blocked = _blockedSlotOnScreen(tester);
    await _tapTile(tester, blocked);

    expect(_tileLabel(tester, blocked), isNot(contains('selected')));
  });

  testWidgets('the hint marks a playable pair', (tester) async {
    await _pumpGame(tester, layout: kSmallLayout);
    final pair = _freePairOnScreen(tester)!;

    await tester.tap(_action(Icons.lightbulb_outline));
    await tester.pump();

    expect(_tileLabel(tester, pair.$1), contains('hinted'));
    expect(_tileLabel(tester, pair.$2), contains('hinted'));
  });

  testWidgets('undo puts a pair back', (tester) async {
    await _pumpGame(tester, layout: kSmallLayout);

    final pair = _freePairOnScreen(tester)!;
    await _tapTile(tester, pair.$1);
    await _tapTile(tester, pair.$2);
    expect(_tileExists(pair.$1), isFalse);

    await tester.tap(_action(Icons.undo));
    await tester.pump();

    expect(_tileExists(pair.$1), isTrue);
    expect(_pillValue(tester, 'LEFT'), '${kSmallLayout.tileCount}');
    expect(_pillValue(tester, 'PAIRS'), '0');
  });

  testWidgets('undo is disabled before any move', (tester) async {
    await _pumpGame(tester, layout: kSmallLayout);

    final button = tester.widget<IconButton>(
      find.ancestor(of: _action(Icons.undo), matching: find.byType(IconButton)),
    );

    expect(button.onPressed, isNull);
  });

  testWidgets('shuffle keeps the tile count and counts itself', (tester) async {
    await _pumpGame(tester, layout: kSmallLayout);

    await tester.tap(_action(Icons.shuffle));
    await tester.pump();

    expect(_pillValue(tester, 'LEFT'), '${kSmallLayout.tileCount}');
    expect(_pillValue(tester, 'SHUFFLES'), '1');
  });

  testWidgets('clearing the board wins', (tester) async {
    await _pumpGame(tester, layout: kSmallLayout);

    // Take the hint each turn: the deal guarantees that following hints
    // clears the board.
    var guard = 0;
    while (find.byType(WinBanner).evaluate().isEmpty && guard++ < 40) {
      await tester.tap(_action(Icons.lightbulb_outline));
      await tester.pump();

      final hinted = <int>[];
      for (final element
          in find
              .byWidgetPredicate(
                (w) =>
                    w is Semantics &&
                    (w.properties.label ?? '').startsWith('Tile '),
              )
              .evaluate()) {
        final label = (element.widget as Semantics).properties.label ?? '';
        if (label.contains(', hinted')) {
          hinted.add(int.parse(label.split(', ')[0].substring(5)));
        }
      }
      if (hinted.length < 2) break;

      await _tapTile(tester, hinted[0]);
      await _tapTile(tester, hinted[1]);
    }

    expect(find.byType(WinBanner), findsOneWidget);
    expect(_pillValue(tester, 'LEFT'), '0');
    expect(find.textContaining('cleared'), findsWidgets);
  });

  testWidgets('a new board resets everything', (tester) async {
    await _pumpGame(tester, layout: kSmallLayout);

    final pair = _freePairOnScreen(tester)!;
    await _tapTile(tester, pair.$1);
    await _tapTile(tester, pair.$2);

    await tester.tap(_action(Icons.refresh).first);
    await tester.pumpAndSettle();
    if (find.text('New Game').evaluate().isNotEmpty) {
      await tester.tap(find.text('New Game'));
      await tester.pump();
    }

    expect(_pillValue(tester, 'LEFT'), '${kSmallLayout.tileCount}');
    expect(_pillValue(tester, 'PAIRS'), '0');
  });

  testWidgets('help sheet explains what free means', (tester) async {
    await _pumpGame(tester, layout: kSmallLayout);

    await tester.tap(find.byIcon(Icons.help_outline));
    await tester.pumpAndSettle();

    expect(find.textContaining('free'), findsWidgets);
  });

  testWidgets('loads the persisted best', (tester) async {
    SharedPreferences.setMockInitialValues({'game_41_bestscore': 0});

    await _pumpGame(tester, layout: kSmallLayout);
    await tester.pump();

    expect(tester.takeException(), isNull);
  });

  testWidgets('the full turtle does not overflow a small screen', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(320, 568);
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
