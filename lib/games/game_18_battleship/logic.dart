/// Pure Battleship logic — no Flutter dependencies, deterministic when given
/// a seeded [Random].
library;

import 'dart:math';

/// A square on a board.
typedef Cell = (int row, int col);

/// The standard fleet, longest first so the tight fits are placed while the
/// board is still empty.
const List<ShipType> kFleet = [
  ShipType(name: 'Carrier', length: 5),
  ShipType(name: 'Battleship', length: 4),
  ShipType(name: 'Cruiser', length: 3),
  ShipType(name: 'Submarine', length: 3),
  ShipType(name: 'Destroyer', length: 2),
];

/// A class of ship.
class ShipType {
  final String name;
  final int length;

  const ShipType({required this.name, required this.length});
}

/// A placed ship and the damage it has taken.
class Ship {
  final ShipType type;
  final List<Cell> cells;
  final Set<Cell> _hits = {};

  Ship({required this.type, required List<Cell> cells})
    : cells = List.unmodifiable(cells);

  String get name => type.name;

  int get length => type.length;

  bool get isSunk => _hits.length == cells.length;

  bool covers(Cell cell) => cells.contains(cell);

  bool isHitAt(Cell cell) => _hits.contains(cell);

  /// Records a hit. Returns false if [cell] is not part of this ship.
  bool registerHit(Cell cell) {
    if (!cells.contains(cell)) return false;
    _hits.add(cell);
    return true;
  }
}

/// What a shot did.
enum ShotResult {
  /// Off the board, or already fired at.
  invalid,

  miss,

  hit,

  /// A hit that finished the ship off.
  sunk,
}

/// One side's board: its fleet, and the shots taken against it.
class Board {
  final int size;
  final List<Ship> ships;

  final Set<Cell> _shots = {};

  Board({required this.size, required this.ships});

  /// Every cell that has been fired at.
  Set<Cell> get shots => Set.unmodifiable(_shots);

  bool get allSunk => ships.every((s) => s.isSunk);

  int get shipsRemaining => ships.where((s) => !s.isSunk).length;

  bool inBounds(Cell cell) {
    final (row, col) = cell;
    return row >= 0 && row < size && col >= 0 && col < size;
  }

  bool wasShotAt(Cell cell) => _shots.contains(cell);

  /// True when a ship occupies [cell], regardless of whether it was found.
  bool hasShipAt(Cell cell) => ships.any((s) => s.covers(cell));

  /// The ship at [cell], or null.
  Ship? shipAt(Cell cell) {
    for (final ship in ships) {
      if (ship.covers(cell)) return ship;
    }
    return null;
  }

  /// Fires at [cell].
  ShotResult fireAt(Cell cell) {
    if (!inBounds(cell) || _shots.contains(cell)) return ShotResult.invalid;

    _shots.add(cell);

    final ship = shipAt(cell);
    if (ship == null) return ShotResult.miss;

    ship.registerHit(cell);
    return ship.isSunk ? ShotResult.sunk : ShotResult.hit;
  }

  /// Cells that have been fired at and hold a ship.
  bool isHitAt(Cell cell) => _shots.contains(cell) && hasShipAt(cell);

  /// Cells that have been fired at and are empty.
  bool isMissAt(Cell cell) => _shots.contains(cell) && !hasShipAt(cell);
}

/// Whose turn it is / how the game ended.
enum BattleshipPhase { playing, won, lost }

/// A game of Battleship against the computer.
/// How the computer aims.
enum AiLevel {
  /// Fires at random, even after a hit.
  easy('Easy'),

  /// Fires at random until it hits, then probes the squares around.
  normal('Normal'),

  /// Fires where the remaining ships could most often be, counting every
  /// placement that fits the misses and sunk ships, and heavily favouring
  /// those through a hit it has not yet sunk.
  hard('Hard');

  final String label;
  const AiLevel(this.label);
}

class BattleshipGame {
  static const int defaultSize = 10;

  final int size;
  final AiLevel aiLevel;
  final Random _random;

  late Board playerBoard;
  late Board enemyBoard;

  BattleshipPhase _phase = BattleshipPhase.playing;
  int _shotsFired = 0;

  /// Cells the AI wants to try next, from hunting a ship it has wounded.
  final List<Cell> _aiTargets = [];

  BattleshipGame({
    this.size = defaultSize,
    this.aiLevel = AiLevel.normal,
    Random? random,
  }) : _random = random ?? Random() {
    newGame();
  }

  /// Builds a game from explicit ship placements, for tests.
  BattleshipGame.fromBoards({
    required this.playerBoard,
    required this.enemyBoard,
    this.aiLevel = AiLevel.normal,
    Random? random,
  }) : size = playerBoard.size,
       _random = random ?? Random();

  BattleshipPhase get phase => _phase;

  bool get isOver => _phase != BattleshipPhase.playing;

  /// Shots the player has taken.
  int get shotsFired => _shotsFired;

  /// Enemy ships still afloat.
  int get enemyShipsRemaining => enemyBoard.shipsRemaining;

  /// The player's own ships still afloat.
  int get playerShipsRemaining => playerBoard.shipsRemaining;

  /// The player fires at [cell] on the enemy board.
  ///
  /// The AI replies automatically unless this shot ended the game.
  ShotResult fireAtEnemy(Cell cell) {
    if (isOver) return ShotResult.invalid;

    final result = enemyBoard.fireAt(cell);
    if (result == ShotResult.invalid) return result;

    _shotsFired++;

    if (enemyBoard.allSunk) {
      _phase = BattleshipPhase.won;
      return result;
    }

    _aiTurn();
    return result;
  }

  /// The AI takes one shot at the player's board.
  ///
  /// Hunts adjacent cells after a hit, otherwise fires at random. Exposed
  /// for tests; normally driven by [fireAtEnemy].
  ShotResult aiTurn() => _aiTurn();

  ShotResult _aiTurn() {
    final target = _chooseAiTarget();
    // No legal cell left. Cannot happen in a real game — someone's fleet
    // sinks first — but returning beats spinning forever.
    if (target == null) return ShotResult.invalid;

    final result = playerBoard.fireAt(target);

    if (result == ShotResult.hit) {
      // Wounded but not sunk: probe around it.
      for (final next in _orthogonalNeighbours(target)) {
        if (playerBoard.inBounds(next) &&
            !playerBoard.wasShotAt(next) &&
            !_aiTargets.contains(next)) {
          _aiTargets.add(next);
        }
      }
    } else if (result == ShotResult.sunk) {
      // The ship is gone. Probes queued only because they sat next to it are
      // now wasted shots — but a probe that also touches another wounded
      // ship must survive, so drop only those with no other justification.
      _aiTargets.removeWhere((probe) {
        final touchesWounded = _orthogonalNeighbours(probe).any((n) {
          if (!playerBoard.isHitAt(n)) return false;
          final ship = playerBoard.shipAt(n);
          return ship != null && !ship.isSunk;
        });
        return !touchesWounded;
      });
    }

    if (playerBoard.allSunk) _phase = BattleshipPhase.lost;
    return result;
  }

  /// Picks the AI's next cell, or null when the board is exhausted.
  Cell? _chooseAiTarget() {
    switch (aiLevel) {
      case AiLevel.easy:
        _aiTargets.clear();
        return _randomUntried();
      case AiLevel.hard:
        return _densest();
      case AiLevel.normal:
        break;
    }
    // Work through the hunt queue first, skipping anything already tried.
    while (_aiTargets.isNotEmpty) {
      final candidate = _aiTargets.removeAt(0);
      if (!playerBoard.wasShotAt(candidate)) return candidate;
    }

    return _randomUntried();
  }

  /// Any untried cell. Enumerated rather than guessed repeatedly, so a
  /// nearly full board cannot spin.
  Cell? _randomUntried() {
    final available = <Cell>[
      for (var r = 0; r < size; r++)
        for (var c = 0; c < size; c++)
          if (!playerBoard.wasShotAt((r, c))) (r, c),
    ];
    if (available.isEmpty) return null;
    return available[_random.nextInt(available.length)];
  }

  /// The untried cell the most possible placements of the ships still
  /// afloat would cover. A placement may not cross a miss or a sunk ship;
  /// one through a hit not yet sunk counts many times over, so a wounded
  /// ship is finished off before hunting resumes.
  Cell? _densest() {
    final board = playerBoard;
    final sunkCells = {
      for (final ship in board.ships)
        if (ship.isSunk) ...ship.cells,
    };
    bool blocked(Cell c) =>
        sunkCells.contains(c) || (board.wasShotAt(c) && !board.isHitAt(c));
    final openHits = {
      for (final c in board.shots)
        if (board.isHitAt(c) && !sunkCells.contains(c)) c,
    };
    final score = <Cell, int>{};
    for (final ship in board.ships) {
      if (ship.isSunk) continue;
      final len = ship.type.length;
      for (var r = 0; r < size; r++) {
        for (var c = 0; c < size; c++) {
          for (final (dr, dc) in const [(0, 1), (1, 0)]) {
            final cells = [
              for (var k = 0; k < len; k++) (r + dr * k, c + dc * k),
            ];
            if (!board.inBounds(cells.last) || cells.any(blocked)) continue;
            final through = cells.where(openHits.contains).length;
            final weight = 1 + 50 * through;
            for (final cell in cells) {
              if (!board.wasShotAt(cell)) {
                score[cell] = (score[cell] ?? 0) + weight;
              }
            }
          }
        }
      }
    }
    if (score.isEmpty) return _randomUntried();
    final best = score.values.reduce(max);
    final top = [
      for (final e in score.entries)
        if (e.value == best) e.key,
    ];
    return top[_random.nextInt(top.length)];
  }

  Iterable<Cell> _orthogonalNeighbours(Cell cell) sync* {
    final (row, col) = cell;
    yield (row - 1, col);
    yield (row + 1, col);
    yield (row, col - 1);
    yield (row, col + 1);
  }

  /// Deals a fresh game with both fleets randomly placed.
  void newGame() {
    playerBoard = Board(size: size, ships: _placeFleet());
    enemyBoard = Board(size: size, ships: _placeFleet());
    _aiTargets.clear();
    _phase = BattleshipPhase.playing;
    _shotsFired = 0;
  }

  /// Places the whole fleet without overlaps.
  List<Ship> _placeFleet() {
    final ships = <Ship>[];
    final taken = <Cell>{};

    for (final type in kFleet) {
      // Enumerate every legal placement and pick one, rather than retrying
      // random spots until one happens to fit.
      final options = <List<Cell>>[];

      for (var row = 0; row < size; row++) {
        for (var col = 0; col < size; col++) {
          for (final horizontal in [true, false]) {
            final cells = <Cell>[
              for (var i = 0; i < type.length; i++)
                horizontal ? (row, col + i) : (row + i, col),
            ];

            final fits = cells.every(
              (c) =>
                  c.$1 >= 0 &&
                  c.$1 < size &&
                  c.$2 >= 0 &&
                  c.$2 < size &&
                  !taken.contains(c),
            );
            if (fits) options.add(cells);
          }
        }
      }

      // With the standard fleet on a 10x10 board there is always room.
      if (options.isEmpty) continue;

      final chosen = options[_random.nextInt(options.length)];
      taken.addAll(chosen);
      ships.add(Ship(type: type, cells: chosen));
    }

    return ships;
  }
}
