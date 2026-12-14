// Widget tests for the Mini Crossword screen — verifies wiring to
// CrosswordGame.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/core/design/design.dart';
import 'package:gamez/games/game_21_crossword/game_screen.dart';
import 'package:gamez/games/game_21_crossword/logic.dart';
import 'package:gamez/games/game_21_crossword/puzzles.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// The puzzle the screen opens on by default.
CrosswordGame get _reference => CrosswordGame.atIndex(0);

Future<void> _pumpGame(WidgetTester tester) async {
  await tester.pumpWidget(const MaterialApp(home: GameScreen()));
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

Future<void> _tapCell(WidgetTester tester, Cell cell) async {
  await tester.tap(_cellFinder(cell));
  await tester.pump();
}

String _cellLabel(WidgetTester tester, Cell cell) =>
    tester.widget<Semantics>(_cellFinder(cell)).properties.label ?? '';

Future<void> _tapKey(WidgetTester tester, String letter) async {
  await tester.tap(
    find
        .byWidgetPredicate(
          (w) => w is Semantics && (w.properties.label ?? '') == 'Key $letter',
        )
        .first,
  );
  await tester.pump();
}

/// Fills the whole grid with the correct answer.
Future<void> _solve(WidgetTester tester) async {
  final ref = _reference;
  for (var r = 0; r < ref.size; r++) {
    for (var c = 0; c < ref.size; c++) {
      final cell = (r, c);
      if (ref.isBlack(cell)) continue;
      await _tapCell(tester, cell);
      await _tapKey(tester, ref.solutionAt(cell)!);
    }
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

  testWidgets('shows filled, puzzle and solved pills', (tester) async {
    await _pumpGame(tester);

    expect(_pillValue(tester, 'FILLED'), '0/${_reference.openCount}');
    expect(_pillValue(tester, 'PUZZLE'), '1/${kCrosswordPuzzles.length}');
    expect(_pillValue(tester, 'SOLVED'), '0');
  });

  testWidgets('shows a clue for the selected answer', (tester) async {
    await _pumpGame(tester);

    final slot = _reference.currentSlot!;
    expect(find.textContaining(slot.clue), findsOneWidget);
  });

  testWidgets('renders the keyboard', (tester) async {
    await _pumpGame(tester);

    for (final letter in 'QWERTYUIOPASDFGHJKLZXCVBNM'.split('')) {
      expect(
        find.byWidgetPredicate(
          (w) => w is Semantics && (w.properties.label ?? '') == 'Key $letter',
        ),
        findsOneWidget,
        reason: 'key $letter',
      );
    }
    expect(
      find.byWidgetPredicate(
        (w) => w is Semantics && (w.properties.label ?? '') == 'Delete',
      ),
      findsOneWidget,
    );
  });

  testWidgets('the grid starts empty', (tester) async {
    await _pumpGame(tester);
    final ref = _reference;

    for (var r = 0; r < ref.size; r++) {
      for (var c = 0; c < ref.size; c++) {
        if (ref.isBlack((r, c))) continue;
        expect(
          _cellLabel(tester, (r, c)),
          endsWith('empty'),
          reason: 'cell ($r,$c)',
        );
      }
    }
  });

  testWidgets('black squares are marked as blocked', (tester) async {
    await _pumpGame(tester);
    final ref = _reference;

    Cell? black;
    for (var r = 0; r < ref.size && black == null; r++) {
      for (var c = 0; c < ref.size; c++) {
        if (ref.isBlack((r, c))) {
          black = (r, c);
          break;
        }
      }
    }

    expect(black, isNotNull);
    expect(_cellLabel(tester, black!), endsWith('blocked'));
  });

  testWidgets('typing fills the selected square', (tester) async {
    await _pumpGame(tester);
    final start = _reference.cursor;

    await _tapCell(tester, start);
    await _tapKey(tester, 'A');

    expect(_cellLabel(tester, start), contains(', A'));
    expect(_pillValue(tester, 'FILLED'), '1/${_reference.openCount}');
  });

  testWidgets('delete clears a square', (tester) async {
    await _pumpGame(tester);
    final start = _reference.cursor;

    await _tapCell(tester, start);
    await _tapKey(tester, 'A');
    await _tapCell(tester, start);
    await tester.tap(
      find
          .byWidgetPredicate(
            (w) => w is Semantics && (w.properties.label ?? '') == 'Delete',
          )
          .first,
    );
    await tester.pump();

    expect(_pillValue(tester, 'FILLED'), '0/${_reference.openCount}');
  });

  testWidgets('tapping a square twice switches the clue', (tester) async {
    await _pumpGame(tester);
    final start = _reference.cursor;

    // Which direction the cursor starts in depends on the puzzle, so read
    // it rather than assuming across.
    await _tapCell(tester, start);
    final startedAcross = find.textContaining('Across').evaluate().isNotEmpty;

    // Tapping the same square again flips to the crossing answer.
    await _tapCell(tester, start);

    expect(
      find.textContaining(startedAcross ? 'Down' : 'Across'),
      findsOneWidget,
    );
    expect(
      find.textContaining(startedAcross ? 'Across' : 'Down'),
      findsNothing,
    );
  });

  testWidgets('check flags a wrong letter', (tester) async {
    await _pumpGame(tester);
    final start = _reference.cursor;
    final wrong = _reference.solutionAt(start) == 'Z' ? 'Y' : 'Z';

    await _tapCell(tester, start);
    await _tapKey(tester, wrong);

    // Not wrong until checked.
    expect(_cellLabel(tester, start), isNot(contains('wrong')));

    await tester.tap(find.byIcon(Icons.spellcheck));
    await tester.pump();

    expect(_cellLabel(tester, start), contains('wrong'));
  });

  testWidgets('check is disabled on an empty grid', (tester) async {
    await _pumpGame(tester);

    final button = tester.widget<IconButton>(
      find.ancestor(
        of: find.byIcon(Icons.spellcheck),
        matching: find.byType(IconButton),
      ),
    );
    expect(button.onPressed, isNull);
  });

  testWidgets('reveal fills the selected answer', (tester) async {
    await _pumpGame(tester);
    final slot = _reference.currentSlot!;

    await tester.tap(find.byIcon(Icons.lightbulb_outline));
    await tester.pump();

    for (var i = 0; i < slot.cells.length; i++) {
      expect(
        _cellLabel(tester, slot.cells[i]),
        contains(', ${slot.answer[i]}'),
        reason: 'cell ${slot.cells[i]}',
      );
    }
  });

  testWidgets('completing the grid wins', (tester) async {
    await _pumpGame(tester);

    await _solve(tester);

    expect(find.byType(WinBanner), findsOneWidget);
    expect(find.textContaining(_reference.puzzle.name), findsWidgets);
    expect(
      _pillValue(tester, 'FILLED'),
      '${_reference.openCount}/${_reference.openCount}',
    );
  });

  testWidgets('completing records a solve', (tester) async {
    await _pumpGame(tester);

    await _solve(tester);

    expect(_pillValue(tester, 'SOLVED'), '1');
  });

  testWidgets('the next puzzle loads a different grid', (tester) async {
    await _pumpGame(tester);
    await _solve(tester);

    await tester.tap(find.text('Next Puzzle'));
    await tester.pump();

    expect(find.byType(WinBanner), findsNothing);
    expect(_pillValue(tester, 'PUZZLE'), '2/${kCrosswordPuzzles.length}');
    expect(_pillValue(tester, 'SOLVED'), '1', reason: 'the record stands');
  });

  testWidgets('the puzzle menu jumps to a chosen puzzle', (tester) async {
    await _pumpGame(tester);

    await tester.tap(find.byIcon(Icons.list));
    await tester.pumpAndSettle();
    await tester.tap(find.textContaining(kCrosswordPuzzles[2].name).last);
    await tester.pumpAndSettle();

    expect(_pillValue(tester, 'PUZZLE'), '3/${kCrosswordPuzzles.length}');
  });

  testWidgets('help sheet explains the rules', (tester) async {
    await _pumpGame(tester);

    await tester.tap(find.byIcon(Icons.help_outline));
    await tester.pumpAndSettle();

    expect(find.textContaining('across and down answers'), findsWidgets);
  });

  testWidgets('loads the persisted solve count', (tester) async {
    SharedPreferences.setMockInitialValues({'game_21_bestscore': 3});

    await _pumpGame(tester);
    await tester.pump();

    expect(_pillValue(tester, 'SOLVED'), '3');
  });

  testWidgets('does not overflow on a small screen', (tester) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await _pumpGame(tester);

    // Grid, clue bar and a three-row keyboard all have to fit.
    expect(tester.takeException(), isNull);
  });

  testWidgets('survives disposal while loading the count', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: GameScreen()));
    await tester.pumpWidget(const MaterialApp(home: SizedBox()));
    await tester.pump();

    expect(tester.takeException(), isNull);
  });
}
