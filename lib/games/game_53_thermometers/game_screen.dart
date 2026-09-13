import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/design/design.dart';
import 'logic.dart';

/// Thermometers — fill each tube from its bulb to match the clues.
///
/// Presentation only; the rules live in [ThermometersGame].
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
      'Fill every thermometer so the number beside each row and column '
      'matches how many of its cells hold mercury.',
  rules: [
    'Mercury rises from the round bulb end and never leaves a gap.',
    'Tap a cell to fill up to it; tap it again to drain back below it.',
    'A thermometer may be left empty, filled to the top, or anywhere '
        'between.',
    'Every cell on the board belongs to exactly one thermometer.',
  ],
  tips: [
    'A row whose clue equals its width must be completely full, which '
        'fixes the bottom of every thermometer crossing it.',
    'A clue of zero empties every bulb in that line — and a bulb that '
        'cannot fill means nothing above it can either.',
    'Work from the bulbs: mercury has to reach a cell before anything '
        'past it can fill.',
  ],
);

class _GameScreenState extends State<GameScreen> {
  late ThermometersGame _game;

  /// Fewest moves used to solve at this size. -1 means none yet.
  int _best = -1;
  bool _recorded = false;
  bool _usedHint = false;

  @override
  void initState() {
    super.initState();
    _game = ThermometersGame(
      difficulty: widget.difficulty ?? Difficulty.easy,
      random: widget.random,
    );
    _loadBest();
  }

  /// Best moves are kept per size — an 8×8 board has twice the tubes of a
  /// 5×5, so one number would only ever record the smallest grid.
  String get _bestKey => 'game_53_bestscore_${_game.difficulty.name}';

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
      if (!_game.tapCell(row, col)) {
        HapticFeedback.lightImpact();
        return;
      }
      HapticFeedback.selectionClick();
      _recordIfSolved();
    });
  }

  void _hint() {
    setState(() {
      if (_game.revealThermometer() == null) return;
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
    if (_game.isSolved) return 'Every row and column matches.';

    final over = _game.overfilledRows.length + _game.overfilledColumns.length;
    if (over > 0) {
      return '$over ${over == 1 ? "line has" : "lines have"} too much '
          'mercury.';
    }

    final wrong = _game.wrongRows.length + _game.wrongColumns.length;
    return '$wrong ${wrong == 1 ? "line does" : "lines do"} not match yet.';
  }

  @override
  Widget build(BuildContext context) {
    return GameScaffold(
      title: 'Thermometers',
      rules: _rules,
      onRestart: _newGame,
      confirmRestart: _game.moves > 0 && !_game.isSolved,
      actions: [
        IconButton(
          icon: const Icon(Icons.restart_alt),
          tooltip: 'Drain every thermometer',
          onPressed: _game.moves > 0 ? _reset : null,
        ),
      ],
      statusBar: ScoreBar(
        pills: [
          ScorePill(
            label: 'Lines left',
            value: '${_game.wrongRows.length + _game.wrongColumns.length}',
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
          Expanded(child: _Board(game: _game, onCellTap: _onCellTap)),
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
            label: const Text('Fill one thermometer'),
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
  final ThermometersGame game;
  final void Function(int row, int col) onCellTap;

  const _Board({required this.game, required this.onCellTap});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return GameBoard(
      innerPadding: const EdgeInsets.all(Insets.sm),
      child: LayoutBuilder(
        builder: (context, constraints) {
          // One extra track each way for the clue numbers.
          final tracks = game.size + 1;
          final side = min(constraints.maxWidth, constraints.maxHeight);
          final step = side / tracks;

          Widget clue(int value, bool satisfied, bool over, String label) {
            return Semantics(
              label: label,
              excludeSemantics: true,
              child: Center(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Padding(
                    padding: const EdgeInsets.all(2),
                    child: Text(
                      '$value',
                      style: TextStyle(
                        fontWeight: FontWeight.w800,
                        fontSize: 18,
                        color: over
                            ? GameColors.danger
                            : satisfied
                                ? GameColors.success
                                : scheme.onSurface,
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
                  // Column clues across the top.
                  SizedBox(
                    height: step,
                    child: Row(
                      children: [
                        SizedBox(width: step),
                        for (var c = 0; c < game.size; c++)
                          SizedBox(
                            width: step,
                            child: clue(
                              game.colClues[c],
                              !game.wrongColumns.contains(c),
                              game.overfilledColumns.contains(c),
                              'Column ${c + 1} needs ${game.colClues[c]}, '
                                  'has ${game.filledInColumn(c)}',
                            ),
                          ),
                      ],
                    ),
                  ),
                  for (var r = 0; r < game.size; r++)
                    SizedBox(
                      height: step,
                      child: Row(
                        children: [
                          SizedBox(
                            width: step,
                            child: clue(
                              game.rowClues[r],
                              !game.wrongRows.contains(r),
                              game.overfilledRows.contains(r),
                              'Row ${r + 1} needs ${game.rowClues[r]}, '
                                  'has ${game.filledInRow(r)}',
                            ),
                          ),
                          for (var c = 0; c < game.size; c++)
                            SizedBox(
                              width: step,
                              child: _Cell(
                                game: game,
                                row: r,
                                col: c,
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
  final ThermometersGame game;
  final int row;
  final int col;
  final VoidCallback onTap;

  const _Cell({
    required this.game,
    required this.row,
    required this.col,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final surface = GameSurface.of(context);
    final scheme = Theme.of(context).colorScheme;

    final owner = game.ownerAt(row, col);
    if (owner < 0) {
      return const SizedBox.shrink();
    }

    final tube = game.thermometers[owner];
    final index = tube.cells.indexWhere(
      (cell) => cell.row == row && cell.col == col,
    );
    final isBulb = index == 0;
    final isTip = index == tube.length - 1;
    final filled = game.isFilled(row, col);

    // The tube's outline: rounded where it starts and ends, square where
    // it continues, so the shape reads as one vessel rather than cells.
    final horizontal = tube.length > 1 &&
        tube.cells[0].row == tube.cells[1].row;
    const round = Radius.circular(999);
    const square = Radius.circular(2);

    // Round the two ends of the tube and square the joins, so a run of
    // cells reads as one vessel. The bulb is the rounder end either way;
    // which physical side that is depends on which way the tube was laid.
    final BorderRadius radius;
    if (tube.length == 1) {
      radius = const BorderRadius.all(round);
    } else if (horizontal) {
      final bulbOnLeft = tube.bulb.col < tube.tip.col;
      radius = BorderRadius.horizontal(
        left: (bulbOnLeft ? isBulb : isTip) ? round : square,
        right: (bulbOnLeft ? isTip : isBulb) ? round : square,
      );
    } else {
      final bulbOnTop = tube.bulb.row < tube.tip.row;
      radius = BorderRadius.vertical(
        top: (bulbOnTop ? isBulb : isTip) ? round : square,
        bottom: (bulbOnTop ? isTip : isBulb) ? round : square,
      );
    }

    return Semantics(
      label: 'Row ${row + 1} column ${col + 1}, '
          'thermometer ${owner + 1} '
          '${isBulb ? "bulb" : isTip ? "tip" : "middle"}, '
          '${filled ? "filled" : "empty"}',
      button: true,
      excludeSemantics: true,
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.all(1.5),
        child: GestureDetector(
          onTap: onTap,
          child: AnimatedContainer(
            duration: Motion.instant,
            curve: Motion.standard,
            decoration: BoxDecoration(
              color: filled
                  ? GameColors.danger.withValues(alpha: 0.85)
                  : surface.cell,
              borderRadius: radius,
              border: Border.all(
                color: scheme.onSurface.withValues(alpha: 0.55),
                width: 1.5,
              ),
            ),
            child: isBulb
                ? Center(
                    child: FractionallySizedBox(
                      widthFactor: 0.42,
                      heightFactor: 0.42,
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: filled
                              ? Colors.white.withValues(alpha: 0.75)
                              : scheme.onSurface.withValues(alpha: 0.28),
                        ),
                      ),
                    ),
                  )
                : null,
          ),
        ),
      ),
    );
  }
}
