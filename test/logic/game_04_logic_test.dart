// Tests for Snake — exercises the REAL implementation from package:gamez.
// See docs/PRODUCTION_PLAN.md §2.1.
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/games/game_04_snake/logic.dart';

void main() {
  group('Direction', () {
    test('opposites are recognised', () {
      expect(Direction.up.isOpposite(Direction.down), isTrue);
      expect(Direction.left.isOpposite(Direction.right), isTrue);
    });

    test('perpendicular directions are not opposites', () {
      expect(Direction.up.isOpposite(Direction.left), isFalse);
      expect(Direction.up.isOpposite(Direction.up), isFalse);
    });
  });

  group('new game', () {
    test('starts with three segments in the middle', () {
      final game = SnakeGame(random: Random(1));
      expect(game.length, 3);
      expect(game.head, (10, 10));
      expect(game.direction, Direction.right);
    });

    test('starts with a zero score and not over', () {
      final game = SnakeGame(random: Random(1));
      expect(game.score, 0);
      expect(game.isOver, isFalse);
      expect(game.hasWon, isFalse);
    });

    test('food never spawns on the snake', () {
      for (var seed = 0; seed < 30; seed++) {
        final game = SnakeGame(random: Random(seed));
        expect(game.occupies(game.food), isFalse, reason: 'seed $seed');
      }
    });

    test('is deterministic for a given seed', () {
      expect(
        SnakeGame(random: Random(5)).food,
        SnakeGame(random: Random(5)).food,
      );
    });

    test('reset restores the starting state', () {
      final game = SnakeGame(random: Random(2));
      game.turn(Direction.up);
      game.tick();
      game.tick();

      game.reset();

      expect(game.length, 3);
      expect(game.score, 0);
      expect(game.direction, Direction.right);
      expect(game.isOver, isFalse);
    });
  });

  group('movement', () {
    test('moves one cell per tick in the current direction', () {
      final game = SnakeGame.fromState(
        snake: [(5, 5), (5, 4), (5, 3)],
        food: (0, 0),
      );

      expect(game.tick(), TickResult.moved);
      expect(game.head, (5, 6));
    });

    test('keeps its length when not eating', () {
      final game = SnakeGame.fromState(
        snake: [(5, 5), (5, 4), (5, 3)],
        food: (0, 0),
      );

      game.tick();
      expect(game.length, 3);
    });

    test('the tail follows the head', () {
      final game = SnakeGame.fromState(
        snake: [(5, 5), (5, 4), (5, 3)],
        food: (0, 0),
      );

      game.tick();
      expect(game.snake, [(5, 6), (5, 5), (5, 4)]);
    });
  });

  group('turning', () {
    test('a perpendicular turn is accepted and applied next tick', () {
      final game = SnakeGame.fromState(
        snake: [(5, 5), (5, 4), (5, 3)],
        food: (0, 0),
      );

      expect(game.turn(Direction.up), isTrue);
      game.tick();

      expect(game.direction, Direction.up);
      expect(game.head, (4, 5));
    });

    test('reversing directly into itself is rejected', () {
      final game = SnakeGame.fromState(
        snake: [(5, 5), (5, 4), (5, 3)],
        food: (0, 0),
      );

      expect(game.turn(Direction.left), isFalse);
      game.tick();
      expect(game.direction, Direction.right);
    });

    test('repeating the current direction is rejected', () {
      final game = SnakeGame.fromState(
        snake: [(5, 5), (5, 4), (5, 3)],
        food: (0, 0),
      );
      expect(game.turn(Direction.right), isFalse);
    });

    test('two fast turns cannot reverse the snake into itself', () {
      // Right -> up -> left within one tick is legal only because the up is
      // applied first. Validating against the live direction instead of the
      // queued one would let the snake fold back on itself.
      final game = SnakeGame.fromState(
        snake: [(5, 5), (5, 4), (5, 3)],
        food: (0, 0),
      );

      expect(game.turn(Direction.up), isTrue);
      expect(
        game.turn(Direction.down),
        isFalse,
        reason: 'down reverses the queued up',
      );
      expect(game.turn(Direction.left), isTrue);

      game.tick();
      expect(game.direction, Direction.up);
      game.tick();
      expect(game.direction, Direction.left);
      expect(game.isOver, isFalse);
    });

    test('the input queue is bounded', () {
      final game = SnakeGame.fromState(
        snake: [(5, 5), (5, 4), (5, 3)],
        food: (0, 0),
      );

      expect(game.turn(Direction.up), isTrue);
      expect(game.turn(Direction.left), isTrue);
      // A third queued turn would add input lag.
      expect(game.turn(Direction.down), isFalse);
    });

    test('turning is rejected once the game is over', () {
      final game = SnakeGame.fromState(
        snake: [(0, 5), (0, 4), (0, 3)],
        food: (9, 9),
        direction: Direction.up,
      );
      game.tick(); // Into the wall.

      expect(game.isOver, isTrue);
      expect(game.turn(Direction.down), isFalse);
    });
  });

  group('eating', () {
    test('eating grows the snake and scores', () {
      final game = SnakeGame.fromState(
        snake: [(5, 5), (5, 4), (5, 3)],
        food: (5, 6),
        random: Random(1),
      );

      expect(game.tick(), TickResult.ate);
      expect(game.length, 4);
      expect(game.score, 10);
    });

    test('new food appears off the snake', () {
      final game = SnakeGame.fromState(
        snake: [(5, 5), (5, 4), (5, 3)],
        food: (5, 6),
        random: Random(3),
      );

      game.tick();
      expect(game.occupies(game.food), isFalse);
    });

    test('the tail stays put on the tick the snake eats', () {
      final game = SnakeGame.fromState(
        snake: [(5, 5), (5, 4), (5, 3)],
        food: (5, 6),
        random: Random(1),
      );

      game.tick();
      expect(game.snake.last, (5, 3), reason: 'tail must not advance');
    });
  });

  group('collisions', () {
    test('hitting the top wall ends the game', () {
      final game = SnakeGame.fromState(
        snake: [(0, 5), (0, 4), (0, 3)],
        food: (9, 9),
        direction: Direction.up,
      );

      expect(game.tick(), TickResult.died);
      expect(game.isOver, isTrue);
    });

    test('hitting the bottom wall ends the game', () {
      final game = SnakeGame.fromState(
        snake: [(19, 5), (19, 4), (19, 3)],
        food: (9, 9),
        direction: Direction.down,
      );
      expect(game.tick(), TickResult.died);
    });

    test('hitting a side wall ends the game', () {
      final game = SnakeGame.fromState(
        snake: [(5, 19), (5, 18), (5, 17)],
        food: (9, 9),
        direction: Direction.right,
      );
      expect(game.tick(), TickResult.died);
    });

    test('running into its own body ends the game', () {
      // A tight loop where the head turns back into the middle of the body.
      final game = SnakeGame.fromState(
        snake: [(5, 5), (5, 4), (4, 4), (4, 5), (4, 6)],
        food: (9, 9),
        direction: Direction.right,
      );

      game.turn(Direction.up);
      expect(game.tick(), TickResult.died);
    });

    test('following its own tail is allowed', () {
      // The tail vacates its cell on the same tick, so moving into it is
      // legal. Treating the whole body as solid made this wrongly fatal.
      final game = SnakeGame.fromState(
        snake: [(5, 5), (5, 4), (4, 4), (4, 5)],
        food: (9, 9),
        direction: Direction.right,
      );

      game.turn(Direction.up);
      final result = game.tick();

      expect(result, TickResult.moved);
      expect(game.isOver, isFalse);
      expect(game.head, (4, 5));
    });

    test('ticking after death does nothing', () {
      final game = SnakeGame.fromState(
        snake: [(0, 5), (0, 4), (0, 3)],
        food: (9, 9),
        direction: Direction.up,
      );
      game.tick();

      expect(game.tick(), TickResult.idle);
    });
  });

  group('speed', () {
    test('the snake speeds up as it grows', () {
      Duration intervalFor(int length) {
        return SnakeGame.fromState(
          snake: [for (var i = 0; i < length; i++) (5, i)],
          food: (19, 19),
        ).tickInterval;
      }

      expect(
        intervalFor(5).inMilliseconds,
        greaterThan(intervalFor(15).inMilliseconds),
      );
      expect(
        intervalFor(15).inMilliseconds,
        greaterThan(intervalFor(25).inMilliseconds),
      );
      expect(
        intervalFor(25).inMilliseconds,
        greaterThan(intervalFor(40).inMilliseconds),
      );
    });

    test('speed bottoms out rather than reaching zero', () {
      final game = SnakeGame.fromState(
        snake: [for (var i = 0; i < 100; i++) (i ~/ 20, i % 20)],
        food: (19, 19),
      );
      expect(game.tickInterval.inMilliseconds, greaterThan(0));
    });
  });

  group('winning', () {
    test('filling the board wins', () {
      // A 5x5 board with every cell but one occupied, food on the last.
      final cells = <Point>[
        for (var r = 0; r < 5; r++)
          for (var c = 0; c < 5; c++) (r, c),
      ];
      final food = cells.removeLast();
      // Head adjacent to the food so the next tick eats it.
      final snake = cells.reversed.toList();

      final game = SnakeGame.fromState(
        snake: snake,
        food: food,
        rows: 5,
        cols: 5,
        direction: Direction.right,
      );

      expect(game.tick(), TickResult.won);
      expect(game.hasWon, isTrue);
      expect(game.isOver, isTrue);
    });

    test('placeFood reports failure on a full board', () {
      final game = SnakeGame.fromState(
        snake: [
          for (var r = 0; r < 5; r++)
            for (var c = 0; c < 5; c++) (r, c),
        ],
        food: (0, 0),
        rows: 5,
        cols: 5,
      );

      expect(game.placeFood(), isFalse);
    });

    test('food placement stays correct on a nearly full board', () {
      // The original retried random cells until one was free, which degrades
      // badly when only one cell remains.
      final snake = <Point>[
        for (var r = 0; r < 5; r++)
          for (var c = 0; c < 5; c++)
            if (!(r == 4 && c == 4)) (r, c),
      ];
      final game = SnakeGame.fromState(
        snake: snake,
        food: (0, 0),
        rows: 5,
        cols: 5,
        random: Random(1),
      );

      expect(game.placeFood(), isTrue);
      expect(game.food, (4, 4));
    });
  });

  group('board invariants', () {
    test('snake is not modifiable through the public getter', () {
      final game = SnakeGame(random: Random(1));
      expect(() => game.snake.add((0, 0)), throwsUnsupportedError);
    });

    test('segmentIndex locates body parts', () {
      final game = SnakeGame.fromState(
        snake: [(5, 5), (5, 4), (5, 3)],
        food: (0, 0),
      );

      expect(game.segmentIndex((5, 5)), 0);
      expect(game.segmentIndex((5, 3)), 2);
      expect(game.segmentIndex((9, 9)), -1);
    });

    test('supports non-square boards', () {
      final game = SnakeGame(rows: 10, cols: 30, random: Random(1));
      expect(game.rows, 10);
      expect(game.cols, 30);
      expect(game.head, (5, 15));
    });
  });
}
