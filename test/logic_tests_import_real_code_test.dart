// Guardrail for the problem described in docs/PRODUCTION_PLAN.md §2.1.
//
// Every file in test/logic/ once re-implemented its game's rules inside the
// test itself, so 1340 tests passed while exercising a *copy* of the logic that
// could drift from the shipped code without any failure. Phase 2 migrated all
// 100 files to import the real implementation from package:gamez.
//
// This test fails if a logic test regresses to testing a local copy, if a game
// loses its pure logic file, or if a game has no logic test at all. With the
// migration finished there is no pending list: every game is guarded.
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  final logicDir = Directory('test/logic');
  final gamesDir = Directory('lib/games');

  List<File> logicTests() => logicDir
      .listSync()
      .whereType<File>()
      .where((f) => f.path.endsWith('_test.dart'))
      .toList();

  /// Game folders, game_01_… to game_100_…, by number.
  Map<int, Directory> games() => {
    for (final d in gamesDir.listSync().whereType<Directory>())
      if (RegExp(
            r'game_(\d+)_',
          ).firstMatch(d.uri.pathSegments[d.uri.pathSegments.length - 2])
          case final m?)
        int.parse(m[1]!): d,
  };

  test('every logic test imports real app code, not a local copy', () {
    final offenders = [
      for (final f in logicTests())
        if (!f.readAsStringSync().contains('package:gamez/'))
          f.uri.pathSegments.last,
    ];

    expect(
      offenders,
      isEmpty,
      reason:
          'These logic tests do not import package:gamez, so they test a '
          'copy of the logic rather than the shipped implementation:\n'
          '${offenders.join('\n')}\n'
          'Import the game\'s lib/games/<game>/logic.dart instead.',
    );
  });

  test('all 100 games have a pure logic file', () {
    final all = games();
    expect(all.keys.toSet(), {for (var n = 1; n <= 100; n++) n});

    final missing = [
      for (final e in all.entries)
        if (!File('${e.value.path}/logic.dart').existsSync() &&
            !e.value.listSync().whereType<File>().any(
              (f) => f.path.endsWith('logic.dart'),
            ))
          e.key,
    ];
    expect(missing, isEmpty, reason: 'Games without a logic file: $missing');
  });

  test('pure logic files do not import Flutter', () {
    final offenders = <String>[];
    for (final d in games().values) {
      for (final f in d.listSync().whereType<File>()) {
        if (!f.path.endsWith('logic.dart')) continue;
        if (f.readAsStringSync().contains('package:flutter/')) {
          offenders.add(f.path);
        }
      }
    }
    expect(offenders, isEmpty, reason: 'Logic must stay pure: $offenders');
  });

  test('every game has a logic test', () {
    final names = logicTests().map((f) => f.uri.pathSegments.last).toSet();
    final missing = [
      for (var n = 1; n <= 100; n++)
        if (!names.contains(
          'game_${n.toString().padLeft(2, '0')}_logic_test.dart',
        ))
          n,
    ];
    expect(missing, isEmpty, reason: 'Games without a logic test: $missing');
  });
}
