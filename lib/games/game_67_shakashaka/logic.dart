/// Pure Shakashaka logic — no Flutter dependencies.
///
/// The grid has black walls, some numbered. Place black right triangles,
/// at most one per white cell, so that:
///
/// * every white area left over is a rectangle — upright, or turned 45°;
/// * a number counts the triangles in the cells beside it, edge to edge.
///
/// **The game this replaces never checked the first rule at all**, which
/// is the whole puzzle. Its "solution" was a random triangle, or none, in
/// every white cell independently, and its win check compared the board
/// against that grid cell by cell. Nothing anywhere asked whether the
/// white space formed rectangles.
///
/// ## How the rectangle rule is judged
///
/// Each cell is cut by its diagonals into four quarters — north, east,
/// south, west. A triangle blackens the two quarters at its corner, so
/// every white area is a union of quarters, and its corners can only sit
/// on a grid point or a cell centre.
///
/// Around a grid point lie eight quarter-corners of 45° each. A white
/// area is a rectangle exactly when, at every grid point, each unbroken
/// run of white quarter-corners is two long (a 90° corner) or four long
/// (a straight side). One, three, five, six or seven mean a 45°, 135° or
/// reflex angle. Cell centres never go wrong: a cell is all white, all
/// black, or split down a diagonal, which is 360°, nothing, or 180°.
///
/// That local test is sufficient, not just necessary. A boundary that
/// only ever turns by +90° must turn exactly four times to close, so it
/// is a rectangle; and a hole would need reflex turns, which are ruled
/// out. Areas join only across a shared edge, so two rectangles meeting
/// at a point are two areas, as the rules intend.
///
/// The solver and the win check use the same function, so what the
/// uniqueness check counts and what the player is judged by cannot drift
/// apart.
library;

import 'dart:math';

/// A white cell with no triangle.
const int kEmpty = 0;

/// A triangle, named by the corner its right angle sits in.
const int kTriNE = 1;
const int kTriSE = 2;
const int kTriSW = 3;
const int kTriNW = 4;

/// A player's note that a cell holds no triangle. Judged as empty.
const int kDot = 5;

/// No number on this wall.
const int kNoClue = -1;

/// The four triangles, in the order the solver tries them.
const List<int> kTriangles = [kTriNE, kTriSE, kTriSW, kTriNW];

// Quarter bits.
const int _n = 1, _e = 2, _s = 4, _w = 8;

/// Whether [state] is one of the four triangles.
bool isTriangle(int state) => state >= kTriNE && state <= kTriNW;

/// The white quarters of a non-wall cell in [state].
int whiteQuarters(int state) => switch (state) {
      kTriNE => _s | _w,
      kTriSE => _n | _w,
      kTriSW => _n | _e,
      kTriNW => _e | _s,
      _ => _n | _e | _s | _w,
    };

/// How large a puzzle to generate.
enum Difficulty {
  easy(size: 6),
  medium(size: 8),
  hard(size: 10);

  final int size;

  const Difficulty({required this.size});

  String get label => switch (this) {
        Difficulty.easy => 'Easy',
        Difficulty.medium => 'Medium',
        Difficulty.hard => 'Hard',
      };

  String get summary => '$size×$size';
}

/// A Shakashaka puzzle and the triangles the player has placed.
class ShakashakaGame {
  final Random _random;

  Difficulty _difficulty;

  late int _size;

  late List<List<bool>> _walls;
  late List<List<int>> _clues;
  late List<List<int>> _solution;
  late List<List<int>> _board;

  int _moves = 0;

  ShakashakaGame({
    Difficulty difficulty = Difficulty.easy,
    Random? random,
  })  : _difficulty = difficulty,
        _random = random ?? Random() {
    newGame();
  }

  /// Builds a puzzle from rows of text. For tests.
  ///
  /// `#` is a wall, `0`–`4` a numbered wall, `.` an empty white cell, and
  /// `◥ ◢ ◣ ◤` a triangle in the north-east, south-east, south-west or
  /// north-west corner. The triangles are the solution; the board starts
  /// empty.
  factory ShakashakaGame.fromRows(List<String> rows) {
    final size = rows.length;
    for (final row in rows) {
      if (row.length != size) {
        throw ArgumentError.value(rows, 'rows', 'must be square');
      }
    }

    final game = ShakashakaGame._bare().._size = size;
    game._walls = List.generate(size, (_) => List.filled(size, false));
    game._clues = List.generate(size, (_) => List.filled(size, kNoClue));
    game._solution = List.generate(size, (_) => List.filled(size, kEmpty));

    for (var r = 0; r < size; r++) {
      for (var c = 0; c < size; c++) {
        final ch = rows[r][c];
        switch (ch) {
          case '#':
            game._walls[r][c] = true;
          case '0' || '1' || '2' || '3' || '4':
            game._walls[r][c] = true;
            game._clues[r][c] = int.parse(ch);
          case '.':
            break;
          case '◥':
            game._solution[r][c] = kTriNE;
          case '◢':
            game._solution[r][c] = kTriSE;
          case '◣':
            game._solution[r][c] = kTriSW;
          case '◤':
            game._solution[r][c] = kTriNW;
          default:
            throw ArgumentError.value(ch, 'rows', 'unknown cell');
        }
      }
    }

    game._resetBoard();
    return game;
  }

  ShakashakaGame._bare()
      : _difficulty = Difficulty.easy,
        _random = Random(0);

  // ── Reading the board ──────────────────────────────────────────────────

  Difficulty get difficulty => _difficulty;

  int get size => _size;

  int get moves => _moves;

  bool isWall(int row, int col) => _walls[row][col];

  int clueAt(int row, int col) => _clues[row][col];

  bool hasClue(int row, int col) => _clues[row][col] != kNoClue;

  int stateAt(int row, int col) => _board[row][col];

  int solutionAt(int row, int col) => _solution[row][col];

  int get clueCount => _count(_clues, (v) => v != kNoClue);

  int get wallCount {
    var total = 0;
    for (final row in _walls) {
      for (final wall in row) {
        if (wall) total++;
      }
    }
    return total;
  }

  int get triangleCount => _count(_board, isTriangle);

  int get solutionTriangleCount => _count(_solution, isTriangle);

  static int _count(List<List<int>> grid, bool Function(int) test) {
    var total = 0;
    for (final row in grid) {
      for (final value in row) {
        if (test(value)) total++;
      }
    }
    return total;
  }

  bool _inside(int row, int col) =>
      row >= 0 && row < _size && col >= 0 && col < _size;

  // ── Playing ────────────────────────────────────────────────────────────

  /// Sets a white cell's state. Walls cannot be changed.
  bool setState(int row, int col, int state) {
    if (!_inside(row, col) || _walls[row][col]) return false;
    if (state < kEmpty || state > kDot) return false;
    if (_board[row][col] == state) return false;

    _board[row][col] = state;
    _moves++;
    return true;
  }

  /// Puts [state] in a cell, or clears it if it is already there.
  ///
  /// A tap in a corner of a cell places the triangle for that corner, so
  /// tapping the same corner again is the natural way to take it off.
  bool toggle(int row, int col, int state) {
    if (!_inside(row, col) || _walls[row][col]) return false;
    return setState(
        row, col, _board[row][col] == state ? kEmpty : state);
  }

  /// Steps a cell through every state: empty, the four triangles
  /// clockwise from north-east, a dot, and back. For screen readers,
  /// which cannot tap a corner.
  bool cycle(int row, int col) {
    if (!_inside(row, col) || _walls[row][col]) return false;
    return setState(row, col, (_board[row][col] + 1) % (kDot + 1));
  }

  /// Clears everything the player placed.
  void reset() {
    _resetBoard();
    _moves = 0;
  }

  void _resetBoard() {
    _board = List.generate(_size, (_) => List.filled(_size, kEmpty));
  }

  /// Puts the answer into one cell that does not have it. Returns the cell.
  ///
  /// A cell whose answer is "no triangle" gets a dot, so the hint is
  /// visible. A dot already on such a cell counts as correct.
  (int, int)? revealCell() {
    final wrong = <(int, int)>[];
    for (var r = 0; r < _size; r++) {
      for (var c = 0; c < _size; c++) {
        if (_walls[r][c]) continue;
        final answer = _solution[r][c];
        final have = _board[r][c];
        final ok = isTriangle(answer) ? have == answer : have == kDot;
        if (!ok) wrong.add((r, c));
      }
    }
    if (wrong.isEmpty) return null;

    // Wrong triangles first: they are actively misleading.
    final misplaced = [
      for (final (r, c) in wrong)
        if (isTriangle(_board[r][c])) (r, c),
    ];
    final pool = misplaced.isNotEmpty ? misplaced : wrong;
    final (row, col) = pool[_random.nextInt(pool.length)];
    final answer = _solution[row][col];
    _board[row][col] = isTriangle(answer) ? answer : kDot;
    _moves++;
    return (row, col);
  }

  // ── Judging the board ──────────────────────────────────────────────────

  /// White quarters of a cell on [grid], treating off-grid as wall.
  static int _quarters(
      List<List<bool>> walls, List<List<int>> grid, int row, int col) {
    final size = walls.length;
    if (row < 0 || row >= size || col < 0 || col >= size) return 0;
    if (walls[row][col]) return 0;
    return whiteQuarters(grid[row][col]);
  }

  /// Whether the white area is legal at grid point ([row], [col]).
  ///
  /// The eight quarter-corners around the point, clockwise from north:
  /// the north-east cell's west and south quarters, the south-east cell's
  /// north and west, the south-west cell's east and north, and the
  /// north-west cell's south and east.
  static bool pointIsLegal(
      List<List<bool>> walls, List<List<int>> grid, int row, int col) {
    final ne = _quarters(walls, grid, row - 1, col);
    final se = _quarters(walls, grid, row, col);
    final sw = _quarters(walls, grid, row, col - 1);
    final nw = _quarters(walls, grid, row - 1, col - 1);

    final ring = [
      ne & _w != 0,
      ne & _s != 0,
      se & _n != 0,
      se & _w != 0,
      sw & _e != 0,
      sw & _n != 0,
      nw & _s != 0,
      nw & _e != 0,
    ];
    return _ringIsLegal(ring);
  }

  static bool _ringIsLegal(List<bool> ring) {
    final start = ring.indexOf(false);
    if (start < 0) return true; // all white: an interior point
    var run = 0;
    for (var k = 1; k <= 8; k++) {
      if (ring[(start + k) % 8]) {
        run++;
      } else {
        if (run != 0 && run != 2 && run != 4) return false;
        run = 0;
      }
    }
    return true;
  }

  /// Whether every white area on [grid] is a rectangle.
  static bool allRectangles(List<List<bool>> walls, List<List<int>> grid) {
    final size = walls.length;
    for (var r = 0; r <= size; r++) {
      for (var c = 0; c <= size; c++) {
        if (!pointIsLegal(walls, grid, r, c)) return false;
      }
    }
    return true;
  }

  /// Triangles beside a cell on the player's board.
  int trianglesAround(int row, int col) => _trianglesAround(_board, row, col);

  int _trianglesAround(List<List<int>> grid, int row, int col) {
    var total = 0;
    for (final (dr, dc) in const [(-1, 0), (1, 0), (0, -1), (0, 1)]) {
      final r = row + dr;
      final c = col + dc;
      if (!_inside(r, c) || _walls[r][c]) continue;
      if (isTriangle(grid[r][c])) total++;
    }
    return total;
  }

  /// Cells beside a wall that are still open: empty and not dotted.
  int _openAround(int row, int col) {
    var total = 0;
    for (final (dr, dc) in const [(-1, 0), (1, 0), (0, -1), (0, 1)]) {
      final r = row + dr;
      final c = col + dc;
      if (!_inside(r, c) || _walls[r][c]) continue;
      if (_board[r][c] == kEmpty) total++;
    }
    return total;
  }

  /// Numbers that can no longer be met: too many triangles already, or
  /// too few with every neighbour placed or dotted.
  Set<(int, int)> get brokenClues {
    final broken = <(int, int)>{};
    for (var r = 0; r < _size; r++) {
      for (var c = 0; c < _size; c++) {
        if (!hasClue(r, c)) continue;
        final have = trianglesAround(r, c);
        if (have > _clues[r][c] || have + _openAround(r, c) < _clues[r][c]) {
          broken.add((r, c));
        }
      }
    }
    return broken;
  }

  /// Numbers with exactly as many triangles as they ask for.
  Set<(int, int)> get satisfiedClues => {
        for (var r = 0; r < _size; r++)
          for (var c = 0; c < _size; c++)
            if (hasClue(r, c) && trianglesAround(r, c) == _clues[r][c]) (r, c),
      };

  /// Grid points whose shape is wrong whatever goes in the open cells.
  ///
  /// An open cell may yet take any triangle or none, so a point is only
  /// reported once no filling of its open neighbours could make it legal.
  /// Flagging every point that is merely illegal *now* would mark a
  /// half-built diamond as wrong at every step of building it.
  Set<(int, int)> get badPoints {
    final bad = <(int, int)>{};
    for (var r = 0; r <= _size; r++) {
      for (var c = 0; c <= _size; c++) {
        if (!_pointCanBeLegal(r, c)) bad.add((r, c));
      }
    }
    return bad;
  }

  bool _pointCanBeLegal(int row, int col) {
    final around = [
      (row - 1, col - 1),
      (row - 1, col),
      (row, col - 1),
      (row, col),
    ];
    final open = [
      for (final (r, c) in around)
        if (_inside(r, c) && !_walls[r][c] && _board[r][c] == kEmpty) (r, c),
    ];

    // Dots are judged as empty, so read the board through that lens.
    final grid = [
      for (final line in _board) [for (final v in line) v == kDot ? kEmpty : v],
    ];

    bool search(int index) {
      if (index == open.length) {
        return pointIsLegal(_walls, grid, row, col);
      }
      final (r, c) = open[index];
      for (final state in const [kEmpty, ...kTriangles]) {
        grid[r][c] = state;
        if (search(index + 1)) {
          grid[r][c] = kEmpty;
          return true;
        }
      }
      grid[r][c] = kEmpty;
      return false;
    }

    return search(0);
  }

  /// Every white cell touching a bad point or a broken number.
  Set<(int, int)> get mistakes {
    final flagged = <(int, int)>{};
    for (final (r, c) in badPoints) {
      for (final (cr, cc) in [(r - 1, c - 1), (r - 1, c), (r, c - 1), (r, c)]) {
        if (!_inside(cr, cc) || _walls[cr][cc]) continue;
        if (isTriangle(_board[cr][cc])) flagged.add((cr, cc));
      }
    }
    return flagged;
  }

  /// Whether the board is a correct solution, judged by the rules.
  ///
  /// The old check compared the board to a stored random grid, so the
  /// shape of the white space never mattered.
  bool get isSolved {
    final grid = [
      for (final line in _board) [for (final v in line) v == kDot ? kEmpty : v],
    ];
    if (!allRectangles(_walls, grid)) return false;
    for (var r = 0; r < _size; r++) {
      for (var c = 0; c < _size; c++) {
        if (!hasClue(r, c)) continue;
        if (_trianglesAround(grid, r, c) != _clues[r][c]) return false;
      }
    }
    return true;
  }

  // ── Solving ────────────────────────────────────────────────────────────

  bool _lastSearchExhausted = false;

  /// Whether the last search gave up before finishing.
  bool get lastSearchExhausted => _lastSearchExhausted;

  /// Counts solutions, up to [limit].
  ///
  /// Fills cells in reading order. Once a cell is filled, the grid point
  /// at its top-left corner has all four of its cells decided, so it is
  /// checked straight away; the right and bottom edges are checked as
  /// the last column and row are reached. Numbers are pruned as soon as
  /// they have too many triangles, and checked exactly once their last
  /// neighbour is filled.
  int countSolutions({
    int limit = 2,
    int maxSteps = 2000000,
    Duration? within,
  }) {
    final n = _size;
    final grid = List.generate(n, (_) => List.filled(n, kEmpty));

    // For each cell, the numbers it is the last neighbour of.
    final completes = List.generate(n * n, (_) => <(int, int)>[]);
    final watchers = List.generate(n * n, (_) => <(int, int)>[]);
    for (var r = 0; r < n; r++) {
      for (var c = 0; c < n; c++) {
        if (!hasClue(r, c)) continue;
        var last = -1;
        for (final (dr, dc) in const [(-1, 0), (1, 0), (0, -1), (0, 1)]) {
          final nr = r + dr;
          final nc = c + dc;
          if (!_inside(nr, nc) || _walls[nr][nc]) continue;
          last = max(last, nr * n + nc);
          watchers[nr * n + nc].add((r, c));
        }
        if (last < 0) {
          // No white neighbour: the number must be 0, and nothing can
          // change that.
          if (_clues[r][c] != 0) {
            _lastSearchExhausted = false;
            return 0;
          }
          continue;
        }
        completes[last].add((r, c));
      }
    }

    var found = 0;
    var steps = 0;
    var ranOut = false;
    final clock = within == null ? null : (Stopwatch()..start());

    bool cellOk(int r, int c) {
      if (!pointIsLegal(_walls, grid, r, c)) return false;
      if (c == n - 1 && !pointIsLegal(_walls, grid, r, n)) return false;
      if (r == n - 1) {
        if (!pointIsLegal(_walls, grid, n, c)) return false;
        if (c == n - 1 && !pointIsLegal(_walls, grid, n, n)) return false;
      }
      final index = r * n + c;
      for (final (cr, cc) in watchers[index]) {
        if (_trianglesAround(grid, cr, cc) > _clues[cr][cc]) return false;
      }
      for (final (cr, cc) in completes[index]) {
        if (_trianglesAround(grid, cr, cc) != _clues[cr][cc]) return false;
      }
      return true;
    }

    void place(int index) {
      if (found >= limit || ranOut) return;
      if (++steps > maxSteps) {
        ranOut = true;
        return;
      }
      if (clock != null && (steps & 0x3FF) == 0 && clock.elapsed > within!) {
        ranOut = true;
        return;
      }
      if (index == n * n) {
        found++;
        return;
      }

      final r = index ~/ n;
      final c = index % n;
      if (_walls[r][c]) {
        if (cellOk(r, c)) place(index + 1);
        return;
      }

      for (final state in const [kEmpty, ...kTriangles]) {
        grid[r][c] = state;
        if (cellOk(r, c)) place(index + 1);
        if (found >= limit || ranOut) break;
      }
      grid[r][c] = kEmpty;
    }

    place(0);
    _lastSearchExhausted = ranOut;
    return found;
  }

  /// Whether exactly one placement satisfies the puzzle, within a budget.
  bool get hasUniqueSolution {
    final count = countSolutions(limit: 2, within: _checkBudget);
    return !_lastSearchExhausted && count == 1;
  }

  static const Duration _checkBudget = Duration(milliseconds: 400);

  // ── Generating ─────────────────────────────────────────────────────────

  /// How long generation may run before it gives up.
  static const int _generateBudgetMs = 6000;

  int _layoutsRejected = 0;

  /// How many layouts the last deal threw away as ambiguous.
  int get layoutsRejected => _layoutsRejected;

  void setDifficulty(Difficulty value) {
    _difficulty = value;
    newGame();
  }

  /// Deals a fresh puzzle at the current difficulty.
  void newGame() {
    final n = _difficulty.size;
    _size = n;
    _layoutsRejected = 0;
    final deadline = Stopwatch()..start();

    while (deadline.elapsedMilliseconds < _generateBudgetMs) {
      _buildLayout(n);

      // Number every wall, then confirm that much pins the answer.
      _clues = List.generate(n, (_) => List.filled(n, kNoClue));
      for (var r = 0; r < n; r++) {
        for (var c = 0; c < n; c++) {
          if (_walls[r][c]) _clues[r][c] = _trianglesAround(_solution, r, c);
        }
      }
      if (!hasUniqueSolution) {
        _layoutsRejected++;
        continue;
      }

      _digClues();
      _resetBoard();
      _moves = 0;
      return;
    }

    throw StateError('could not generate a ${_difficulty.label} puzzle');
  }

  /// Takes numbers away one at a time while the answer stays unique.
  void _digClues() {
    final numbered = [
      for (var r = 0; r < _size; r++)
        for (var c = 0; c < _size; c++)
          if (hasClue(r, c)) (r, c),
    ]..shuffle(_random);

    for (final (r, c) in numbered) {
      final kept = _clues[r][c];
      _clues[r][c] = kNoClue;
      if (!hasUniqueSolution) _clues[r][c] = kept;
    }
  }

  /// Builds a solved grid: walls everywhere, then white shapes carved in.
  ///
  /// Each shape is an upright rectangle of empty cells or a 45° rectangle
  /// whose rim is triangles. A shape goes only onto cells that are still
  /// wall, and is kept only if every white area is still a rectangle
  /// afterwards — an upright rectangle beside another forms an L and is
  /// refused, two that line up merge into a larger one and are kept.
  void _buildLayout(int n) {
    _walls = List.generate(n, (_) => List.filled(n, true));
    _solution = List.generate(n, (_) => List.filled(n, kEmpty));

    final target = (n * n * _whiteShare).round();
    var white = 0;

    for (var attempt = 0; attempt < n * n * 4 && white < target; attempt++) {
      final shape = _random.nextDouble() < _tiltedShare
          ? _tiltedRectangle(n)
          : _uprightRectangle(n);
      if (shape == null) continue;

      var fits = true;
      for (final (r, c, _) in shape) {
        if (!_walls[r][c]) {
          fits = false;
          break;
        }
      }
      if (!fits) continue;

      for (final (r, c, state) in shape) {
        _walls[r][c] = false;
        _solution[r][c] = state;
      }
      if (allRectangles(_walls, _solution)) {
        white += shape.length;
      } else {
        for (final (r, c, _) in shape) {
          _walls[r][c] = true;
          _solution[r][c] = kEmpty;
        }
      }
    }
  }

  /// The share of cells carved white before the generator stops.
  static const double _whiteShare = 0.7;

  /// How often a carved shape is a 45° rectangle.
  static const double _tiltedShare = 0.6;

  List<(int, int, int)>? _uprightRectangle(int n) {
    final height = 1 + _random.nextInt(3);
    final width = 1 + _random.nextInt(3);
    final top = _random.nextInt(n - height + 1);
    final left = _random.nextInt(n - width + 1);
    return [
      for (var r = top; r < top + height; r++)
        for (var c = left; c < left + width; c++) (r, c, kEmpty),
    ];
  }

  /// A 45° rectangle with sides of [a] and [b] cell diagonals.
  ///
  /// Its top corner sits on grid point (y, x); it runs a steps down to
  /// the right and b steps down to the left. Each cell in its bounding box
  /// is classified by which of its quarters fall inside, so the rim cells
  /// come out as triangles and the interior as empty cells.
  List<(int, int, int)>? _tiltedRectangle(int n) {
    final a = 1 + _random.nextInt(2);
    final b = 1 + _random.nextInt(2);
    final y = _random.nextInt(n - (a + b) + 1);
    final x = b + _random.nextInt(n - (a + b) + 1);
    return tiltedRectangleCells(y, x, a, b);
  }

  /// The cells of a 45° rectangle and what each holds. See
  /// [_tiltedRectangle].
  static List<(int, int, int)> tiltedRectangleCells(
      int y, int x, int a, int b) {
    bool inside(double py, double px) {
      final dx = px - x;
      final dy = py - y;
      final alpha = (dx + dy) / 2;
      final beta = (dy - dx) / 2;
      return alpha > 0 && alpha < a && beta > 0 && beta < b;
    }

    final cells = <(int, int, int)>[];
    for (var r = y; r < y + a + b; r++) {
      for (var c = x - b; c < x + a; c++) {
        // Centroids of the four quarters.
        var mask = 0;
        if (inside(r + 1 / 6, c + 0.5)) mask |= _n;
        if (inside(r + 0.5, c + 5 / 6)) mask |= _e;
        if (inside(r + 5 / 6, c + 0.5)) mask |= _s;
        if (inside(r + 0.5, c + 1 / 6)) mask |= _w;
        final state = switch (mask) {
          0 => null,
          15 => kEmpty,
          _ when mask == _s | _w => kTriNE,
          _ when mask == _n | _w => kTriSE,
          _ when mask == _n | _e => kTriSW,
          _ when mask == _e | _s => kTriNW,
          _ => throw StateError('quarter mask $mask'),
        };
        if (state != null) cells.add((r, c, state));
      }
    }
    return cells;
  }

  // ── For tests ──────────────────────────────────────────────────────────

  /// Whether the stored answer obeys every rule.
  bool get solutionIsValid {
    if (!allRectangles(_walls, _solution)) return false;
    for (var r = 0; r < _size; r++) {
      for (var c = 0; c < _size; c++) {
        if (!hasClue(r, c)) continue;
        if (_trianglesAround(_solution, r, c) != _clues[r][c]) return false;
      }
    }
    return true;
  }

  /// Fills the board with the stored answer.
  void fillFromSolution() {
    _board = [for (final row in _solution) List.of(row)];
  }
}
