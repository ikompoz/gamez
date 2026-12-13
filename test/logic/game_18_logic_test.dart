// Tests for Battleship — exercises the REAL implementation from
// package:gamez. See docs/PRODUCTION_PLAN.md §2.1.
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/games/game_18_battleship/logic.dart';

/// A board with one two-cell ship at (0,0)-(0,1).
Board _tinyBoard({int size = 3}) => Board(
  size: size,
  ships: [
    Ship(
      type: const ShipType(name: 'Destroyer', length: 2),
      cells: const [(0, 0), (0, 1)],
    ),
  ],
);

/// Sinks every enemy ship by firing at each of its cells.
void _sinkAll(BattleshipGame game) {
  for (final ship in game.enemyBoard.ships) {
    for (final cell in ship.cells) {
      if (game.isOver) return;
      game.fireAtEnemy(cell);
    }
  }
}

void main() {
  group('Ship', () {
    test('starts afloat', () {
      final ship = Ship(
        type: const ShipType(name: 'Cruiser', length: 3),
        cells: const [(0, 0), (0, 1), (0, 2)],
      );

      expect(ship.isSunk, isFalse);
      expect(ship.length, 3);
    });

    test('sinks only when every cell is hit', () {
      final ship = Ship(
        type: const ShipType(name: 'Cruiser', length: 3),
        cells: const [(0, 0), (0, 1), (0, 2)],
      );

      ship.registerHit((0, 0));
      ship.registerHit((0, 1));
      expect(ship.isSunk, isFalse);

      ship.registerHit((0, 2));
      expect(ship.isSunk, isTrue);
    });

    test('the same cell hit twice does not sink it', () {
      // Hits are a set, so a repeat must not count toward the total.
      final ship = Ship(
        type: const ShipType(name: 'Destroyer', length: 2),
        cells: const [(0, 0), (0, 1)],
      );

      ship.registerHit((0, 0));
      ship.registerHit((0, 0));

      expect(ship.isSunk, isFalse);
    });

    test('a hit off the ship is refused', () {
      final ship = Ship(
        type: const ShipType(name: 'Destroyer', length: 2),
        cells: const [(0, 0), (0, 1)],
      );

      expect(ship.registerHit((5, 5)), isFalse);
      expect(ship.isSunk, isFalse);
    });

    test('cells cannot be modified through the getter', () {
      final ship = Ship(
        type: const ShipType(name: 'Destroyer', length: 2),
        cells: const [(0, 0), (0, 1)],
      );

      expect(() => ship.cells.add((9, 9)), throwsUnsupportedError);
    });
  });

  group('Board', () {
    test('a shot at empty water is a miss', () {
      final board = _tinyBoard();

      expect(board.fireAt((2, 2)), ShotResult.miss);
      expect(board.isMissAt((2, 2)), isTrue);
      expect(board.isHitAt((2, 2)), isFalse);
    });

    test('a shot at a ship is a hit', () {
      final board = _tinyBoard();

      expect(board.fireAt((0, 0)), ShotResult.hit);
      expect(board.isHitAt((0, 0)), isTrue);
    });

    test('the final hit reports the ship as sunk', () {
      final board = _tinyBoard();
      board.fireAt((0, 0));

      expect(board.fireAt((0, 1)), ShotResult.sunk);
      expect(board.allSunk, isTrue);
    });

    test('firing at the same cell twice is invalid', () {
      // Otherwise a repeat tap would hand the AI a free turn.
      final board = _tinyBoard();
      board.fireAt((0, 0));

      expect(board.fireAt((0, 0)), ShotResult.invalid);
    });

    test('firing off the board is invalid', () {
      final board = _tinyBoard();

      expect(board.fireAt((-1, 0)), ShotResult.invalid);
      expect(board.fireAt((0, 99)), ShotResult.invalid);
      expect(board.shots, isEmpty);
    });

    test('tracks how many ships are left', () {
      final board = _tinyBoard();

      expect(board.shipsRemaining, 1);
      board.fireAt((0, 0));
      board.fireAt((0, 1));
      expect(board.shipsRemaining, 0);
    });

    test('shots cannot be modified through the getter', () {
      final board = _tinyBoard();

      expect(() => board.shots.add((1, 1)), throwsUnsupportedError);
    });
  });

  group('fleet placement', () {
    test('places the whole fleet', () {
      for (var seed = 0; seed < 20; seed++) {
        final game = BattleshipGame(random: Random(seed));

        expect(
          game.enemyBoard.ships,
          hasLength(kFleet.length),
          reason: 'seed $seed',
        );
        expect(
          game.playerBoard.ships,
          hasLength(kFleet.length),
          reason: 'seed $seed',
        );
      }
    });

    test('every ship has its full length', () {
      for (var seed = 0; seed < 20; seed++) {
        final game = BattleshipGame(random: Random(seed));

        for (final ship in game.enemyBoard.ships) {
          expect(
            ship.cells,
            hasLength(ship.length),
            reason: 'seed $seed, ${ship.name}',
          );
        }
      }
    });

    test('ships never overlap', () {
      for (var seed = 0; seed < 30; seed++) {
        final game = BattleshipGame(random: Random(seed));

        for (final board in [game.playerBoard, game.enemyBoard]) {
          final occupied = <Cell>{};
          for (final ship in board.ships) {
            for (final cell in ship.cells) {
              expect(
                occupied.add(cell),
                isTrue,
                reason: 'seed $seed: $cell is double-booked',
              );
            }
          }
        }
      }
    });

    test('ships stay on the board', () {
      for (var seed = 0; seed < 30; seed++) {
        final game = BattleshipGame(random: Random(seed));

        for (final ship in game.enemyBoard.ships) {
          for (final cell in ship.cells) {
            expect(
              game.enemyBoard.inBounds(cell),
              isTrue,
              reason: 'seed $seed: $cell is off the board',
            );
          }
        }
      }
    });

    test('every ship is straight and contiguous', () {
      for (var seed = 0; seed < 20; seed++) {
        final game = BattleshipGame(random: Random(seed));

        for (final ship in game.enemyBoard.ships) {
          final rows = ship.cells.map((c) => c.$1).toSet();
          final cols = ship.cells.map((c) => c.$2).toSet();

          // Straight: fixed on one axis.
          expect(
            rows.length == 1 || cols.length == 1,
            isTrue,
            reason: 'seed $seed: ${ship.name} is bent',
          );

          // Contiguous: the span equals the length.
          final span = rows.length == 1
              ? cols.reduce(max) - cols.reduce(min)
              : rows.reduce(max) - rows.reduce(min);
          expect(
            span,
            ship.length - 1,
            reason: 'seed $seed: ${ship.name} has a gap',
          );
        }
      }
    });

    test('the two fleets are placed independently', () {
      final game = BattleshipGame(random: Random(3));
      final player = game.playerBoard.ships.map((s) => s.cells).toString();
      final enemy = game.enemyBoard.ships.map((s) => s.cells).toString();

      expect(player, isNot(enemy));
    });

    test('is deterministic for a given seed', () {
      String layout(int seed) => BattleshipGame(
        random: Random(seed),
      ).enemyBoard.ships.map((s) => s.cells).toString();

      expect(layout(42), layout(42));
    });

    test('different seeds place differently', () {
      final layouts = <String>{};
      for (var seed = 0; seed < 10; seed++) {
        layouts.add(
          BattleshipGame(
            random: Random(seed),
          ).enemyBoard.ships.map((s) => s.cells).toString(),
        );
      }

      expect(layouts.length, greaterThan(5));
    });
  });

  group('playing', () {
    test('starts in the playing phase', () {
      final game = BattleshipGame(random: Random(1));

      expect(game.phase, BattleshipPhase.playing);
      expect(game.isOver, isFalse);
      expect(game.shotsFired, 0);
    });

    test('a valid shot counts', () {
      final game = BattleshipGame(random: Random(1));

      game.fireAtEnemy((0, 0));

      expect(game.shotsFired, 1);
    });

    test('a repeat shot does not count', () {
      // It also must not hand the AI a free extra turn.
      final game = BattleshipGame(random: Random(1));
      game.fireAtEnemy((0, 0));
      final aiShotsAfterFirst = game.playerBoard.shots.length;

      expect(game.fireAtEnemy((0, 0)), ShotResult.invalid);
      expect(game.shotsFired, 1);
      expect(game.playerBoard.shots.length, aiShotsAfterFirst);
    });

    test('the AI replies to each player shot', () {
      final game = BattleshipGame(random: Random(1));

      game.fireAtEnemy((0, 0));

      expect(game.playerBoard.shots, hasLength(1));
    });

    test('sinking the enemy fleet wins', () {
      final game = BattleshipGame(random: Random(7));

      _sinkAll(game);

      expect(game.phase, BattleshipPhase.won);
      expect(game.isOver, isTrue);
      expect(game.enemyShipsRemaining, 0);
    });

    test('shots are refused once the game is over', () {
      final game = BattleshipGame(random: Random(7));
      _sinkAll(game);

      expect(game.fireAtEnemy((9, 9)), ShotResult.invalid);
    });

    test('the player loses when their fleet is sunk', () {
      final game = BattleshipGame(random: Random(2));

      // Let the AI shoot until it has cleared the board.
      var guard = 0;
      while (!game.isOver && guard++ < 500) {
        game.aiTurn();
      }

      expect(game.phase, BattleshipPhase.lost);
      expect(game.playerShipsRemaining, 0);
    });
  });

  group('the AI', () {
    test('never fires at the same cell twice', () {
      for (var seed = 0; seed < 10; seed++) {
        final game = BattleshipGame(random: Random(seed));

        var guard = 0;
        while (!game.isOver && guard++ < 500) {
          final before = game.playerBoard.shots.length;
          game.aiTurn();
          expect(
            game.playerBoard.shots.length,
            before + 1,
            reason: 'seed $seed repeated a shot',
          );
        }
      }
    });

    test('finishes the board without spinning', () {
      // The original fired at random and retried until it found an unshot
      // cell, which never terminates once the board fills up. This drains
      // the whole board to prove the replacement always makes progress.
      final board = Board(
        size: 4,
        ships: [
          Ship(
            type: const ShipType(name: 'Destroyer', length: 2),
            cells: const [(0, 0), (0, 1)],
          ),
        ],
      );
      final game = BattleshipGame.fromBoards(
        playerBoard: board,
        enemyBoard: _tinyBoard(size: 4),
        random: Random(1),
      );

      var guard = 0;
      while (!game.isOver && guard++ < 100) {
        game.aiTurn();
      }

      expect(game.isOver, isTrue, reason: 'the AI never finished');
      expect(guard, lessThan(100));
    });

    test('hunts adjacent cells after a hit', () {
      // A ship laid across the middle: once the AI strikes it, the next
      // shot should be next to that hit rather than anywhere at random.
      final board = Board(
        size: 5,
        ships: [
          Ship(
            type: const ShipType(name: 'Cruiser', length: 3),
            cells: const [(2, 1), (2, 2), (2, 3)],
          ),
        ],
      );
      final game = BattleshipGame.fromBoards(
        playerBoard: board,
        enemyBoard: _tinyBoard(size: 5),
        random: Random(1),
      );

      // Shoot until the AI lands a hit that does not sink the ship.
      var guard = 0;
      while (guard++ < 100) {
        if (game.aiTurn() == ShotResult.hit) break;
      }

      final hitCell = board.shots.lastWhere(board.hasShipAt);
      game.aiTurn();
      final next = board.shots.last;

      final isAdjacent =
          (next.$1 - hitCell.$1).abs() + (next.$2 - hitCell.$2).abs() == 1;
      expect(
        isAdjacent,
        isTrue,
        reason: 'the AI wandered off after wounding a ship',
      );
    });

    test('sinks a wounded ship in a reasonable number of shots', () {
      // Hunting should beat firing blind: a 3-cell ship on a 5x5 board
      // must not take anywhere near all 25 cells.
      final board = Board(
        size: 5,
        ships: [
          Ship(
            type: const ShipType(name: 'Cruiser', length: 3),
            cells: const [(2, 1), (2, 2), (2, 3)],
          ),
        ],
      );
      final game = BattleshipGame.fromBoards(
        playerBoard: board,
        enemyBoard: _tinyBoard(size: 5),
        random: Random(4),
      );

      var shots = 0;
      while (!board.allSunk && shots++ < 25) {
        game.aiTurn();
      }

      expect(board.allSunk, isTrue);
      expect(shots, lessThan(25));
    });

    test('does not keep probing around a ship it has already sunk', () {
      final board = Board(
        size: 5,
        ships: [
          Ship(
            type: const ShipType(name: 'Destroyer', length: 2),
            cells: const [(2, 2), (2, 3)],
          ),
        ],
      );
      final game = BattleshipGame.fromBoards(
        playerBoard: board,
        enemyBoard: _tinyBoard(size: 5),
        random: Random(2),
      );

      var guard = 0;
      while (!board.allSunk && guard++ < 50) {
        game.aiTurn();
      }

      expect(board.allSunk, isTrue);

      // The queue is spent, so the next shot is a fresh random one; it just
      // has to be legal and not repeat.
      final before = board.shots.length;
      game.aiTurn();
      expect(board.shots.length, before + 1);
    });
  });

  group('restarting', () {
    test('newGame resets the phase and counters', () {
      final game = BattleshipGame(random: Random(7));
      _sinkAll(game);

      game.newGame();

      expect(game.phase, BattleshipPhase.playing);
      expect(game.shotsFired, 0);
      expect(game.enemyShipsRemaining, kFleet.length);
      expect(game.playerShipsRemaining, kFleet.length);
    });

    test('newGame clears both boards', () {
      final game = BattleshipGame(random: Random(7));
      game.fireAtEnemy((0, 0));

      game.newGame();

      expect(game.enemyBoard.shots, isEmpty);
      expect(game.playerBoard.shots, isEmpty);
    });

    test('newGame redeploys the fleets', () {
      final game = BattleshipGame(random: Random(7));
      final layouts = <String>{
        game.enemyBoard.ships.map((s) => s.cells).toString(),
      };

      for (var i = 0; i < 8; i++) {
        game.newGame();
        layouts.add(game.enemyBoard.ships.map((s) => s.cells).toString());
      }

      expect(layouts.length, greaterThan(4));
    });

    test('newGame clears the AI hunt queue', () {
      // A stale target from the last game would be a free hit in the next.
      final game = BattleshipGame(random: Random(2));
      var guard = 0;
      while (guard++ < 50) {
        if (game.aiTurn() == ShotResult.hit) break;
      }

      game.newGame();

      expect(game.playerBoard.shots, isEmpty);
      game.aiTurn();
      expect(game.playerBoard.shots, hasLength(1));
    });
  });

  group('opponent levels', () {
    int shotsToSink(AiLevel level, int seed) {
      final g = BattleshipGame(aiLevel: level, random: Random(seed));
      var n = 0;
      while (!g.playerBoard.allSunk && n < 100) {
        g.aiTurn();
        n++;
      }
      return n;
    }

    double median(AiLevel level) {
      final shots = [for (var s = 0; s < 41; s++) shotsToSink(level, s)]
        ..sort();
      return shots[20].toDouble();
    }

    test('each level sinks the fleet faster than the one below', () {
      // Measured over 200 fleets: medians 97, 63 and 43 shots.
      final easy = median(AiLevel.easy);
      final normal = median(AiLevel.normal);
      final hard = median(AiLevel.hard);
      expect(normal, lessThan(easy - 15));
      expect(hard, lessThan(normal - 10));
    });

    test('every level only fires at untried squares and always finishes', () {
      for (final level in AiLevel.values) {
        final g = BattleshipGame(aiLevel: level, random: Random(9));
        final seen = <Cell>{};
        while (!g.playerBoard.allSunk) {
          final before = g.playerBoard.shots;
          expect(g.aiTurn(), isNot(ShotResult.invalid));
          final fresh = g.playerBoard.shots.difference(before);
          expect(fresh.length, 1);
          expect(seen.add(fresh.single), isTrue);
        }
        expect(seen.length, lessThanOrEqualTo(100));
      }
    });

    test('hard finishes a wounded ship before hunting elsewhere', () {
      final g = BattleshipGame(aiLevel: AiLevel.hard, random: Random(3));
      // Fire until the first hit, then the next shot must touch the hit's
      // line of squares.
      while (true) {
        final before = g.playerBoard.shots;
        final r = g.aiTurn();
        if (r == ShotResult.hit) {
          final hit = g.playerBoard.shots.difference(before).single;
          final before2 = g.playerBoard.shots;
          g.aiTurn();
          final next = g.playerBoard.shots.difference(before2).single;
          expect(
            (next.$1 - hit.$1).abs() + (next.$2 - hit.$2).abs(),
            1,
            reason: 'probes beside the hit',
          );
          break;
        }
      }
    });
  });
}
