/// Pure Snake logic — no Flutter dependencies, deterministic when given a
/// seeded [Random].
library;

import 'dart:math';

/// A cell on the board.
typedef Point = (int row, int col);

/// Travel direction.
enum Direction {
  up(-1, 0),
  down(1, 0),
  left(0, -1),
  right(0, 1);

  final int dRow;
  final int dCol;

  const Direction(this.dRow, this.dCol);

  /// True when [other] is the exact reverse of this direction.
  ///
  /// A snake may not reverse into itself.
  bool isOpposite(Direction other) =>
      dRow == -other.dRow && dCol == -other.dCol;
}

/// What happened on a tick.
enum TickResult {
  /// Moved normally.
  moved,

  /// Moved and ate food.
  ate,

  /// Hit a wall or itself.
  died,

  /// The board is full — the player has won.
  won,

  /// Nothing happened (game not running).
  idle,
}

/// The Snake board and its rules.
class SnakeGame {
  final int rows;
  final int cols;
  final Random _random;

  /// Head first, tail last.
  late List<Point> _snake;
  late Point _food;

  Direction _direction = Direction.right;

  /// Buffered input, applied on the next tick.
  ///
  /// Queued rather than applied immediately so that two fast presses within
  /// one tick cannot turn the snake back into itself.
  final List<Direction> _pending = [];

  int _score = 0;
  bool _isOver = false;
  bool _hasWon = false;

  SnakeGame({
    this.rows = 20,
    this.cols = 20,
    Random? random,
  })  : assert(rows >= 5 && cols >= 5, 'board must be at least 5x5'),
        _random = random ?? Random() {
    reset();
  }

  /// Builds a game in a specific state, for tests.
  SnakeGame.fromState({
    required List<Point> snake,
    required Point food,
    this.rows = 20,
    this.cols = 20,
    Direction direction = Direction.right,
    int score = 0,
    Random? random,
  }) : _random = random ?? Random() {
    _snake = List<Point>.from(snake);
    _food = food;
    _direction = direction;
    _score = score;
  }

  /// The snake's body, head first.
  List<Point> get snake => List.unmodifiable(_snake);

  Point get head => _snake.first;
  Point get food => _food;
  Direction get direction => _direction;
  int get score => _score;
  int get length => _snake.length;

  bool get isOver => _isOver;
  bool get hasWon => _hasWon;

  /// Tick interval, shortening as the snake grows.
  Duration get tickInterval {
    final length = _snake.length;
    final ms = switch (length) {
      < 10 => 200,
      < 20 => 160,
      < 35 => 130,
      _ => 100,
    };
    return Duration(milliseconds: ms);
  }

  /// Resets to a three-segment snake in the middle of the board.
  void reset() {
    final midRow = rows ~/ 2;
    final midCol = cols ~/ 2;
    _snake = [
      (midRow, midCol),
      (midRow, midCol - 1),
      (midRow, midCol - 2),
    ];
    _direction = Direction.right;
    _pending.clear();
    _score = 0;
    _isOver = false;
    _hasWon = false;
    placeFood();
  }

  /// Queues a direction change for the next tick.
  ///
  /// Returns false when the turn is rejected — a direct reversal, or a repeat
  /// of the direction already queued.
  bool turn(Direction next) {
    if (_isOver) return false;

    // Compare against the last queued direction, not the current one, so a
    // queued turn is respected when validating the one after it.
    final reference = _pending.isNotEmpty ? _pending.last : _direction;
    if (next == reference || next.isOpposite(reference)) return false;

    // Two buffered turns is enough; more just adds input lag.
    if (_pending.length >= 2) return false;

    _pending.add(next);
    return true;
  }

  /// Advances one step.
  TickResult tick() {
    if (_isOver) return TickResult.idle;

    if (_pending.isNotEmpty) {
      _direction = _pending.removeAt(0);
    }

    final (headRow, headCol) = _snake.first;
    final next = (headRow + _direction.dRow, headCol + _direction.dCol);

    if (_hitsWall(next)) {
      _isOver = true;
      return TickResult.died;
    }

    final eating = next == _food;

    // The tail vacates its cell on this same tick, so moving into it is legal
    // — unless the snake is growing, in which case the tail stays put.
    final body = eating
        ? _snake
        : _snake.sublist(0, _snake.length - 1);
    if (body.contains(next)) {
      _isOver = true;
      return TickResult.died;
    }

    _snake.insert(0, next);

    if (eating) {
      _score += 10;
      if (_snake.length == rows * cols) {
        _hasWon = true;
        _isOver = true;
        return TickResult.won;
      }
      placeFood();
      return TickResult.ate;
    }

    _snake.removeLast();
    return TickResult.moved;
  }

  bool _hitsWall(Point p) {
    final (row, col) = p;
    return row < 0 || row >= rows || col < 0 || col >= cols;
  }

  /// Places food on a random free cell.
  ///
  /// Returns false when the board is full.
  bool placeFood() {
    final occupied = _snake.toSet();
    final free = <Point>[
      for (var r = 0; r < rows; r++)
        for (var c = 0; c < cols; c++)
          if (!occupied.contains((r, c))) (r, c),
    ];
    if (free.isEmpty) return false;

    // Choosing from the free list is O(cells) but never loops indefinitely.
    // The original retried random cells until one was free, which degrades
    // badly as the snake fills the board.
    _food = free[_random.nextInt(free.length)];
    return true;
  }

  /// True when [point] is part of the snake.
  bool occupies(Point point) => _snake.contains(point);

  /// Index of [point] in the body, or -1. Used for shading the body.
  int segmentIndex(Point point) => _snake.indexOf(point);
}
