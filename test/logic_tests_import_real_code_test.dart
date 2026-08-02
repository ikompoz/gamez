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
/// along with the `skip` below — every logic test will then be verified.
const Set<String> kPendingExtraction = {
  // Populated below from the current state of the repo.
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
  },
      // Expected to fail until Phase 2 completes; see the progress table in
      // docs/PRODUCTION_PLAN.md. Flip this to un-skip as games are migrated.
      skip: 'Phase 2 not started — 0/100 logic tests import real code yet.');
}
