import 'dart:math';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/design/design.dart';
import 'logic.dart';

/// Mochikoro — shade numbered rectangles with the water left whole.
///
/// Presentation only; the rules live in [MochikoroGame].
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
      'Shade a rectangle around each number, as large as the '
      'number says, leaving the unshaded water in one piece.',
  rules: [
    'Every shaded block is a rectangle holding exactly one number, and '
        'its area equals that number.',
    'Two shaded rectangles never touch, not even at a corner.',
    'The unshaded cells must all join up, edge to edge.',
    'No 2×2 block may be entirely unshaded.',
    'Tap a cell to cycle it: blank, water, shaded, blank.',
  ],
  tips: [
    'A 1 is its own rectangle, so every cell around it is water.',
    'The no-2×2 rule is the one that does the work: any 2×2 of water '
        'means a rectangle has to reach into it.',
    'A number near an edge has fewer shapes available — a 6 one cell '
        'from the side can only be 2×3.',
  ],
);

class _GameScreenState extends State<GameScreen> {
  late MochikoroGame _game;

  /// Fewest moves used to solve at this size. -1 means none yet.
  int _best = -1;
  bool _recorded = false;
  bool _usedHint = false;

  /// Whether mistakes should be marked.
  bool _checkWork = true;

  @override
  void initState() {
    super.initState();
    _game = MochikoroGame(
      difficulty: widget.difficulty ?? Difficulty.easy,
      random: widget.random,
    );
    _loadBest();
  }

  /// Best moves are kept per size — a 10×10 has nearly three times the
  /// cells of a 6×6, so one number would only record the smallest.
  String get _bestKey => 'game_66_bestscore_${_game.difficulty.name}';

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
    if (_game.isClue(row, col)) {
      GameFeel.tap();
      return;
    }
    setState(() {
      if (_game.cycle(row, col)) GameFeel.tick();
      _recordIfSolved();
    });
  }

  void _hint() {
    setState(() {
      if (_game.revealCell() == null) return;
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
    if (_game.isSolved) {
      return 'Every rectangle fits and the water is whole.';
    }

    if (_checkWork) {
      final squares = _game.seaSquares.length;
      if (squares > 0) {
        return '$squares 2×2 ${squares == 1 ? "block is" : "blocks are"} '
            'all water.';
      }

      // Island shape and size are only worth reporting once the board is
      // full: a half-marked rectangle is the wrong shape by definition.
      if (_game.undecidedCount == 0) {
        final faults = _game.islandFaults;
        if (faults['notRectangle']!.isNotEmpty) {
          return 'A shaded block is not a rectangle.';
        }
        if (faults['wrongNumber']!.isNotEmpty) {
          return 'A shaded block does not match its number.';
        }
        if (faults['cornerTouch']!.isNotEmpty) {
          return 'Two shaded blocks meet at a corner.';
        }
        if (!_game.seaIsConnected) {
          return 'The water is in more than one piece.';
        }
      }
    }

    final left = _game.undecidedCount;
    if (left == 0) return 'Every cell is decided — check the rectangles.';
    return '$left ${left == 1 ? "cell" : "cells"} left to decide.';
  }

  @override
  Widget build(BuildContext context) {
    final showMistakes = _checkWork && !_game.isSolved;
    final mistakes = showMistakes ? _game.mistakes : const <(int, int)>{};

    return GameScaffold(
      title: 'Mochikoro',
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
          tooltip: 'Clear my marks',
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
            child: _Board(game: _game, mistakes: mistakes, onCellTap: _tapCell),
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
  final MochikoroGame game;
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
/// Shaded cells keep the border between them only where they belong to
/// different rectangles, so a rectangle reads as one block.
class _Cell extends StatelessWidget {
  final MochikoroGame game;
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
    final clue = game.clueAt(row, col);
    final isClue = clue != kNoClue;

    final ink = ComicInk.of(context);

    // Islands in comic blue, so they never read as the red of a mistake.
    final Color background;
    if (wrong) {
      background = Color.alphaBlend(
        GameColors.danger.withValues(alpha: 0.30),
        surface.cell,
      );
    } else if (state == kIsland) {
      background = Color.alphaBlend(
        GameColors.info.withValues(alpha: isClue ? 0.42 : 0.3),
        surface.cell,
      );
    } else if (state == kSea) {
      background = surface.cell;
    } else {
      background = surface.cell.withValues(alpha: 0.45);
    }

    return Semantics(
      label:
          'Row ${row + 1} column ${col + 1}, '
          '${switch (state) {
            kIsland => 'shaded',
            kSea => 'water',
            _ => 'blank',
          }}'
          '${isClue ? ", numbered $clue" : ""}'
          '${wrong ? ", breaks a rule" : ""}',
      button: !isClue,
      excludeSemantics: true,
      onTap: onTap,
      child: GestureDetector(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(0.5),
          child: AnimatedContainer(
            duration: motion(context, Motion.instant),
            curve: Motion.standard,
            decoration: BoxDecoration(
              color: background,
              border: Border.all(
                color: wrong
                    ? GameColors.danger
                    : state == kIsland
                    ? ink.line
                    : surface.gridLine.withValues(alpha: 0.55),
                width: wrong ? 2.5 : (state == kIsland ? 2 : 0.5),
              ),
              borderRadius: state == kIsland ? Corners.smAll : null,
            ),
            child: Center(
              child: isClue
                  ? FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Padding(
                        padding: const EdgeInsets.all(2),
                        child: Text(
                          '$clue',
                          style: AppTypography.numeric(
                            size: 18,
                            weight: FontWeight.w900,
                            color: wrong ? GameColors.danger : scheme.onSurface,
                          ),
                        ),
                      ),
                    )
                  // A cell marked water carries a dot, so it reads as a
                  // decision rather than an untouched cell.
                  : state == kSea
                  ? Container(
                      width: 4,
                      height: 4,
                      decoration: BoxDecoration(
                        color: scheme.onSurface.withValues(alpha: 0.32),
                        shape: BoxShape.circle,
                      ),
                    )
                  : const SizedBox.expand(),
            ),
          ),
        ),
      ),
    );
  }
}
