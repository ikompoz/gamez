// Widget tests for the Battleship screen — verifies wiring to
// BattleshipGame.
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/core/design/design.dart';
import 'package:gamez/games/game_18_battleship/game_screen.dart';
import 'package:gamez/games/game_18_battleship/logic.dart';
import 'package:shared_preferences/shared_preferences.dart';

const int _seed = 5;

/// The enemy fleet the screen will deploy, computed up front so tests can
/// aim at a real ship rather than hoping.
List<Ship> get _enemyShips =>
    BattleshipGame(random: Random(_seed)).enemyBoard.ships;

/// A cell holding an enemy ship.
Cell get _shipCell => _enemyShips.first.cells.first;

/// A cell holding no enemy ship.
Cell get _waterCell {
  final occupied = {for (final ship in _enemyShips) ...ship.cells};
  for (var r = 0; r < BattleshipGame.defaultSize; r++) {
    for (var c = 0; c < BattleshipGame.defaultSize; c++) {
      if (!occupied.contains((r, c))) return (r, c);
    }
  }
  throw StateError('a 10x10 board is never full of ships');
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

/// Finds a cell on the enemy grid.
///
/// Both grids label cells the same way, so the finder is scoped to the
/// enemy board explicitly rather than trusting tree order.
Finder _enemyCell(Cell cell) {
  final (row, col) = cell;
  return find
      .descendant(
        of: find.byType(GameBoard).first,
        matching: find.byWidgetPredicate(
          (w) =>
              w is Semantics &&
              (w.properties.label ?? '').startsWith(
                'Row ${row + 1}, column ${col + 1},',
              ),
        ),
      )
      .first;
}

/// Fires at [cell] on the enemy grid.
///
/// Scrolls the cell into view first: the two stacked boards are taller than
/// a test viewport, and a tap on an off-screen widget is silently dropped.
Future<void> _fireAt(WidgetTester tester, Cell cell) async {
  final finder = _enemyCell(cell);
  await tester.ensureVisible(finder);
  await tester.pump();
  await tester.tap(finder);
  await tester.pump();
}

/// The semantic label currently on the enemy grid's [cell].
String _labelAt(WidgetTester tester, Cell cell) {
  final semantics = tester.widget<Semantics>(_enemyCell(cell));
  return semantics.properties.label ?? '';
}

final _en = lookupAppLocalizations(const Locale('en'));

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('renders the shared game shell', (tester) async {
    await _pumpGame(tester);

    expect(find.byType(GameScaffold), findsOneWidget);
    // One board for the enemy, one for the player.
    expect(find.byType(GameBoard), findsNWidgets(2));
  });

  testWidgets('labels both grids', (tester) async {
    await _pumpGame(tester);

    expect(find.text('Enemy waters'), findsOneWidget);
    expect(find.text('Your fleet'), findsOneWidget);
  });

  testWidgets('shows shots, fleet counts and wins', (tester) async {
    await _pumpGame(tester);

    expect(_pillValue(tester, 'SHOTS'), '0');
    expect(_pillValue(tester, 'ENEMY'), '5/5');
    expect(_pillValue(tester, 'YOURS'), '5/5');
    expect(_pillValue(tester, 'WINS'), '0');
  });

  testWidgets('enemy cells start unknown', (tester) async {
    await _pumpGame(tester);

    expect(
      _labelAt(tester, _shipCell),
      endsWith('unknown'),
      reason: 'enemy ships must not be visible',
    );
  });

  testWidgets('firing at water is a miss', (tester) async {
    await _pumpGame(tester);
    final water = _waterCell;

    await _fireAt(tester, water);

    expect(_labelAt(tester, water), endsWith('miss'));
    expect(_pillValue(tester, 'SHOTS'), '1');
    expect(find.text('You missed.'), findsOneWidget);
  });

  testWidgets('firing at a ship is a hit', (tester) async {
    await _pumpGame(tester);
    final ship = _shipCell;

    await _fireAt(tester, ship);

    expect(_labelAt(tester, ship), contains('hit'));
    expect(find.textContaining('Direct hit'), findsOneWidget);
  });

  testWidgets('the computer fires back', (tester) async {
    await _pumpGame(tester);

    await _fireAt(tester, _waterCell);

    // Something on the *player's* board has been shot at.
    final incoming = find.descendant(
      of: find.byType(GameBoard).last,
      matching: find.byWidgetPredicate(
        (w) =>
            w is Semantics &&
            ((w.properties.label ?? '').contains(', miss') ||
                (w.properties.label ?? '').contains(', hit')),
      ),
    );
    expect(incoming, findsWidgets);
  });

  testWidgets('firing at the same cell twice does not count', (tester) async {
    await _pumpGame(tester);
    final water = _waterCell;

    await _fireAt(tester, water);
    await _fireAt(tester, water);

    expect(
      _pillValue(tester, 'SHOTS'),
      '1',
      reason: 'a repeat tap must not hand the computer a free turn',
    );
  });

  testWidgets('sinking a ship is announced', (tester) async {
    await _pumpGame(tester);

    for (final cell in _enemyShips.first.cells) {
      await _fireAt(tester, cell);
    }

    expect(find.textContaining('sank an enemy ship'), findsOneWidget);
    expect(_pillValue(tester, 'ENEMY'), '4/5');
  });

  testWidgets('your own fleet is visible from the start', (tester) async {
    await _pumpGame(tester);

    // Ships are named on the player's board, unlike the enemy's.
    final named = find.byWidgetPredicate(
      (w) =>
          w is Semantics &&
          kFleet.any(
            (t) => (w.properties.label ?? '').endsWith(shipName(_en, t)),
          ),
    );
    expect(named, findsWidgets);
  });

  testWidgets('destroying the enemy fleet wins', (tester) async {
    await _pumpGame(tester);

    for (final ship in _enemyShips) {
      for (final cell in ship.cells) {
        if (find.byType(WinBanner).evaluate().isNotEmpty) break;
        await _fireAt(tester, cell);
      }
    }

    expect(find.byType(WinBanner), findsOneWidget);
    expect(find.textContaining('Enemy fleet destroyed'), findsOneWidget);
    expect(_pillValue(tester, 'ENEMY'), '0/5');
  });

  testWidgets('winning records a win', (tester) async {
    await _pumpGame(tester);

    for (final ship in _enemyShips) {
      for (final cell in ship.cells) {
        if (find.byType(WinBanner).evaluate().isNotEmpty) break;
        await _fireAt(tester, cell);
      }
    }

    expect(_pillValue(tester, 'WINS'), '1');
  });

  testWidgets('a new battle resets the boards', (tester) async {
    await _pumpGame(tester);
    await _fireAt(tester, _waterCell);

    await tester.tap(find.byIcon(Icons.refresh));
    await tester.pumpAndSettle();
    await tester.tap(find.text('New Game'));
    await tester.pump();

    expect(_pillValue(tester, 'SHOTS'), '0');
    expect(_pillValue(tester, 'ENEMY'), '5/5');
    expect(find.text('Take your first shot.'), findsOneWidget);
  });

  testWidgets('help sheet explains the rules', (tester) async {
    await _pumpGame(tester);

    await tester.tap(find.byIcon(Icons.help_outline));
    await tester.pumpAndSettle();

    expect(find.textContaining('Sink all five enemy ships'), findsWidgets);
  });

  testWidgets('loads the persisted win count', (tester) async {
    SharedPreferences.setMockInitialValues({'game_18_bestscore': 4});

    await _pumpGame(tester);
    await tester.pump();

    expect(_pillValue(tester, 'WINS'), '4');
  });

  testWidgets('both boards are reachable by scrolling on a small screen', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await _pumpGame(tester);

    expect(tester.takeException(), isNull);

    // The second board is below the fold; it must be reachable by scrolling
    // rather than clipped away.
    await tester.ensureVisible(find.text('Your fleet'));
    await tester.pump();

    expect(find.text('Your fleet'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('survives disposal while loading the win count', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: GameScreen()));
    await tester.pumpWidget(const MaterialApp(home: SizedBox()));
    await tester.pump();

    expect(tester.takeException(), isNull);
  });

  testWidgets('the opponent menu starts a game at the chosen level', (
    tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: GameScreen()));
    await tester.pump();

    await tester.tap(find.byTooltip('Opponent'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Easy — fires at random'), findsOneWidget);
    await tester.tap(find.textContaining('Hard — aims where ships fit'));
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Opponent'));
    await tester.pumpAndSettle();
    final hard = tester.widget<PopupMenuItem<AiLevel>>(
      find.ancestor(
        of: find.textContaining('Hard — aims'),
        matching: find.byType(PopupMenuItem<AiLevel>),
      ),
    );
    expect(hard.value, AiLevel.hard);
    expect(
      tester
          .widget<PopupMenuButton<AiLevel>>(
            find.byType(PopupMenuButton<AiLevel>),
          )
          .initialValue,
      AiLevel.hard,
    );
  });
}
