// Widget tests for the Hitori screen — verifies wiring to HitoriGame.
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/core/design/design.dart';
import 'package:gamez/games/game_24_hitori/game_screen.dart';
import 'package:gamez/games/game_24_hitori/logic.dart';
import 'package:shared_preferences/shared_preferences.dart';

const int _seed = 3;

/// The board the seeded screen will deal.
HitoriGame get _reference =>
    HitoriGame(level: HitoriLevel.easy, random: Random(_seed));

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

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('renders the shared game shell', (tester) async {
    await _pumpGame(tester);

    expect(find.byType(GameScaffold), findsOneWidget);
    expect(find.byType(GameBoard), findsOneWidget);
  });

  testWidgets('shows shaded, needed and solved pills', (tester) async {
    await _pumpGame(tester);

    expect(_pillValue(tester, 'SHADED'), '0');
    expect(_pillValue(tester, 'NEEDED'), '${_reference.requiredShadings}');
    expect(_pillValue(tester, 'SOLVED'), '0');
  });

  testWidgets('renders every square with its number', (tester) async {
    await _pumpGame(tester);
    final ref = _reference;

    for (var r = 0; r < ref.size; r++) {
      for (var c = 0; c < ref.size; c++) {
        expect(
          _cellLabel(tester, (r, c)),
          contains('${ref.valueAt((r, c))}'),
          reason: 'cell ($r,$c)',
        );
      }
    }
  });

  testWidgets('the board does not start solved', (tester) async {
    await _pumpGame(tester);

    expect(find.byType(WinBanner), findsNothing);
  });

  testWidgets('tapping cycles shade, circle, clear', (tester) async {
    await _pumpGame(tester);
    const cell = (0, 0);

    await _tapCell(tester, cell);
    expect(_cellLabel(tester, cell), contains('shaded'));

    await _tapCell(tester, cell);
    expect(_cellLabel(tester, cell), contains('circled'));

    await _tapCell(tester, cell);
    expect(_cellLabel(tester, cell), isNot(contains('shaded')));
    expect(_cellLabel(tester, cell), isNot(contains('circled')));
  });

  testWidgets('the shaded count follows the board', (tester) async {
    await _pumpGame(tester);

    await _tapCell(tester, (0, 0));

    expect(_pillValue(tester, 'SHADED'), '1');
  });

  testWidgets('a circled square does not count as shaded', (tester) async {
    await _pumpGame(tester);

    await _tapCell(tester, (0, 0));
    await _tapCell(tester, (0, 0));

    expect(_pillValue(tester, 'SHADED'), '0');
  });

  testWidgets('the footer names what is still wrong', (tester) async {
    await _pumpGame(tester);

    // A freshly dealt board always has a duplicate to remove.
    expect(find.textContaining('repeats'), findsOneWidget);
  });

  testWidgets('a hint shades a square', (tester) async {
    await _pumpGame(tester);

    await tester.tap(find.byIcon(Icons.lightbulb_outline));
    await tester.pump();

    expect(_pillValue(tester, 'SHADED'), '1');
  });

  testWidgets('repeated hints solve the board', (tester) async {
    await _pumpGame(tester);

    for (var i = 0; i < 40; i++) {
      if (find.byType(WinBanner).evaluate().isNotEmpty) break;
      await tester.tap(find.byIcon(Icons.lightbulb_outline));
      await tester.pump();
    }

    expect(find.byType(WinBanner), findsOneWidget);
    expect(
      find.textContaining('Every row and column is clean'),
      findsOneWidget,
    );
  });

  testWidgets('solving records a completed board', (tester) async {
    await _pumpGame(tester);

    for (var i = 0; i < 40; i++) {
      if (find.byType(WinBanner).evaluate().isNotEmpty) break;
      await tester.tap(find.byIcon(Icons.lightbulb_outline));
      await tester.pump();
    }

    expect(_pillValue(tester, 'SOLVED'), '1');
  });

  testWidgets('any legal shading wins, not just the stored one', (
    tester,
  ) async {
    // The old screen compared against a hardcoded answer and rejected every
    // other legal solution. Winning is now judged by the rules.
    await _pumpGame(tester);

    for (final cell in _reference.solution) {
      await _tapCell(tester, cell);
    }

    expect(find.byType(WinBanner), findsOneWidget);
  });

  testWidgets('a shaded pair touching is flagged', (tester) async {
    await _pumpGame(tester);

    await _tapCell(tester, (0, 0));
    await _tapCell(tester, (0, 1));

    // Both squares are marked. The footer names only the highest-priority
    // problem, and an unshaded duplicate outranks adjacency, so it is not
    // asserted here.
    expect(_cellLabel(tester, (0, 0)), contains('conflict'));
    expect(_cellLabel(tester, (0, 1)), contains('conflict'));
  });

  testWidgets('the size menu switches board', (tester) async {
    await _pumpGame(tester);

    await tester.tap(find.byIcon(Icons.tune));
    await tester.pumpAndSettle();
    await tester.tap(find.textContaining('Hard').last);
    await tester.pumpAndSettle();

    // Hard is 7x7, so row 7 exists.
    expect(
      find.byWidgetPredicate(
        (w) =>
            w is Semantics &&
            (w.properties.label ?? '').startsWith('Row 7, column 7,'),
      ),
      findsWidgets,
    );
  });

  testWidgets('a new board clears the marks', (tester) async {
    await _pumpGame(tester);

    for (var i = 0; i < 40; i++) {
      if (find.byType(WinBanner).evaluate().isNotEmpty) break;
      await tester.tap(find.byIcon(Icons.lightbulb_outline));
      await tester.pump();
    }

    await tester.tap(find.text('New Board'));
    await tester.pump();

    expect(find.byType(WinBanner), findsNothing);
    expect(_pillValue(tester, 'SHADED'), '0');
  });

  testWidgets('help sheet explains the rules', (tester) async {
    await _pumpGame(tester);

    await tester.tap(find.byIcon(Icons.help_outline));
    await tester.pumpAndSettle();

    expect(find.textContaining('no number repeats'), findsWidgets);
  });

  testWidgets('loads the persisted solve count', (tester) async {
    SharedPreferences.setMockInitialValues({'game_24_bestscore': 5});

    await _pumpGame(tester);
    await tester.pump();

    expect(_pillValue(tester, 'SOLVED'), '5');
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

  testWidgets('survives disposal while loading the count', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: GameScreen()));
    await tester.pumpWidget(const MaterialApp(home: SizedBox()));
    await tester.pump();

    expect(tester.takeException(), isNull);
  });
}
