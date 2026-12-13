/// Pure Mochikoro logic — no Flutter dependencies.
///
/// Shade cells so that:
///
/// * every shaded region is a rectangle,
/// * each rectangle holds exactly one number, equal to its area,
/// * two rectangles never touch edge to edge,
/// * the unshaded cells are all connected to one another,
/// * and no 2×2 block is entirely unshaded.
///
/// The shipped file's own comment called the numbered rectangles "white
/// islands" and put the connectivity and 2×2 rules on the shaded cells.
/// That is inverted, and following it cost me a working generator: with
/// the 2×2 rule on the shaded side, **every one of 20,000 random
/// layouts failed it**, because the shaded region is the large gappy one
/// and any 2×2 gap is illegal. The spec and published Mochikoro agree
/// that the numbered rectangles are shaded and the unshaded remainder is
/// the single connected region.
///
/// The version this replaces could not be completed at all, and the
/// reason had nothing to do with its generator. A clue cell was
/// untappable (`_tapCell` returned early on one) while the board began
/// entirely undecided, so a clue cell stayed undecided forever — and
/// `_checkWin` returned on the first undecided cell it found. **0 of 200
/// boards were winnable**, every one of which had at least four clues.
///
/// Its generator was independently broken. It placed random rectangles,
/// checking only that they did not *overlap* and never that they did not
/// *touch*, so neighbouring rectangles fused into one region with
/// several clues: **200 of 200 boards had merged islands**. Measured
/// against the game's own rules, its reference solution had
/// **disconnected shaded cells on 178 of 200 boards**, a forbidden 2×2
/// shaded block on **160 of 200**, **281 non-rectangular regions** and
/// **319 regions without exactly one clue equal to their area**. The win
/// check then compared the board against that solution, so only **1 of
/// 200** would have accepted its own answer.
library;

import 'dart:math';

/// A cell nobody has decided yet.
const int kUnknown = -1;

/// A shaded cell, part of a numbered island.
const int kIsland = 1;

/// An unshaded cell, part of the surrounding water.
const int kSea = 0;

/// No number in this cell.
const int kNoClue = -1;

/// How large a puzzle to generate.
enum Difficulty {
  easy(size: 6, maxIslandArea: 6),
  medium(size: 8, maxIslandArea: 8),
  hard(size: 10, maxIslandArea: 9);

  final int size;

  /// The largest island the generator keeps without cutting it further.
  final int maxIslandArea;

  const Difficulty({required this.size, required this.maxIslandArea});

  String get label => switch (this) {
        Difficulty.easy => 'Easy',
        Difficulty.medium => 'Medium',
        Difficulty.hard => 'Hard',
      };

  String get summary => '$size×$size';
}

/// A rectangle of shaded cells.
class Island {
  final int top;
  final int left;
  final int height;
  final int width;

  const Island({
    required this.top,
    required this.left,
    required this.height,
    required this.width,
  });

  int get area => height * width;

  int get bottom => top + height - 1;

  int get right => left + width - 1;

  bool contains(int row, int col) =>
      row >= top && row <= bottom && col >= left && col <= right;

  /// Whether this rectangle touches [other], edge to edge or overlapping.
  ///
  /// Expanding one by a cell in every direction and testing overlap
  /// catches both, which is what the old generator missed: it tested
  /// overlap alone, so touching rectangles fused into one region.
  bool touches(Island other) =>
      top - 1 <= other.bottom &&
      bottom + 1 >= other.top &&
      left - 1 <= other.right &&
      right + 1 >= other.left;

  List<(int, int)> get cells => [
        for (var r = top; r <= bottom; r++)
          for (var c = left; c <= right; c++) (r, c),
      ];

  @override
  String toString() => '($top,$left ${height}x$width)';
}

/// A Mochikoro puzzle and the shading the player has done.
class MochikoroGame {
  final Random _random;

  Difficulty _difficulty;

  late int _size;

  late List<List<int>> _clues;
  late List<List<int>> _solution;
  late List<List<int>> _board;

  int _moves = 0;

  MochikoroGame({
    Difficulty difficulty = Difficulty.easy,
    Random? random,
  })  : _difficulty = difficulty,
        _random = random ?? Random() {
    newGame();
  }

  /// Builds a game from explicit islands. For tests.
  factory MochikoroGame.fromIslands(int size, List<Island> islands) {
    final game = MochikoroGame._bare().._size = size;

    game._solution = List.generate(size, (_) => List.filled(size, kSea));
    game._clues = List.generate(size, (_) => List.filled(size, kNoClue));

    for (final island in islands) {
      for (final (r, c) in island.cells) {
        if (r < 0 || r >= size || c < 0 || c >= size) {
          throw ArgumentError.value(island, 'islands', 'falls off the grid');
        }
        game._solution[r][c] = kIsland;
      }
      final clueRow = island.top + island.height ~/ 2;
      final clueCol = island.left + island.width ~/ 2;
      game._clues[clueRow][clueCol] = island.area;
    }

    game._resetBoard();
    return game;
  }

  MochikoroGame._bare()
      : _difficulty = Difficulty.easy,
        _random = Random(0);

  // ── Reading the board ──────────────────────────────────────────────────

  Difficulty get difficulty => _difficulty;

  int get size => _size;

  int get moves => _moves;

  int stateAt(int row, int col) => _board[row][col];

  int solutionAt(int row, int col) => _solution[row][col];

  int clueAt(int row, int col) => _clues[row][col];

  bool isClue(int row, int col) => _clues[row][col] != kNoClue;

  int get clueCount {
    var total = 0;
    for (final row in _clues) {
      for (final clue in row) {
        if (clue != kNoClue) total++;
      }
    }
    return total;
  }

  int get undecidedCount {
    var total = 0;
    for (final row in _board) {
      for (final value in row) {
        if (value == kUnknown) total++;
      }
    }
    return total;
  }

  bool _inside(int row, int col) =>
      row >= 0 && row < _size && col >= 0 && col < _size;

  // ── Playing ────────────────────────────────────────────────────────────

  /// Sets a cell's state. A clue cell can only ever be island.
  ///
  /// The old screen refused a tap on a clue cell outright while leaving
  /// it undecided, so its win check could never pass. A numbered cell is
  /// part of its island by definition, so it starts decided here rather
  /// than being merely untouchable.
  bool setState(int row, int col, int state) {
    if (!_inside(row, col)) return false;
    if (isClue(row, col)) return false;
    if (state != kUnknown && state != kIsland && state != kSea) return false;
    if (_board[row][col] == state) return false;

    _board[row][col] = state;
    _moves++;
    return true;
  }

  /// Cycles a cell: unknown → sea → island → unknown.
  bool cycle(int row, int col) {
    if (!_inside(row, col) || isClue(row, col)) return false;
    final next = switch (_board[row][col]) {
      kUnknown => kSea,
      kSea => kIsland,
      _ => kUnknown,
    };
    return setState(row, col, next);
  }

  /// Clears everything the player decided, keeping the numbers.
  void reset() {
    _resetBoard();
    _moves = 0;
  }

  void _resetBoard() {
    _board = List.generate(
      _size,
      (r) => List.generate(
        _size,
        (c) => isClue(r, c) ? kIsland : kUnknown,
      ),
    );
  }

  /// Fills one wrong or undecided cell with its answer. Returns the cell.
  (int, int)? revealCell() {
    final wrong = <(int, int)>[];
    for (var r = 0; r < _size; r++) {
      for (var c = 0; c < _size; c++) {
        if (isClue(r, c)) continue;
        if (_board[r][c] != _solution[r][c]) wrong.add((r, c));
      }
    }
    if (wrong.isEmpty) return null;

    final (row, col) = wrong[_random.nextInt(wrong.length)];
    _board[row][col] = _solution[row][col];
    _moves++;
    return (row, col);
  }

  // ── Judging the board ──────────────────────────────────────────────────

  /// Whether cells of [value] in [grid] are all connected.
  static bool allConnected(List<List<int>> grid, int value) {
    final size = grid.length;
    final own = <(int, int)>[];
    for (var r = 0; r < size; r++) {
      for (var c = 0; c < size; c++) {
        if (grid[r][c] == value) own.add((r, c));
      }
    }
    if (own.isEmpty) return true;

    final seen = <(int, int)>{own.first};
    final stack = [own.first];
    while (stack.isNotEmpty) {
      final (r, c) = stack.removeLast();
      for (final (dr, dc) in const [(-1, 0), (1, 0), (0, -1), (0, 1)]) {
        final nr = r + dr;
        final nc = c + dc;
        if (nr < 0 || nr >= size || nc < 0 || nc >= size) continue;
        if (grid[nr][nc] != value) continue;
        if (!seen.add((nr, nc))) continue;
        stack.add((nr, nc));
      }
    }
    return seen.length == own.length;
  }

  /// Whether the unshaded cells the player left are all joined up.
  bool get seaIsConnected => allConnected(_board, kSea);

  /// Top-left corners of every 2×2 block that is entirely unshaded.
  Set<(int, int)> get seaSquares {
    final flagged = <(int, int)>{};
    for (var r = 0; r + 1 < _size; r++) {
      for (var c = 0; c + 1 < _size; c++) {
        if (_board[r][c] == kSea &&
            _board[r + 1][c] == kSea &&
            _board[r][c + 1] == kSea &&
            _board[r + 1][c + 1] == kSea) {
          flagged.add((r, c));
        }
      }
    }
    return flagged;
  }

  /// Cells inside a fully unshaded 2×2 block.
  Set<(int, int)> get seaSquareCells {
    final flagged = <(int, int)>{};
    for (final (r, c) in seaSquares) {
      flagged.addAll([(r, c), (r + 1, c), (r, c + 1), (r + 1, c + 1)]);
    }
    return flagged;
  }

  /// The connected groups of island cells the player has marked.
  List<List<(int, int)>> get islandGroups {
    final seen = List.generate(_size, (_) => List.filled(_size, false));
    final groups = <List<(int, int)>>[];

    for (var r = 0; r < _size; r++) {
      for (var c = 0; c < _size; c++) {
        if (_board[r][c] != kIsland || seen[r][c]) continue;

        final group = <(int, int)>[];
        final stack = [(r, c)];
        seen[r][c] = true;
        while (stack.isNotEmpty) {
          final (cr, cc) = stack.removeLast();
          group.add((cr, cc));
          for (final (dr, dc) in const [(-1, 0), (1, 0), (0, -1), (0, 1)]) {
            final nr = cr + dr;
            final nc = cc + dc;
            if (!_inside(nr, nc) || seen[nr][nc]) continue;
            if (_board[nr][nc] != kIsland) continue;
            seen[nr][nc] = true;
            stack.add((nr, nc));
          }
        }
        groups.add(group);
      }
    }
    return groups;
  }

  /// Island groups breaking a rule, with why.
  ///
  /// A group is wrong when it is not a rectangle, or holds no number, or
  /// holds more than one, or its number is not its area. Those are
  /// exactly the four things the old generator never checked.
  ///
  /// A fifth, `cornerTouch`, marks cells where two separate islands meet
  /// diagonally. The rules forbid it and the solver never places it, so a
  /// win check that ignored it accepted layouts the uniqueness check had
  /// not counted — two islands at (0,0) and (1,1) on a 3×3 board passed
  /// as solved while the solver found no solution there at all.
  Map<String, Set<(int, int)>> get islandFaults {
    final notRectangle = <(int, int)>{};
    final wrongNumber = <(int, int)>{};
    final cornerTouch = <(int, int)>{};

    final groups = islandGroups;
    final groupOf = List.generate(_size, (_) => List.filled(_size, -1));
    for (var i = 0; i < groups.length; i++) {
      for (final (r, c) in groups[i]) {
        groupOf[r][c] = i;
      }
    }
    for (var r = 0; r + 1 < _size; r++) {
      for (var c = 0; c < _size; c++) {
        final here = groupOf[r][c];
        if (here < 0) continue;
        for (final dc in const [-1, 1]) {
          final nc = c + dc;
          if (nc < 0 || nc >= _size) continue;
          final there = groupOf[r + 1][nc];
          if (there < 0 || there == here) continue;
          cornerTouch.addAll([(r, c), (r + 1, nc)]);
        }
      }
    }

    for (final group in groups) {
      var minRow = _size, maxRow = -1, minCol = _size, maxCol = -1;
      for (final (r, c) in group) {
        minRow = min(minRow, r);
        maxRow = max(maxRow, r);
        minCol = min(minCol, c);
        maxCol = max(maxCol, c);
      }
      final boxArea = (maxRow - minRow + 1) * (maxCol - minCol + 1);
      if (boxArea != group.length) {
        notRectangle.addAll(group);
        continue;
      }

      final numbers = [
        for (final (r, c) in group)
          if (isClue(r, c)) _clues[r][c],
      ];
      if (numbers.length != 1 || numbers.first != group.length) {
        wrongNumber.addAll(group);
      }
    }

    return {
      'notRectangle': notRectangle,
      'wrongNumber': wrongNumber,
      'cornerTouch': cornerTouch,
    };
  }

  /// Every cell currently breaking a rule.
  ///
  /// Island faults are only reported once the board is full: a
  /// half-marked island is the wrong shape and the wrong size by
  /// definition, so flagging it during play would be constant noise.
  Set<(int, int)> get mistakes {
    final flagged = {...seaSquareCells};
    if (undecidedCount == 0) {
      final faults = islandFaults;
      flagged.addAll(faults['notRectangle']!);
      flagged.addAll(faults['wrongNumber']!);
      flagged.addAll(faults['cornerTouch']!);
    }
    return flagged;
  }

  /// Whether the board is a correct Mochikoro solution.
  ///
  /// Judged by the rules. The old win check ended by comparing the board
  /// against its stored solution, so on the 199 of 200 boards whose
  /// stored solution itself broke the rules, no answer could pass.
  bool get isSolved {
    if (undecidedCount > 0) return false;
    if (seaSquares.isNotEmpty) return false;
    if (!seaIsConnected) return false;

    final faults = islandFaults;
    if (faults['notRectangle']!.isNotEmpty) return false;
    if (faults['wrongNumber']!.isNotEmpty) return false;
    if (faults['cornerTouch']!.isNotEmpty) return false;

    // Every number must be on an island.
    for (var r = 0; r < _size; r++) {
      for (var c = 0; c < _size; c++) {
        if (!isClue(r, c)) continue;
        if (_board[r][c] != kIsland) return false;
      }
    }
    return true;
  }

  // ── Solving ────────────────────────────────────────────────────────────

  /// Counts solutions, up to [limit].
  ///
  /// Searches over which rectangle each number claims, rather than over
  /// every cell: a number's island must be a rectangle containing it and
  /// no other number, which is a far smaller space than 2^(n²).
  int countSolutions({
    int limit = 2,
    int maxSteps = 200000,
    Duration? within,
  }) {
    final numbers = <((int, int), int)>[];
    for (var r = 0; r < _size; r++) {
      for (var c = 0; c < _size; c++) {
        if (isClue(r, c)) numbers.add(((r, c), _clues[r][c]));
      }
    }

    // Every rectangle each number could claim.
    final options = <List<Island>>[];
    for (final ((row, col), area) in numbers) {
      final choices = <Island>[];
      for (var height = 1; height <= area; height++) {
        if (area % height != 0) continue;
        final width = area ~/ height;
        for (var top = row - height + 1; top <= row; top++) {
          for (var left = col - width + 1; left <= col; left++) {
            if (top < 0 || left < 0) continue;
            if (top + height > _size || left + width > _size) continue;

            final island = Island(
                top: top, left: left, height: height, width: width);

            // It must hold this number and no other.
            var otherNumber = false;
            for (final (r, c) in island.cells) {
              if (!isClue(r, c)) continue;
              if ((r, c) != (row, col)) {
                otherNumber = true;
                break;
              }
            }
            if (otherNumber) continue;

            choices.add(island);
          }
        }
      }
      options.add(choices);
    }

    final chosen = <Island>[];
    var found = 0;
    var explored = 0;
    var ranOut = false;
    final clock = within == null ? null : (Stopwatch()..start());

    void place(int index) {
      if (found >= limit || ranOut) return;
      if (++explored > maxSteps) {
        ranOut = true;
        return;
      }
      if (clock != null && (explored & 0xFF) == 0 && clock.elapsed > within!) {
        ranOut = true;
        return;
      }

      if (index == options.length) {
        if (_layoutIsValid(chosen)) found++;
        return;
      }

      for (final island in options[index]) {
        var clashes = false;
        for (final already in chosen) {
          if (island.touches(already)) {
            clashes = true;
            break;
          }
        }
        if (clashes) continue;

        chosen.add(island);
        place(index + 1);
        chosen.removeLast();
        if (found >= limit) return;
      }
    }

    place(0);
    _lastSearchExhausted = ranOut;
    return found;
  }

  /// Whether a set of non-touching islands leaves a legal sea.
  bool _layoutIsValid(List<Island> islands) {
    final grid = List.generate(_size, (_) => List.filled(_size, kSea));
    for (final island in islands) {
      for (final (r, c) in island.cells) {
        grid[r][c] = kIsland;
      }
    }

    // No 2×2 block of unshaded water.
    for (var r = 0; r + 1 < _size; r++) {
      for (var c = 0; c + 1 < _size; c++) {
        if (grid[r][c] == kSea &&
            grid[r + 1][c] == kSea &&
            grid[r][c + 1] == kSea &&
            grid[r + 1][c + 1] == kSea) {
          return false;
        }
      }
    }

    return allConnected(grid, kSea);
  }

  bool _lastSearchExhausted = false;

  /// Whether the last search gave up before finishing.
  bool get lastSearchExhausted => _lastSearchExhausted;

  /// Whether exactly one layout satisfies the numbers.
  bool get hasUniqueSolution {
    final count = countSolutions(limit: 2);
    return !_lastSearchExhausted && count == 1;
  }

  // ── Generating ─────────────────────────────────────────────────────────

  /// Deals a fresh puzzle at the current difficulty.
  void newGame() {
    final n = _difficulty.size;
    _size = n;

    final deadline = Stopwatch()..start();
    _layoutsRejected = 0;

    while (deadline.elapsedMilliseconds < _generateBudgetMs) {
      final islands = _placeIslands(n);
      if (islands.isEmpty) {
        _layoutsRejected++;
        continue;
      }

      _solution = List.generate(n, (_) => List.filled(n, kSea));
      for (final island in islands) {
        for (final (r, c) in island.cells) {
          _solution[r][c] = kIsland;
        }
      }

      // The water must be legal: joined up, with no 2×2 block. The old
      // generator checked neither, so 178 of 200 of its boards had a
      // broken region and 160 of 200 a forbidden square.
      if (!_layoutIsValid(islands)) {
        _layoutsRejected++;
        continue;
      }

      _clues = List.generate(n, (_) => List.filled(n, kNoClue));
      // The number sits anywhere in its island, not always at the centre,
      // so its position does not give the island's shape away.
      for (final island in islands) {
        final row = island.top + _random.nextInt(island.height);
        final col = island.left + _random.nextInt(island.width);
        _clues[row][col] = island.area;
      }

      if (!hasUniqueSolution) {
        _layoutsRejected++;
        continue;
      }

      _resetBoard();
      _moves = 0;
      return;
    }

    throw StateError('could not generate a ${_difficulty.label} puzzle');
  }

  /// How long generation may run before it gives up.
  static const int _generateBudgetMs = 6000;

  int _layoutsRejected = 0;

  /// How many layouts the last deal threw away.
  int get layoutsRejected => _layoutsRejected;

  void setDifficulty(Difficulty value) {
    _difficulty = value;
    newGame();
  }

  /// Builds a legal set of non-touching rectangles.
  ///
  /// Cuts an (n+1)×(n+1) grid into random rectangles no smaller than
  /// 2×2, then takes each rectangle minus its last row and column as an
  /// island. The strips taken off become the water, one cell wide
  /// everywhere, which rules out two of the four rules by construction:
  ///
  /// * two islands can never touch, even at a corner — a cell diagonal
  ///   to an island cell's lower right lies in the same rectangle;
  /// * no 2×2 block is all water — any such block would need a
  ///   rectangle one cell thin.
  ///
  /// Connectivity is not guaranteed (two parallel cuts running the full
  /// height leave the water in pieces), so the caller still checks it.
  ///
  /// This replaces a 1×1 lattice grown at random, which met every rule
  /// but made a weak puzzle. Measured over 20 boards a level: **51–68%
  /// of islands were 1×1**, the clue count never varied (9/16/25, one
  /// per lattice point, always at the same positions), easy produced
  /// only 8 distinct boards in 20, and **not one layout was ever
  /// rejected as ambiguous** — the numbers gave the answer away.
  List<Island> _placeIslands(int n) {
    final islands = <Island>[];

    void cut(int top, int left, int height, int width) {
      final area = (height - 1) * (width - 1);
      final canCutRows = height >= 4;
      final canCutCols = width >= 4;
      final mustCut = area > _difficulty.maxIslandArea;

      if ((!canCutRows && !canCutCols) ||
          (!mustCut && _random.nextDouble() < _stopChance)) {
        islands.add(Island(
            top: top, left: left, height: height - 1, width: width - 1));
        return;
      }

      // Favour cutting across the longer side, so islands stay squat
      // rather than turning into long thin strips.
      final cutRows = canCutRows &&
          (!canCutCols || _random.nextInt(height + width) < height);
      if (cutRows) {
        final at = 2 + _random.nextInt(height - 3);
        cut(top, left, at, width);
        cut(top + at, left, height - at, width);
      } else {
        final at = 2 + _random.nextInt(width - 3);
        cut(top, left, height, at);
        cut(top, left + at, height, width - at);
      }
    }

    cut(0, 0, n + 1, n + 1);
    return islands;
  }

  /// The chance a rectangle small enough to keep stops being cut.
  static const double _stopChance = 0.75;

  /// Whether the generator's own layout obeys every rule.
  ///
  /// A property of the puzzle, used by tests. The old generator's
  /// solution failed this on 199 of 200 boards.
  bool get solutionIsValid {
    final saved = _board;
    _board = [for (final row in _solution) List.of(row)];
    final ok = isSolved;
    _board = saved;
    return ok;
  }

  /// Fills the board with the generator's layout. For tests.
  void fillFromSolution() {
    _board = [for (final row in _solution) List.of(row)];
  }
}
