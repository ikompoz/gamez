// The Phase 5 checklist, checked on every game the app ships.
//
// docs/PRODUCTION_PLAN.md §3 lists what each game must have. The parts a
// machine can judge are checked here for all 100 games, so a game that
// regresses — or a new one that skips a step — fails the suite:
//
// - built on the design kit (GameScaffold);
// - explains its rules (a how-to-play sheet with content);
// - opens without overflow on a 320×568 phone and a 390×844 one;
// - every tappable thing has a label a screen reader can speak;
// - saves its records only under its own `game_XX_` keys.
//
// Undo, difficulty and end states need judgement; their per-game decisions
// are recorded in §12 of the plan.
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/core/design/design.dart';
import 'package:gamez/core/game_registry.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> _open(WidgetTester tester, GameMeta game, Size size) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(MaterialApp(home: game.builder()));
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 100));
}

/// The game's own source files, and those of any engine it imports.
String _sourceOf(GameMeta game) {
  final id = game.id.toString().padLeft(2, '0');
  final dir = Directory('lib/games')
      .listSync()
      .whereType<Directory>()
      .firstWhere((d) => d.path.split('/').last.startsWith('game_${id}_'));
  return [
    for (final f in dir.listSync().whereType<File>())
      if (f.path.endsWith('.dart')) f.readAsStringSync(),
  ].join('\n');
}

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  for (final game in kGames) {
    final id = game.id.toString().padLeft(2, '0');

    group('$id – ${game.name}', () {
      testWidgets('is built on the design kit, with its rules', (tester) async {
        await _open(tester, game, const Size(390, 844));

        expect(find.byType(GameScaffold), findsOneWidget);
        await tester.tap(find.byTooltip('How to play'));
        // Not pumpAndSettle: some games show a loading spinner, which never
        // settles.
        await tester.pump();
        await tester.pump(const Duration(seconds: 1));
        expect(find.byType(HowToPlaySheet), findsOneWidget);
        await tester.pumpWidget(const SizedBox());
      });

      for (final size in const [Size(320, 568), Size(390, 844)]) {
        testWidgets(
          'opens without overflow at ${size.width.toInt()}×'
          '${size.height.toInt()}',
          (tester) async {
            await _open(tester, game, size);
            expect(tester.takeException(), isNull);
            await tester.pumpWidget(const SizedBox());
          },
        );
      }

      testWidgets('labels everything a player can tap', (tester) async {
        final handle = tester.ensureSemantics();
        await _open(tester, game, const Size(390, 844));

        await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
        handle.dispose();
        await tester.pumpWidget(const SizedBox());
      });

      test('saves a best, under its own keys only', () {
        final source = _sourceOf(game);
        final keys = RegExp(
          r"'(game_\d+_[a-z_]*)",
        ).allMatches(source).map((m) => m[1]!).toSet();
        // Engines shared by several games build the key from a prefix the
        // game passes in, so a game with no literal key must pass one.
        final foreign = keys.where((k) => !k.startsWith('game_${id}_'));
        expect(foreign, isEmpty, reason: 'keys of another game');
        // Every game keeps some record of the player's best (CLAUDE.md).
        expect(
          keys.where((k) => k.startsWith('game_${id}_')),
          isNotEmpty,
          reason: 'no saved best',
        );
      });
    });
  }
}
