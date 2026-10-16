import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/design/design.dart';
import 'logic.dart';

/// Yin-Yang — two connected regions, no 2×2 block of one colour.
///
/// Presentation only; the rules live in [YinYangGame].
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
  objective: 'Colour every cell light or dark so that each colour forms '
      'one connected region, and no 2×2 square is all one colour.',
  rules: [
    'Connected means joined edge to edge — touching at a corner does not '
        'count.',
    'Every cell ends up one colour or the other; none is left blank.',
    'Tap a cell to cycle it: blank, light, dark, blank.',
    'Given cells are marked and cannot be changed.',
  ],
  tips: [
    'Look for a cell where one colour would make a 2×2 block. The other '
        'colour is then forced.',
    'A colour cannot be walled off. If colouring a cell would cut a '
        'region in two, it must be the other colour.',
    'Corners are a good start: a corner and its two neighbours often '
        'settle each other.',
  ],
);

class _GameScreenState extends State<GameScreen> {
  late YinYangGame _game;

  /// Fewest moves used to solve at this size. -1 means none yet.
  int _best = -1;
  bool _recorded = false;
  bool _usedHint = false;

  /// Whether mistakes should be marked.
  bool _checkWork = true;

  @override
  void initState() {
    super.initState();
    _game = YinYangGame(
      difficulty: widget.difficulty ?? Difficulty.easy,
      random: widget.random,
    );
    _loadBest();
  }

  /// Best moves are kept per size — a 10×10 has nearly three times the
  /// cells of a 6×6, so one number would only record the smallest.
  String get _bestKey => 'game_62_bestscore_${_game.difficulty.name}';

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
    if (_game.isGiven(row, col)) {
      HapticFeedback.lightImpact();
      return;
    }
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
    if (_game.isSolved) return 'Both regions are whole, with no 2×2 block.';

    if (_checkWork) {
      final blocks = _game.squareBlocks.length;
      if (blocks > 0) {
        return '$blocks 2×2 ${blocks == 1 ? "square is" : "squares are"} all '
            'one colour.';
      }

      // Only worth reporting once the board is full: a half-coloured
      // region is split by definition, which is not yet a mistake.
      if (_game.emptyCount == 0) {
        final split = _game.splitColours;
        if (split.isNotEmpty) {
          final names = split
              .map((colour) => colour == kWhite ? 'light' : 'dark')
              .join(' and ');
          return 'The $names ${split.length == 1 ? "region is" : "regions are"} '
              'in more than one piece.';
        }
      }
    }

    final left = _game.emptyCount;
    return '$left ${left == 1 ? "cell" : "cells"} left to colour.';
  }

  @override
  Widget build(BuildContext context) {
    final showMistakes = _checkWork && !_game.isSolved;
    final mistakes = showMistakes ? _game.mistakes : const <(int, int)>{};

    return GameScaffold(
      title: 'Yin-Yang',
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
          tooltip: 'Clear my colours',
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
              mistakes: mistakes,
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

class _Board extends StatelessWidget {
  final YinYangGame game;
  final Set<(int, int)> mistakes;
  final void Function(int row, int col) onCellTap;

  const _Board({
    required this.game,
    required this.mistakes,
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
                                wrong: mistakes.contains((r, c)),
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

/// A single cell.
///
/// Drawn as a disc rather than a filled square, which is how Yin-Yang is
/// usually printed: the grid stays visible underneath and a 2×2 block of
/// one colour is easy to spot.
class _Cell extends StatelessWidget {
  final YinYangGame game;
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

    final colour = game.colourAt(row, col);
    final given = game.isGiven(row, col);

    // Light and dark are named rather than literally white and black, so
    // both read correctly against either theme's background.
    final Color? disc = switch (colour) {
      kWhite => scheme.surfaceContainerLowest,
      kBlack => scheme.onSurface,
      _ => null,
    };

    return Semantics(
      label: 'Row ${row + 1} column ${col + 1}, '
          '${switch (colour) {
        kWhite => 'light',
        kBlack => 'dark',
        _ => 'blank',
      }}'
          '${given ? ", given" : ""}'
          '${wrong ? ", in a 2 by 2 square of one colour" : ""}',
      button: !given,
      excludeSemantics: true,
      onTap: onTap,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          decoration: BoxDecoration(
            color: wrong
                ? GameColors.danger.withValues(alpha: 0.22)
                : surface.cell,
            border: Border.all(
              color: wrong
                  ? GameColors.danger
                  : surface.gridLine.withValues(alpha: 0.55),
              width: wrong ? 2 : 0.5,
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(2),
            child: disc == null
                ? const SizedBox.expand()
                : AnimatedContainer(
                    duration: Motion.instant,
                    curve: Motion.standard,
                    decoration: BoxDecoration(
                      color: disc,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: scheme.onSurface.withValues(alpha: 0.55),
                        width: 1,
                      ),
                      // A given cell carries a ring, so it is
                      // distinguishable from one the player placed
                      // without relying on colour alone.
                      boxShadow: given
                          ? [
                              BoxShadow(
                                color: scheme.primary.withValues(alpha: 0.9),
                                spreadRadius: 1.5,
                              ),
                            ]
                          : null,
                    ),
                  ),
          ),
        ),
      ),
    );
  }
}
