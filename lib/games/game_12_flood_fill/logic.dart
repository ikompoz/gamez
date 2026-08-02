/// Pure Flood Fill logic — no Flutter dependencies, deterministic when given
/// a seeded [Random].
library;

import 'dart:math';

/// Board size and move allowance.
///
/// The move budget scales with board size and palette: roughly
/// `(size + colors) * 1.4` is the accepted rule of thumb for a fair but
/// challenging Flood It board.
enum FloodLevel {
  easy(label: 'Easy', size: 10, colors: 5, maxMoves: 21),
  medium(label: 'Medium', size: 14, colors: 6, maxMoves: 25),
  hard(label: 'Hard', size: 18, colors: 7, maxMoves: 32);

  final String label;
  final int size;
  final int colors;
  final int maxMoves;

  const FloodLevel({
    required this.label,
    required this.size,
    required this.colors,
    required this.maxMoves,
  });
}

/// A Flood It board: claim the whole grid from the top-left corner.
class FloodFillGame {
  final FloodLevel level;
  final Random _random;

  late List<List<int>> _grid;

  /// Flat indices currently owned by the player's region.
  late Set<int> _owned;

  int _moves = 0;

  FloodFillGame({
    this.level = FloodLevel.medium,
    Random? random,
  }) : _random = random ?? Random() {
    newGame();
  }

  /// Builds a board from explicit rows of digits, for tests.
  factory FloodFillGame.fromRows(
    List<String> rows, {
    FloodLevel level = FloodLevel.medium,
    Random? random,
  }) {
    final game = FloodFillGame(level: level, random: random);
    game._grid = [
      for (final row in rows) [for (final ch in row.split('')) int.parse(ch)],
    ];
    game._moves = 0;
    game._owned = {0};
    game._expand(game._grid[0][0]);
    return game;
  }

  /// Board edge length. Taken from the grid so [FloodFillGame.fromRows] can
  /// use a different size to the level's default.
  int get size => _grid.length;

  int get colorCount => level.colors;
  int get maxMoves => level.maxMoves;

  List<List<int>> get grid => List.unmodifiable(
        _grid.map(List<int>.unmodifiable),
      );

  int get moves => _moves;
  int get movesLeft => maxMoves - _moves;

  /// The colour of the player's region.
  int get currentColor => _grid[0][0];

  /// Cells claimed so far.
  int get ownedCount => _owned.length;

  /// Fraction of the board claimed, 0 to 1.
  double get progress => _owned.length / (size * size);

  bool get isWon => _owned.length == size * size;
  bool get isLost => !isWon && _moves >= maxMoves;
  bool get isOver => isWon || isLost;

  /// Deals a fresh board.
  void newGame() {
    // Reject a board that starts more than a quarter claimed: a lucky deal
    // makes the puzzle trivial.
    for (var attempt = 0; attempt < 20; attempt++) {
      _grid = List.generate(
        level.size,
        (_) => List.generate(level.size, (_) => _random.nextInt(level.colors)),
      );
      _owned = {0};
      _expand(_grid[0][0]);

      if (_owned.length <= (level.size * level.size) ~/ 4) break;
    }
    _moves = 0;
  }

  int _indexOf(int row, int col) => row * size + col;

  /// Grows the owned region through neighbours matching [color].
  void _expand(int color) {
    final queue = List<int>.from(_owned);

    while (queue.isNotEmpty) {
      final index = queue.removeLast();
      final row = index ~/ size;
      final col = index % size;

      for (final (dr, dc) in const [(-1, 0), (1, 0), (0, -1), (0, 1)]) {
        final r = row + dr;
        final c = col + dc;
        if (r < 0 || r >= size || c < 0 || c >= size) continue;

        final neighbour = _indexOf(r, c);
        if (_owned.contains(neighbour) || _grid[r][c] != color) continue;

        _owned.add(neighbour);
        queue.add(neighbour);
      }
    }
  }

  /// True when [index] belongs to the player's region.
  bool isOwned(int row, int col) => _owned.contains(_indexOf(row, col));

  /// Recolours the region to [color] and absorbs adjacent matching cells.
  ///
  /// Returns the number of cells gained, or null when the move is not legal.
  int? play(int color) {
    if (isOver) return null;
    if (color < 0 || color >= colorCount) return null;
    // Replaying the current colour would waste a move for no gain.
    if (color == currentColor) return null;

    final before = _owned.length;
    for (final index in _owned) {
      _grid[index ~/ size][index % size] = color;
    }
    _expand(color);
    _moves++;

    return _owned.length - before;
  }

  /// Cells that playing [color] would gain, without changing the board.
  ///
  /// Used to preview a move and to drive the greedy hint.
  int gainFor(int color) {
    if (color == currentColor) return 0;

    // Walk the frontier without mutating the board: count cells reachable
    // through neighbours of the owned region that already carry `color`.
    // Seeding the queue with the owned region lets one loop do the work.
    final visited = Set<int>.from(_owned);
    final queue = List<int>.from(_owned);

    while (queue.isNotEmpty) {
      final index = queue.removeLast();
      final row = index ~/ size;
      final col = index % size;

      for (final (dr, dc) in const [(-1, 0), (1, 0), (0, -1), (0, 1)]) {
        final r = row + dr;
        final c = col + dc;
        if (r < 0 || r >= size || c < 0 || c >= size) continue;

        final neighbour = _indexOf(r, c);
        if (visited.contains(neighbour) || _grid[r][c] != color) continue;

        visited.add(neighbour);
        queue.add(neighbour);
      }
    }

    return visited.length - _owned.length;
  }

  /// The colour that would claim the most cells right now.
  ///
  /// Greedy rather than optimal — Flood It is NP-hard to solve minimally —
  /// but it is a genuinely useful suggestion and never wastes a move.
  int? hint() {
    if (isOver) return null;

    var best = -1;
    var bestGain = -1;
    for (var color = 0; color < colorCount; color++) {
      if (color == currentColor) continue;
      final gain = gainFor(color);
      if (gain > bestGain) {
        bestGain = gain;
        best = color;
      }
    }
    return best == -1 ? null : best;
  }
}
