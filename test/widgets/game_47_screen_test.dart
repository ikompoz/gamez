// Widget tests for the Maze screen — verifies wiring to MazeGame.
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/core/design/design.dart';
import 'package:gamez/games/game_47_maze/game_screen.dart';
import 'package:gamez/games/game_47_maze/logic.dart';
import 'package:shared_preferences/shared_preferences.dart';

final _en = lookupAppLocalizations(const Locale('en'));
String _dir(Dir direction) => directionName(_en, direction);

Future<void> _pumpGame(
  WidgetTester tester, {
  int seed = 1,
  int size = 11,
}) async {
  await tester.pumpWidget(
    MaterialApp(
      home: GameScreen(random: Random(seed), size: size),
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

Future<void> _tap(WidgetTester tester, String prefix) async {
  final semantics = tester.widget<Semantics>(_byLabelPrefix(prefix));
  semantics.properties.onTap!();
  await tester.pump();
}

/// The painter currently on screen.
CustomPainter _painter(WidgetTester tester) => tester
    .widget<CustomPaint>(
      find.byWidgetPredicate(
        (w) =>
            w is CustomPaint &&
            w.painter.runtimeType.toString().contains('Maze'),
      ),
    )
    .painter!;

/// Walks the maze optimally through the arrow pad.
Future<void> _solve(WidgetTester tester, MazeGame reference) async {
  for (final direction in _directions(reference)) {
    await _tap(tester, 'Move ${_dir(direction)}');
  }
}

List<Dir> _directions(MazeGame reference) {
  final path = reference.pathBetween(reference.start, reference.goal);
  return [
    for (var i = 1; i < path.length; i++)
      Dir.values.firstWhere((d) => path[i - 1].step(d) == path[i]),
  ];
}

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('renders the shared game shell', (tester) async {
    await _pumpGame(tester);

    expect(find.byType(GameScaffold), findsOneWidget);
  });

  testWidgets('shows steps, the shortest route and best', (tester) async {
    final reference = MazeGame(size: 11, random: Random(1));
    await _pumpGame(tester);

    expect(_pillValue(tester, 'STEPS'), '0');
    expect(_pillValue(tester, 'SHORTEST'), '${reference.optimalSteps}');
    expect(_pillValue(tester, 'BEST'), '—');
  });

  testWidgets('the arrow pad moves the player through an opening', (
    tester,
  ) async {
    final reference = MazeGame(size: 11, random: Random(1));
    final open = reference.availableMoves.first;

    await _pumpGame(tester);
    await _tap(tester, 'Move ${_dir(open)}');

    expect(_pillValue(tester, 'STEPS'), '1');
  });

  testWidgets('walking into a wall costs no step', (tester) async {
    final reference = MazeGame(size: 11, random: Random(1));
    final blocked = Dir.values.firstWhere(
      (d) => !reference.availableMoves.contains(d),
    );

    await _pumpGame(tester);
    await _tap(tester, 'Move ${_dir(blocked)}');

    expect(_pillValue(tester, 'STEPS'), '0');
  });

  testWidgets('the arrow pad marks blocked directions', (tester) async {
    final reference = MazeGame(size: 11, random: Random(1));
    final blocked = Dir.values.firstWhere(
      (d) => !reference.availableMoves.contains(d),
    );
    final open = reference.availableMoves.first;

    await _pumpGame(tester);

    expect(_label(tester, 'Move ${_dir(blocked)}'), contains('blocked'));
    expect(_label(tester, 'Move ${_dir(open)}'), isNot(contains('blocked')));
  });

  testWidgets('a swipe moves the player', (tester) async {
    final reference = MazeGame(size: 11, random: Random(1));
    final open = reference.availableMoves.first;
    final offset = switch (open) {
      Dir.north => const Offset(0, -300),
      Dir.south => const Offset(0, 300),
      Dir.east => const Offset(300, 0),
      Dir.west => const Offset(-300, 0),
    };

    await _pumpGame(tester);
    await tester.fling(find.byType(GameBoard), offset, 1000);
    await tester.pump();

    expect(_pillValue(tester, 'STEPS'), '1');
  });

  testWidgets('the hint names a legal direction', (tester) async {
    await _pumpGame(tester);

    await tester.tap(find.widgetWithText(OutlinedButton, 'Hint'));
    await tester.pump();

    expect(find.textContaining('Try moving'), findsOneWidget);
  });

  testWidgets('following hints solves the maze', (tester) async {
    final reference = MazeGame(size: 11, random: Random(1));

    await _pumpGame(tester);
    await _solve(tester, reference);

    expect(find.byType(WinBanner), findsOneWidget);
    expect(_pillValue(tester, 'STEPS'), '${reference.optimalSteps}');
  });

  testWidgets('solving records a best score', (tester) async {
    final reference = MazeGame(size: 11, random: Random(1));

    await _pumpGame(tester);
    await _solve(tester, reference);

    expect(_pillValue(tester, 'BEST'), '${reference.optimalSteps}');
    expect(find.textContaining('Perfect route'), findsWidgets);
  });

  testWidgets('a run that used a hint is not recorded', (tester) async {
    // Otherwise the best score converges on the optimum for every maze and
    // stops meaning anything.
    final reference = MazeGame(size: 11, random: Random(1));

    await _pumpGame(tester);
    await tester.tap(find.widgetWithText(OutlinedButton, 'Hint'));
    await tester.pump();
    await _solve(tester, reference);

    expect(find.byType(WinBanner), findsOneWidget);
    expect(_pillValue(tester, 'BEST'), '—');
    expect(find.textContaining('used a hint'), findsWidgets);
  });

  testWidgets('solve draws the whole route', (tester) async {
    await _pumpGame(tester);

    await tester.tap(find.widgetWithText(TextButton, 'Solve'));
    await tester.pump();

    expect(find.textContaining('route is shown'), findsOneWidget);
  });

  testWidgets('a new maze repaints', (tester) async {
    // The shipped painter compared player position, size and won state but
    // not the maze, so a new maze of the same size with the player back at
    // the start compared equal on every field and never redrew.
    await _pumpGame(tester);
    final before = _painter(tester);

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

    final after = _painter(tester);
    expect(
      after.shouldRepaint(before),
      isTrue,
      reason: 'a fresh maze must redraw',
    );
  });

  testWidgets('moving repaints', (tester) async {
    final reference = MazeGame(size: 11, random: Random(1));

    await _pumpGame(tester);
    final before = _painter(tester);

    await _tap(tester, 'Move ${_dir(reference.availableMoves.first)}');

    expect(_painter(tester).shouldRepaint(before), isTrue);
  });

  testWidgets('back to start keeps the maze but clears the steps', (
    tester,
  ) async {
    final reference = MazeGame(size: 11, random: Random(1));

    await _pumpGame(tester);
    await _tap(tester, 'Move ${_dir(reference.availableMoves.first)}');
    expect(_pillValue(tester, 'STEPS'), '1');

    await tester.tap(
      find
          .descendant(
            of: find.byType(AppBar),
            matching: find.byIcon(Icons.restart_alt),
          )
          .first,
    );
    await tester.pump();

    expect(_pillValue(tester, 'STEPS'), '0');
    expect(
      _pillValue(tester, 'SHORTEST'),
      '${reference.optimalSteps}',
      reason: 'the maze itself should be unchanged',
    );
  });

  testWidgets('changing size regenerates at the new size', (tester) async {
    await _pumpGame(tester);
    final before = _pillValue(tester, 'SHORTEST');

    await tester.tap(find.widgetWithText(ChoiceChip, '19×19'));
    await tester.pumpAndSettle();

    expect(_pillValue(tester, 'STEPS'), '0');
    expect(_pillValue(tester, 'SHORTEST'), isNot(before));
  });

  testWidgets('best scores are kept per size', (tester) async {
    SharedPreferences.setMockInitialValues({
      'game_47_bestscore_11': 30,
      'game_47_bestscore_19': 90,
    });

    await _pumpGame(tester);
    await tester.pump();
    expect(_pillValue(tester, 'BEST'), '30');

    await tester.tap(find.widgetWithText(ChoiceChip, '19×19'));
    await tester.pumpAndSettle();

    expect(_pillValue(tester, 'BEST'), '90');
  });

  testWidgets('a size with no record shows a dash', (tester) async {
    SharedPreferences.setMockInitialValues({'game_47_bestscore_11': 30});

    await _pumpGame(tester);
    await tester.pump();
    expect(_pillValue(tester, 'BEST'), '30');

    await tester.tap(find.widgetWithText(ChoiceChip, '25×25'));
    await tester.pumpAndSettle();

    expect(_pillValue(tester, 'BEST'), '—');
  });

  testWidgets('help sheet explains the walls', (tester) async {
    await _pumpGame(tester);

    await tester.tap(find.byIcon(Icons.help_outline));
    await tester.pumpAndSettle();

    expect(find.textContaining('Walls block movement'), findsWidgets);
  });

  testWidgets('shows how far there is left to go', (tester) async {
    final reference = MazeGame(size: 11, random: Random(1));

    await _pumpGame(tester);

    expect(
      find.textContaining('${reference.optimalSteps} steps from here'),
      findsOneWidget,
    );
  });

  testWidgets('the maze reports its position to a screen reader', (
    tester,
  ) async {
    await _pumpGame(tester);

    expect(_label(tester, 'Maze, 11 by 11'), contains('row 1, column 1'));
  });

  testWidgets('does not overflow on a small screen', (tester) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await _pumpGame(tester, size: 25);

    expect(tester.takeException(), isNull);
  });

  testWidgets('does not overflow on a wide screen', (tester) async {
    tester.view.physicalSize = const Size(1024, 768);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await _pumpGame(tester, size: 25);

    expect(tester.takeException(), isNull);
  });

  testWidgets('the arrow pad stays reachable on a small screen', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await _pumpGame(tester, size: 25);

    for (final direction in Dir.values) {
      expect(
        find
            .byWidgetPredicate(
              (w) =>
                  w is Semantics &&
                  (w.properties.label ?? '').startsWith(
                    'Move ${_dir(direction)}',
                  ),
            )
            .evaluate(),
        isNotEmpty,
        reason: direction.name,
      );
    }
  });

  testWidgets('survives disposal while loading the best', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: GameScreen()));
    await tester.pumpWidget(const MaterialApp(home: SizedBox()));
    await tester.pump();

    expect(tester.takeException(), isNull);
  });
}
