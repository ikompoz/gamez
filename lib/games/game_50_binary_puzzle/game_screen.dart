import 'dart:math';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/design/design.dart';
import 'logic.dart';

/// Binary Puzzle (Takuzu) — fill the grid with 0s and 1s.
///
/// Presentation only; the rules live in [BinaryPuzzleGame].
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
  objective: 'Fill every empty cell with a 0 or a 1 without breaking a rule.',
  rules: [
    'Tap a cell to cycle it: empty, 0, 1, empty again.',
    'No three of the same digit may sit next to each other, across or '
        'down.',
    'Each row and each column holds as many 0s as 1s.',
    'No two rows may be identical, and no two columns may be identical.',
    'Given digits are shaded and cannot be changed.',
  ],
  tips: [
    'A pair like 0 0 forces a 1 on both sides — that is the move to look '
        'for first.',
    'A gap between two matching digits, 1 _ 1, must take the other digit.',
    'When a row already has all its 1s, every remaining cell is a 0.',
  ],
);

class _GameScreenState extends State<GameScreen> {
  late BinaryPuzzleGame _game;

  /// Fewest moves used to solve at this size. -1 means none yet.
  int _best = -1;
  bool _recorded = false;

  /// True once a hint has been used, so a best score stays honest.
  bool _usedHint = false;

  /// Set while conflicts should be shown.
  bool _showConflicts = true;

  @override
  void initState() {
    super.initState();
    _game = BinaryPuzzleGame(
      difficulty: widget.difficulty ?? Difficulty.easy,
      random: widget.random,
    );
    _loadBest();
  }

  /// Best moves are kept per size — a 10×10 puzzle needs roughly three
  /// times the entries of a 6×6, so one number would only record the
  /// smallest grid.
  String get _bestKey => 'game_50_bestscore_${_game.difficulty.name}';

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

  void _onCellTap(int row, int col) {
    setState(() {
      if (!_game.cycleCell(row, col)) {
        GameFeel.tap();
        return;
      }
      GameFeel.tick();
      _recordIfSolved();
    });
  }

  void _hint() {
    setState(() {
      final revealed = _game.revealCell();
      if (revealed == null) return;
      _usedHint = true;
      GameFeel.success();
      _recordIfSolved();
    });
  }

  void _recordIfSolved() {
    if (!_game.isSolved || _recorded) return;
    _recorded = true;
    GameFeel.success();

    // A puzzle finished with hints is not a record. Without this the best
    // score converges on the clue count for every board.
    if (_usedHint) return;
    if (_best < 0 || _game.moves < _best) {
      _best = _game.moves;
      _saveBest(_best);
    }
  }

  String get _status {
    if (_game.isSolved) return 'Every rule satisfied.';

    final wrong = _showConflicts ? _game.conflicts().length : 0;
    if (wrong > 0) {
      return '$wrong ${wrong == 1 ? "cell breaks" : "cells break"} a rule.';
    }

    final left = _game.emptyCount;
    if (left == 0) return 'The grid is full but something is wrong.';
    return '$left ${left == 1 ? "cell" : "cells"} left to fill.';
  }

  @override
  Widget build(BuildContext context) {
    final conflicts = _game.isSolved || !_showConflicts
        ? const <(int, int)>{}
        : _game.conflicts();

    return GameScaffold(
      title: 'Binary Puzzle',
      rules: _rules,
      onRestart: _newGame,
      confirmRestart: _game.moves > 0 && !_game.isSolved,
      actions: [
        IconButton(
          icon: Icon(_showConflicts ? Icons.visibility : Icons.visibility_off),
          tooltip: _showConflicts ? 'Hide mistakes' : 'Show mistakes',
          onPressed: () => setState(() => _showConflicts = !_showConflicts),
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
                  : 'Playing ${_game.difficulty.label}',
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
            child: _Grid(
              game: _game,
              conflicts: conflicts,
              onCellTap: _onCellTap,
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
            ButtonSegment(
              value: difficulty,
              label: Text('${difficulty.size}×${difficulty.size}'),
            ),
        ],
        selected: {selected},
        onSelectionChanged: (values) => onChanged(values.first),
        showSelectedIcon: false,
      ),
    );
  }
}

class _Grid extends StatelessWidget {
  final BinaryPuzzleGame game;
  final Set<(int, int)> conflicts;
  final void Function(int row, int col) onCellTap;

  const _Grid({
    required this.game,
    required this.conflicts,
    required this.onCellTap,
  });

  @override
  Widget build(BuildContext context) {
    return GameBoard(
      innerPadding: const EdgeInsets.all(Insets.xs),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final side = min(constraints.maxWidth, constraints.maxHeight);

          return Center(
            child: SizedBox(
              width: side,
              height: side,
              child: Column(
                children: [
                  for (var r = 0; r < game.size; r++)
                    Expanded(
                      child: Row(
                        children: [
                          for (var c = 0; c < game.size; c++)
                            Expanded(
                              child: _Cell(
                                game: game,
                                row: r,
                                col: c,
                                conflicted: conflicts.contains((r, c)),
                                onTap: () => onCellTap(r, c),
                              ),
                            ),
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
  final BinaryPuzzleGame game;
  final int row;
  final int col;
  final bool conflicted;
  final VoidCallback onTap;

  const _Cell({
    required this.game,
    required this.row,
    required this.col,
    required this.conflicted,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final surface = GameSurface.of(context);
    final scheme = Theme.of(context).colorScheme;

    final value = game.valueAt(row, col);
    final fixed = game.isFixed(row, col);

    final Color background;
    final ink = ComicInk.of(context);
    if (conflicted) {
      background = Color.alphaBlend(
        GameColors.danger.withValues(alpha: 0.28),
        surface.cell,
      );
    } else if (fixed) {
      background = Color.alphaBlend(
        ink.line.withValues(alpha: 0.12),
        surface.cell,
      );
    } else {
      background = surface.cell;
    }

    final text = value == kEmpty ? '' : '$value';

    return Semantics(
      label:
          'Row ${row + 1} column ${col + 1}, '
          '${value == kEmpty ? "empty" : "$value"}'
          '${fixed ? ", given" : ""}'
          '${conflicted ? ", breaks a rule" : ""}',
      button: !fixed,
      excludeSemantics: true,
      onTap: fixed ? null : onTap,
      child: Padding(
        padding: const EdgeInsets.all(1),
        child: GestureDetector(
          onTap: fixed ? null : onTap,
          child: AnimatedContainer(
            duration: motion(context, Motion.instant),
            curve: Motion.standard,
            decoration: BoxDecoration(
              color: background,
              borderRadius: Corners.smAll,
              border: Border.all(
                color: conflicted ? GameColors.danger : ink.line,
                width: conflicted ? 2.5 : 1.5,
              ),
            ),
            child: Center(
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Padding(
                  padding: const EdgeInsets.all(3),
                  child: Text(
                    text,
                    // Given digits in ink, the player's in comic blue.
                    style: AppTypography.numeric(
                      size: 22,
                      weight: fixed ? FontWeight.w900 : FontWeight.w800,
                      color: conflicted
                          ? GameColors.danger
                          : fixed
                          ? scheme.onSurface
                          : GameColors.info,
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
