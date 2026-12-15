import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/design/design.dart';
import 'logic.dart';

/// Sudoku — fill the grid so every row, column and box holds 1–9 once.
///
/// Presentation only; the rules live in [SudokuGame].
class GameScreen extends StatefulWidget {
  const GameScreen({super.key});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

GameRules _rules(AppLocalizations l) => GameRules(
  objective: l.g02Objective,
  rules: [l.g02Rule1, l.g02Rule2, l.g02Rule3, l.g02Rule4],
  tips: [l.g02Tip1, l.g02Tip2],
);

class _GameScreenState extends State<GameScreen> {
  static const _bestTimeKey = 'game_02_besttime';

  late SudokuGame _game;

  /// Selected cell, or null when nothing is selected.
  ({int row, int col})? _selected;

  /// Cells the player got wrong, refreshed after each entry.
  Set<({int row, int col})> _conflicts = {};

  int _hintsUsed = 0;
  int? _bestSeconds;
  final Stopwatch _stopwatch = Stopwatch();

  /// Blanks the current puzzle started with. Uniqueness checking can remove
  /// fewer cells than the difficulty requests, so this is recorded from the
  /// generated board rather than assumed.
  late int _initialBlanks;

  @override
  void initState() {
    super.initState();
    _game = SudokuGame();
    _initialBlanks = _game.emptyCount;
    _selected = _firstEmptyCell();
    _stopwatch.start();
    _loadBest();
  }

  Future<void> _loadBest() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    final stored = prefs.getInt(_bestTimeKey);
    setState(() => _bestSeconds = stored == 0 ? null : stored);
  }

  Future<void> _saveBest(int seconds) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_bestTimeKey, seconds);
  }

  void _newGame([Difficulty? difficulty]) {
    setState(() {
      if (difficulty != null) {
        _game.setDifficulty(difficulty);
      } else {
        _game.newGame();
      }
      _initialBlanks = _game.emptyCount;
      _selected = _firstEmptyCell();
      _conflicts = {};
      _hintsUsed = 0;
      _stopwatch
        ..reset()
        ..start();
    });
  }

  /// The first editable empty cell, reading left-to-right, top-to-bottom.
  ///
  /// Pre-selecting it means the number pad is usable the moment the puzzle
  /// opens, rather than appearing disabled until the player discovers they
  /// must tap a cell first.
  ({int row, int col})? _firstEmptyCell() {
    for (var r = 0; r < SudokuGame.n; r++) {
      for (var c = 0; c < SudokuGame.n; c++) {
        if (_game.board[r][c] == 0) return (row: r, col: c);
      }
    }
    return null;
  }

  void _select(int row, int col) {
    setState(() => _selected = (row: row, col: col));
  }

  void _enter(int value) {
    final cell = _selected;
    if (cell == null) return;
    if (!_game.isEditable(cell.row, cell.col)) {
      GameFeel.tap();
      return;
    }

    setState(() {
      // Tapping the digit already in the cell clears it.
      final current = _game.board[cell.row][cell.col];
      _game.setCell(cell.row, cell.col, current == value ? 0 : value);
      _conflicts = _game.conflicts.toSet();
      _checkSolved();
    });
  }

  void _erase() {
    final cell = _selected;
    if (cell == null) return;
    setState(() {
      _game.clearCell(cell.row, cell.col);
      _conflicts = _game.conflicts.toSet();
    });
  }

  void _hint() {
    final hint = _game.revealHint();
    if (hint == null) return;
    GameFeel.tick();
    setState(() {
      _hintsUsed++;
      _selected = (row: hint.row, col: hint.col);
      _conflicts = _game.conflicts.toSet();
      _checkSolved();
    });
  }

  void _checkSolved() {
    if (!_game.isSolved) return;

    _stopwatch.stop();
    final seconds = _stopwatch.elapsed.inSeconds;
    // Hinted solves should not set a record.
    if (_hintsUsed == 0 && (_bestSeconds == null || seconds < _bestSeconds!)) {
      _bestSeconds = seconds;
      _saveBest(seconds);
    }
  }

  bool get _isNewRecord =>
      _hintsUsed == 0 && _bestSeconds == _stopwatch.elapsed.inSeconds;

  @override
  Widget build(BuildContext context) {
    final solved = _game.isSolved;
    final l = context.l10n;

    return GameScaffold(
      title: l.game02Name,
      rules: _rules(l),
      onRestart: _newGame,
      confirmRestart: !solved && _game.emptyCount < _initialBlanks,
      actions: [
        PopupMenuButton<Difficulty>(
          icon: const Icon(Icons.tune),
          tooltip: l.commonDifficulty,
          initialValue: _game.difficulty,
          onSelected: _newGame,
          itemBuilder: (_) => [
            for (final level in Difficulty.values)
              PopupMenuItem(
                value: level,
                child: Text(
                  levelName(l, level),
                  textDirection: context.languageDirection,
                ),
              ),
          ],
        ),
        IconButton(
          icon: const Icon(Icons.lightbulb_outline),
          tooltip: l.g02RevealCell,
          onPressed: solved ? null : _hint,
        ),
      ],
      statusBar: ScoreBar(
        pills: [
          ScorePill(
            label: levelName(l, _game.difficulty),
            value: l.g02CellsLeft(_game.emptyCount),
            highlighted: true,
          ),
          ScorePill.time(
            label: l.commonBest,
            value: Duration(seconds: _bestSeconds ?? 0),
            icon: Icons.emoji_events,
          ),
        ],
      ),
      banner: solved
          ? WinBanner(
              outcome: GameOutcome.won,
              message: l.commonSolvedInTime(
                ScorePill.formatDuration(_stopwatch.elapsed),
              ),
              isNewRecord: _isNewRecord,
              detail: _hintsUsed > 0 ? l.g02HintsUsed(_hintsUsed) : null,
              onPlayAgain: _newGame,
            )
          : null,
      body: GameBoard(
        innerPadding: const EdgeInsets.all(Insets.xs),
        child: _SudokuGrid(
          game: _game,
          selected: _selected,
          conflicts: _conflicts,
          onSelect: _select,
        ),
      ),
      footer: _NumberPad(
        onDigit: _enter,
        onErase: _erase,
        enabled: !solved && _selected != null,
        remaining: _remainingPerDigit(),
      ),
    );
  }

  /// How many of each digit are still unplaced, so the pad can grey out
  /// digits that are already used nine times.
  Map<int, int> _remainingPerDigit() {
    final counts = {for (var d = 1; d <= 9; d++) d: 9};
    for (final row in _game.board) {
      for (final value in row) {
        if (value != 0) counts[value] = (counts[value] ?? 0) - 1;
      }
    }
    return counts;
  }
}

/// The 9×9 grid, with 3×3 boxes separated by heavier rules.
class _SudokuGrid extends StatelessWidget {
  final SudokuGame game;
  final ({int row, int col})? selected;
  final Set<({int row, int col})> conflicts;
  final void Function(int row, int col) onSelect;

  const _SudokuGrid({
    required this.game,
    required this.selected,
    required this.conflicts,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    final surface = GameSurface.of(context);
    final selectedValue = selected == null
        ? 0
        : game.board[selected!.row][selected!.col];

    return LayoutBuilder(
      builder: (context, constraints) {
        final cellSize = constraints.maxWidth / SudokuGame.n;

        return Stack(
          children: [
            Column(
              children: [
                for (var r = 0; r < SudokuGame.n; r++)
                  Expanded(
                    child: Row(
                      children: [
                        for (var c = 0; c < SudokuGame.n; c++)
                          Expanded(
                            child: _Cell(
                              row: r,
                              col: c,
                              value: game.board[r][c],
                              isGiven: game.given[r][c],
                              isSelected:
                                  selected?.row == r && selected?.col == c,
                              // Highlight the row, column and box of the
                              // selection so the constraints are visible.
                              isPeer:
                                  selected != null &&
                                  (selected!.row == r ||
                                      selected!.col == c ||
                                      (selected!.row ~/ 3 == r ~/ 3 &&
                                          selected!.col ~/ 3 == c ~/ 3)),
                              // Matching digits help scanning for placements.
                              isSameValue:
                                  selectedValue != 0 &&
                                  game.board[r][c] == selectedValue,
                              hasConflict: conflicts.contains((row: r, col: c)),
                              onTap: () => onSelect(r, c),
                            ),
                          ),
                      ],
                    ),
                  ),
              ],
            ),
            // Box separators drawn above the cells so they read as one grid.
            IgnorePointer(
              child: CustomPaint(
                size: Size.square(cellSize * SudokuGame.n),
                painter: _BoxLinesPainter(
                  color: ComicInk.of(context).line,
                  faintColor: surface.gridLine.withValues(alpha: 0.5),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

/// Draws the 3×3 box boundaries.
class _BoxLinesPainter extends CustomPainter {
  final Color color;
  final Color faintColor;

  const _BoxLinesPainter({required this.color, required this.faintColor});

  @override
  void paint(Canvas canvas, Size size) {
    final step = size.width / SudokuGame.n;
    final heavy = Paint()
      ..color = color
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.square;

    for (var i = 0; i <= SudokuGame.n; i += SudokuGame.boxSize) {
      final offset = i * step;
      canvas.drawLine(Offset(offset, 0), Offset(offset, size.height), heavy);
      canvas.drawLine(Offset(0, offset), Offset(size.width, offset), heavy);
    }
  }

  @override
  bool shouldRepaint(_BoxLinesPainter oldDelegate) =>
      oldDelegate.color != color || oldDelegate.faintColor != faintColor;
}

/// A single Sudoku cell.
class _Cell extends StatelessWidget {
  final int row;
  final int col;
  final int value;
  final bool isGiven;
  final bool isSelected;
  final bool isPeer;
  final bool isSameValue;
  final bool hasConflict;
  final VoidCallback onTap;

  const _Cell({
    required this.row,
    required this.col,
    required this.value,
    required this.isGiven,
    required this.isSelected,
    required this.isPeer,
    required this.isSameValue,
    required this.hasConflict,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final surface = GameSurface.of(context);
    final accent = context.look.colors.accent;

    // The selection is lit in comic yellow, as the kit marks a choice.
    final background = switch (true) {
      _ when isSelected => accent,
      _ when hasConflict => GameColors.danger.withValues(alpha: 0.3),
      _ when isSameValue => surface.highlight,
      _ when isPeer => scheme.primary.withValues(alpha: 0.07),
      _ => surface.cell.withValues(alpha: 0.4),
    };

    final foreground = switch (true) {
      _ when hasConflict => GameColors.danger,
      // Only the selection is a solid fill; the other tints are see-through.
      _ when isSelected => ComicInk.of(context).on(background),
      _ when isGiven => scheme.onSurface,
      _ => scheme.primary,
    };

    return Semantics(
      label: context.l10n.commonCellState(
        context.l10n.commonCellAt(row + 1, col + 1),
        value == 0 ? context.l10n.commonEmpty : '$value',
      ),
      selected: isSelected,
      button: true,
      excludeSemantics: true,
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: motion(context, Motion.instant),
          margin: const EdgeInsets.all(0.5),
          decoration: BoxDecoration(color: background),
          child: Center(
            child: value == 0
                ? null
                : FittedBox(
                    child: Padding(
                      padding: const EdgeInsets.all(2),
                      child: Text(
                        '$value',
                        style: AppTypography.numeric(
                          size: 22,
                          color: foreground,
                          weight: isGiven ? FontWeight.w700 : FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
          ),
        ),
      ),
    );
  }
}

/// The 1–9 entry pad plus an erase key.
class _NumberPad extends StatelessWidget {
  final ValueChanged<int> onDigit;
  final VoidCallback onErase;
  final bool enabled;

  /// Digits with no placements left are dimmed.
  final Map<int, int> remaining;

  const _NumberPad({
    required this.onDigit,
    required this.onErase,
    required this.enabled,
    required this.remaining,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          children: [
            for (var digit = 1; digit <= 9; digit++)
              Expanded(
                child: _PadKey(
                  label: '$digit',
                  // Nine of a digit means it is fully placed.
                  enabled: enabled && (remaining[digit] ?? 0) > 0,
                  onTap: () => onDigit(digit),
                ),
              ),
          ],
        ),
        const SizedBox(height: Insets.sm),
        OutlinedButton.icon(
          onPressed: enabled ? onErase : null,
          icon: const Icon(Icons.backspace_outlined, size: 18),
          label: Text(
            context.l10n.commonErase,
            textDirection: context.languageDirection,
          ),
        ),
      ],
    );
  }
}

class _PadKey extends StatelessWidget {
  final String label;
  final bool enabled;
  final VoidCallback onTap;

  const _PadKey({
    required this.label,
    required this.enabled,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final ink = ComicInk.of(context);

    return Padding(
      padding: const EdgeInsets.fromLTRB(2, 0, 4, 3),
      // Nine keys share the width, so they cannot reach a 48px square on
      // a phone; a fixed height at least keeps them comfortably tall.
      child: Container(
        height: 52,
        // A raised comic key; a used-up digit sits flat and faded.
        decoration: ink.tile(
          fill: enabled ? scheme.surface : scheme.surfaceContainerHighest,
          radius: 6,
          depth: enabled ? 3 : 0,
        ),
        child: Material(
          type: MaterialType.transparency,
          borderRadius: Corners.smAll,
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: enabled ? onTap : null,
            child: Center(
              child: FittedBox(
                child: Padding(
                  padding: const EdgeInsets.all(Insets.xs),
                  child: Text(
                    label,
                    style: AppTypography.numeric(
                      size: 20,
                      color: enabled
                          ? scheme.onSurface
                          : scheme.onSurface.withValues(alpha: 0.3),
                    ),
                    textDirection: context.languageDirection,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
