import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/design/design.dart';
import 'logic.dart';

/// Dominosa — find the hidden set of dominoes.
///
/// Presentation only; the rules live in [DominosaGame].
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
      'A complete set of dominoes is laid out face up, but the '
      'lines between them are missing. Pair up neighbouring cells to '
      'find every domino.',
  rules: [
    'Each domino covers two cells that share an edge.',
    'Every domino in the set appears exactly once, so no two pairs may '
        'read the same.',
    'Every cell belongs to exactly one domino.',
    'Tap one cell then a neighbour to pair them; tap a paired cell twice '
        'to break it.',
  ],
  tips: [
    'Start with a pair of numbers that appears only once on the whole '
        'grid — that domino has only one possible home.',
    'The tally below shows which dominoes you still owe. A number that '
        'appears in few places is worth looking at.',
    'A cell in a corner has only two neighbours, so it is often settled '
        'early.',
  ],
);

class _GameScreenState extends State<GameScreen> {
  late DominosaGame _game;

  /// The cell waiting for a partner.
  (int, int)? _selected;

  /// Fewest moves used to solve at this level. -1 means none yet.
  int _best = -1;
  bool _recorded = false;
  bool _usedHint = false;

  /// Whether mistakes should be marked.
  bool _checkWork = true;

  @override
  void initState() {
    super.initState();
    _game = DominosaGame(
      difficulty: widget.difficulty ?? Difficulty.easy,
      random: widget.random,
    );
    _loadBest();
  }

  /// Best moves are kept per level — a 0–5 set is twice the work of a
  /// 0–3 one, so a single number would only record the smallest.
  String get _bestKey => 'game_63_bestscore_${_game.difficulty.name}';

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
      _selected = null;
      _recorded = false;
      _usedHint = false;
    });
  }

  void _setDifficulty(Difficulty value) {
    if (value == _game.difficulty) return;
    setState(() {
      _game.setDifficulty(value);
      _selected = null;
      _recorded = false;
      _usedHint = false;
      _best = -1;
    });
    _loadBest();
  }

  void _reset() {
    setState(() {
      _game.reset();
      _selected = null;
      _recorded = false;
      _usedHint = false;
    });
  }

  void _tapCell(int row, int col) {
    setState(() {
      final selected = _selected;

      if (selected == null) {
        // Always a selection, even on a paired cell. Breaking the pair
        // here instead made pairing-over unreachable: the logic allows
        // repairing one cell of an existing domino in a single move, but
        // the first tap would dismantle the very domino being reached
        // from. Tapping the same cell twice breaks it instead, which
        // costs one extra tap and keeps both gestures available.
        _selected = (row, col);
        HapticFeedback.selectionClick();
        return;
      }

      if (selected == (row, col)) {
        // A second tap on the selected cell: break its pair if it has
        // one, otherwise just cancel.
        if (_game.pairAt(row, col) != kUnpaired) {
          _game.unpair(row, col);
          HapticFeedback.selectionClick();
        }
        _selected = null;
        return;
      }

      if (_game.pair(selected.$1, selected.$2, row, col)) {
        _selected = null;
        HapticFeedback.selectionClick();
        _recordIfSolved();
        return;
      }

      // Not a neighbour: treat it as choosing a different cell rather
      // than as an error, which is what a player means by it.
      _selected = (row, col);
      HapticFeedback.lightImpact();
    });
  }

  void _hint() {
    setState(() {
      if (_game.revealDomino() == null) return;
      _usedHint = true;
      _selected = null;
      HapticFeedback.mediumImpact();
      _recordIfSolved();
    });
  }

  void _recordIfSolved() {
    if (!_game.isSolved || _recorded) return;
    _recorded = true;
    _selected = null;
    HapticFeedback.mediumImpact();

    if (_usedHint) return;
    if (_best < 0 || _game.moves < _best) {
      _best = _game.moves;
      _saveBest(_best);
    }
  }

  String get _status {
    if (_game.isSolved) return 'Every domino is accounted for.';

    if (_checkWork) {
      final duplicates = _game.duplicateDominoes;
      if (duplicates.isNotEmpty) {
        final names = duplicates.take(2).map((d) => '$d').join(' and ');
        return 'You have used $names more than once.';
      }
    }

    if (_selected != null) return 'Now tap a neighbouring cell.';

    final left = _game.remainingDominoes.length;
    return '$left ${left == 1 ? "domino" : "dominoes"} still to find.';
  }

  @override
  Widget build(BuildContext context) {
    final showMistakes = _checkWork && !_game.isSolved;
    final mistakes = showMistakes ? _game.mistakes : const <(int, int)>{};

    return GameScaffold(
      title: 'Dominosa',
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
          tooltip: 'Clear my pairings',
          onPressed: _game.moves > 0 ? _reset : null,
        ),
      ],
      statusBar: ScoreBar(
        pills: [
          ScorePill(
            label: 'Left',
            value: '${_game.remainingDominoes.length}',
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
                  : 'The ${_game.difficulty.summary} set',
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
              selected: _selected,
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
          const SizedBox(height: Insets.sm),
          _SetTally(game: _game),
          const SizedBox(height: Insets.xs),
          OutlinedButton.icon(
            onPressed: _game.isSolved ? null : _hint,
            icon: const Icon(Icons.lightbulb_outline, size: 18),
            label: const Text('Reveal a domino'),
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

/// Which dominoes of the set are still owed.
///
/// Dominosa is bookkeeping as much as deduction — the player has to know
/// what is left — and the old screen showed none of it.
class _SetTally extends StatelessWidget {
  final DominosaGame game;

  const _SetTally({required this.game});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final remaining = game.remainingDominoes.toSet();

    return SizedBox(
      height: 30,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: Insets.md),
        children: [
          for (final domino in game.fullSet)
            Semantics(
              label:
                  'Domino ${domino.low} ${domino.high}'
                  '${remaining.contains(domino) ? ", still to find" : ", found"}',
              excludeSemantics: true,
              child: Padding(
                padding: const EdgeInsets.only(right: Insets.xs),
                child: Container(
                  width: 34,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: remaining.contains(domino)
                        ? scheme.surfaceContainerHighest
                        : scheme.primary.withValues(alpha: 0.18),
                    borderRadius: Corners.smAll,
                    border: Border.all(
                      color: scheme.outline.withValues(alpha: 0.35),
                      width: 0.5,
                    ),
                  ),
                  child: Text(
                    '${domino.low}${domino.high}',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: remaining.contains(domino)
                          ? scheme.onSurface
                          : scheme.onSurface.withValues(alpha: 0.40),
                      decoration: remaining.contains(domino)
                          ? null
                          : TextDecoration.lineThrough,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _Board extends StatelessWidget {
  final DominosaGame game;
  final (int, int)? selected;
  final Set<(int, int)> mistakes;
  final void Function(int row, int col) onCellTap;

  const _Board({
    required this.game,
    required this.selected,
    required this.mistakes,
    required this.onCellTap,
  });

  @override
  Widget build(BuildContext context) {
    return GameBoard(
      innerPadding: const EdgeInsets.all(Insets.xs),
      child: LayoutBuilder(
        builder: (context, constraints) {
          // The grid is not square, so fit it by whichever axis binds.
          final cell = min(
            constraints.maxWidth / game.cols,
            constraints.maxHeight / game.rows,
          );

          return Center(
            child: SizedBox(
              width: cell * game.cols,
              height: cell * game.rows,
              child: Column(
                children: [
                  for (var r = 0; r < game.rows; r++)
                    Expanded(
                      child: Row(
                        children: [
                          for (var c = 0; c < game.cols; c++)
                            Expanded(
                              child: _Cell(
                                game: game,
                                row: r,
                                col: c,
                                selected: selected == (r, c),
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
/// A placed domino is shown by removing the border between its two cells
/// and keeping a heavy border around the outside, which is how a domino
/// reads on paper.
class _Cell extends StatelessWidget {
  final DominosaGame game;
  final int row;
  final int col;
  final bool selected;
  final bool wrong;
  final VoidCallback onTap;

  const _Cell({
    required this.game,
    required this.row,
    required this.col,
    required this.selected,
    required this.wrong,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final surface = GameSurface.of(context);
    final scheme = Theme.of(context).colorScheme;

    final id = game.pairAt(row, col);
    final paired = id != kUnpaired;
    final partner = game.partnerOf(row, col);

    /// Whether the cell on this side is this cell's domino partner.
    bool joined(int dr, int dc) =>
        partner != null && partner == (row + dr, col + dc);

    final Color background;
    if (wrong) {
      background = GameColors.danger.withValues(alpha: 0.26);
    } else if (selected) {
      background = GameColors.warning.withValues(alpha: 0.32);
    } else if (paired) {
      background = scheme.primary.withValues(alpha: 0.12);
    } else {
      background = surface.cell;
    }

    final Color edgeColour = wrong
        ? GameColors.danger
        : selected
        ? GameColors.warning
        : paired
        ? scheme.primary
        : surface.gridLine.withValues(alpha: 0.5);

    BorderSide edge(int dr, int dc) {
      if (joined(dr, dc)) {
        // Inside a domino: no line, so the two cells read as one tile.
        return BorderSide.none;
      }
      return BorderSide(
        color: edgeColour,
        width: paired || selected || wrong ? 2 : 0.5,
      );
    }

    return Semantics(
      label:
          'Row ${row + 1} column ${col + 1}, number '
          '${game.pipAt(row, col)}'
          '${paired ? ", paired" : ", unpaired"}'
          '${selected ? ", selected" : ""}'
          '${wrong ? ", duplicate domino" : ""}',
      button: true,
      selected: selected,
      excludeSemantics: true,
      onTap: onTap,
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: Motion.instant,
          curve: Motion.standard,
          decoration: BoxDecoration(
            color: background,
            border: Border(
              top: edge(-1, 0),
              bottom: edge(1, 0),
              left: edge(0, -1),
              right: edge(0, 1),
            ),
          ),
          child: Center(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Padding(
                padding: const EdgeInsets.all(3),
                child: Text(
                  '${game.pipAt(row, col)}',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: wrong ? GameColors.danger : scheme.onSurface,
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
