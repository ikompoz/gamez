/// Pure Dots & Boxes logic — no Flutter dependencies, deterministic when
/// given a seeded [Random].
library;

import 'dart:math';

/// Which way an edge runs.
enum EdgeKind {
  /// Along the top of a box, between two dots in the same row.
  horizontal,

  /// Down the side of a box, between two dots in the same column.
  vertical,
}

/// One drawable edge on the lattice.
///
/// A horizontal edge at (r, c) is the top of box (r, c); a vertical edge at
/// (r, c) is the left side of box (r, c). Every edge belongs to at most two
/// boxes.
class Edge {
  final EdgeKind kind;
  final int row;
  final int col;

  const Edge(this.kind, this.row, this.col);

  @override
  bool operator ==(Object other) =>
      other is Edge &&
      other.kind == kind &&
      other.row == row &&
      other.col == col;

  @override
  int get hashCode => Object.hash(kind, row, col);

  @override
  String toString() =>
      '${kind == EdgeKind.horizontal ? 'h' : 'v'}($row,$col)';
}

/// Who owns a box, or who is to move.
enum Player {
  human,
  computer;

  Player get other => this == human ? computer : human;
}

/// How hard the computer plays.
enum Difficulty {
  /// Takes free boxes, otherwise plays at random.
  easy(label: 'Easy'),

  /// Takes free boxes and avoids handing one over when it can.
  medium(label: 'Medium'),

  /// Also opens the smallest chain when forced, which is the heart of
  /// real Dots & Boxes strategy.
  hard(label: 'Hard');

  final String label;

  const Difficulty({required this.label});
}

/// A game of Dots & Boxes.
class DotsAndBoxesGame {
  /// Boxes per side. The spec asks for a 5×5 dot grid, which is 4×4 boxes.
  static const int defaultSize = 4;

  final int size;
  final Difficulty difficulty;
  final Random _random;

  /// Horizontal edges: `(size + 1)` rows of `size`.
  late List<List<bool>> _horizontal;

  /// Vertical edges: `size` rows of `(size + 1)`.
  late List<List<bool>> _vertical;

  /// Who owns each box, where one has been claimed.
  late List<List<Player?>> _owners;

  Player _turn = Player.human;

  /// The computer's last move, so the screen can narrate it.
  Edge? _lastComputerMove;

  int _humanWins = 0;

  DotsAndBoxesGame({
    this.size = defaultSize,
    this.difficulty = Difficulty.medium,
    Random? random,
  }) : _random = random ?? Random() {
    newGame();
  }

  /// Builds a game from an explicit position, for tests.
  DotsAndBoxesGame.fromEdges({
    required this.size,
    required Set<Edge> drawn,
    this.difficulty = Difficulty.medium,
    Player turn = Player.human,
    Random? random,
  }) : _random = random ?? Random() {
    _reset();
    _turn = turn;

    // Claim any box the given edges already complete, so a test fixture is
    // a consistent position rather than a half-built one.
    for (final edge in drawn) {
      _setEdge(edge, true);
    }
    for (var r = 0; r < size; r++) {
      for (var c = 0; c < size; c++) {
        if (sidesOf(r, c) == 4) _owners[r][c] = Player.human;
      }
    }
  }

  Player get turn => _turn;

  Edge? get lastComputerMove => _lastComputerMove;

  int get humanWins => _humanWins;

  /// Total boxes on the board.
  int get boxCount => size * size;

  /// Boxes claimed by each side.
  int get humanScore => _countBoxes(Player.human);

  int get computerScore => _countBoxes(Player.computer);

  int _countBoxes(Player player) {
    var count = 0;
    for (final row in _owners) {
      count += row.where((owner) => owner == player).length;
    }
    return count;
  }

  /// The owner of a box, or null.
  Player? ownerOf(int row, int col) => _owners[row][col];

  /// True when [edge] has been drawn.
  bool isDrawn(Edge edge) => edge.kind == EdgeKind.horizontal
      ? _horizontal[edge.row][edge.col]
      : _vertical[edge.row][edge.col];

  void _setEdge(Edge edge, bool value) {
    if (edge.kind == EdgeKind.horizontal) {
      _horizontal[edge.row][edge.col] = value;
    } else {
      _vertical[edge.row][edge.col] = value;
    }
  }

  /// True when [edge] is on the lattice.
  bool inBounds(Edge edge) {
    if (edge.row < 0 || edge.col < 0) return false;

    return edge.kind == EdgeKind.horizontal
        ? edge.row <= size && edge.col < size
        : edge.row < size && edge.col <= size;
  }

  /// Every edge of the lattice.
  List<Edge> get allEdges => [
        for (var r = 0; r <= size; r++)
          for (var c = 0; c < size; c++) Edge(EdgeKind.horizontal, r, c),
        for (var r = 0; r < size; r++)
          for (var c = 0; c <= size; c++) Edge(EdgeKind.vertical, r, c),
      ];

  /// Edges not yet drawn.
  List<Edge> get availableEdges =>
      allEdges.where((e) => !isDrawn(e)).toList();

  bool get isOver => availableEdges.isEmpty;

  /// The winner, or null while the game runs or on a draw.
  Player? get winner {
    if (!isOver) return null;
    if (humanScore == computerScore) return null;
    return humanScore > computerScore ? Player.human : Player.computer;
  }

  /// True when the finished game was a draw.
  bool get isDraw => isOver && humanScore == computerScore;

  /// The four sides of a box.
  List<Edge> sidesOfBox(int row, int col) => [
        Edge(EdgeKind.horizontal, row, col),
        Edge(EdgeKind.horizontal, row + 1, col),
        Edge(EdgeKind.vertical, row, col),
        Edge(EdgeKind.vertical, row, col + 1),
      ];

  /// How many sides of a box are drawn.
  int sidesOf(int row, int col) =>
      sidesOfBox(row, col).where(isDrawn).length;

  /// The boxes an edge belongs to — one along the border, two inside.
  List<(int, int)> boxesTouching(Edge edge) {
    final boxes = <(int, int)>[];

    if (edge.kind == EdgeKind.horizontal) {
      if (edge.row > 0) boxes.add((edge.row - 1, edge.col));
      if (edge.row < size) boxes.add((edge.row, edge.col));
    } else {
      if (edge.col > 0) boxes.add((edge.row, edge.col - 1));
      if (edge.col < size) boxes.add((edge.row, edge.col));
    }
    return boxes;
  }

  /// Draws [edge] for whoever is to move.
  ///
  /// Returns the boxes claimed. Completing a box keeps the turn, which is
  /// the rule the whole game turns on.
  List<(int, int)> play(Edge edge) {
    if (isOver || !inBounds(edge) || isDrawn(edge)) return const [];

    _setEdge(edge, true);

    final claimed = <(int, int)>[];
    for (final (row, col) in boxesTouching(edge)) {
      if (_owners[row][col] == null && sidesOf(row, col) == 4) {
        _owners[row][col] = _turn;
        claimed.add((row, col));
      }
    }

    if (claimed.isEmpty) {
      _turn = _turn.other;
    }

    if (isOver && winner == Player.human) _humanWins++;
    if (isOver && winner == Player.computer) _humanWins = 0;

    return claimed;
  }

  /// Plays the computer's move, or null when it is not its turn.
  Edge? playComputerMove() {
    if (isOver || _turn != Player.computer) return null;

    final move = bestMove();
    if (move == null) return null;

    _lastComputerMove = move;
    play(move);
    return move;
  }

  /// The computer's choice of edge.
  Edge? bestMove() {
    final options = availableEdges;
    if (options.isEmpty) return null;

    // Always take a free box. Every difficulty does this; not doing it is
    // simply a blunder.
    final capturing = options.where(_completesABox).toList();
    if (capturing.isNotEmpty) {
      return capturing[_random.nextInt(capturing.length)];
    }

    if (difficulty == Difficulty.easy) {
      return options[_random.nextInt(options.length)];
    }

    // Otherwise prefer an edge that does not hand the opponent a box —
    // one that leaves no box on three sides. The shipped AI took the first
    // free edge instead, which gives chains away constantly.
    final safe = options.where((e) => !_givesAwayABox(e)).toList();
    if (safe.isNotEmpty) {
      return safe[_random.nextInt(safe.length)];
    }

    if (difficulty == Difficulty.medium) {
      return options[_random.nextInt(options.length)];
    }

    // Hard: every move opens something, so open the least. Scoring by how
    // many boxes the opponent gets in one uninterrupted run is what makes
    // the endgame competent.
    var best = options.first;
    var bestCost = _boxesGivenAway(best);

    for (final edge in options.skip(1)) {
      final cost = _boxesGivenAway(edge);
      if (cost < bestCost) {
        best = edge;
        bestCost = cost;
      }
    }
    return best;
  }

  /// True when drawing [edge] completes a box straight away.
  bool _completesABox(Edge edge) {
    for (final (row, col) in boxesTouching(edge)) {
      if (_owners[row][col] == null && sidesOf(row, col) == 3) return true;
    }
    return false;
  }

  /// True when drawing [edge] leaves a box on three sides for the opponent.
  bool _givesAwayABox(Edge edge) {
    for (final (row, col) in boxesTouching(edge)) {
      if (_owners[row][col] == null && sidesOf(row, col) == 2) return true;
    }
    return false;
  }

  /// How many boxes the opponent could take in one run after [edge].
  ///
  /// Counts the chain: a captured box may complete the next, and the
  /// opponent keeps the turn each time.
  int _boxesGivenAway(Edge edge) {
    final trial = _copy();
    trial._setEdge(edge, true);

    // The opponent takes everything that becomes free, repeatedly.
    var taken = 0;
    var progress = true;

    while (progress) {
      progress = false;

      for (var r = 0; r < size; r++) {
        for (var c = 0; c < size; c++) {
          if (trial._owners[r][c] != null) continue;
          if (trial.sidesOf(r, c) != 3) continue;

          // Close it and count it.
          for (final side in trial.sidesOfBox(r, c)) {
            if (!trial.isDrawn(side)) trial._setEdge(side, true);
          }
          trial._owners[r][c] = Player.human;
          taken++;
          progress = true;
        }
      }
    }
    return taken;
  }

  /// A shallow copy of the position, for lookahead.
  DotsAndBoxesGame _copy() {
    final copy = DotsAndBoxesGame(
      size: size,
      difficulty: difficulty,
      random: _random,
    );

    copy._horizontal = [for (final row in _horizontal) List<bool>.from(row)];
    copy._vertical = [for (final row in _vertical) List<bool>.from(row)];
    copy._owners = [for (final row in _owners) List<Player?>.from(row)];
    copy._turn = _turn;
    return copy;
  }

  /// Starts a fresh game, keeping the win streak.
  void newGame() {
    _reset();
    _turn = Player.human;
    _lastComputerMove = null;
  }

  /// Starts fresh and clears the streak.
  void resetScore() {
    newGame();
    _humanWins = 0;
  }

  void _reset() {
    _horizontal = List.generate(size + 1, (_) => List<bool>.filled(size, false));
    _vertical = List.generate(size, (_) => List<bool>.filled(size + 1, false));
    _owners = List.generate(size, (_) => List<Player?>.filled(size, null));
  }
}
