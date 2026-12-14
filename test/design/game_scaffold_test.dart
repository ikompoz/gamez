// Tests for GameScaffold and HowToPlaySheet — the shared game shell.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/core/design/design.dart';

const _rules = GameRules(
  objective: 'Turn all the lights off.',
  rules: ['Tap a cell to toggle it.', 'Neighbours toggle too.'],
  tips: ['Work top to bottom.'],
);

Widget _wrap(Widget child) =>
    MaterialApp(theme: ThemeData(useMaterial3: true), home: child);

void main() {
  group('GameScaffold', () {
    testWidgets('renders title, status bar, body and footer', (tester) async {
      await tester.pumpWidget(
        _wrap(
          const GameScaffold(
            title: 'Lights Out',
            statusBar: Text('status'),
            body: Text('board'),
            footer: Text('footer'),
          ),
        ),
      );

      expect(find.text('Lights Out'), findsOneWidget);
      expect(find.text('status'), findsOneWidget);
      expect(find.text('board'), findsOneWidget);
      expect(find.text('footer'), findsOneWidget);
    });

    testWidgets('omits optional slots when not supplied', (tester) async {
      await tester.pumpWidget(
        _wrap(const GameScaffold(title: 'G', body: Text('board'))),
      );

      // No help or restart affordance without rules/onRestart.
      expect(find.byIcon(Icons.help_outline), findsNothing);
      expect(find.byIcon(Icons.refresh), findsNothing);
      expect(tester.takeException(), isNull);
    });

    testWidgets('restart fires immediately when confirmation is off', (
      tester,
    ) async {
      var restarts = 0;
      await tester.pumpWidget(
        _wrap(
          GameScaffold(
            title: 'G',
            body: const Text('board'),
            onRestart: () => restarts++,
          ),
        ),
      );

      await tester.tap(find.byIcon(Icons.refresh));
      await tester.pumpAndSettle();
      expect(restarts, 1);
    });

    testWidgets('restart asks first when confirmation is on', (tester) async {
      var restarts = 0;
      await tester.pumpWidget(
        _wrap(
          GameScaffold(
            title: 'G',
            body: const Text('board'),
            confirmRestart: true,
            onRestart: () => restarts++,
          ),
        ),
      );

      await tester.tap(find.byIcon(Icons.refresh));
      await tester.pumpAndSettle();

      // Dialog shown, callback not yet fired.
      expect(find.text('Start a new game?'), findsOneWidget);
      expect(restarts, 0);

      await tester.tap(find.text('New Game'));
      await tester.pumpAndSettle();
      expect(restarts, 1);
    });

    testWidgets('cancelling the confirmation does not restart', (tester) async {
      var restarts = 0;
      await tester.pumpWidget(
        _wrap(
          GameScaffold(
            title: 'G',
            body: const Text('board'),
            confirmRestart: true,
            onRestart: () => restarts++,
          ),
        ),
      );

      await tester.tap(find.byIcon(Icons.refresh));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();

      expect(restarts, 0);
      expect(find.text('Start a new game?'), findsNothing);
    });

    testWidgets('help button opens the rules sheet', (tester) async {
      await tester.pumpWidget(
        _wrap(
          const GameScaffold(
            title: 'Lights Out',
            rules: _rules,
            body: Text('board'),
          ),
        ),
      );

      await tester.tap(find.byIcon(Icons.help_outline));
      await tester.pumpAndSettle();

      expect(find.text('Turn all the lights off.'), findsOneWidget);
      expect(find.text('Tap a cell to toggle it.'), findsOneWidget);
    });

    testWidgets('shows custom actions ahead of the built-in ones', (
      tester,
    ) async {
      await tester.pumpWidget(
        _wrap(
          GameScaffold(
            title: 'G',
            body: const Text('board'),
            actions: [
              IconButton(icon: const Icon(Icons.undo), onPressed: () {}),
            ],
            onRestart: () {},
          ),
        ),
      );

      expect(find.byIcon(Icons.undo), findsOneWidget);
      expect(find.byIcon(Icons.refresh), findsOneWidget);
    });

    testWidgets('renders a banner above the footer', (tester) async {
      await tester.pumpWidget(
        _wrap(
          const GameScaffold(
            title: 'G',
            body: Text('board'),
            banner: WinBanner(outcome: GameOutcome.won, message: 'Solved'),
            footer: Text('footer'),
          ),
        ),
      );

      final bannerY = tester.getTopLeft(find.byType(WinBanner)).dy;
      final footerY = tester.getTopLeft(find.text('footer')).dy;
      expect(bannerY, lessThan(footerY));
    });

    testWidgets('does not overflow at 320x568', (tester) async {
      tester.view.physicalSize = const Size(320, 568);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(
        _wrap(
          GameScaffold(
            title: 'A Rather Long Game Title',
            rules: _rules,
            onRestart: () {},
            statusBar: const ScoreBar(
              pills: [
                ScorePill(label: 'SCORE', value: '123456'),
                ScorePill(label: 'BEST', value: '654321'),
              ],
            ),
            body: const GameBoard(child: SizedBox.expand()),
            banner: const WinBanner(
              outcome: GameOutcome.won,
              message: 'Solved!',
            ),
            footer: const Text('Tap a cell to toggle it.'),
          ),
        ),
      );

      expect(tester.takeException(), isNull);
    });
  });

  group('HowToPlaySheet', () {
    testWidgets('renders objective, numbered rules and tips', (tester) async {
      await tester.pumpWidget(
        _wrap(
          Builder(
            builder: (context) => Scaffold(
              body: Center(
                child: ElevatedButton(
                  onPressed: () => HowToPlaySheet.show(
                    context,
                    title: 'Lights Out',
                    rules: _rules,
                  ),
                  child: const Text('open'),
                ),
              ),
            ),
          ),
        ),
      );

      await tester.tap(find.text('open'));
      await tester.pumpAndSettle();

      expect(find.text('OBJECTIVE'), findsOneWidget);
      expect(find.text('HOW TO PLAY'), findsOneWidget);
      expect(find.text('TIPS'), findsOneWidget);
      expect(find.text('1'), findsOneWidget);
      expect(find.text('2'), findsOneWidget);
      expect(find.text('Work top to bottom.'), findsOneWidget);
    });

    testWidgets('hides empty sections', (tester) async {
      await tester.pumpWidget(
        _wrap(
          const Scaffold(
            body: HowToPlaySheet(
              title: 'G',
              rules: GameRules(objective: 'Win.'),
            ),
          ),
        ),
      );

      expect(find.text('OBJECTIVE'), findsOneWidget);
      expect(find.text('HOW TO PLAY'), findsNothing);
      expect(find.text('TIPS'), findsNothing);
    });
  });
}
