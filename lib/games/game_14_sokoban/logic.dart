/// Pure Sokoban logic — no Flutter dependencies.
library;

import 'dart:collection';

import 'levels.dart';

export 'levels.dart' show SokobanLevel, kSokobanLevels;

/// A board position.
typedef Cell = (int row, int col);

/// Direction of a push.
enum Move {
  up(-1, 0),
  down(1, 0),
  left(0, -1),
  right(0, 1);

  final int dRow;
  final int dCol;

  const Move(this.dRow, this.dCol);
}

/// What a move did, so the UI can react appropriately.
enum MoveOutcome {
  /// Walked into empty floor.
  walked,

  /// Pushed a box.
  pushed,

  /// Blocked by a wall or an immovable box.
  blocked,
}

/// One reversible step, for undo.
class _Snapshot {
  final Cell player;
  final Set<Cell> boxes;
  final int pushes;

  const _Snapshot({
    required this.player,
    required this.boxes,
    required this.pushes,
  });
}

/// A Sokoban puzzle.
class SokobanGame {
  final int levelIndex;

  /// True where a wall blocks movement.
  late List<List<bool>> _walls;

  /// Cells a box must end up on.
  late Set<Cell> _goals;

  late Set<Cell> _boxes;
  late Cell _player;

  int _moves = 0;
  int _pushes = 0;

  final Queue<_Snapshot> _history = Queue();

  /// Undo depth. Deep enough to recover from a bad plan, bounded so a long
  /// session cannot grow memory without limit.
  static const int maxUndo = 200;

  SokobanGame({this.levelIndex = 0}) {
    _load(kSokobanLevels[levelIndex % kSokobanLevels.length]);
  }

  /// Builds a game from explicit rows, for tests.
  SokobanGame.fromRows(List<String> rows) : levelIndex = 0 {
    _load(SokobanLevel(name: 'test', rows: rows));
  }

  int get rows => _walls.length;
  int get cols => _walls.first.length;

  String get levelName => kSokobanLevels[levelIndex % kSokobanLevels.length].name;
  int get levelCount => kSokobanLevels.length;

  Cell get player => _player;
  Set<Cell> get boxes => Set.unmodifiable(_boxes);
  Set<Cell> get goals => Set.unmodifiable(_goals);

  int get moves => _moves;
  int get pushes => _pushes;
  bool get canUndo => _history.isNotEmpty;

  /// Boxes already sitting on a goal.
  int get boxesOnGoals => _boxes.where(_goals.contains).length;

  int get goalCount => _goals.length;

  /// True when every goal has a box on it.
  ///
  /// A board with no goals is not "solved" — `every` on an empty set is
  /// vacuously true, which would freeze movement on a malformed level.
  bool get isSolved => _goals.isNotEmpty && _goals.every(_boxes.contains);

  void _load(SokobanLevel level) {
    final width = level.rows
        .map((row) => row.length)
        .reduce((a, b) => a > b ? a : b);

    _walls = [];
    _goals = {};
    _boxes = {};
    _player = (0, 0);
    _moves = 0;
    _pushes = 0;
    _history.clear();

    for (var r = 0; r < level.rows.length; r++) {
      final row = level.rows[r];
      final wallRow = <bool>[];

      for (var c = 0; c < width; c++) {
        // Rows may be ragged in XSB; pad short ones with wall.
        final ch = c < row.length ? row[c] : '#';
        wallRow.add(ch == '#');

        switch (ch) {
          case '.':
          case '*':
          case '+':
            _goals.add((r, c));
        }
        switch (ch) {
          case r'$':
          case '*':
            _boxes.add((r, c));
        }
        if (ch == '@' || ch == '+') _player = (r, c);
      }
      _walls.add(wallRow);
    }
  }

  /// Restarts the current level.
  void reset() {
    _load(kSokobanLevels[levelIndex % kSokobanLevels.length]);
  }

  bool inBounds(Cell cell) {
    final (row, col) = cell;
    return row >= 0 && row < rows && col >= 0 && col < cols;
  }

  bool isWall(Cell cell) =>
      !inBounds(cell) || _walls[cell.$1][cell.$2];

  bool isGoal(Cell cell) => _goals.contains(cell);

  bool hasBox(Cell cell) => _boxes.contains(cell);

  /// Attempts to move the player one step.
  MoveOutcome move(Move direction) {
    if (isSolved) return MoveOutcome.blocked;

    final target = (
      _player.$1 + direction.dRow,
      _player.$2 + direction.dCol,
    );

    if (isWall(target)) return MoveOutcome.blocked;

    if (!_boxes.contains(target)) {
      _pushHistory();
      _player = target;
      _moves++;
      return MoveOutcome.walked;
    }

    // A box is in the way: it can move only into empty floor.
    final beyond = (target.$1 + direction.dRow, target.$2 + direction.dCol);
    if (isWall(beyond) || _boxes.contains(beyond)) {
      return MoveOutcome.blocked;
    }

    _pushHistory();
    _boxes
      ..remove(target)
      ..add(beyond);
    _player = target;
    _moves++;
    _pushes++;
    return MoveOutcome.pushed;
  }

  void _pushHistory() {
    _history.addLast(_Snapshot(
      player: _player,
      boxes: Set.of(_boxes),
      pushes: _pushes,
    ));
    if (_history.length > maxUndo) _history.removeFirst();
  }

  /// Reverts the last move. Returns false when there is nothing to undo.
  bool undo() {
    if (_history.isEmpty) return false;

    final previous = _history.removeLast();
    _player = previous.player;
    _boxes = Set.of(previous.boxes);
    _pushes = previous.pushes;
    // Moves counts effort spent, including undone moves, so it is not
    // rewound — otherwise undo would be a free way to improve your score.
    _moves++;
    return true;
  }

  /// True when [cell] holds a box that can no longer reach any goal.
  ///
  /// Detects the simplest and most common trap: a box pushed into a corner
  /// of two walls, which can never be moved again. Flagging it lets the UI
  /// tell the player to undo rather than leaving them stuck without knowing
  /// why.
  bool isBoxStuck(Cell cell) {
    if (!_boxes.contains(cell)) return false;
    if (_goals.contains(cell)) return false;

    final up = isWall((cell.$1 - 1, cell.$2));
    final down = isWall((cell.$1 + 1, cell.$2));
    final left = isWall((cell.$1, cell.$2 - 1));
    final right = isWall((cell.$1, cell.$2 + 1));

    // Walled on two perpendicular sides means it cannot be pushed at all.
    return (up || down) && (left || right);
  }

  /// True when any box is irrecoverably stuck.
  bool get isDeadlocked => _boxes.any(isBoxStuck);
}
