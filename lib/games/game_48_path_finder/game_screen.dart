import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/design/design.dart';
import 'logic.dart';

/// Shortest Path — watch BFS and A* search the same grid.
///
/// Presentation only; the algorithms live in [PathFinderGame].
class GameScreen extends StatefulWidget {
  /// Injected by tests so a grid is generated predictably.
  final Random? random;

  /// Set false in tests so a search resolves without a timer.
  final bool animate;

  const GameScreen({super.key, this.random, this.animate = true});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

GameRules _rules(AppLocalizations l) => GameRules(
  objective: l.g48Objective,
  rules: [l.g48Rule1, l.g48Rule2, l.g48Rule3, l.g48Rule4, l.g48Rule5],
  tips: [l.g48Tip1, l.g48Tip2, l.g48Tip3],
);

class _GameScreenState extends State<GameScreen> {
  static const _bestKey = 'game_48_bestscore';

  late PathFinderGame _game;

  /// Cells the running search has expanded so far.
  final Set<Cell> _expanded = {};

  /// The route once a search has finished.
  List<Cell> _path = const [];

  SearchResult? _result;

  /// The other algorithm's result on the same grid, once both have run.
  SearchResult? _comparison;

  bool _running = false;
  Timer? _timer;

  /// Fewest cells A* has ever expanded on a solved grid. -1 means none yet.
  int _best = -1;

  @override
  void initState() {
    super.initState();
    _game = PathFinderGame(random: widget.random);
    _game.randomise();
    _loadBest();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  Future<void> _loadBest() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() => _best = prefs.getInt(_bestKey) ?? -1);
  }

  Future<void> _saveBest(int value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_bestKey, value);
  }

  /// Throws away any visualisation, leaving the walls alone.
  void _resetSearch() {
    _timer?.cancel();
    _running = false;
    _expanded.clear();
    _path = const [];
    _result = null;
    _comparison = null;
  }

  void _randomise() {
    setState(() {
      _resetSearch();
      _game.randomise();
    });
  }

  void _clearWalls() {
    setState(() {
      _resetSearch();
      _game.clear();
    });
  }

  void _setAlgorithm(Algorithm value) {
    if (value == _game.algorithm) return;
    setState(() {
      // The previous run's result is kept as the comparison, so switching
      // and running again shows both numbers side by side.
      final previous = _result;
      _resetSearch();
      _game.algorithm = value;
      _comparison = previous;
    });
  }

  void _onCellTouched(Cell cell, {required bool drawing}) {
    if (_running) return;
    final changed = drawing
        ? _game.setWall(cell, true)
        : _game.toggleWall(cell);
    if (!changed) return;

    setState(() {
      // Walls invalidate whatever was drawn, including the comparison —
      // two results from different grids are not a comparison.
      _resetSearch();
      _comparison = null;
    });
  }

  void _run() {
    final result = _game.search();

    setState(() {
      final previous = _comparison;
      _resetSearch();
      _comparison = previous != null && previous.algorithm != result.algorithm
          ? previous
          : null;
      _result = result;
      _running = true;
    });

    if (!widget.animate) {
      setState(() {
        _expanded.addAll(result.expansion);
        _path = result.path;
        _running = false;
        _recordBest(result);
      });
      return;
    }

    // A step per frame would take four seconds on a full BFS sweep, so
    // several cells are revealed per tick and the tick is short.
    final perTick = max(1, result.expansion.length ~/ 60);
    var index = 0;

    _timer = Timer.periodic(const Duration(milliseconds: 24), (timer) {
      if (!mounted) return;
      setState(() {
        for (var i = 0; i < perTick && index < result.expansion.length; i++) {
          _expanded.add(result.expansion[index++]);
        }
        if (index < result.expansion.length) return;

        timer.cancel();
        _path = result.path;
        _running = false;
        _recordBest(result);
        GameFeel.tick();
      });
    });
  }

  void _recordBest(SearchResult result) {
    if (!result.found) return;
    if (result.algorithm != Algorithm.aStar) return;
    // The record is A*'s efficiency, which is the thing the screen is
    // about. BFS's count is a property of the grid, not of anything the
    // player did.
    if (_best < 0 || result.expanded < _best) {
      _best = result.expanded;
      _saveBest(_best);
    }
  }

  String _status(AppLocalizations l) {
    if (_running) return l.g48Searching;
    final result = _result;
    if (result == null) {
      return _game.hasRoute
          ? l.g48DrawWalls(_game.algorithm.label)
          : l.g48NoRouteRemove;
    }
    if (!result.found) return l.g48NoRoute;

    final other = _comparison;
    if (other != null && other.found) {
      final saved = other.expanded - result.expanded;
      if (saved > 0) {
        return l.g48Fewer(result.algorithm.label, saved, other.algorithm.label);
      }
      if (saved < 0) {
        return l.g48More(result.algorithm.label, -saved, other.algorithm.label);
      }
      return l.g48Same;
    }
    return l.g48Found(result.steps, result.expanded);
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final result = _result;

    return GameScaffold(
      title: l.game48Name,
      rules: _rules(l),
      onRestart: _randomise,
      statusBar: ScoreBar(
        pills: [
          ScorePill(
            label: l.g48LookedAt,
            value: result == null ? '—' : '${_expanded.length}',
            highlighted: true,
          ),
          ScorePill(
            label: l.g48Route,
            value: result == null || !result.found ? '—' : '${result.steps}',
          ),
          ScorePill(
            label: l.g48BestAStar,
            value: _best < 0 ? '—' : '$_best',
            icon: Icons.emoji_events,
          ),
        ],
      ),
      body: Column(
        children: [
          _AlgorithmPicker(
            selected: _game.algorithm,
            enabled: !_running,
            onChanged: _setAlgorithm,
          ),
          if (_comparison != null && result != null)
            _Comparison(current: result, other: _comparison!),
          Expanded(
            child: _Grid(
              game: _game,
              expanded: _expanded,
              path: _path,
              onCellTouched: _onCellTouched,
            ),
          ),
        ],
      ),
      footer: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            _status(l),
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium,
            textDirection: context.languageDirection,
          ),
          const SizedBox(height: Insets.sm),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Flexible(
                child: FilledButton.icon(
                  onPressed: _running ? null : _run,
                  icon: const Icon(Icons.play_arrow, size: 18),
                  label: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      l.g48Run(_game.algorithm.label),
                      textDirection: context.languageDirection,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: Insets.sm),
              Flexible(
                child: OutlinedButton.icon(
                  onPressed: _running ? null : _randomise,
                  icon: const Icon(Icons.shuffle, size: 18),
                  label: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      l.g48Random,
                      textDirection: context.languageDirection,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: Insets.sm),
              Flexible(
                child: TextButton.icon(
                  onPressed: _running ? null : _clearWalls,
                  icon: const Icon(Icons.grid_off, size: 18),
                  label: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      l.g48Clear,
                      textDirection: context.languageDirection,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _AlgorithmPicker extends StatelessWidget {
  final Algorithm selected;
  final bool enabled;
  final ValueChanged<Algorithm> onChanged;

  const _AlgorithmPicker({
    required this.selected,
    required this.enabled,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: Insets.md),
      child: Column(
        children: [
          SegmentedButton<Algorithm>(
            segments: [
              for (final algorithm in Algorithm.values)
                ButtonSegment(
                  value: algorithm,
                  label: Text(
                    algorithm.label,
                    textDirection: context.languageDirection,
                  ),
                ),
            ],
            selected: {selected},
            onSelectionChanged: enabled
                ? (values) => onChanged(values.first)
                : null,
            showSelectedIcon: false,
          ),
          const SizedBox(height: Insets.xs),
          Text(
            algorithmDescription(context.l10n, selected),
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodySmall,
            textDirection: context.languageDirection,
          ),
        ],
      ),
    );
  }
}

/// Both algorithms' numbers on the same grid.
class _Comparison extends StatelessWidget {
  final SearchResult current;
  final SearchResult other;

  const _Comparison({required this.current, required this.other});

  @override
  Widget build(BuildContext context) {
    final style = Theme.of(context).textTheme.bodySmall;
    final l = context.l10n;

    Widget line(SearchResult result, bool isCurrent) => Semantics(
      label: l.g48Summary(
        result.algorithm.label,
        result.expanded,
        result.steps,
      ),
      excludeSemantics: true,
      child: Text(
        l.g48Line(result.algorithm.label, result.expanded, result.steps),
        style: style?.copyWith(
          fontWeight: isCurrent ? FontWeight.w700 : FontWeight.w400,
        ),
        textDirection: context.languageDirection,
      ),
    );

    return Padding(
      padding: const EdgeInsets.only(top: Insets.xs),
      child: Wrap(
        alignment: WrapAlignment.center,
        spacing: Insets.md,
        children: [line(other, false), line(current, true)],
      ),
    );
  }
}

class _Grid extends StatelessWidget {
  final PathFinderGame game;
  final Set<Cell> expanded;
  final List<Cell> path;
  final void Function(Cell cell, {required bool drawing}) onCellTouched;

  const _Grid({
    required this.game,
    required this.expanded,
    required this.path,
    required this.onCellTouched,
  });

  Cell? _cellAt(Offset position, double side) {
    final size = side / PathFinderGame.rows;
    final cell = Cell(
      (position.dy / size).floor(),
      (position.dx / size).floor(),
    );
    return PathFinderGame.contains(cell) ? cell : null;
  }

  @override
  Widget build(BuildContext context) {
    final surface = GameSurface.of(context);

    return GameBoard(
      innerPadding: const EdgeInsets.all(Insets.xs),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final side = min(constraints.maxWidth, constraints.maxHeight);

          return Center(
            child: SizedBox(
              width: side,
              height: side,
              child: GestureDetector(
                onTapDown: (details) {
                  final cell = _cellAt(details.localPosition, side);
                  if (cell != null) onCellTouched(cell, drawing: false);
                },
                onPanUpdate: (details) {
                  final cell = _cellAt(details.localPosition, side);
                  if (cell != null) onCellTouched(cell, drawing: true);
                },
                child: Semantics(
                  label:
                      '${context.l10n.g48Grid(game.wallCount, expanded.length)} '
                      '${path.isEmpty ? context.l10n.g48NoRouteShown : context.l10n.g48RouteOf(path.length - 1)}',
                  excludeSemantics: true,
                  child: CustomPaint(
                    painter: _GridPainter(
                      game: game,
                      expanded: expanded,
                      path: path,
                      // Counts change as the search runs, so the painter is
                      // given values it can compare rather than the sets.
                      expandedCount: expanded.length,
                      pathCount: path.length,
                      wallCount: game.wallCount,
                      gridLine: surface.gridLine,
                      cellColor: surface.cell,
                      wallColor: surface.block,
                      searchColor: GameColors.info,
                      pathColor: GameColors.warning,
                      startColor: GameColors.success,
                      goalColor: GameColors.danger,
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _GridPainter extends CustomPainter {
  final PathFinderGame game;
  final Set<Cell> expanded;
  final List<Cell> path;
  final int expandedCount;
  final int pathCount;
  final int wallCount;
  final Color gridLine;
  final Color cellColor;
  final Color wallColor;
  final Color searchColor;
  final Color pathColor;
  final Color startColor;
  final Color goalColor;

  const _GridPainter({
    required this.game,
    required this.expanded,
    required this.path,
    required this.expandedCount,
    required this.pathCount,
    required this.wallCount,
    required this.gridLine,
    required this.cellColor,
    required this.wallColor,
    required this.searchColor,
    required this.pathColor,
    required this.startColor,
    required this.goalColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final cell = size.width / PathFinderGame.rows;
    final onPath = path.toSet();

    Rect rectOf(Cell at) =>
        Rect.fromLTWH(at.col * cell, at.row * cell, cell, cell);

    canvas.drawRect(Offset.zero & size, Paint()..color = cellColor);

    for (var r = 0; r < PathFinderGame.rows; r++) {
      for (var c = 0; c < PathFinderGame.cols; c++) {
        final at = Cell(r, c);
        final Color? fill;

        if (at == PathFinderGame.start) {
          fill = startColor;
        } else if (at == PathFinderGame.goal) {
          fill = goalColor;
        } else if (game.isWall(at)) {
          fill = wallColor;
        } else if (onPath.contains(at)) {
          fill = pathColor;
        } else if (expanded.contains(at)) {
          fill = searchColor.withValues(alpha: 0.45);
        } else {
          fill = null;
        }

        if (fill != null) {
          canvas.drawRect(rectOf(at).deflate(0.5), Paint()..color = fill);
        }
      }
    }

    final linePaint = Paint()
      ..color = gridLine.withValues(alpha: 0.35)
      ..strokeWidth = 0.5
      ..style = PaintingStyle.stroke;

    for (var i = 0; i <= PathFinderGame.rows; i++) {
      final offset = i * cell;
      canvas.drawLine(Offset(0, offset), Offset(size.width, offset), linePaint);
      canvas.drawLine(
        Offset(offset, 0),
        Offset(offset, size.height),
        linePaint,
      );
    }
  }

  @override
  bool shouldRepaint(_GridPainter old) =>
      // Counts stand in for the collections: they are mutated in place as
      // the search runs, so comparing the objects would never differ.
      old.expandedCount != expandedCount ||
      old.pathCount != pathCount ||
      old.wallCount != wallCount ||
      old.cellColor != cellColor ||
      old.wallColor != wallColor;
}

/// What [algorithm] does, in a sentence.
String algorithmDescription(AppLocalizations l, Algorithm algorithm) =>
    switch (algorithm) {
      Algorithm.breadthFirst => l.g48BfsDesc,
      Algorithm.aStar => l.g48AStarDesc,
    };
