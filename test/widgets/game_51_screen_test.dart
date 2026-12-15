// Widget tests for the Einstein's Riddle screen — verifies wiring to
// EinsteinRiddleGame.
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/core/design/design.dart';
import 'package:gamez/games/game_51_einstein_riddle/game_screen.dart';
import 'package:gamez/games/game_51_einstein_riddle/generator.dart';
import 'package:gamez/games/game_51_einstein_riddle/logic.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// The answer the shipped game hardcoded, which broke ten of its clues.
const _shippedAnswer = [
  [3, 0, 2, 1, 4],
  [3, 0, 4, 2, 1],
  [4, 0, 2, 1, 3],
  [1, 0, 2, 4, 3],
  [2, 0, 3, 4, 1],
];

final _en = lookupAppLocalizations(const Locale('en'));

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

Finder _cellFinder(EinsteinRiddleGame reference, int category, int house) {
  final prefix =
      '${reference.riddle.categories[category].name}, '
      'house ${house + 1},';
  return find
      .byWidgetPredicate(
        (w) => w is Semantics && (w.properties.label ?? '').startsWith(prefix),
      )
      .first;
}

String _cellLabel(
  WidgetTester tester,
  EinsteinRiddleGame reference,
  int category,
  int house,
) =>
    tester
        .widget<Semantics>(_cellFinder(reference, category, house))
        .properties
        .label ??
    '';

/// Taps a cell through its semantic action.
Future<void> _tapCell(
  WidgetTester tester,
  EinsteinRiddleGame reference,
  int category,
  int house,
) async {
  tester
      .widget<Semantics>(_cellFinder(reference, category, house))
      .properties
      .onTap!();
  await tester.pump();
}

/// Cycles a cell until it holds [value].
Future<void> _setCell(
  WidgetTester tester,
  EinsteinRiddleGame reference,
  int category,
  int house,
  int value,
) async {
  final wanted = reference.riddle.categories[category].values[value];
  for (var i = 0; i <= reference.houseCount + 1; i++) {
    if (_cellLabel(tester, reference, category, house).contains(', $wanted')) {
      return;
    }
    await _tapCell(tester, reference, category, house);
  }
  throw StateError('could not set $category,$house to $wanted');
}

/// Fills the whole grid from an arrangement.
Future<void> _fillGrid(
  WidgetTester tester,
  EinsteinRiddleGame reference,
  List<List<int>> arrangement,
) async {
  for (var c = 0; c < reference.categoryCount; c++) {
    for (var h = 0; h < reference.houseCount; h++) {
      await _setCell(tester, reference, c, h, arrangement[c][h]);
    }
  }
}

Future<void> _showClues(WidgetTester tester) async {
  await tester.tap(find.widgetWithText(OutlinedButton, 'Clues'));
  await tester.pump();
}

/// Scrolls the clue list until [text] is built.
///
/// The list is lazy, so a clue below the fold does not exist as a widget
/// until it is scrolled into view — a finder alone reports it missing.
Future<void> _scrollToClue(WidgetTester tester, String text) async {
  // The clue list's own Scrollable, not the score bar's — `Scrollable.first`
  // finds the horizontal score row and scrolls that instead, which builds
  // nothing new and leaves the finder empty.
  await tester.scrollUntilVisible(
    find.textContaining(text),
    120,
    scrollable: find.descendant(
      of: find.byType(ListView),
      matching: find.byType(Scrollable),
    ),
  );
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

  testWidgets('shows the progress pills', (tester) async {
    await _pumpGame(tester);

    expect(_pillValue(tester, 'LEFT'), '25');
    expect(_pillValue(tester, 'MOVES'), '0');
    expect(_pillValue(tester, 'BEST'), '—');
  });

  testWidgets('draws all twenty-five cells', (tester) async {
    final reference = EinsteinRiddleGame();
    await _pumpGame(tester);

    for (var c = 0; c < reference.categoryCount; c++) {
      for (var h = 0; h < reference.houseCount; h++) {
        expect(
          _cellLabel(tester, reference, c, h),
          isNotEmpty,
          reason: 'category $c house $h',
        );
      }
    }
  });

  testWidgets('every cell starts empty', (tester) async {
    final reference = EinsteinRiddleGame();
    await _pumpGame(tester);

    expect(_cellLabel(tester, reference, 0, 0), contains('empty'));
  });

  testWidgets('tapping a cell cycles through the values', (tester) async {
    final reference = EinsteinRiddleGame();
    await _pumpGame(tester);

    await _tapCell(tester, reference, 0, 0);

    expect(_cellLabel(tester, reference, 0, 0), contains('Brit'));
    expect(_pillValue(tester, 'MOVES'), '1');
    expect(_pillValue(tester, 'LEFT'), '24');
  });

  testWidgets('cycling past the last value empties the cell', (tester) async {
    final reference = EinsteinRiddleGame();
    await _pumpGame(tester);

    for (var i = 0; i < reference.houseCount + 1; i++) {
      await _tapCell(tester, reference, 0, 0);
    }

    expect(_cellLabel(tester, reference, 0, 0), contains('empty'));
    expect(_pillValue(tester, 'LEFT'), '25');
  });

  testWidgets('a repeated value in one row is flagged', (tester) async {
    // Each value belongs to exactly one house, so this is wrong even
    // before the answer is known.
    final reference = EinsteinRiddleGame();
    await _pumpGame(tester);

    await _setCell(tester, reference, 0, 0, 2);
    await _setCell(tester, reference, 0, 1, 2);

    expect(_cellLabel(tester, reference, 0, 0), contains('used twice'));
    expect(find.textContaining('used twice in the same row'), findsOneWidget);
  });

  testWidgets('the clue list can be shown', (tester) async {
    await _pumpGame(tester);

    await _showClues(tester);

    // The first clues are built immediately; later ones need scrolling
    // because the list is lazy.
    expect(
      find.textContaining('The Brit lives in the red house.'),
      findsOneWidget,
    );

    await _scrollToClue(tester, 'The Norwegian lives in the first house.');
    expect(
      find.textContaining('The Norwegian lives in the first house.'),
      findsOneWidget,
    );

    await _scrollToClue(tester, 'The German smokes Prince.');
    expect(find.textContaining('The German smokes Prince.'), findsOneWidget);
  });

  testWidgets('a contradicted clue is called out', (tester) async {
    // Clue 9 puts the Norwegian in the first house.
    final reference = EinsteinRiddleGame();
    await _pumpGame(tester);

    await _setCell(tester, reference, 0, 1, 3);

    expect(find.textContaining('contradicted'), findsOneWidget);

    await _showClues(tester);
    await _scrollToClue(tester, 'The Norwegian lives in the first house.');

    final flagged = find
        .byWidgetPredicate(
          (w) =>
              w is Semantics &&
              (w.properties.label ?? '').contains('Your grid contradicts this'),
        )
        .evaluate();
    expect(flagged, isNotEmpty);
  });

  testWidgets('the derived answer wins', (tester) async {
    // The failure this replaced: the stored answer contradicted the clues,
    // so correct reasoning never won.
    final reference = EinsteinRiddleGame();
    await _pumpGame(tester);

    await _fillGrid(tester, reference, reference.answer);

    expect(find.byType(WinBanner), findsOneWidget);
    expect(_pillValue(tester, 'LEFT'), '0');
    expect(find.textContaining('Who owns the fish? The German.'), findsWidgets);
    expect(_pillValue(tester, 'BEST'), isNot('—'));
  });

  testWidgets('the answer the shipped game rewarded now loses', (tester) async {
    final reference = EinsteinRiddleGame();
    await _pumpGame(tester);

    await _fillGrid(tester, reference, _shippedAnswer);

    expect(find.byType(WinBanner), findsNothing);
    expect(_pillValue(tester, 'LEFT'), '0');
    expect(find.textContaining('contradicted'), findsOneWidget);
  });

  testWidgets('checking work marks wrong cells', (tester) async {
    final reference = EinsteinRiddleGame();
    await _pumpGame(tester);

    final wrong = (reference.answerAt(0, 0) + 1) % 5;
    await _setCell(tester, reference, 0, 0, wrong);

    expect(_cellLabel(tester, reference, 0, 0), isNot(contains(', wrong')));

    await tester.tap(
      find
          .descendant(
            of: find.byType(AppBar),
            matching: find.byIcon(Icons.check_box_outlined),
          )
          .first,
    );
    await tester.pump();

    expect(_cellLabel(tester, reference, 0, 0), contains(', wrong'));
  });

  testWidgets('revealing a cell fills it correctly', (tester) async {
    await _pumpGame(tester);

    await tester.tap(find.widgetWithText(TextButton, 'Reveal a cell'));
    await tester.pump();

    expect(_pillValue(tester, 'LEFT'), '24');
  });

  testWidgets('a riddle finished with a hint is not recorded', (tester) async {
    final reference = EinsteinRiddleGame();
    await _pumpGame(tester);

    await tester.tap(find.widgetWithText(TextButton, 'Reveal a cell'));
    await tester.pump();

    await _fillGrid(tester, reference, reference.answer);

    expect(find.byType(WinBanner), findsOneWidget);
    expect(_pillValue(tester, 'BEST'), '—');
    expect(find.textContaining('used a hint'), findsWidgets);
  });

  testWidgets('start over empties the grid', (tester) async {
    final reference = EinsteinRiddleGame();
    await _pumpGame(tester);

    await _tapCell(tester, reference, 0, 0);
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
    expect(_pillValue(tester, 'LEFT'), '25');
  });

  testWidgets('loads the persisted best', (tester) async {
    SharedPreferences.setMockInitialValues({'game_51_bestscore': 40});

    await _pumpGame(tester);
    await tester.pump();

    expect(_pillValue(tester, 'BEST'), '40');
  });

  testWidgets('help sheet explains the grid', (tester) async {
    await _pumpGame(tester);

    await tester.tap(find.byIcon(Icons.help_outline));
    await tester.pumpAndSettle();

    expect(find.textContaining('numbered from 1 on the left'), findsWidgets);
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

  testWidgets('every cell stays reachable on a small screen', (tester) async {
    // Five categories of five houses will not fit a phone at a readable
    // size, so the grid scrolls both ways. The shipped version solved this
    // by setting the type to 9pt.
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    final reference = EinsteinRiddleGame();
    await _pumpGame(tester);

    for (var c = 0; c < reference.categoryCount; c++) {
      for (var h = 0; h < reference.houseCount; h++) {
        expect(
          _cellLabel(tester, reference, c, h),
          isNotEmpty,
          reason: 'category $c house $h',
        );
      }
    }
    expect(find.byType(Scrollable), findsWidgets);
  });

  testWidgets('the clue list is readable on a small screen', (tester) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await _pumpGame(tester);
    await _showClues(tester);

    expect(tester.takeException(), isNull);
    expect(
      find.textContaining('The Brit lives in the red house.'),
      findsOneWidget,
    );
  });

  testWidgets('survives disposal while loading the best', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: GameScreen()));
    await tester.pumpWidget(const MaterialApp(home: SizedBox()));
    await tester.pump();

    expect(tester.takeException(), isNull);
  });

  group('dealt riddles', () {
    Future<void> pumpSize(WidgetTester tester, RiddleSize size) async {
      await tester.pumpWidget(
        MaterialApp(
          home: GameScreen(key: ValueKey(size), size: size, random: Random(5)),
        ),
      );
      await tester.pump();
    }

    /// The riddle the screen deals first for [size].
    Riddle dealt(RiddleSize size) =>
        makeRiddle(size, Random(5).nextInt(1 << 30));

    testWidgets('a dealt riddle shows its own size and clues', (tester) async {
      await pumpSize(tester, RiddleSize.easy);
      final r = dealt(RiddleSize.easy);

      expect(find.text('Easy riddle · 3 houses'), findsOneWidget);
      expect(_pillValue(tester, 'Left'), '9');
      await tester.tap(find.text('Clues'));
      await tester.pump();
      expect(
        find.textContaining(clueText(_en, r, r.clues.first)),
        findsOneWidget,
      );
    });

    testWidgets('solving it wins and keeps a best for that size', (
      tester,
    ) async {
      await pumpSize(tester, RiddleSize.easy);
      final game = EinsteinRiddleGame(riddle: dealt(RiddleSize.easy));

      for (var c = 0; c < game.categoryCount; c++) {
        for (var h = 0; h < game.houseCount; h++) {
          for (var k = 0; k <= game.answerAt(c, h); k++) {
            await _tapCell(tester, game, c, h);
          }
        }
      }
      await tester.pump(const Duration(milliseconds: 500));

      expect(find.byType(WinBanner), findsOneWidget);
      expect(find.text('New Riddle'), findsOneWidget);
      final prefs = await SharedPreferences.getInstance();
      expect(prefs.getInt('game_51_bestscore_easy'), isNotNull);
      expect(prefs.getInt('game_51_bestscore'), isNull);
    });

    testWidgets('a new game deals a different riddle', (tester) async {
      await pumpSize(tester, RiddleSize.medium);
      await tester.tap(find.text('Clues'));
      await tester.pump();
      final first = clueText(
        _en,
        dealt(RiddleSize.medium),
        dealt(RiddleSize.medium).clues.first,
      );
      expect(find.textContaining(first), findsOneWidget);

      await tester.tap(find.byTooltip('New game'));
      await tester.pumpAndSettle();

      expect(find.textContaining(first), findsNothing);
    });

    testWidgets('the menu switches between classic and dealt sizes', (
      tester,
    ) async {
      await _pumpGame(tester);
      expect(find.text('Classic riddle · 5 houses'), findsOneWidget);

      await tester.tap(find.byTooltip('Riddle'));
      await tester.pumpAndSettle();
      await tester.tap(find.textContaining('Hard (5 houses').last);
      await tester.pumpAndSettle();

      expect(find.text('Hard riddle · 5 houses'), findsOneWidget);
    });
  });
}
