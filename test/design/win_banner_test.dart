// Tests for WinBanner — the shared end-of-round banner.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/core/design/design.dart';

Widget _wrap(Widget child) => MaterialApp(
  theme: ThemeData(useMaterial3: true),
  home: Scaffold(body: child),
);

void main() {
  testWidgets('shows the message for a win', (tester) async {
    await tester.pumpWidget(
      _wrap(
        const WinBanner(
          outcome: GameOutcome.won,
          message: 'Solved in 14 moves',
        ),
      ),
    );

    expect(find.text('Solved in 14 moves'), findsOneWidget);
    expect(find.byIcon(Icons.check_circle), findsOneWidget);
  });

  testWidgets('shows a loss icon for a loss', (tester) async {
    await tester.pumpWidget(
      _wrap(const WinBanner(outcome: GameOutcome.lost, message: 'Game Over')),
    );

    expect(find.byIcon(Icons.cancel), findsOneWidget);
  });

  testWidgets('shows a draw icon for a draw', (tester) async {
    await tester.pumpWidget(
      _wrap(const WinBanner(outcome: GameOutcome.draw, message: 'Draw')),
    );

    expect(find.byIcon(Icons.handshake), findsOneWidget);
  });

  testWidgets('announces and decorates a new record', (tester) async {
    await tester.pumpWidget(
      _wrap(
        const WinBanner(
          outcome: GameOutcome.won,
          message: 'Solved in 9 moves',
          isNewRecord: true,
        ),
      ),
    );

    expect(find.text('New personal best!'), findsOneWidget);
    // The trophy replaces the ordinary outcome icon.
    expect(find.byIcon(Icons.emoji_events), findsOneWidget);
    expect(find.byIcon(Icons.check_circle), findsNothing);
  });

  testWidgets('omits the record line when not a record', (tester) async {
    await tester.pumpWidget(
      _wrap(const WinBanner(outcome: GameOutcome.won, message: 'Solved')),
    );

    expect(find.text('New personal best!'), findsNothing);
  });

  testWidgets('renders the optional detail line', (tester) async {
    await tester.pumpWidget(
      _wrap(
        const WinBanner(
          outcome: GameOutcome.won,
          message: 'Solved',
          detail: 'Previous best: 18',
        ),
      ),
    );

    expect(find.text('Previous best: 18'), findsOneWidget);
  });

  testWidgets('play-again button fires its callback', (tester) async {
    var taps = 0;
    await tester.pumpWidget(
      _wrap(
        WinBanner(
          outcome: GameOutcome.won,
          message: 'Solved',
          onPlayAgain: () => taps++,
        ),
      ),
    );

    await tester.tap(find.text('New Game'));
    expect(taps, 1);
  });

  testWidgets('hides the button when no callback is given', (tester) async {
    await tester.pumpWidget(
      _wrap(const WinBanner(outcome: GameOutcome.won, message: 'Solved')),
    );

    expect(find.byType(FilledButton), findsNothing);
  });

  testWidgets('honours a custom action label', (tester) async {
    await tester.pumpWidget(
      _wrap(
        WinBanner(
          outcome: GameOutcome.won,
          message: 'Solved',
          playAgainLabel: 'Next Level',
          onPlayAgain: () {},
        ),
      ),
    );

    expect(find.text('Next Level'), findsOneWidget);
  });

  testWidgets('is a live region so screen readers announce the result', (
    tester,
  ) async {
    final handle = tester.ensureSemantics();
    await tester.pumpWidget(
      _wrap(const WinBanner(outcome: GameOutcome.won, message: 'Solved')),
    );

    expect(
      tester.getSemantics(find.byType(WinBanner)),
      matchesSemantics(
        isLiveRegion: true,
        hasImplicitScrolling: false,
        label: 'Solved',
        children: const [],
      ),
    );
    handle.dispose();
  });
}
