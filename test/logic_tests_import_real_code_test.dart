// Guardrail for the problem described in docs/PRODUCTION_PLAN.md §2.1.
//
// Every file in test/logic/ once re-implemented its game's rules inside the
// test itself, so 1340 tests passed while exercising a *copy* of the logic that
// could drift from the shipped code without any failure. Phase 2 migrates those
// files to import the real implementation from package:gamez.
//
// This test fails if a migrated file regresses, or if a new logic test is added
// that tests a local copy instead of real code. It is the mechanism that keeps
// the suite honest.
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// Games whose logic has not yet been extracted (Phase 2 pending).
///
/// Remove an entry as its game is migrated. When this set is empty, delete it
/// and this test guards all 100 games unconditionally.
const Set<String> kPendingExtraction = {
  'game_38_logic_test.dart',
  'game_39_logic_test.dart',
  'game_40_logic_test.dart',
  'game_41_logic_test.dart',
  'game_42_logic_test.dart',
  'game_43_logic_test.dart',
  'game_44_logic_test.dart',
  'game_45_logic_test.dart',
  'game_46_logic_test.dart',
  'game_47_logic_test.dart',
  'game_48_logic_test.dart',
  'game_49_logic_test.dart',
  'game_50_logic_test.dart',
  'game_51_logic_test.dart',
  'game_52_logic_test.dart',
  'game_53_logic_test.dart',
  'game_54_logic_test.dart',
  'game_55_logic_test.dart',
  'game_56_logic_test.dart',
  'game_57_logic_test.dart',
  'game_58_logic_test.dart',
  'game_59_logic_test.dart',
  'game_60_logic_test.dart',
  'game_61_logic_test.dart',
  'game_62_logic_test.dart',
  'game_63_logic_test.dart',
  'game_64_logic_test.dart',
  'game_65_logic_test.dart',
  'game_66_logic_test.dart',
  'game_67_logic_test.dart',
  'game_68_logic_test.dart',
  'game_69_logic_test.dart',
  'game_70_logic_test.dart',
  'game_71_logic_test.dart',
  'game_72_logic_test.dart',
  'game_73_logic_test.dart',
  'game_74_logic_test.dart',
  'game_75_logic_test.dart',
  'game_76_logic_test.dart',
  'game_77_logic_test.dart',
  'game_78_logic_test.dart',
  'game_79_logic_test.dart',
  'game_80_logic_test.dart',
  'game_81_logic_test.dart',
  'game_82_logic_test.dart',
  'game_83_logic_test.dart',
  'game_84_logic_test.dart',
  'game_85_logic_test.dart',
  'game_86_logic_test.dart',
  'game_87_logic_test.dart',
  'game_88_logic_test.dart',
  'game_89_logic_test.dart',
  'game_90_logic_test.dart',
  'game_91_logic_test.dart',
  'game_92_logic_test.dart',
  'game_93_logic_test.dart',
  'game_94_logic_test.dart',
  'game_95_logic_test.dart',
  'game_96_logic_test.dart',
  'game_97_logic_test.dart',
  'game_98_logic_test.dart',
  'game_99_logic_test.dart',
  'game_100_logic_test.dart',
};

void main() {
  final logicDir = Directory('test/logic');

  test('test/logic exists and is populated', () {
    expect(logicDir.existsSync(), isTrue,
        reason: 'Expected test/logic/ to exist.');
    expect(
      logicDir.listSync().whereType<File>().where(
            (f) => f.path.endsWith('_test.dart'),
          ),
      isNotEmpty,
    );
  });

  test('migrated logic tests import real app code, not a local copy', () {
    final offenders = <String>[];

    for (final entity in logicDir.listSync().whereType<File>()) {
      if (!entity.path.endsWith('_test.dart')) continue;
      final name = entity.uri.pathSegments.last;
      if (kPendingExtraction.contains(name)) continue;

      final source = entity.readAsStringSync();
      if (!source.contains('package:gamez/')) {
        offenders.add(name);
      }
    }

    expect(
      offenders,
      isEmpty,
      reason: 'These logic tests do not import package:gamez, so they test a '
          'copy of the logic rather than the shipped implementation:\n'
          '${offenders.join('\n')}\n'
          'Extract the game logic into lib/games/<game>/logic.dart and import '
          'it, or add the file to kPendingExtraction if it is not migrated yet.',
    );
  });

  test('the pending list only names files that exist', () {
    // Stops the list from silently protecting a file that has been renamed or
    // deleted, which would hide a real regression.
    final actual = logicDir
        .listSync()
        .whereType<File>()
        .map((f) => f.uri.pathSegments.last)
        .where((name) => name.endsWith('_test.dart'))
        .toSet();

    expect(
      kPendingExtraction.difference(actual),
      isEmpty,
      reason: 'kPendingExtraction names files that no longer exist.',
    );
  });

  test('the pending list has no stale entries', () {
    // A file that already imports package:gamez has been migrated, so
    // listing it as pending exempts it from the check above for no reason.
    // Game 24 sat here for thirteen games after it was migrated, which
    // meant the guardrail silently stopped covering it — exactly the kind
    // of hole this file exists to prevent.
    final stale = <String>[];

    for (final name in kPendingExtraction) {
      final file = File('test/logic/$name');
      if (!file.existsSync()) continue;

      if (file.readAsStringSync().contains('package:gamez/')) {
        stale.add(name);
      }
    }

    expect(
      stale,
      isEmpty,
      reason: 'These logic tests already import real code, so they are '
          'migrated and must be removed from kPendingExtraction:\n'
          '${stale.join('\n')}',
    );
  });

  test('migration progress is reported', () {
    final total = logicDir
        .listSync()
        .whereType<File>()
        .where((f) => f.path.endsWith('_test.dart'))
        .length;
    final migrated = total - kPendingExtraction.length;

    // Not an assertion about a target — this surfaces progress in test output
    // so Phase 2 completion is visible without reading the plan.
    // ignore: avoid_print
    print('Phase 2 logic extraction: $migrated/$total games migrated.');
    expect(migrated, greaterThanOrEqualTo(0));
  });
}
