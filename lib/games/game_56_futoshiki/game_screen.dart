import 'dart:math';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/design/design.dart';
import 'logic.dart';

/// Futoshiki — fill the grid so every inequality sign holds.
///
/// Presentation only; the rules live in [FutoshikiGame].
class GameScreen extends StatefulWidget {
  /// Injected by tests so a puzzle is generated predictably.
  final Random? random;

  /// Starting difficulty. Tests use this to skip the picker.
  final Difficulty? difficulty;

  const GameScreen({super.key, this.random, this.difficulty});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

GameRules _rules(AppLocalizations l) => GameRules(
  objective: l.g56Objective,
  rules: [l.g56Rule1, l.g56Rule2, l.g56Rule3, l.g56Rule4],
  tips: [l.g56Tip1, l.g56Tip2, l.g56Tip3],
);

class _GameScreenState extends State<GameScreen> {
  late FutoshikiGame _game;

  int? _selectedRow;
  int? _selectedCol;

  /// Fewest moves used to solve at this size. -1 means none yet.
  int _best = -1;
  bool _recorded = false;
  bool _usedHint = false;

  /// Whether mistakes should be marked.
  bool _checkWork = true;

  @override
  void initState() {
    super.initState();
    _game = FutoshikiGame(
      difficulty: widget.difficulty ?? Difficulty.easy,
      random: widget.random,
    );
    _loadBest();
  }

  /// Best moves are kept per size — a 6×6 grid has more than twice the
  /// cells of a 4×4, so one number would only record the smallest.
  String get _bestKey => 'game_56_bestscore_${_game.difficulty.name}';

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
      _selectedRow = null;
      _selectedCol = null;
      _recorded = false;
      _usedHint = false;
    });
  }

  void _setDifficulty(Difficulty value) {
    if (value == _game.difficulty) return;
    setState(() {
      _game.setDifficulty(value);
      _selectedRow = null;
      _selectedCol = null;
      _recorded = false;
      _usedHint = false;
      _best = -1;
    });
    _loadBest();
  }

  void _reset() {
    setState(() {
      _game.reset();
      _selectedRow = null;
      _selectedCol = null;
      _recorded = false;
      _usedHint = false;
    });
  }

  void _selectCell(int row, int col) {
    if (_game.isFixed(row, col)) {
      GameFeel.tap();
      return;
    }
    setState(() {
      if (_selectedRow == row && _selectedCol == col) {
        _selectedRow = null;
        _selectedCol = null;
      } else {
        _selectedRow = row;
        _selectedCol = col;
      }
      GameFeel.tick();
    });
  }

  void _enterValue(int value) {
    final row = _selectedRow;
    final col = _selectedCol;
    if (row == null || col == null) return;

    setState(() {
      if (!_game.toggleValue(row, col, value)) return;
      GameFeel.tick();
      _recordIfSolved();
    });
  }

  void _clearSelected() {
    final row = _selectedRow;
    final col = _selectedCol;
    if (row == null || col == null) return;
    setState(() => _game.setValue(row, col, kEmpty));
  }

  void _hint() {
    setState(() {
      if (_game.revealCell() == null) return;
      _usedHint = true;
      _selectedRow = null;
      _selectedCol = null;
      GameFeel.success();
      _recordIfSolved();
    });
  }

  void _recordIfSolved() {
    if (!_game.isSolved || _recorded) return;
    _recorded = true;
    _selectedRow = null;
    _selectedCol = null;
    GameFeel.success();

    if (_usedHint) return;
    if (_best < 0 || _game.moves < _best) {
      _best = _game.moves;
      _saveBest(_best);
    }
  }

  String _status(AppLocalizations l) {
    if (_game.isSolved) return l.g56AllSigns;

    if (_checkWork) {
      if (_game.duplicates.isNotEmpty) {
        return l.g56ValueRepeated;
      }
      final broken = _game.brokenInequalities.length;
      if (broken > 0) {
        return l.g56SignsBroken(broken);
      }
    }

    if (_selectedRow != null) return l.g56ChooseValue;

    final left = _game.emptyCount;
    return l.commonCellsLeftToFill(left);
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final duplicates = _checkWork && !_game.isSolved
        ? _game.duplicates
        : const <(int, int)>{};
    final broken = _checkWork && !_game.isSolved
        ? _game.brokenInequalities.toSet()
        : const <Inequality>{};

    return GameScaffold(
      title: l.game56Name,
      rules: _rules(l),
      onRestart: _newGame,
      confirmRestart: _game.moves > 0 && !_game.isSolved,
      actions: [
        IconButton(
          icon: Icon(_checkWork ? Icons.visibility : Icons.visibility_off),
          tooltip: _checkWork ? l.commonHideMistakes : l.commonShowMistakes,
          onPressed: () => setState(() => _checkWork = !_checkWork),
        ),
        IconButton(
          icon: const Icon(Icons.restart_alt),
          tooltip: l.commonClearEntries,
          onPressed: _game.moves > 0 ? _reset : null,
        ),
      ],
      statusBar: ScoreBar(
        pills: [
          ScorePill(
            label: l.commonLeft,
            value: '${_game.emptyCount}',
            highlighted: true,
          ),
          ScorePill.number(label: l.commonMoves, value: _game.moves),
          ScorePill(
            label: l.commonBest,
            value: _best < 0 ? '—' : '$_best',
            icon: Icons.emoji_events,
          ),
        ],
      ),
      banner: _game.isSolved
          ? WinBanner(
              outcome: GameOutcome.won,
              message: l.commonSolvedInMoves(_game.moves),
              detail: _usedHint
                  ? l.commonNotRecordedHint
                  : _game.difficulty.summary,
              isNewRecord: !_usedHint && _best == _game.moves,
              onPlayAgain: _newGame,
              playAgainLabel: l.commonNewPuzzle,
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
              selectedRow: _selectedRow,
              selectedCol: _selectedCol,
              duplicates: duplicates,
              brokenSigns: broken,
              onCellTap: _selectCell,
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
          _ValuePad(
            size: _game.size,
            enabled: _selectedRow != null && !_game.isSolved,
            onValue: _enterValue,
            onClear: _clearSelected,
          ),
          const SizedBox(height: Insets.xs),
          OutlinedButton.icon(
            onPressed: _game.isSolved ? null : _hint,
            icon: const Icon(Icons.lightbulb_outline, size: 18),
            label: Text(
              l.commonRevealCell,
              textDirection: context.languageDirection,
            ),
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
            ButtonSegment(
              value: difficulty,
              label: Text(
                difficulty.summary,
                textDirection: context.languageDirection,
              ),
            ),
        ],
        selected: {selected},
        onSelectionChanged: (values) => onChanged(values.first),
        showSelectedIcon: false,
      ),
    );
  }
}

class _ValuePad extends StatelessWidget {
  final int size;
  final bool enabled;
  final ValueChanged<int> onValue;
  final VoidCallback onClear;

  const _ValuePad({
    required this.size,
    required this.enabled,
    required this.onValue,
    required this.onClear,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: Insets.md),
      child: Row(
        children: [
          for (var value = 1; value <= size; value++)
            Padding(
              padding: const EdgeInsets.only(right: Insets.xs),
              child: Semantics(
                label: enabled
                    ? context.l10n.g56ValueButton(value)
                    : context.l10n.commonCellState(
                        context.l10n.g56ValueButton(value),
                        context.l10n.commonPickCellFirst,
                      ),
                button: true,
                excludeSemantics: true,
                onTap: enabled ? () => onValue(value) : null,
                child: ComicKey(
                  label: '$value',
                  width: 44,
                  onTap: enabled ? () => onValue(value) : null,
                ),
              ),
            ),
          Semantics(
            label: context.l10n.commonClearCell,
            button: true,
            excludeSemantics: true,
            onTap: enabled ? onClear : null,
            child: ComicKey(
              icon: Icons.backspace_outlined,
              width: 44,
              onTap: enabled ? onClear : null,
            ),
          ),
        ],
      ),
    );
  }
}

/// The grid, with inequality signs drawn in the gaps between cells.
///
/// Laid out as a grid of alternating tracks — cell, gap, cell, gap — so a
/// sign sits in the gap it belongs to rather than being drawn over a cell.
class _Board extends StatelessWidget {
  final FutoshikiGame game;
  final int? selectedRow;
  final int? selectedCol;
  final Set<(int, int)> duplicates;
  final Set<Inequality> brokenSigns;
  final void Function(int row, int col) onCellTap;

  const _Board({
    required this.game,
    required this.selectedRow,
    required this.selectedCol,
    required this.duplicates,
    required this.brokenSigns,
    required this.onCellTap,
  });

  /// How much of a track a gap takes, relative to a cell.
  static const double gapShare = 0.42;

  @override
  Widget build(BuildContext context) {
    final n = game.size;

    return GameBoard(
      innerPadding: const EdgeInsets.all(Insets.sm),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final side = min(constraints.maxWidth, constraints.maxHeight);
          // n cells plus (n - 1) narrower gaps.
          final unit = side / (n + (n - 1) * gapShare);
          final gap = unit * gapShare;

          Widget sign(Cell a, Cell b) {
            final found = game.signBetween(a, b);
            if (found == null) return const SizedBox.shrink();
            return _SignLabel(
              sign: found,
              from: a,
              broken: brokenSigns.contains(found),
            );
          }

          return Center(
            child: SizedBox(
              width: side,
              height: side,
              child: Column(
                children: [
                  for (var r = 0; r < n; r++) ...[
                    SizedBox(
                      height: unit,
                      child: Row(
                        children: [
                          for (var c = 0; c < n; c++) ...[
                            SizedBox(
                              width: unit,
                              child: _Cell(
                                game: game,
                                row: r,
                                col: c,
                                selected: selectedRow == r && selectedCol == c,
                                duplicated: duplicates.contains((r, c)),
                                onTap: () => onCellTap(r, c),
                              ),
                            ),
                            if (c + 1 < n)
                              SizedBox(
                                width: gap,
                                child: sign(Cell(r, c), Cell(r, c + 1)),
                              ),
                          ],
                        ],
                      ),
                    ),
                    if (r + 1 < n)
                      SizedBox(
                        height: gap,
                        child: Row(
                          children: [
                            for (var c = 0; c < n; c++) ...[
                              SizedBox(
                                width: unit,
                                child: sign(Cell(r, c), Cell(r + 1, c)),
                              ),
                              if (c + 1 < n) SizedBox(width: gap),
                            ],
                          ],
                        ),
                      ),
                  ],
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

/// One inequality sign, pointing at the smaller cell.
class _SignLabel extends StatelessWidget {
  final Inequality sign;

  /// The cell this gap is read from — the one above or to the left.
  final Cell from;

  final bool broken;

  const _SignLabel({
    required this.sign,
    required this.from,
    required this.broken,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final pointsAtFrom = sign.smaller == from;

    // Horizontal signs read as < or >. Vertical ones are the same glyph
    // rotated, so a quarter turn keeps one code path for both.
    final glyph = pointsAtFrom ? '<' : '>';
    final rotation = sign.isHorizontal ? 0.0 : pi / 2;

    final l = context.l10n;
    final label = l.g56Sign(
      sign.smaller.row + 1,
      sign.smaller.col + 1,
      sign.larger.row + 1,
      sign.larger.col + 1,
    );

    return Semantics(
      label: broken ? l.commonCellState(label, l.g56Contradicted) : label,
      excludeSemantics: true,
      child: Center(
        child: Transform.rotate(
          angle: rotation,
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              glyph,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w900,
                color: broken ? GameColors.danger : scheme.onSurface,
              ),
              textDirection: context.languageDirection,
            ),
          ),
        ),
      ),
    );
  }
}

class _Cell extends StatelessWidget {
  final FutoshikiGame game;
  final int row;
  final int col;
  final bool selected;
  final bool duplicated;
  final VoidCallback onTap;

  const _Cell({
    required this.game,
    required this.row,
    required this.col,
    required this.selected,
    required this.duplicated,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final surface = GameSurface.of(context);
    final ink = ComicInk.of(context);
    final scheme = Theme.of(context).colorScheme;

    final value = game.valueAt(row, col);
    final fixed = game.isFixed(row, col);

    final Color background;
    if (duplicated) {
      background = Color.alphaBlend(
        GameColors.danger.withValues(alpha: 0.28),
        surface.cell,
      );
    } else if (selected) {
      background = surface.highlight;
    } else if (fixed) {
      background = Color.alphaBlend(
        ink.line.withValues(alpha: 0.12),
        surface.cell,
      );
    } else {
      background = surface.cell;
    }

    final l = context.l10n;
    var label = l.commonCellState(
      l.commonCellAt(row + 1, col + 1),
      value == kEmpty ? l.commonEmpty : l.g56ValueCell(value),
    );
    if (fixed) label = l.commonCellState(label, l.commonGiven);
    if (selected) label = l.commonCellState(label, l.commonSelected);
    if (duplicated) label = l.commonCellState(label, l.commonRepeated);

    return Semantics(
      label: label,
      button: !fixed,
      selected: selected,
      excludeSemantics: true,
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.all(1),
        child: GestureDetector(
          onTap: onTap,
          child: AnimatedContainer(
            duration: motion(context, Motion.instant),
            curve: Motion.standard,
            decoration: BoxDecoration(
              color: background,
              borderRadius: Corners.smAll,
              border: Border.all(
                color: duplicated
                    ? GameColors.danger
                    : selected
                    ? ink.line
                    : ink.line,
                width: duplicated || selected ? 2 : 1,
              ),
            ),
            child: Center(
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Padding(
                  padding: const EdgeInsets.all(3),
                  child: Text(
                    value == kEmpty ? '' : '$value',
                    // Given digits in ink, the player's in comic blue.
                    style: AppTypography.numeric(
                      weight: fixed ? FontWeight.w900 : FontWeight.w800,
                      size: 20,
                      color: duplicated
                          ? GameColors.danger
                          : fixed
                          ? scheme.onSurface
                          : GameColors.info,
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
