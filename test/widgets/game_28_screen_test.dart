// Widget tests for the Tents screen — verifies wiring to TentsGame.
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/core/design/design.dart';
import 'package:gamez/games/game_28_tents/game_screen.dart';
import 'package:gamez/games/game_28_tents/logic.dart';
import 'package:shared_preferences/shared_preferences.dart';

const int _seed = 3;

/// The board the seeded screen will deal.
TentsGame get _reference =>
    TentsGame(level: TentsLevel.easy, random: Random(_seed));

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

Finder _cellFinder(Cell cell) => find
    .byWidgetPredicate(
      (w) =>
          w is Semantics &&
          (w.properties.label ?? '').startsWith(
            'Row ${cell.$1 + 1}, column ${cell.$2 + 1},',
          ),
    )
    .first;

String _cellLabel(WidgetTester tester, Cell cell) =>
    tester.widget<Semantics>(_cellFinder(cell)).properties.label ?? '';

Future<void> _tapCell(WidgetTester tester, Cell cell) async {
  await tester.tap(_cellFinder(cell));
  await tester.pump();
}

/// A square of the seeded board that holds no tree.
Cell get _emptyCell {
  final ref = _reference;
  for (var r = 0; r < ref.size; r++) {
    for (var c = 0; c < ref.size; c++) {
      if (!ref.isTree((r, c))) return (r, c);
    }
  }
  throw StateError('the board is all trees');
}

/// Solves the board with repeated hints.
Future<void> _solve(WidgetTester tester) async {
  for (var i = 0; i < 80; i++) {
    if (find.byType(WinBanner).evaluate().isNotEmpty) return;
    await tester.tap(find.byIcon(Icons.lightbulb_outline));
    await tester.pump();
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

  testWidgets('shows tents, trees and solved pills', (tester) async {
    await _pumpGame(tester);

    expect(_pillValue(tester, 'TENTS'), '0/${_reference.treeCount}');
    expect(_pillValue(tester, 'TREES'), '${_reference.treeCount}');
    expect(_pillValue(tester, 'SOLVED'), '0');
  });

  testWidgets('trees are marked in semantics', (tester) async {
    await _pumpGame(tester);

    for (final tree in _reference.trees) {
      expect(_cellLabel(tester, tree), endsWith('tree'), reason: '$tree');
    }
  });

  testWidgets('row and column counts are announced', (tester) async {
    await _pumpGame(tester);
    final ref = _reference;

    for (var r = 0; r < ref.size; r++) {
      expect(
        find.byWidgetPredicate(
          (w) =>
              w is Semantics &&
              (w.properties.label ?? '') ==
                  lookupAppLocalizations(
                    const Locale('en'),
                  ).g28RowNeeds(ref.rowCounts[r], r + 1),
        ),
        findsOneWidget,
        reason: 'row $r count',
      );
    }
  });

  testWidgets('squares start empty', (tester) async {
    await _pumpGame(tester);

    expect(_cellLabel(tester, _emptyCell), endsWith('empty'));
  });

  testWidgets('tapping cycles tent, grass, empty', (tester) async {
    await _pumpGame(tester);
    final cell = _emptyCell;

    await _tapCell(tester, cell);
    expect(_cellLabel(tester, cell), contains('tent'));

    await _tapCell(tester, cell);
    expect(_cellLabel(tester, cell), contains('grass'));

    await _tapCell(tester, cell);
    expect(_cellLabel(tester, cell), endsWith('empty'));
  });

  testWidgets('a tree cannot be tapped', (tester) async {
    await _pumpGame(tester);
    final tree = _reference.trees.first;

    await _tapCell(tester, tree);

    expect(_cellLabel(tester, tree), endsWith('tree'));
    expect(_pillValue(tester, 'TENTS'), '0/${_reference.treeCount}');
  });

  testWidgets('the tent count follows the board', (tester) async {
    await _pumpGame(tester);

    await _tapCell(tester, _emptyCell);

    expect(_pillValue(tester, 'TENTS'), startsWith('1/'));
  });

  testWidgets('grass places no tent', (tester) async {
    await _pumpGame(tester);
    final cell = _emptyCell;

    await _tapCell(tester, cell);
    await _tapCell(tester, cell);

    expect(_pillValue(tester, 'TENTS'), startsWith('0/'));
  });

  testWidgets('a tent with no tree beside it is flagged', (tester) async {
    await _pumpGame(tester);
    final ref = _reference;

    // Find a square with no tree in any orthogonal direction.
    Cell? isolated;
    for (var r = 0; r < ref.size && isolated == null; r++) {
      for (var c = 0; c < ref.size; c++) {
        if (ref.isTree((r, c))) continue;
        final touchesTree = [
          (r - 1, c),
          (r + 1, c),
          (r, c - 1),
          (r, c + 1),
        ].any(ref.trees.contains);
        if (!touchesTree) {
          isolated = (r, c);
          break;
        }
      }
    }

    expect(isolated, isNotNull, reason: 'the board should have one');
    await _tapCell(tester, isolated!);

    expect(_cellLabel(tester, isolated), contains('conflict'));
  });

  testWidgets('the footer names a broken rule', (tester) async {
    // An empty board has unmet row counts as well as unpitched tents, and
    // the status names only the highest-priority problem, so accept either.
    await _pumpGame(tester);

    final status = tester
        .widgetList<Text>(find.byType(Text))
        .map((t) => t.data ?? '')
        .join(' ');

    expect(
      status.contains('to pitch') || status.contains('does not match'),
      isTrue,
      reason: 'the status should name a broken rule, got: $status',
    );
  });

  testWidgets('a hint pitches a tent', (tester) async {
    await _pumpGame(tester);

    await tester.tap(find.byIcon(Icons.lightbulb_outline));
    await tester.pump();

    expect(_pillValue(tester, 'TENTS'), startsWith('1/'));
  });

  testWidgets('repeated hints solve the board', (tester) async {
    await _pumpGame(tester);

    await _solve(tester);

    expect(find.byType(WinBanner), findsOneWidget);
    expect(find.textContaining('Every tree has its tent'), findsOneWidget);
    expect(
      _pillValue(tester, 'TENTS'),
      '${_reference.treeCount}/${_reference.treeCount}',
    );
  });

  testWidgets('solving records a completed board', (tester) async {
    await _pumpGame(tester);

    await _solve(tester);

    expect(_pillValue(tester, 'SOLVED'), '1');
  });

  testWidgets('the size menu switches board', (tester) async {
    await _pumpGame(tester);

    await tester.tap(find.byIcon(Icons.tune));
    await tester.pumpAndSettle();
    await tester.tap(find.textContaining('Hard').last);
    await tester.pumpAndSettle();

    // Hard is 10x10, so row 10 exists.
    expect(
      find.byWidgetPredicate(
        (w) =>
            w is Semantics &&
            (w.properties.label ?? '').startsWith('Row 10, column 10,'),
      ),
      findsWidgets,
    );
  });

  testWidgets('a new board clears the tents', (tester) async {
    await _pumpGame(tester);
    await _solve(tester);

    await tester.tap(find.text('New Board'));
    await tester.pump();

    expect(find.byType(WinBanner), findsNothing);
    expect(_pillValue(tester, 'TENTS'), startsWith('0/'));
  });

  testWidgets('help sheet explains the rules', (tester) async {
    await _pumpGame(tester);

    await tester.tap(find.byIcon(Icons.help_outline));
    await tester.pumpAndSettle();

    expect(find.textContaining('not even at a corner'), findsWidgets);
  });

  testWidgets('loads the persisted solve count', (tester) async {
    SharedPreferences.setMockInitialValues({'game_28_bestscore': 5});

    await _pumpGame(tester);
    await tester.pump();

    expect(_pillValue(tester, 'SOLVED'), '5');
  });

  testWidgets('does not overflow on a small screen', (tester) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await _pumpGame(tester);

    // A 10x10 board plus its count tracks is the tightest case here.
    await tester.tap(find.byIcon(Icons.tune));
    await tester.pumpAndSettle();
    await tester.tap(find.textContaining('Hard').last);
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
  });

  testWidgets('survives disposal while loading the count', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: GameScreen()));
    await tester.pumpWidget(const MaterialApp(home: SizedBox()));
    await tester.pump();

    expect(tester.takeException(), isNull);
  });
}
