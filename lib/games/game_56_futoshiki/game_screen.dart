import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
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

const _rules = GameRules(
  objective:
      'Fill the grid so each row and column uses every value once, and '
      'every inequality sign between two cells holds.',
  rules: [
    'A row or column of an N×N grid uses each value from 1 to N once.',
    'The signs between cells point at the smaller value.',
    'Tap a cell, then a value. Tap the same value again to clear it.',
    'Only some cells are given — the signs carry most of the puzzle.',
  ],
  tips: [
    'A chain of signs all pointing the same way fixes the whole run: on '
        'a 5×5, a < b < c < d < e can only be 1 2 3 4 5.',
    'A cell on the large side of a sign can never be 1, and one on the '
        'small side can never be N.',
    'Every sign in the puzzle is needed — if you can ignore one, you have '
        'made a mistake somewhere.',
  ],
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
      HapticFeedback.lightImpact();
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
      HapticFeedback.selectionClick();
    });
  }

  void _enterValue(int value) {
    final row = _selectedRow;
    final col = _selectedCol;
    if (row == null || col == null) return;

    setState(() {
      if (!_game.toggleValue(row, col, value)) return;
      HapticFeedback.selectionClick();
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
      HapticFeedback.mediumImpact();
      _recordIfSolved();
    });
  }

  void _recordIfSolved() {
    if (!_game.isSolved || _recorded) return;
    _recorded = true;
    _selectedRow = null;
    _selectedCol = null;
    HapticFeedback.mediumImpact();

    if (_usedHint) return;
    if (_best < 0 || _game.moves < _best) {
      _best = _game.moves;
      _saveBest(_best);
    }
  }

  String get _status {
    if (_game.isSolved) return 'Every sign holds.';

    if (_checkWork) {
      if (_game.duplicates.isNotEmpty) {
        return 'A value is repeated in a row or column.';
      }
      final broken = _game.brokenInequalities.length;
      if (broken > 0) {
        return '$broken ${broken == 1 ? "sign is" : "signs are"} '
            'contradicted.';
      }
    }

    if (_selectedRow != null) return 'Choose a value for that cell.';

    final left = _game.emptyCount;
    return '$left ${left == 1 ? "cell" : "cells"} left to fill.';
  }

  @override
  Widget build(BuildContext context) {
    final duplicates = _checkWork && !_game.isSolved
        ? _game.duplicates
        : const <(int, int)>{};
    final broken = _checkWork && !_game.isSolved
        ? _game.brokenInequalities.toSet()
        : const <Inequality>{};

    return GameScaffold(
      title: 'Futoshiki',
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
          tooltip: 'Clear my entries',
          onPressed: _game.moves > 0 ? _reset : null,
        ),
      ],
      statusBar: ScoreBar(
        pills: [
          ScorePill(
            label: 'Left',
            value: '${_game.emptyCount}',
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
            _status,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium,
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
            label: const Text('Reveal a cell'),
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
                label: 'Value $value${enabled ? "" : ", pick a cell first"}',
                button: true,
                excludeSemantics: true,
                onTap: enabled ? () => onValue(value) : null,
                child: SizedBox(
                  width: 44,
                  height: 44,
                  child: FilledButton.tonal(
                    onPressed: enabled ? () => onValue(value) : null,
                    style: FilledButton.styleFrom(padding: EdgeInsets.zero),
                    child: Text(
                      '$value',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          Semantics(
            label: 'Clear the cell',
            button: true,
            excludeSemantics: true,
            onTap: enabled ? onClear : null,
            child: SizedBox(
              width: 44,
              height: 44,
              child: OutlinedButton(
                onPressed: enabled ? onClear : null,
                style: OutlinedButton.styleFrom(padding: EdgeInsets.zero),
                child: const Icon(Icons.backspace_outlined, size: 18),
              ),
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
                                selected:
                                    selectedRow == r && selectedCol == c,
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

    return Semantics(
      label: 'Sign between row ${sign.smaller.row + 1} column '
          '${sign.smaller.col + 1} and row ${sign.larger.row + 1} column '
          '${sign.larger.col + 1}: the first is smaller'
          '${broken ? ", contradicted" : ""}',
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
    final scheme = Theme.of(context).colorScheme;

    final value = game.valueAt(row, col);
    final fixed = game.isFixed(row, col);

    final Color background;
    if (duplicated) {
      background = GameColors.danger.withValues(alpha: 0.28);
    } else if (selected) {
      background = GameColors.warning.withValues(alpha: 0.30);
    } else if (fixed) {
      background = surface.gridLine.withValues(alpha: 0.35);
    } else {
      background = surface.cell;
    }

    return Semantics(
      label: 'Row ${row + 1} column ${col + 1}, '
          '${value == kEmpty ? "empty" : "value $value"}'
          '${fixed ? ", given" : ""}'
          '${selected ? ", selected" : ""}'
          '${duplicated ? ", repeated" : ""}',
      button: !fixed,
      selected: selected,
      excludeSemantics: true,
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.all(1),
        child: GestureDetector(
          onTap: onTap,
          child: AnimatedContainer(
            duration: Motion.instant,
            curve: Motion.standard,
            decoration: BoxDecoration(
              color: background,
              borderRadius: Corners.smAll,
              border: Border.all(
                color: duplicated
                    ? GameColors.danger
                    : selected
                        ? GameColors.warning
                        : surface.gridLine.withValues(alpha: 0.6),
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
                    style: TextStyle(
                      fontWeight: fixed ? FontWeight.w800 : FontWeight.w500,
                      fontSize: 20,
                      color: duplicated
                          ? GameColors.danger
                          : fixed
                              ? scheme.onSurface
                              : scheme.primary,
                    ),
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
