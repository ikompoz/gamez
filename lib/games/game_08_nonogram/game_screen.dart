import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/design/design.dart';
import 'logic.dart';

/// Nonogram (Picross) — reveal a hidden picture from its run-length clues.
///
/// Presentation only; the rules live in [NonogramGame].
class GameScreen extends StatefulWidget {
  const GameScreen({super.key});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

const _rules = GameRules(
  objective: 'Fill the squares that make up the hidden picture.',
  rules: [
    'Numbers beside a row or column list the runs of filled squares in order.',
    'A clue of "3 1" means three filled, at least one gap, then one filled.',
    'Tap a square to fill it; tap again to clear it.',
    'Use the cross mode to note squares you know are empty.',
    'A clue turns faint once the line matches it.',
  ],
  tips: [
    'Start with the longest clues — they have the fewest possible positions.',
    'Every puzzle can be solved by deduction; you never need to guess.',
  ],
);

class _GameScreenState extends State<GameScreen> {
  static const _bestScoreKey = 'game_08_bestscore';

  late NonogramGame _game;

  /// When true, taps cross a square out rather than filling it.
  bool _crossMode = false;
  int _solves = 0;

  @override
  void initState() {
    super.initState();
    _game = NonogramGame();
    _loadSolves();
  }

  Future<void> _loadSolves() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() => _solves = prefs.getInt(_bestScoreKey) ?? 0);
  }

  Future<void> _saveSolves() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_bestScoreKey, _solves);
  }

  void _newGame([NonogramLevel? level]) {
    setState(() {
      if (level != null && level != _game.level) {
        _game = NonogramGame(level: level);
      } else {
        _game.newGame();
      }
      _crossMode = false;
    });
  }

  void _tap(int row, int col) {
    if (_game.isSolved) return;

    setState(() {
      if (_crossMode) {
        _game.toggleCrossed(row, col);
        GameFeel.tick();
        return;
      }

      final wrong = _game.toggleFilled(row, col);
      GameFeel.tick();
      if (wrong) GameFeel.tap();

      if (_game.isSolved) {
        GameFeel.success();
        _solves++;
        _saveSolves();
      }
    });
  }

  /// Long press is the quickest way to cross without switching modes.
  void _longPress(int row, int col) {
    if (_game.isSolved) return;
    setState(() {
      _game.toggleCrossed(row, col);
      GameFeel.tap();
    });
  }

  @override
  Widget build(BuildContext context) {
    return GameScaffold(
      title: 'Nonogram',
      rules: _rules,
      onRestart: _newGame,
      confirmRestart:
          !_game.isSolved && _game.remaining < _game.size * _game.size,
      actions: [
        PopupMenuButton<NonogramLevel>(
          icon: const Icon(Icons.tune),
          tooltip: 'Difficulty',
          initialValue: _game.level,
          onSelected: _newGame,
          itemBuilder: (_) => [
            for (final level in NonogramLevel.values)
              PopupMenuItem(
                value: level,
                child: Text('${level.label} · ${level.size}×${level.size}'),
              ),
          ],
        ),
        IconButton(
          icon: const Icon(Icons.backspace_outlined),
          tooltip: 'Clear marks',
          onPressed: _game.isSolved ? null : () => setState(_game.clearMarks),
        ),
      ],
      statusBar: ScoreBar(
        pills: [
          ScorePill.number(
            label: 'Left',
            value: _game.remaining,
            highlighted: true,
          ),
          ScorePill.number(label: 'Mistakes', value: _game.mistakes),
          ScorePill.number(
            label: 'Solved',
            value: _solves,
            icon: Icons.emoji_events,
          ),
        ],
      ),
      banner: _game.isSolved
          ? WinBanner(
              outcome: GameOutcome.won,
              message: 'Picture complete!',
              detail: _game.mistakes == 0
                  ? 'Solved without a single mistake.'
                  : '${_game.mistakes} mistake'
                        '${_game.mistakes == 1 ? '' : 's'} along the way.',
              isNewRecord: _game.mistakes == 0,
              onPlayAgain: _newGame,
            )
          : null,
      body: _Puzzle(game: _game, onTap: _tap, onLongPress: _longPress),
      footer: SegmentedButton<bool>(
        segments: const [
          ButtonSegment(
            value: false,
            icon: Icon(Icons.square_rounded, size: 18),
            label: Text('Fill'),
          ),
          ButtonSegment(
            value: true,
            icon: Icon(Icons.close, size: 18),
            label: Text('Cross'),
          ),
        ],
        selected: {_crossMode},
        onSelectionChanged: _game.isSolved
            ? null
            : (selection) => setState(() => _crossMode = selection.first),
        showSelectedIcon: false,
      ),
    );
  }
}

/// The clue gutters plus the grid.
class _Puzzle extends StatelessWidget {
  final NonogramGame game;
  final void Function(int row, int col) onTap;
  final void Function(int row, int col) onLongPress;

  const _Puzzle({
    required this.game,
    required this.onTap,
    required this.onLongPress,
  });

  @override
  Widget build(BuildContext context) {
    // The clue gutter scales with the longest clue so numbers never clip.
    final longestRowClue = game.rowClues
        .map((clue) => clue.length)
        .reduce((a, b) => a > b ? a : b);
    final longestColClue = game.colClues
        .map((clue) => clue.length)
        .reduce((a, b) => a > b ? a : b);

    return LayoutBuilder(
      builder: (context, constraints) {
        // Subtract the surrounding padding before dividing, or the row is
        // always wider than the space it was given.
        final available = constraints.maxWidth - Insets.sm * 2;
        final gutterUnits = longestRowClue.clamp(2, 6);
        final unit = available / (game.size + gutterUnits);
        final gutterWidth = unit * gutterUnits;
        final gridSize = unit * game.size;

        return SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(Insets.sm),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    SizedBox(width: gutterWidth),
                    SizedBox(
                      width: gridSize,
                      height: unit * longestColClue.clamp(2, 6) * 0.6,
                      child: _ColumnClues(game: game),
                    ),
                  ],
                ),
                Row(
                  children: [
                    SizedBox(
                      width: gutterWidth,
                      height: gridSize,
                      child: _RowClues(game: game),
                    ),
                    // An inked frame drawn over the grid's edge, so the
                    // grid keeps its size and stays aligned with the clues.
                    SizedBox(
                      width: gridSize,
                      height: gridSize,
                      child: DecoratedBox(
                        position: DecorationPosition.foreground,
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: ComicInk.of(context).line,
                            width: 3,
                          ),
                        ),
                        child: _Grid(
                          game: game,
                          onTap: onTap,
                          onLongPress: onLongPress,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

/// Clues down the left-hand side.
class _RowClues extends StatelessWidget {
  final NonogramGame game;

  const _RowClues({required this.game});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (var r = 0; r < game.size; r++)
          Expanded(
            child: _ClueLine(
              clue: game.rowClues[r],
              complete: game.isRowComplete(r),
              horizontal: true,
            ),
          ),
      ],
    );
  }
}

/// Clues across the top.
class _ColumnClues extends StatelessWidget {
  final NonogramGame game;

  const _ColumnClues({required this.game});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        for (var c = 0; c < game.size; c++)
          Expanded(
            child: _ClueLine(
              clue: game.colClues[c],
              complete: game.isColComplete(c),
              horizontal: false,
            ),
          ),
      ],
    );
  }
}

/// One row or column's run lengths.
class _ClueLine extends StatelessWidget {
  final List<int> clue;
  final bool complete;
  final bool horizontal;

  const _ClueLine({
    required this.clue,
    required this.complete,
    required this.horizontal,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    // A satisfied clue fades, so the eye skips lines already accounted for.
    final color = complete
        ? scheme.onSurface.withValues(alpha: 0.3)
        : scheme.onSurface;

    final numbers = [
      for (final value in clue)
        Padding(
          padding: EdgeInsets.symmetric(
            horizontal: horizontal ? 2 : 0,
            vertical: horizontal ? 0 : 1,
          ),
          child: Text(
            '$value',
            style: AppTypography.numeric(
              size: 11,
              color: color,
              weight: FontWeight.w900,
            ),
          ),
        ),
    ];

    return FittedBox(
      fit: BoxFit.scaleDown,
      alignment: horizontal ? Alignment.centerRight : Alignment.bottomCenter,
      child: horizontal
          ? Row(mainAxisSize: MainAxisSize.min, children: numbers)
          : Column(mainAxisSize: MainAxisSize.min, children: numbers),
    );
  }
}

/// The tappable grid.
class _Grid extends StatelessWidget {
  final NonogramGame game;
  final void Function(int row, int col) onTap;
  final void Function(int row, int col) onLongPress;

  const _Grid({
    required this.game,
    required this.onTap,
    required this.onLongPress,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (var r = 0; r < game.size; r++)
          Expanded(
            child: Row(
              children: [
                for (var c = 0; c < game.size; c++)
                  Expanded(
                    child: _Cell(
                      mark: game.marks[r][c],
                      row: r,
                      col: c,
                      // Heavier lines every five cells, as printed nonograms
                      // do, so long rows stay countable.
                      thickRight: (c + 1) % 5 == 0 && c != game.size - 1,
                      thickBottom: (r + 1) % 5 == 0 && r != game.size - 1,
                      onTap: () => onTap(r, c),
                      onLongPress: () => onLongPress(r, c),
                    ),
                  ),
              ],
            ),
          ),
      ],
    );
  }
}

/// A single square.
class _Cell extends StatelessWidget {
  final CellMark mark;
  final int row;
  final int col;
  final bool thickRight;
  final bool thickBottom;
  final VoidCallback onTap;
  final VoidCallback onLongPress;

  const _Cell({
    required this.mark,
    required this.row,
    required this.col,
    required this.thickRight,
    required this.thickBottom,
    required this.onTap,
    required this.onLongPress,
  });

  @override
  Widget build(BuildContext context) {
    final surface = GameSurface.of(context);
    final ink = ComicInk.of(context);

    return Semantics(
      label:
          'Row ${row + 1}, column ${col + 1}, ${switch (mark) {
            CellMark.filled => 'filled',
            CellMark.crossed => 'crossed out',
            CellMark.unknown => 'empty',
          }}',
      button: true,
      excludeSemantics: true,
      child: GestureDetector(
        onTap: onTap,
        onLongPress: onLongPress,
        child: AnimatedContainer(
          duration: motion(context, Motion.instant),
          // Filled squares are solid ink, as on a printed puzzle; every
          // fifth line is drawn in full ink.
          decoration: BoxDecoration(
            color: mark == CellMark.filled ? ink.line : surface.cell,
            border: Border(
              right: BorderSide(
                color: thickRight ? ink.line : surface.gridLine,
                width: thickRight ? 2.5 : 1,
              ),
              bottom: BorderSide(
                color: thickBottom ? ink.line : surface.gridLine,
                width: thickBottom ? 2.5 : 1,
              ),
            ),
          ),
          child: mark == CellMark.crossed
              ? Pop(
                  child: Center(
                    child: FittedBox(
                      child: Icon(
                        Icons.close,
                        size: 12,
                        color: GameColors.danger,
                      ),
                    ),
                  ),
                )
              : null,
        ),
      ),
    );
  }
}
