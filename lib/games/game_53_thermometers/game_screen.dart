import 'dart:math';

import 'package:flutter/material.dart';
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

GameRules _rules(AppLocalizations l) => GameRules(
  objective: l.g53Objective,
  rules: [l.g53Rule1, l.g53Rule2, l.g53Rule3, l.g53Rule4],
  tips: [l.g53Tip1, l.g53Tip2, l.g53Tip3],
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
        GameFeel.tap();
        return;
      }
      GameFeel.tick();
      _recordIfSolved();
    });
  }

  void _hint() {
    setState(() {
      if (_game.revealThermometer() == null) return;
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

  String _status(AppLocalizations l) {
    if (_game.isSolved) return l.g53AllMatch;

    final over = _game.overfilledRows.length + _game.overfilledColumns.length;
    if (over > 0) {
      return l.g53TooMuch(over);
    }

    final wrong = _game.wrongRows.length + _game.wrongColumns.length;
    return l.g53NotMatching(wrong);
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return GameScaffold(
      title: l.game53Name,
      rules: _rules(l),
      onRestart: _newGame,
      confirmRestart: _game.moves > 0 && !_game.isSolved,
      actions: [
        IconButton(
          icon: const Icon(Icons.restart_alt),
          tooltip: l.g53DrainAll,
          onPressed: _game.moves > 0 ? _reset : null,
        ),
      ],
      statusBar: ScoreBar(
        pills: [
          ScorePill(
            label: l.g53LinesLeft,
            value: '${_game.wrongRows.length + _game.wrongColumns.length}',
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
            child: _Board(game: _game, onCellTap: _onCellTap),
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
          OutlinedButton.icon(
            onPressed: _game.isSolved ? null : _hint,
            icon: const Icon(Icons.lightbulb_outline, size: 18),
            label: Text(l.g53FillOne, textDirection: context.languageDirection),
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
                              context.l10n.g53ColumnClue(
                                c + 1,
                                game.colClues[c],
                                game.filledInColumn(c),
                              ),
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
                              context.l10n.g53RowClue(
                                r + 1,
                                game.rowClues[r],
                                game.filledInRow(r),
                              ),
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
    final ink = ComicInk.of(context);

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
    final horizontal =
        tube.length > 1 && tube.cells[0].row == tube.cells[1].row;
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

    final l = context.l10n;
    final label = l.commonCellState(
      l.commonCellState(
        l.commonCellAt(row + 1, col + 1),
        '${l.g53Thermometer(owner + 1)} '
        '${isBulb
            ? l.g53Bulb
            : isTip
            ? l.g53Tip
            : l.g53Middle}',
      ),
      filled ? l.g53Filled : l.commonEmpty,
    );

    return Semantics(
      label: label,
      button: true,
      excludeSemantics: true,
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.all(1.5),
        child: GestureDetector(
          onTap: onTap,
          child: AnimatedContainer(
            duration: motion(context, Motion.instant),
            curve: Motion.standard,
            decoration: BoxDecoration(
              color: filled ? GameColors.danger : surface.cell,
              borderRadius: radius,
              border: Border.all(color: ink.line, width: 2),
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
                              ? ink.onDark
                              : ink.line.withValues(alpha: 0.3),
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
