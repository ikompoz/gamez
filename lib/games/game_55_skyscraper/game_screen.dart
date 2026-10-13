import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/design/design.dart';
import 'logic.dart';

/// Skyscrapers — fill heights so the edge clues match what is visible.
///
/// Presentation only; the rules live in [SkyscrapersGame].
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
      'Fill the grid with building heights so every edge number matches '
      'how many buildings are visible from that side.',
  rules: [
    'Each row and column uses every height from 1 to the grid size once.',
    'A building is visible unless something taller stands in front of it.',
    'Tap a cell, then a height. Tap the same height again to clear it.',
    'The numbers outside the grid count visible buildings looking in.',
  ],
  tips: [
    'A clue of 1 means the tallest building is right at that edge.',
    'A clue equal to the grid size means the line climbs steadily: '
        '1, 2, 3, and so on.',
    'A clue of 2 on a 4×4 rules out the tallest building from the two '
        'cells nearest that edge.',
  ],
);

class _GameScreenState extends State<GameScreen> {
  late SkyscrapersGame _game;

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
    _game = SkyscrapersGame(
      difficulty: widget.difficulty ?? Difficulty.easy,
      random: widget.random,
    );
    _loadBest();
  }

  /// Best moves are kept per size — a 6×6 board has more than twice the
  /// cells of a 4×4, so one number would only record the smallest grid.
  String get _bestKey => 'game_55_bestscore_${_game.difficulty.name}';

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

  void _enterHeight(int height) {
    final row = _selectedRow;
    final col = _selectedCol;
    if (row == null || col == null) return;

    setState(() {
      if (!_game.toggleHeight(row, col, height)) return;
      HapticFeedback.selectionClick();
      _recordIfSolved();
    });
  }

  void _clearSelected() {
    final row = _selectedRow;
    final col = _selectedCol;
    if (row == null || col == null) return;
    setState(() {
      _game.setHeight(row, col, kEmpty);
    });
  }

  void _hint() {
    setState(() {
      final revealed = _game.revealCell();
      if (revealed == null) return;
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
    if (_game.isSolved) return 'Every clue matches.';

    if (_checkWork) {
      final repeats = _game.duplicates.length;
      if (repeats > 0) {
        return 'A height is repeated in a row or column.';
      }
      final broken = _game.brokenClues.length;
      if (broken > 0) {
        return '$broken ${broken == 1 ? "line does" : "lines do"} not match '
            'its clue.';
      }
    }

    if (_selectedRow != null) return 'Choose a height for that cell.';

    final left = _game.emptyCount;
    return '$left ${left == 1 ? "cell" : "cells"} left to fill.';
  }

  @override
  Widget build(BuildContext context) {
    final duplicates =
        _checkWork && !_game.isSolved ? _game.duplicates : const <(int, int)>{};
    final broken = _checkWork && !_game.isSolved
        ? _game.brokenClues
        : const <(Edge, int)>{};

    return GameScaffold(
      title: 'Skyscrapers',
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
              brokenClues: broken,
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
          _HeightPad(
            size: _game.size,
            enabled: _selectedRow != null && !_game.isSolved,
            onHeight: _enterHeight,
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

/// The number pad for entering a height.
class _HeightPad extends StatelessWidget {
  final int size;
  final bool enabled;
  final ValueChanged<int> onHeight;
  final VoidCallback onClear;

  const _HeightPad({
    required this.size,
    required this.enabled,
    required this.onHeight,
    required this.onClear,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: Insets.md),
      child: Row(
        children: [
          for (var height = 1; height <= size; height++)
            Padding(
              padding: const EdgeInsets.only(right: Insets.xs),
              child: Semantics(
                label: 'Height $height${enabled ? "" : ", pick a cell first"}',
                button: true,
                excludeSemantics: true,
                onTap: enabled ? () => onHeight(height) : null,
                child: SizedBox(
                  width: 44,
                  height: 44,
                  child: FilledButton.tonal(
                    onPressed: enabled ? () => onHeight(height) : null,
                    style: FilledButton.styleFrom(
                      padding: EdgeInsets.zero,
                    ),
                    child: Text(
                      '$height',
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

class _Board extends StatelessWidget {
  final SkyscrapersGame game;
  final int? selectedRow;
  final int? selectedCol;
  final Set<(int, int)> duplicates;
  final Set<(Edge, int)> brokenClues;
  final void Function(int row, int col) onCellTap;

  const _Board({
    required this.game,
    required this.selectedRow,
    required this.selectedCol,
    required this.duplicates,
    required this.brokenClues,
    required this.onCellTap,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return GameBoard(
      innerPadding: const EdgeInsets.all(Insets.sm),
      child: LayoutBuilder(
        builder: (context, constraints) {
          // Two extra tracks each way for the clues on both edges.
          final tracks = game.size + 2;
          final side = min(constraints.maxWidth, constraints.maxHeight);
          final step = side / tracks;

          Widget clue(Edge edge, int index) {
            final wrong = brokenClues.contains((edge, index));
            return Semantics(
              label: '${edge.label} clue ${index + 1}: '
                  '${game.clueAt(edge, index)} visible, '
                  'currently ${game.visibleFrom(edge, index)}'
                  '${wrong ? ", does not match" : ""}',
              excludeSemantics: true,
              child: Center(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Padding(
                    padding: const EdgeInsets.all(2),
                    child: Text(
                      '${game.clueAt(edge, index)}',
                      style: TextStyle(
                        fontWeight: FontWeight.w800,
                        fontSize: 16,
                        color: wrong ? GameColors.danger : scheme.onSurface,
                      ),
                    ),
                  ),
                ),
              ),
            );
          }

          return Center(
            child: SizedBox(
              width: side,
              height: side,
              child: Column(
                children: [
                  SizedBox(
                    height: step,
                    child: Row(
                      children: [
                        SizedBox(width: step),
                        for (var c = 0; c < game.size; c++)
                          SizedBox(width: step, child: clue(Edge.top, c)),
                        SizedBox(width: step),
                      ],
                    ),
                  ),
                  for (var r = 0; r < game.size; r++)
                    SizedBox(
                      height: step,
                      child: Row(
                        children: [
                          SizedBox(width: step, child: clue(Edge.left, r)),
                          for (var c = 0; c < game.size; c++)
                            SizedBox(
                              width: step,
                              child: _Cell(
                                game: game,
                                row: r,
                                col: c,
                                selected: selectedRow == r && selectedCol == c,
                                duplicated: duplicates.contains((r, c)),
                                onTap: () => onCellTap(r, c),
                              ),
                            ),
                          SizedBox(width: step, child: clue(Edge.right, r)),
                        ],
                      ),
                    ),
                  SizedBox(
                    height: step,
                    child: Row(
                      children: [
                        SizedBox(width: step),
                        for (var c = 0; c < game.size; c++)
                          SizedBox(width: step, child: clue(Edge.bottom, c)),
                        SizedBox(width: step),
                      ],
                    ),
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

class _Cell extends StatelessWidget {
  final SkyscrapersGame game;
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
          '${value == kEmpty ? "empty" : "height $value"}'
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
                width: duplicated || selected ? 2 : 0.5,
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
