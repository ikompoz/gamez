// Logic tests for Mirror Maze.
//
// The shipped game had nothing to work out: unlimited mirrors and one
// target, so its two puzzles needed one and two mirrors respectively; and
// it won only when the target was the *last* square the beam crossed, so
// a beam passing through the target did not count. These tests drive the
// real engine, check the solver against brute force, and rebuild every
// level.
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/games/game_80_mirror_maze/logic.dart';

/// A level from a picture: `.` empty, `#` wall, `o` target, `/` and `\`
/// fixed mirrors. The laser enters at the left of row [row], heading right.
MirrorLevel _level(List<String> rows, {int row = 0, int mirrors = 9}) {
  Cell cellOf(String ch) => switch (ch) {
    '#' => Cell.wall,
    'o' => Cell.target,
    '/' => Cell.slash,
    r'\' => Cell.backslash,
    _ => Cell.empty,
  };
  return MirrorLevel(
    grid: [
      for (final line in rows) [for (final ch in line.split('')) cellOf(ch)],
    ],
    source: (row, 0),
    heading: (0, 1),
    mirrors: mirrors,
  );
}

/// The fewest mirrors by trying every placement. Only for tiny grids.
int? _brute(MirrorLevel level, int limit) {
  final free = [
    for (var r = 0; r < level.size; r++)
      for (var c = 0; c < level.size; c++)
        if (level.grid[r][c] == Cell.empty) (r, c),
  ];
  for (var k = 0; k <= limit; k++) {
    bool tryFrom(int start, MirrorGame game, int left) {
      if (game.isSolved) return true;
      if (left == 0) return false;
      for (var i = start; i < free.length; i++) {
        final (r, c) = free[i];
        for (final m in const [Cell.slash, Cell.backslash]) {
          game.place(r, c, m);
          if (tryFrom(i + 1, game, left - 1)) return true;
          game.place(r, c, null);
        }
      }
      return false;
    }

    final game = MirrorGame(
      MirrorLevel(
        grid: level.grid,
        source: level.source,
        heading: level.heading,
        mirrors: k,
      ),
    );
    if (tryFrom(0, game, k)) return k;
  }
  return null;
}

void main() {
  group('mirrors', () {
    test('/ turns a rightward beam up, \\ turns it down', () {
      expect(reflect(Cell.slash, (0, 1)), (-1, 0));
      expect(reflect(Cell.backslash, (0, 1)), (1, 0));
      expect(reflect(Cell.slash, (1, 0)), (0, -1));
      expect(reflect(Cell.empty, (1, 0)), (1, 0));
    });
  });

  group('the beam', () {
    test('runs straight to the edge through empty squares and targets', () {
      final game = MirrorGame(_level(const ['..o.', '....', '....', '....']));

      expect(game.beam, [(0, 0), (0, 1), (0, 2), (0, 3)]);
    });

    test('stops at a wall', () {
      final game = MirrorGame(_level(const ['.#o.', '....', '....', '....']));

      expect(game.beam, [(0, 0)]);
    });

    test('turns at a mirror', () {
      final game = MirrorGame(_level(const [r'.\..', '....', '.o..', '....']));

      expect(game.beam, [(0, 0), (0, 1), (1, 1), (2, 1), (3, 1)]);
      expect(game.litTargets, {(2, 1)});
    });

    test('a beam that loops back on itself stops', () {
      final game = MirrorGame(
        _level(const [r'.\/.', '....', r'.\/.', '....'], row: 0),
      );
      // Fixed mirrors make a closed square the beam would circle forever.
      expect(game.beam.length, lessThan(40));
    });
  });

  group('winning', () {
    test('a beam passing through every target wins', () {
      // The shipped check wanted the target to be the beam's last square;
      // here it is in the middle of the beam, which must count.
      final game = MirrorGame(_level(const ['.o..', '....', '....', '....']));

      expect(game.beam.last, isNot((0, 1)));
      expect(game.isSolved, isTrue);
    });

    test('every target must be lit, not just one', () {
      final game = MirrorGame(_level(const ['.o..', '....', '..o.', '....']));

      expect(game.litTargets.length, 1);
      expect(game.isSolved, isFalse);
    });
  });

  group('placing', () {
    test('a free square cycles empty, /, \\, empty', () {
      // (3, 3) is off the beam, so no step solves the level part-way.
      final game = MirrorGame(_level(const ['....', '....', '..o.', '....']));

      game.cycle(3, 3);
      expect(game.cellAt(3, 3), Cell.slash);
      game.cycle(3, 3);
      expect(game.cellAt(3, 3), Cell.backslash);
      game.cycle(3, 3);
      expect(game.cellAt(3, 3), Cell.empty);
      expect(game.moves, 3);
    });

    test('walls, targets and fixed mirrors cannot take a mirror', () {
      final game = MirrorGame(_level(const ['#o/.', '....', '....', '....']));

      expect(game.cycle(0, 0), isFalse);
      expect(game.cycle(0, 1), isFalse);
      expect(game.cycle(0, 2), isFalse);
    });

    test('no more mirrors than the level allows', () {
      final game = MirrorGame(
        _level(const ['....', '....', '..o.', '....'], mirrors: 1),
      );

      expect(game.cycle(1, 1), isTrue);
      expect(game.mirrorsLeft, 0);
      expect(game.cycle(1, 2), isFalse);
      expect(game.cycle(1, 1), isTrue, reason: 'turning one is fine');
    });

    test('reset clears placed mirrors', () {
      final game = MirrorGame(_level(const ['....', '....', '..o.', '....']));
      game.cycle(0, 2);
      game.reset();

      expect(game.mirrorsPlaced, 0);
      expect(game.moves, 0);
    });
  });

  group('the solver', () {
    test('finds the fewest mirrors, agreeing with brute force', () {
      final random = Random(7);
      var checked = 0;
      for (var trial = 0; trial < 600 && checked < 60; trial++) {
        final rows = [
          for (var r = 0; r < 4; r++)
            [
              for (var c = 0; c < 4; c++)
                // Fixed mirrors make the beam come back across squares
                // it has already crossed — the case where a mirror may
                // not be placed after all.
                switch (random.nextInt(12)) {
                  0 => '#',
                  1 || 2 => 'o',
                  3 => '/',
                  4 => r'\',
                  _ => '.',
                },
            ].join(),
        ];
        if (rows[0][0] != '.') continue;
        final level = _level(rows);
        if (MirrorGame(level).targets.isEmpty) continue;
        final fast = MirrorGame.solve(level, limit: 3)?.$1;
        final slow = _brute(level, 3);
        expect(fast, slow, reason: rows.join('/'));
        checked++;
      }
      expect(checked, 60);
    });

    test('a square the beam crossed straight cannot take a mirror later', () {
      // Found by search: allowing it, the solver claimed two mirrors would
      // do here — but a mirror on a square the beam already crossed would
      // also turn the beam on that first pass, so no two mirrors work.
      final level = _level(const [
        r'.\#./',
        r'..\..',
        r'o//\.',
        '.o...',
        r'o\.//',
      ], row: 1);

      expect(_brute(level, 2), isNull);
      expect(MirrorGame.solve(level, limit: 2), isNull);
    });

    test('its placement really solves the level', () {
      final level = levelAt(9);
      final (count, placement) = MirrorGame.solve(level)!;
      final game = MirrorGame(level);
      for (final MapEntry(:key, :value) in placement.entries) {
        game.place(key.$1, key.$2, value);
      }

      expect(game.mirrorsPlaced, count);
      expect(game.isSolved, isTrue);
    });
  });

  group('the levels', () {
    test('there are twenty, each needing exactly its mirrors', () {
      // The shipped puzzles needed one and two mirrors, with no limit.
      expect(kMirrorLevels.length, 20);
      for (var i = 0; i < kMirrorLevels.length; i++) {
        final level = levelAt(i);
        final (spec, _) = kMirrorLevels[i];
        expect(level.mirrors, spec.turns, reason: 'level ${i + 1}');
        expect(
          MirrorGame.solve(level)!.$1,
          level.mirrors,
          reason: 'no shortcut with fewer',
        );
      }
    });

    test('they grow and differ', () {
      final mirrors = [for (var i = 0; i < 20; i++) levelAt(i).mirrors];
      for (var i = 1; i < 20; i++) {
        expect(mirrors[i], greaterThanOrEqualTo(mirrors[i - 1]));
      }
      expect(mirrors.first, 1);
      expect(mirrors.last, 7);
      final pictures = {
        for (var i = 0; i < 20; i++)
          levelAt(i).grid.map((r) => r.join()).join(),
      };
      expect(pictures.length, 20);
    });

    test('no level starts solved', () {
      for (var i = 0; i < 20; i++) {
        expect(MirrorGame(levelAt(i)).isSolved, isFalse, reason: '$i');
      }
    });

    test('hints solve a level within its mirrors', () {
      final game = MirrorGame(levelAt(14));
      for (var i = 0; i < 20 && !game.isSolved; i++) {
        expect(game.hint(), isNotNull);
      }
      expect(game.isSolved, isTrue);
      expect(game.mirrorsLeft, 0);
    });

    test('a hint takes away a wrong mirror first', () {
      final game = MirrorGame(levelAt(5));
      final (_, answer) = MirrorGame.solve(levelAt(5))!;
      // A mirror somewhere the answer has none.
      final wrong = [
        for (var r = 0; r < game.size; r++)
          for (var c = 0; c < game.size; c++)
            if (game.isFree(r, c) && !answer.containsKey((r, c))) (r, c),
      ].first;
      game.place(wrong.$1, wrong.$2, Cell.slash);

      expect(game.hint(), wrong);
      expect(game.isPlaced(wrong.$1, wrong.$2), isFalse);
    });
  });
}
