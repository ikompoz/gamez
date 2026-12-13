// Widget tests for the Peg Solitaire screen, and through it the PegScreen
// shared with Hi-Q.
//
// The shipped screen had the rules right but no undo, no end of game — a
// position with no jump left simply sat there — and no score beyond a win
// count. These tests cover choosing and jumping, the landing holes shown,
// undo, the end of the game solved or not, hints, and the best result.
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/core/design/design.dart';
import 'package:gamez/games/game_74_peg_solitaire/game_screen.dart';
import 'package:gamez/games/game_74_peg_solitaire/logic.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> _pumpGame(WidgetTester tester) async {
  await tester.pumpWidget(const MaterialApp(home: GameScreen()));
  await tester.pump();
}

List<String> _labels(WidgetTester tester) => tester
    .widgetList<Semantics>(find.byType(Semantics))
    .map((w) => w.properties.label)
    .whereType<String>()
    .where((l) => l.startsWith('Row '))
    .toList();

Finder _hole(int r, int c) => find.byWidgetPredicate(
      (w) =>
          w is Semantics &&
          (w.properties.label ?? '').startsWith('Row ${r + 1} column ${c + 1},'),
    );

String _label(WidgetTester tester, int r, int c) => _labels(tester)
    .firstWhere((l) => l.startsWith('Row ${r + 1} column ${c + 1},'));

ScorePill _pill(WidgetTester tester, String label) =>
    tester.widget<ScorePill>(
      find.byWidgetPredicate(
        (w) => w is ScorePill && w.label.toUpperCase().contains(label),
      ),
    );

Future<void> _jump(WidgetTester tester, (int, int) from, (int, int) to) async {
  await tester.tap(_hole(from.$1, from.$2).first);
  await tester.pump();
  await tester.tap(_hole(to.$1, to.$2).first);
  await tester.pump();
}

/// A random game played on the logic until it sticks, unsolved.
List<Jump> _stuckGame() {
  for (var seed = 0;; seed++) {
    final random = Random(seed);
    final game = PegGame(kEnglishBoard);
    final path = <Jump>[];
    while (!game.isStuck) {
      final jumps = game.legalJumps;
      final j = jumps[random.nextInt(jumps.length)];
      game.jump(j.$1, j.$3);
      path.add(j);
    }
    if (!game.isSolved) return path;
  }
}

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  group('the board', () {
    testWidgets('renders the shared game shell', (tester) async {
      await _pumpGame(tester);

      expect(find.byType(GameScaffold), findsOneWidget);
      expect(find.text('Peg Solitaire'), findsOneWidget);
    });

    testWidgets('is the 33-hole cross with the centre empty', (tester) async {
      await _pumpGame(tester);

      expect(_labels(tester).length, 33);
      expect(_labels(tester).where((l) => l.contains(', peg')).length, 32);
      expect(_label(tester, 3, 3), contains('empty'));
      expect(_label(tester, 3, 3), contains('finish hole'));
    });
  });

  group('jumping', () {
    testWidgets('choosing a peg shows where it can land', (tester) async {
      await _pumpGame(tester);

      await tester.tap(_hole(1, 3).first);
      await tester.pump();

      expect(_label(tester, 1, 3), contains('selected'));
      expect(_label(tester, 3, 3), contains('can land here'));
      expect(_labels(tester).where((l) => l.contains('can land here')).length,
          1);
    });

    testWidgets('a jump removes the peg jumped over', (tester) async {
      await _pumpGame(tester);

      await _jump(tester, (1, 3), (3, 3));

      expect(_label(tester, 1, 3), contains('empty'));
      expect(_label(tester, 2, 3), contains('empty'));
      expect(_label(tester, 3, 3), contains('peg'));
      expect(_pill(tester, 'PEGS').value, '31');
      expect(_pill(tester, 'JUMPS').value, '1');
    });

    testWidgets('a peg with no jump says so', (tester) async {
      await _pumpGame(tester);

      await tester.tap(_hole(0, 3).first);
      await tester.pump();

      expect(find.text('That peg has no jump.'), findsOneWidget);
    });

    testWidgets('a hole it cannot reach is refused', (tester) async {
      await _pumpGame(tester);
      await _jump(tester, (1, 3), (3, 3));

      await _jump(tester, (5, 3), (2, 3));

      expect(find.textContaining('jumps over one neighbour'), findsOneWidget);
      expect(_pill(tester, 'JUMPS').value, '1');
    });

    testWidgets('undo puts the pegs back', (tester) async {
      await _pumpGame(tester);
      await _jump(tester, (1, 3), (3, 3));

      await tester.tap(find.byTooltip('Undo'));
      await tester.pump();

      expect(_label(tester, 1, 3), contains('peg'));
      expect(_label(tester, 2, 3), contains('peg'));
      expect(_label(tester, 3, 3), contains('empty'));
    });
  });

  group('the end of the game', () {
    testWidgets('one peg in the centre wins and records a best of 1',
        (tester) async {
      final plan = PegGame(kEnglishBoard).solve()!;
      await _pumpGame(tester);
      for (final j in plan) {
        await _jump(tester, j.$1, j.$3);
      }
      await tester.pumpAndSettle();

      final banner = tester.widget<WinBanner>(find.byType(WinBanner));
      expect(banner.outcome, GameOutcome.won);
      final prefs = await SharedPreferences.getInstance();
      expect(prefs.getInt('game_74_bestscore'), 1);
    });

    testWidgets('a game with no jump left ends and records what is left',
        (tester) async {
      // The shipped screen never ended a stuck game.
      final path = _stuckGame();
      final left = 32 - path.length;
      await _pumpGame(tester);
      for (final j in path) {
        await _jump(tester, j.$1, j.$3);
      }
      await tester.pumpAndSettle();

      final banner = tester.widget<WinBanner>(find.byType(WinBanner));
      expect(banner.outcome, GameOutcome.lost);
      expect(find.text('$left pegs left'), findsOneWidget);
      final prefs = await SharedPreferences.getInstance();
      expect(prefs.getInt('game_74_bestscore'), left);
    });

    testWidgets('a hint means the result is not recorded', (tester) async {
      await _pumpGame(tester);
      for (var i = 0; i < 31; i++) {
        await tester.tap(find.text('Hint'));
        await tester.pump();
      }
      await tester.pumpAndSettle();

      expect(find.textContaining('used a hint'), findsOneWidget);
      final prefs = await SharedPreferences.getInstance();
      expect(prefs.getInt('game_74_bestscore'), isNull);
    });

    testWidgets('a hint says when the position cannot be finished',
        (tester) async {
      // Ten jumps that lose the puzzle while jumps remain, found by search
      // and fixed here so the test stays fast: proving an early position
      // lost can take a second or more.
      const losing = [
        ((3, 5), (3, 3)),
        ((3, 2), (3, 4)),
        ((5, 3), (3, 3)),
        ((2, 3), (4, 3)),
        ((0, 3), (2, 3)),
        ((5, 2), (3, 2)),
        ((3, 1), (3, 3)),
        ((3, 4), (3, 2)),
        ((2, 2), (4, 2)),
        ((5, 4), (3, 4)),
      ];
      final check = PegGame(kEnglishBoard);
      for (final (from, to) in losing) {
        expect(check.jump(from, to), isTrue);
      }
      expect(check.isStuck, isFalse, reason: 'still playable');
      expect(check.hint().$1, PegHint.deadEnd, reason: 'but really lost');

      await _pumpGame(tester);
      for (final (from, to) in losing) {
        await _jump(tester, from, to);
      }
      await tester.tap(find.text('Hint'));
      await tester.pump();

      expect(find.textContaining('cannot be finished'), findsOneWidget);
    });
  });

  group('best and controls', () {
    testWidgets('a stored best is shown', (tester) async {
      SharedPreferences.setMockInitialValues({'game_74_bestscore': 3});

      await _pumpGame(tester);
      await tester.pump();

      expect(_pill(tester, 'BEST').value, '3 left');
    });

    testWidgets('restart sets the board up again', (tester) async {
      await _pumpGame(tester);
      await _jump(tester, (1, 3), (3, 3));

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
        await tester.pumpAndSettle();
      }

      expect(_pill(tester, 'PEGS').value, '32');
    });

    testWidgets('fits a small screen', (tester) async {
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
  });
}
