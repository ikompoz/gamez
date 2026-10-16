import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/design/design.dart';
import 'logic.dart';

/// Creek — shade cells to match the corner clues, keeping the creek whole.
///
/// Presentation only; the rules live in [CreekGame].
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
  objective: 'Shade some cells so every numbered corner has exactly that '
      'many shaded cells touching it, and all the unshaded cells stay '
      'joined up.',
  rules: [
    'A number sits on a corner, not in a cell, and counts the cells '
        'around that corner — four inside the grid, two along an edge, '
        'one in a grid corner.',
    'The unshaded cells form the creek, and it must be one piece: cells '
        'joined edge to edge, never only at a corner.',
    'Tap a cell to cycle it: blank, shaded, clear, blank.',
    'Marking a cell clear is a note to yourself, and the creek is '
        'judged on them.',
  ],
  tips: [
    'A 0 settles every cell around it at once, and a 4 does the same.',
    'A corner of the grid touches one cell, so its number is the answer '
        'for that cell outright.',
    'Watch for a shaded diagonal: two cells meeting only at a corner do '
        'not join the creek, so a diagonal cuts it in two.',
  ],
);

class _GameScreenState extends State<GameScreen> {
  late CreekGame _game;

  /// Fewest moves used to solve at this size. -1 means none yet.
  int _best = -1;
  bool _recorded = false;
  bool _usedHint = false;

  /// Whether mistakes should be marked.
  bool _checkWork = true;

  @override
  void initState() {
    super.initState();
    _game = CreekGame(
      difficulty: widget.difficulty ?? Difficulty.easy,
      random: widget.random,
    );
    _loadBest();
  }

  /// Best moves are kept per size — a 9×9 has three times the cells of a
  /// 5×5, so one number would only ever record the smallest.
  String get _bestKey => 'game_65_bestscore_${_game.difficulty.name}';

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

  void _tapCell(int row, int col) {
    setState(() {
      if (_game.cycle(row, col)) HapticFeedback.selectionClick();
      _recordIfSolved();
    });
  }

  void _hint() {
    setState(() {
      if (_game.revealCell() == null) return;
      _usedHint = true;
      HapticFeedback.mediumImpact();
      _recordIfSolved();
    });
  }

  void _recordIfSolved() {
    if (!_game.isSolved || _recorded) return;
    _recorded = true;
    HapticFeedback.mediumImpact();

    if (_usedHint) return;
    if (_best < 0 || _game.moves < _best) {
      _best = _game.moves;
      _saveBest(_best);
    }
  }

  String get _status {
    if (_game.isSolved) {
      return 'Every corner matches and the creek is whole.';
    }

    if (_checkWork) {
      final broken = _game.brokenClues.length;
      if (broken > 0) {
        return '$broken ${broken == 1 ? "corner cannot" : "corners cannot"} '
            'be satisfied now.';
      }

      // Only once the grid is full: a half-marked creek is split by
      // definition, so saying so during play would be noise.
      if (_game.undecidedCount == 0 && !_game.creekIsConnected) {
        return 'The creek is in more than one piece.';
      }
    }

    final left = _game.undecidedCount;
    if (left == 0) return 'Every cell is decided — check the corners.';
    return '$left ${left == 1 ? "cell" : "cells"} left to decide.';
  }

  @override
  Widget build(BuildContext context) {
    final showMistakes = _checkWork && !_game.isSolved;

    return GameScaffold(
      title: 'Creek',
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
          tooltip: 'Clear my shading',
          onPressed: _game.moves > 0 ? _reset : null,
        ),
      ],
      statusBar: ScoreBar(
        pills: [
          ScorePill(
            label: 'Left',
            value: '${_game.undecidedCount}',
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
              onCellTap: _tapCell,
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

/// The board: cells to tap, with clue discs sitting on the corners
/// between them.
///
/// The clues belong to the lattice rather than to any cell, so the grid
/// is inset by half a cell on every side to leave room for the discs
/// along its edges.
class _Board extends StatelessWidget {
  final CreekGame game;
  final bool showMistakes;
  final void Function(int row, int col) onCellTap;

  const _Board({
    required this.game,
    required this.showMistakes,
    required this.onCellTap,
  });

  @override
  Widget build(BuildContext context) {
    final broken = showMistakes ? game.brokenClues : const <(int, int)>{};
    final satisfied = game.satisfiedClues;

    return GameBoard(
      innerPadding: const EdgeInsets.all(Insets.sm),
      child: LayoutBuilder(
        builder: (context, constraints) {
          // Half a cell of margin on each side, so the edge clues fit.
          final step = min(
            constraints.maxWidth / (game.size + 1),
            constraints.maxHeight / (game.size + 1),
          );
          final board = step * game.size;
          final inset = step / 2;

          return Center(
            child: SizedBox(
              width: board + step,
              height: board + step,
              child: Stack(
                children: [
                  // The cells.
                  for (var r = 0; r < game.size; r++)
                    for (var c = 0; c < game.size; c++)
                      Positioned(
                        left: inset + c * step,
                        top: inset + r * step,
                        width: step,
                        height: step,
                        child: _Cell(
                          game: game,
                          row: r,
                          col: c,
                          wrong: showMistakes &&
                              game.mistakes.contains((r, c)),
                          onTap: () => onCellTap(r, c),
                        ),
                      ),

                  // The clue discs, over the cell borders.
                  for (var r = 0; r < game.cornerSize; r++)
                    for (var c = 0; c < game.cornerSize; c++)
                      if (game.clueAt(r, c) != kNoClue)
                        Positioned(
                          left: inset + c * step - step * 0.30,
                          top: inset + r * step - step * 0.30,
                          width: step * 0.60,
                          height: step * 0.60,
                          child: _ClueDisc(
                            value: game.clueAt(r, c),
                            row: r,
                            col: c,
                            broken: broken.contains((r, c)),
                            satisfied: satisfied.contains((r, c)),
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

/// A clue on a corner.
class _ClueDisc extends StatelessWidget {
  final int value;
  final int row;
  final int col;
  final bool broken;
  final bool satisfied;

  const _ClueDisc({
    required this.value,
    required this.row,
    required this.col,
    required this.broken,
    required this.satisfied,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    final Color background;
    final Color foreground;
    if (broken) {
      background = GameColors.danger;
      foreground = Colors.white;
    } else if (satisfied) {
      background = scheme.primary;
      foreground = scheme.onPrimary;
    } else {
      background = scheme.surfaceContainerHighest;
      foreground = scheme.onSurface;
    }

    return Semantics(
      label: 'Corner ${row + 1}, ${col + 1}: $value'
          '${broken ? ", cannot be satisfied" : ""}'
          '${satisfied ? ", satisfied" : ""}',
      excludeSemantics: true,
      child: IgnorePointer(
        child: AnimatedContainer(
          duration: Motion.instant,
          curve: Motion.standard,
          decoration: BoxDecoration(
            color: background,
            shape: BoxShape.circle,
            border: Border.all(
              color: scheme.onSurface.withValues(alpha: 0.55),
              width: 1,
            ),
          ),
          child: Center(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Padding(
                padding: const EdgeInsets.all(2),
                child: Text(
                  '$value',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                    color: foreground,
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

/// A single cell: blank, shaded, or marked clear.
class _Cell extends StatelessWidget {
  final CreekGame game;
  final int row;
  final int col;
  final bool wrong;
  final VoidCallback onTap;

  const _Cell({
    required this.game,
    required this.row,
    required this.col,
    required this.wrong,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final surface = GameSurface.of(context);
    final scheme = Theme.of(context).colorScheme;

    final state = game.stateAt(row, col);

    final Color background = switch (state) {
      kShaded => scheme.onSurface.withValues(alpha: 0.82),
      kClear => surface.cell,
      _ => surface.cell.withValues(alpha: 0.45),
    };

    return Semantics(
      label: 'Row ${row + 1} column ${col + 1}, '
          '${switch (state) {
        kShaded => 'shaded',
        kClear => 'clear',
        _ => 'blank',
      }}'
          '${wrong ? ", beside a corner that cannot be satisfied" : ""}',
      button: true,
      excludeSemantics: true,
      onTap: onTap,
      child: GestureDetector(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(0.5),
          child: AnimatedContainer(
            duration: Motion.instant,
            curve: Motion.standard,
            decoration: BoxDecoration(
              color: background,
              border: Border.all(
                color: wrong
                    ? GameColors.danger
                    : surface.gridLine.withValues(alpha: 0.6),
                width: wrong ? 2 : 0.5,
              ),
            ),
            // A cell marked clear carries a small dot, so it reads as a
            // decision rather than as an untouched cell.
            child: state == kClear
                ? Center(
                    child: Container(
                      width: 4,
                      height: 4,
                      decoration: BoxDecoration(
                        color: scheme.onSurface.withValues(alpha: 0.35),
                        shape: BoxShape.circle,
                      ),
                    ),
                  )
                : const SizedBox.expand(),
          ),
        ),
      ),
    );
  }
}
