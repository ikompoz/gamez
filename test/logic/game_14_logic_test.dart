// Tests for Sokoban — exercises the REAL implementation from package:gamez.
// See docs/PRODUCTION_PLAN.md §2.1.
import 'dart:collection';

import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/games/game_14_sokoban/logic.dart';

/// Breadth-first search over (player, boxes) states.
///
/// Sokoban levels are hand-authored, and an unsolvable one is unshippable —
/// the player would have no way to know they were wasting their time. This
/// proves every level in the library can actually be finished.
bool _isSolvable(SokobanGame level, {int stateLimit = 500000}) {
  if (level.isSolved) return true;

  String keyOf(Cell player, Set<Cell> boxes) {
    final sorted = boxes.toList()
      ..sort((a, b) => a.$1 != b.$1 ? a.$1 - b.$1 : a.$2 - b.$2);
    return '${player.$1},${player.$2}|'
        '${sorted.map((c) => '${c.$1}.${c.$2}').join(';')}';
  }

  (Cell, Set<Cell>)? step(Cell player, Set<Cell> boxes, Move move) {
    final target = (player.$1 + move.dRow, player.$2 + move.dCol);
    if (level.isWall(target)) return null;
    if (!boxes.contains(target)) return (target, boxes);

    final beyond = (target.$1 + move.dRow, target.$2 + move.dCol);
    if (level.isWall(beyond) || boxes.contains(beyond)) return null;

    return (target, Set<Cell>.of(boxes)..remove(target)..add(beyond));
  }

  final seen = <String>{keyOf(level.player, level.boxes)};
  final queue = Queue<(Cell, Set<Cell>)>()..add((level.player, level.boxes));
  var explored = 0;

  while (queue.isNotEmpty && explored < stateLimit) {
    final (player, boxes) = queue.removeFirst();
    explored++;

    for (final move in Move.values) {
      final next = step(player, boxes, move);
      if (next == null) continue;

      if (level.goals.every(next.$2.contains)) return true;
      if (seen.add(keyOf(next.$1, next.$2))) queue.add(next);
    }
  }
  return false;
}

void main() {
  group('level library', () {
    test('meets the documented level count', () {
      // CLAUDE.md asks for 10+; the game shipped with four.
      expect(kSokobanLevels.length, greaterThanOrEqualTo(10));
    });

    test('every level is solvable', () {
      final unsolvable = <String>[];

      for (var i = 0; i < kSokobanLevels.length; i++) {
        final game = SokobanGame(levelIndex: i);
        if (!_isSolvable(game)) {
          unsolvable.add('$i (${kSokobanLevels[i].name})');
        }
      }

      expect(unsolvable, isEmpty,
          reason: 'unsolvable levels: ${unsolvable.join(', ')}');
    });

    test('every level has as many boxes as goals', () {
      for (var i = 0; i < kSokobanLevels.length; i++) {
        final game = SokobanGame(levelIndex: i);
        expect(game.boxes.length, game.goals.length,
            reason: '${kSokobanLevels[i].name} is mismatched');
      }
    });

    test('every level has at least one goal and a player', () {
      for (var i = 0; i < kSokobanLevels.length; i++) {
        final game = SokobanGame(levelIndex: i);
        expect(game.goals, isNotEmpty, reason: kSokobanLevels[i].name);
        expect(game.isWall(game.player), isFalse,
            reason: '${kSokobanLevels[i].name} starts inside a wall');
      }
    });

    test('no level starts already solved', () {
      for (var i = 0; i < kSokobanLevels.length; i++) {
        expect(SokobanGame(levelIndex: i).isSolved, isFalse,
            reason: kSokobanLevels[i].name);
      }
    });

    test('levels are named', () {
      for (final level in kSokobanLevels) {
        expect(level.name.trim(), isNotEmpty);
      }
    });

    test('the level index wraps', () {
      final first = SokobanGame(levelIndex: 0);
      final wrapped = SokobanGame(levelIndex: kSokobanLevels.length);
      expect(wrapped.levelName, first.levelName);
    });
  });

  group('parsing', () {
    test('reads walls, goals, boxes and the player', () {
      final game = SokobanGame.fromRows(const [
        '#####',
        r'#@$.#',
        '#####',
      ]);

      expect(game.player, (1, 1));
      expect(game.boxes, {(1, 2)});
      expect(game.goals, {(1, 3)});
      expect(game.isWall((0, 0)), isTrue);
      expect(game.isWall((1, 1)), isFalse);
    });

    test('a box already on a goal is both', () {
      final game = SokobanGame.fromRows(const [
        '#####',
        '#@*.#',
        '#####',
      ]);

      expect(game.boxes, contains((1, 2)));
      expect(game.goals, contains((1, 2)));
      expect(game.boxesOnGoals, 1);
    });

    test('a player standing on a goal is both', () {
      final game = SokobanGame.fromRows(const [
        '#####',
        r'#+$.#',
        '#####',
      ]);

      expect(game.player, (1, 1));
      expect(game.goals, contains((1, 1)));
    });

    test('ragged rows are padded with wall', () {
      final game = SokobanGame.fromRows(const [
        '#####',
        r'#@$.#',
        '##',
      ]);

      expect(game.isWall((2, 4)), isTrue);
    });
  });

  group('movement', () {
    // Every fixture needs a goal and a box: a board with no goals would be
    // vacuously solved and refuse all movement.
    SokobanGame open() => SokobanGame.fromRows(const [
          '#####',
          '#  .#',
          '# @ #',
          r'#$  #',
          '#####',
        ]);

    test('walking into floor moves the player', () {
      final game = open();

      expect(game.move(Move.up), MoveOutcome.walked);
      expect(game.player, (1, 2));
      expect(game.moves, 1);
    });

    test('walking into a wall is blocked', () {
      final game = SokobanGame.fromRows(const [
        '####',
        r'#@.#',
        r'#$ #',
        '####',
      ]);

      expect(game.move(Move.up), MoveOutcome.blocked);
      expect(game.player, (1, 1));
      expect(game.moves, 0, reason: 'a blocked move is not a move');
    });

    test('every direction works', () {
      final game = open();

      game.move(Move.up);
      expect(game.player, (1, 2));
      game.move(Move.down);
      expect(game.player, (2, 2));
      game.move(Move.left);
      expect(game.player, (2, 1));
      game.move(Move.right);
      expect(game.player, (2, 2));
    });
  });

  group('pushing', () {
    test('pushing a box into floor moves both', () {
      final game = SokobanGame.fromRows(const [
        '######',
        r'#@$ .#',
        '######',
      ]);

      expect(game.move(Move.right), MoveOutcome.pushed);
      expect(game.player, (1, 2));
      expect(game.boxes, {(1, 3)});
      expect(game.pushes, 1);
    });

    test('a box against a wall cannot be pushed', () {
      final game = SokobanGame.fromRows(const [
        '#####',
        r'#@$##',
        '#####',
      ]);

      expect(game.move(Move.right), MoveOutcome.blocked);
      expect(game.boxes, {(1, 2)});
      expect(game.pushes, 0);
    });

    test('a box against another box cannot be pushed', () {
      final game = SokobanGame.fromRows(const [
        '#######',
        r'#@$$ .#',
        '#######',
      ]);

      expect(game.move(Move.right), MoveOutcome.blocked);
      expect(game.pushes, 0);
    });

    test('pushes are counted separately from moves', () {
      final game = SokobanGame.fromRows(const [
        '#######',
        r'#@ $ .#',
        '#######',
      ]);

      game.move(Move.right); // Walk.
      game.move(Move.right); // Push.

      expect(game.moves, 2);
      expect(game.pushes, 1);
    });
  });

  group('solving', () {
    test('pushing every box onto a goal wins', () {
      final game = SokobanGame.fromRows(const [
        '#####',
        r'#@$.#',
        '#####',
      ]);

      expect(game.isSolved, isFalse);
      game.move(Move.right);
      expect(game.isSolved, isTrue);
    });

    test('boxesOnGoals tracks progress', () {
      final game = SokobanGame.fromRows(const [
        '#######',
        r'#@$.$.#',
        '#######',
      ]);

      expect(game.boxesOnGoals, 0);
      game.move(Move.right);
      expect(game.boxesOnGoals, 1);
    });

    test('moves are refused once solved', () {
      final game = SokobanGame.fromRows(const [
        '#####',
        r'#@$.#',
        '#####',
      ]);
      game.move(Move.right);

      expect(game.move(Move.left), MoveOutcome.blocked);
    });
  });

  group('undo', () {
    test('reverts a walk', () {
      final game = SokobanGame.fromRows(const [
        '#####',
        r'#@ .#',
        r'#$  #',
        '#####',
      ]);

      game.move(Move.right);
      expect(game.undo(), isTrue);
      expect(game.player, (1, 1));
    });

    test('reverts a push, including the box', () {
      final game = SokobanGame.fromRows(const [
        '######',
        r'#@$ .#',
        '######',
      ]);

      game.move(Move.right);
      game.undo();

      expect(game.player, (1, 1));
      expect(game.boxes, {(1, 2)});
      expect(game.pushes, 0);
    });

    test('does nothing with no history', () {
      final game = SokobanGame.fromRows(const [
        '#####',
        r'#@ .#',
        r'#$  #',
        '#####',
      ]);

      expect(game.canUndo, isFalse);
      expect(game.undo(), isFalse);
    });

    test('undo still costs a move', () {
      // Otherwise undo would be a free way to improve a move count.
      final game = SokobanGame.fromRows(const [
        '#####',
        r'#@ .#',
        r'#$  #',
        '#####',
      ]);

      game.move(Move.right);
      expect(game.moves, 1);

      game.undo();
      expect(game.moves, 2);
    });

    test('several undos rewind in order', () {
      final game = SokobanGame.fromRows(const [
        '######',
        r'#@  .#',
        r'#$   #',
        '######',
      ]);

      game.move(Move.right);
      game.move(Move.right);
      game.undo();
      expect(game.player, (1, 2));
      game.undo();
      expect(game.player, (1, 1));
    });

    test('history is bounded', () {
      final game = SokobanGame.fromRows(const [
        '#####',
        r'#@ .#',
        r'#$  #',
        '#####',
      ]);

      // Shuffle back and forth well past the cap.
      for (var i = 0; i < SokobanGame.maxUndo + 50; i++) {
        game.move(i.isEven ? Move.right : Move.left);
      }

      var undos = 0;
      while (game.undo()) {
        undos++;
      }
      expect(undos, lessThanOrEqualTo(SokobanGame.maxUndo));
    });
  });

  group('deadlock detection', () {
    test('a box pushed into a corner is stuck', () {
      final game = SokobanGame.fromRows(const [
        '#####',
        r'#$ .#',
        '#@  #',
        '#####',
      ]);

      // The box sits against the top and left walls.
      expect(game.isBoxStuck((1, 1)), isTrue);
      expect(game.isDeadlocked, isTrue);
    });

    test('a box against one wall is not stuck', () {
      final game = SokobanGame.fromRows(const [
        '#####',
        r'# $ #',
        '#@ .#',
        '#####',
      ]);

      expect(game.isBoxStuck((1, 2)), isFalse);
    });

    test('a box on a goal is never stuck', () {
      final game = SokobanGame.fromRows(const [
        '#####',
        '#* @#',
        '#####',
      ]);

      // Cornered, but it is already where it belongs.
      expect(game.isBoxStuck((1, 1)), isFalse);
      expect(game.isDeadlocked, isFalse);
    });

    test('an empty cell is never stuck', () {
      final game = SokobanGame.fromRows(const [
        '#####',
        '#@ .#',
        '#####',
      ]);

      expect(game.isBoxStuck((1, 2)), isFalse);
    });
  });

  group('reset', () {
    test('restores the level and clears counters', () {
      final game = SokobanGame(levelIndex: 2);
      final startPlayer = game.player;
      final startBoxes = game.boxes;

      game.move(Move.up);
      game.move(Move.down);

      game.reset();

      expect(game.player, startPlayer);
      expect(game.boxes, startBoxes);
      expect(game.moves, 0);
      expect(game.pushes, 0);
      expect(game.canUndo, isFalse);
    });
  });

  group('board invariants', () {
    test('boxes are not modifiable through the public getter', () {
      final game = SokobanGame(levelIndex: 0);
      expect(() => game.boxes.add((0, 0)), throwsUnsupportedError);
    });

    test('goals are not modifiable', () {
      final game = SokobanGame(levelIndex: 0);
      expect(() => game.goals.add((0, 0)), throwsUnsupportedError);
    });

    test('out-of-bounds cells count as wall', () {
      final game = SokobanGame(levelIndex: 0);
      expect(game.isWall((-1, 0)), isTrue);
      expect(game.isWall((999, 0)), isTrue);
    });
  });
}
