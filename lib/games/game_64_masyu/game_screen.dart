import 'dart:math';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/design/design.dart';
import 'logic.dart';

/// Masyu — one closed loop obeying the white and black circles.
///
/// Presentation only; the rules live in [MasyuGame].
class GameScreen extends StatefulWidget {
  /// Injected by tests so a puzzle is generated predictably.
  final Random? random;

  /// Starting difficulty. Tests use this to skip the picker.
  final Difficulty? difficulty;

  const GameScreen({super.key, this.random, this.difficulty});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

const _rules = GameRules(
  objective:
      'Draw one closed loop through the circles. The loop runs '
      'between neighbouring cells, never crosses itself, and need not '
      'visit every cell.',
  rules: [
    'A white circle: the loop passes straight through, and must turn in '
        'at least one of the cells on either side.',
    'A black circle: the loop turns at the circle, and must run straight '
        'through both cells on either side.',
    'Tap between two neighbouring cells to draw or erase that segment.',
    'Every circle must lie on the loop.',
  ],
  tips: [
    'A black circle on an edge of the grid has only one way to turn, so '
        'start there.',
    'Two white circles side by side must both run straight, so the loop '
        'goes straight along both and has to turn just beyond them.',
    'A black circle needs two cells of clear run on each side, so it can '
        'never sit next to the border in the direction it runs.',
  ],
);

class _GameScreenState extends State<GameScreen> {
  late MasyuGame _game;

  /// Fewest moves used to solve at this size. -1 means none yet.
  int _best = -1;
  bool _recorded = false;
  bool _usedHint = false;

  /// Whether mistakes should be marked.
  bool _checkWork = true;

  @override
  void initState() {
    super.initState();
    _game = MasyuGame(
      difficulty: widget.difficulty ?? Difficulty.easy,
      random: widget.random,
    );
    _loadBest();
  }

  /// Best moves are kept per size — a 10×10 loop is far longer than a
  /// 6×6 one, so a single number would only record the smallest.
  String get _bestKey => 'game_64_bestscore_${_game.difficulty.name}';

  Future<void> _loadBest() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() => _best = prefs.getInt(_bestKey) ?? -1);
  }

  Future<void> _saveBest(int value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_bestKey, value);
  }

  void _newGame() {
    setState(() {
      _game.newGame();
      _recorded = false;
      _usedHint = false;
    });
  }

  void _setDifficulty(Difficulty value) {
    if (value == _game.difficulty) return;
    setState(() {
      _game.setDifficulty(value);
      _recorded = false;
      _usedHint = false;
      _best = -1;
    });
    _loadBest();
  }

  void _reset() {
    setState(() {
      _game.reset();
      _recorded = false;
      _usedHint = false;
    });
  }

  void _toggleEdge(Edge edge) {
    setState(() {
      if (!_game.toggleEdge(edge)) return;
      GameFeel.tick();
      _recordIfSolved();
    });
  }

  void _hint() {
    setState(() {
      if (_game.revealEdge() == null) return;
      _usedHint = true;
      GameFeel.success();
      _recordIfSolved();
    });
  }

  void _recordIfSolved() {
    if (!_game.isSolved || _recorded) return;
    _recorded = true;
    GameFeel.success();

    if (_usedHint) return;
    if (_best < 0 || _game.moves < _best) {
      _best = _game.moves;
      _saveBest(_best);
    }
  }

  String get _status {
    if (_game.isSolved) return 'One loop, and every circle obeyed.';

    if (_game.drawnCount == 0) {
      return 'Tap between two cells to draw a segment.';
    }

    if (_checkWork) {
      final branches = _game.branchingCells.length;
      if (branches > 0) {
        return '$branches ${branches == 1 ? "cell has" : "cells have"} more '
            'than two segments.';
      }

      final loose = _game.looseEnds.length;
      if (loose > 0) {
        return '$loose loose ${loose == 1 ? "end" : "ends"} — the loop must '
            'close.';
      }

      // Circles are only worth reporting once the line closes. Every
      // circle is unsatisfied while the loop is unfinished, so saying so
      // during play would be constant noise — on an untouched board it
      // read "12 circles are not satisfied" before the player had done
      // anything.
      final broken = _game.brokenClues.length;
      if (broken > 0) {
        return '$broken ${broken == 1 ? "circle is" : "circles are"} not '
            'satisfied.';
      }
    }

    return '${_game.drawnCount} segments drawn.';
  }

  @override
  Widget build(BuildContext context) {
    final showMistakes = _checkWork && !_game.isSolved;

    return GameScaffold(
      title: 'Masyu',
      rules: _rules,
      onRestart: _newGame,
      confirmRestart: _game.moves > 0 && !_game.isSolved,
      actions: [
        IconButton(
          icon: Icon(_checkWork ? Icons.visibility : Icons.visibility_off),
          tooltip: _checkWork ? 'Hide mistakes' : 'Show mistakes',
          onPressed: () => setState(() => _checkWork = !_checkWork),
        ),
        IconButton(
          icon: const Icon(Icons.restart_alt),
          tooltip: 'Erase my loop',
          onPressed: _game.moves > 0 ? _reset : null,
        ),
      ],
      statusBar: ScoreBar(
        pills: [
          ScorePill(
            label: 'Circles',
            value: '${_game.clueCount}',
            highlighted: true,
          ),
          ScorePill.number(label: 'Moves', value: _game.moves),
          ScorePill(
            label: 'Best',
            value: _best < 0 ? '—' : '$_best',
            icon: Icons.emoji_events,
          ),
        ],
      ),
      banner: _game.isSolved
          ? WinBanner(
              outcome: GameOutcome.won,
              message: 'Solved in ${_game.moves} moves',
              detail: _usedHint
                  ? 'Not recorded — you used a hint'
                  : _game.difficulty.summary,
              isNewRecord: !_usedHint && _best == _game.moves,
              onPlayAgain: _newGame,
              playAgainLabel: 'New Puzzle',
            )
          : null,
      body: Column(
        children: [
          _DifficultyPicker(
            selected: _game.difficulty,
            onChanged: _setDifficulty,
          ),
          Expanded(
            child: _Board(
              game: _game,
              showMistakes: showMistakes,
              onEdgeTap: _toggleEdge,
            ),
          ),
        ],
      ),
      footer: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            _status,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: Insets.xs),
          OutlinedButton.icon(
            onPressed: _game.isSolved ? null : _hint,
            icon: const Icon(Icons.lightbulb_outline, size: 18),
            label: const Text('Reveal a segment'),
          ),
        ],
      ),
    );
  }
}

class _DifficultyPicker extends StatelessWidget {
  final Difficulty selected;
  final ValueChanged<Difficulty> onChanged;

  const _DifficultyPicker({required this.selected, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: Insets.md),
      child: SegmentedButton<Difficulty>(
        segments: [
          for (final difficulty in Difficulty.values)
            ButtonSegment(value: difficulty, label: Text(difficulty.summary)),
        ],
        selected: {selected},
        onSelectionChanged: (values) => onChanged(values.first),
        showSelectedIcon: false,
      ),
    );
  }
}

/// The board: circles on a lattice, with a tap target between each pair
/// of neighbouring cells.
///
/// The segments sit between cells rather than inside them, so they get
/// their own tap targets laid over the lattice. Each is given a generous
/// hit box, because a bare line is hard to hit with a thumb.
class _Board extends StatelessWidget {
  final MasyuGame game;
  final bool showMistakes;
  final void Function(Edge edge) onEdgeTap;

  const _Board({
    required this.game,
    required this.showMistakes,
    required this.onEdgeTap,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final surface = GameSurface.of(context);

    // Only mark circles once the line is closed. Until then every
    // circle is unsatisfied, so marking them all would make the board
    // look wrong before the player had drawn anything.
    final loopClosed = game.formsSingleLoop(game.drawn);
    final broken = showMistakes && loopClosed
        ? game.brokenClues
        : const <(int, int)>{};
    final branching = showMistakes ? game.branchingCells : const <(int, int)>{};

    return GameBoard(
      innerPadding: const EdgeInsets.all(Insets.sm),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final side = min(constraints.maxWidth, constraints.maxHeight);
          final step = side / game.size;

          return Center(
            child: SizedBox(
              width: side,
              height: side,
              child: Stack(
                children: [
                  // The drawn loop and the circles.
                  Positioned.fill(
                    // A segment just drawn grows from its first cell.
                    child: FreshBuilder<Edge>(
                      items: game.drawn.toSet(),
                      builder: (context, fresh, t, _) => CustomPaint(
                        painter: _MasyuPainter(
                          game: game,
                          drawn: game.drawn,
                          fresh: fresh,
                          grow: t,
                          brokenClues: broken,
                          branchingCells: branching,
                          lineColour: scheme.primary,
                          clueOutline: scheme.onSurface,
                          clueFill: scheme.surface,
                          dotColour: surface.gridLine,
                          dangerColour: GameColors.danger,
                        ),
                      ),
                    ),
                  ),

                  // One tap target per possible segment.
                  for (final edge in game.allEdges)
                    _EdgeTarget(
                      edge: edge,
                      step: step,
                      drawn: game.drawn.contains(edge),
                      onTap: () => onEdgeTap(edge),
                    ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

/// An invisible, finger-sized tap target over one segment.
class _EdgeTarget extends StatelessWidget {
  final Edge edge;
  final double step;
  final bool drawn;
  final VoidCallback onTap;

  const _EdgeTarget({
    required this.edge,
    required this.step,
    required this.drawn,
    required this.onTap,
  });

  /// How wide a target is across the line. Kept to a share of the cell
  /// so neighbouring targets on a 10×10 do not overlap.
  static const double _grabFraction = 0.46;

  @override
  Widget build(BuildContext context) {
    final thickness = step * _grabFraction;
    final ((r1, c1), (r2, c2)) = edge.ends;

    // Centre of the segment, in pixels.
    final cx = (c1 + c2 + 1) / 2 * step;
    final cy = (r1 + r2 + 1) / 2 * step;

    final width = edge.horizontal ? step : thickness;
    final height = edge.horizontal ? thickness : step;

    return Positioned(
      left: cx - width / 2,
      top: cy - height / 2,
      width: width,
      height: height,
      child: Semantics(
        label:
            'Segment between row ${r1 + 1} column ${c1 + 1} and row '
            '${r2 + 1} column ${c2 + 1}'
            '${drawn ? ", drawn" : ", empty"}',
        button: true,
        excludeSemantics: true,
        onTap: onTap,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: onTap,
          child: const SizedBox.expand(),
        ),
      ),
    );
  }
}

/// Draws the lattice dots, the loop, and the circles.
class _MasyuPainter extends CustomPainter {
  final MasyuGame game;
  final Set<Edge> drawn;

  /// Segments just drawn, shown [grow] of the way.
  final Set<Edge> fresh;
  final double grow;
  final Set<(int, int)> brokenClues;
  final Set<(int, int)> branchingCells;
  final Color lineColour;
  final Color clueOutline;
  final Color clueFill;
  final Color dotColour;
  final Color dangerColour;

  const _MasyuPainter({
    required this.game,
    required this.drawn,
    this.fresh = const {},
    this.grow = 1,
    required this.brokenClues,
    required this.branchingCells,
    required this.lineColour,
    required this.clueOutline,
    required this.clueFill,
    required this.dotColour,
    required this.dangerColour,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final step = size.width / game.size;
    Offset centre(int row, int col) =>
        Offset((col + 0.5) * step, (row + 0.5) * step);

    // Faint dots mark the cells the loop can run through.
    final dot = Paint()..color = dotColour.withValues(alpha: 0.5);
    for (var r = 0; r < game.size; r++) {
      for (var c = 0; c < game.size; c++) {
        canvas.drawCircle(centre(r, c), step * 0.045, dot);
      }
    }

    // The loop.
    final line = Paint()
      ..color = lineColour
      ..strokeWidth = step * 0.16
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;
    for (final edge in drawn) {
      final ((r1, c1), (r2, c2)) = edge.ends;
      final a = centre(r1, c1), b = centre(r2, c2);
      canvas.drawLine(
        a,
        fresh.contains(edge) ? Offset.lerp(a, b, grow)! : b,
        line,
      );
    }

    // A cell where the line branches gets a warning ring, since the
    // segments themselves look no different.
    final branch = Paint()
      ..color = dangerColour
      ..strokeWidth = step * 0.07
      ..style = PaintingStyle.stroke;
    for (final (r, c) in branchingCells) {
      canvas.drawCircle(centre(r, c), step * 0.40, branch);
    }

    // The circles, drawn over the loop so they stay readable.
    for (var r = 0; r < game.size; r++) {
      for (var c = 0; c < game.size; c++) {
        final clue = game.clueAt(r, c);
        if (clue == Clue.none) continue;

        final radius = step * 0.30;
        final wrong = brokenClues.contains((r, c));
        final edgeColour = wrong ? dangerColour : clueOutline;

        if (clue == Clue.white) {
          canvas.drawCircle(centre(r, c), radius, Paint()..color = clueFill);
          canvas.drawCircle(
            centre(r, c),
            radius,
            Paint()
              ..color = edgeColour
              ..strokeWidth = step * 0.065
              ..style = PaintingStyle.stroke,
          );
        } else {
          canvas.drawCircle(centre(r, c), radius, Paint()..color = edgeColour);
        }
      }
    }
  }

  @override
  bool shouldRepaint(_MasyuPainter old) =>
      old.game != game ||
      old.grow != grow ||
      !_sameEdges(old.drawn, drawn) ||
      !_sameCells(old.brokenClues, brokenClues) ||
      !_sameCells(old.branchingCells, branchingCells) ||
      old.lineColour != lineColour ||
      old.clueOutline != clueOutline;

  static bool _sameEdges(Set<Edge> a, Set<Edge> b) =>
      a.length == b.length && a.containsAll(b);

  static bool _sameCells(Set<(int, int)> a, Set<(int, int)> b) =>
      a.length == b.length && a.containsAll(b);
}
