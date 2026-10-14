import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/design/design.dart';
import 'logic.dart';

/// Hidato — link 1 to N through every cell.
///
/// Presentation only; the rules live in [HidatoGame].
class GameScreen extends StatefulWidget {
  /// Injected by tests so a puzzle is generated predictably.
  final Random? random;

  /// Starting difficulty. Tests use this to skip the picker.
  final Difficulty? difficulty;

  /// What counts as touching.
  ///
  /// Numbrix (game 58) is this screen with [Movement.rook], which is why
  /// these last four are parameters rather than constants.
  final Movement movement;

  /// The name in the app bar.
  final String title;

  /// Where best scores are stored, before the size suffix.
  final String bestScoreKeyPrefix;

  /// The how-to-play content.
  final GameRules rules;

  const GameScreen({
    super.key,
    this.random,
    this.difficulty,
    this.movement = Movement.king,
    this.title = 'Hidato',
    this.bestScoreKeyPrefix = 'game_57_bestscore',
    this.rules = _rules,
  });

  @override
  State<GameScreen> createState() => _GameScreenState();
}

const _rules = GameRules(
  objective:
      'Fill the grid with the numbers 1 upwards so each number touches '
      'the next.',
  rules: [
    'Touching includes diagonals, so a number has up to eight neighbours.',
    'Every cell is used exactly once, and every number appears once.',
    'Tap a cell, then a number. Tap the same number again to clear it.',
    'The first and last numbers are always given.',
  ],
  tips: [
    'Work outwards from a given number — its neighbours are the only '
        'places the next number can go.',
    'When two givens are a few apart, count the cells between them: the '
        'gap has to be bridged exactly.',
    'A corner cell has only three neighbours, so the chain usually has '
        'to pass straight through it.',
  ],
);

class _GameScreenState extends State<GameScreen> {
  late HidatoGame _game;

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
    _game = HidatoGame(
      difficulty: widget.difficulty ?? Difficulty.easy,
      movement: widget.movement,
      random: widget.random,
    );
    _loadBest();
  }

  /// Best moves are kept per size — a 7×7 chain is twice the length of a
  /// 5×5, so one number would only record the smallest.
  String get _bestKey =>
      '${widget.bestScoreKeyPrefix}_${_game.difficulty.name}';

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
    if (_game.isBlocked(row, col) || _game.isFixed(row, col)) {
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

  /// The number the player most likely wants next.
  ///
  /// The lowest one not yet on the board, so the pad opens on it rather
  /// than making the player hunt through fifty buttons.
  int get _nextWanted {
    for (var value = 1; value <= _game.highest; value++) {
      if (_game.cellOf(value) == null) return value;
    }
    return _game.highest;
  }

  String get _status {
    if (_game.isSolved) return 'The chain runs all the way through.';

    if (_checkWork) {
      if (_game.duplicates.isNotEmpty) {
        return 'A number is used more than once.';
      }
      final broken = _game.brokenLinks.length;
      if (broken > 0) {
        return '$broken ${broken == 1 ? "number does" : "numbers do"} not '
            'touch the next.';
      }
    }

    if (_selectedRow != null) return 'Choose a number for that cell.';

    final left = _game.emptyCount;
    return '$left ${left == 1 ? "cell" : "cells"} left — next is '
        '$_nextWanted.';
  }

  @override
  Widget build(BuildContext context) {
    final duplicates = _checkWork && !_game.isSolved
        ? _game.duplicates
        : const <(int, int)>{};
    final broken =
        _checkWork && !_game.isSolved ? _game.brokenLinks : const <int>{};

    return GameScaffold(
      title: widget.title,
      rules: widget.rules,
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
              brokenLinks: broken,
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
          _NumberPad(
            highest: _game.highest,
            suggested: _nextWanted,
            placed: {
              for (var value = 1; value <= _game.highest; value++)
                if (_game.cellOf(value) != null) value,
            },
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

/// The number pad.
///
/// A 7×7 Hidato needs 49 buttons, so the pad scrolls and starts at the
/// lowest number still missing rather than at 1.
class _NumberPad extends StatefulWidget {
  final int highest;
  final int suggested;
  final Set<int> placed;
  final bool enabled;
  final ValueChanged<int> onValue;
  final VoidCallback onClear;

  const _NumberPad({
    required this.highest,
    required this.suggested,
    required this.placed,
    required this.enabled,
    required this.onValue,
    required this.onClear,
  });

  @override
  State<_NumberPad> createState() => _NumberPadState();
}

class _NumberPadState extends State<_NumberPad> {
  final _controller = ScrollController();

  static const double _buttonWidth = 44;
  static const double _gap = Insets.xs;

  @override
  void didUpdateWidget(_NumberPad old) {
    super.didUpdateWidget(old);
    if (old.suggested != widget.suggested) _scrollToSuggested();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _scrollToSuggested() {
    if (!_controller.hasClients) return;
    final target = (widget.suggested - 1) * (_buttonWidth + _gap);
    _controller.animateTo(
      target.clamp(0.0, _controller.position.maxScrollExtent),
      duration: Motion.quick,
      curve: Motion.standard,
    );
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 48,
      child: ListView.separated(
        controller: _controller,
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: Insets.md),
        itemCount: widget.highest + 1,
        separatorBuilder: (context, index) => const SizedBox(width: _gap),
        itemBuilder: (context, index) {
          if (index == widget.highest) {
            return Semantics(
              label: 'Clear the cell',
              button: true,
              excludeSemantics: true,
              onTap: widget.enabled ? widget.onClear : null,
              child: SizedBox(
                width: _buttonWidth,
                child: OutlinedButton(
                  onPressed: widget.enabled ? widget.onClear : null,
                  style: OutlinedButton.styleFrom(padding: EdgeInsets.zero),
                  child: const Icon(Icons.backspace_outlined, size: 18),
                ),
              ),
            );
          }

          final value = index + 1;
          final alreadyPlaced = widget.placed.contains(value);

          return Semantics(
            label: 'Number $value'
                '${alreadyPlaced ? ", already placed" : ""}'
                '${value == widget.suggested ? ", next needed" : ""}'
                '${widget.enabled ? "" : ", pick a cell first"}',
            button: true,
            excludeSemantics: true,
            onTap: widget.enabled ? () => widget.onValue(value) : null,
            child: SizedBox(
              width: _buttonWidth,
              child: value == widget.suggested
                  ? FilledButton(
                      onPressed:
                          widget.enabled ? () => widget.onValue(value) : null,
                      style: FilledButton.styleFrom(padding: EdgeInsets.zero),
                      child: Text('$value', style: _style),
                    )
                  : FilledButton.tonal(
                      onPressed:
                          widget.enabled ? () => widget.onValue(value) : null,
                      style: FilledButton.styleFrom(
                        padding: EdgeInsets.zero,
                        foregroundColor: alreadyPlaced
                            ? Theme.of(context)
                                .colorScheme
                                .onSurface
                                .withValues(alpha: 0.38)
                            : null,
                      ),
                      child: Text('$value', style: _style),
                    ),
            ),
          );
        },
      ),
    );
  }

  static const TextStyle _style =
      TextStyle(fontSize: 16, fontWeight: FontWeight.w700);
}

class _Board extends StatelessWidget {
  final HidatoGame game;
  final int? selectedRow;
  final int? selectedCol;
  final Set<(int, int)> duplicates;
  final Set<int> brokenLinks;
  final void Function(int row, int col) onCellTap;

  const _Board({
    required this.game,
    required this.selectedRow,
    required this.selectedCol,
    required this.duplicates,
    required this.brokenLinks,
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
                                selected:
                                    selectedRow == r && selectedCol == c,
                                duplicated: duplicates.contains((r, c)),
                                brokenLink: brokenLinks
                                    .contains(game.valueAt(r, c)),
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
  final HidatoGame game;
  final int row;
  final int col;
  final bool selected;
  final bool duplicated;
  final bool brokenLink;
  final VoidCallback onTap;

  const _Cell({
    required this.game,
    required this.row,
    required this.col,
    required this.selected,
    required this.duplicated,
    required this.brokenLink,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final surface = GameSurface.of(context);
    final scheme = Theme.of(context).colorScheme;

    if (game.isBlocked(row, col)) {
      // Outside the puzzle. Drawn as a gap rather than a cell, so the
      // playable shape reads clearly.
      return const Padding(
        padding: EdgeInsets.all(1),
        child: SizedBox.expand(),
      );
    }

    final value = game.valueAt(row, col);
    final fixed = game.isFixed(row, col);
    final wrong = duplicated || brokenLink;

    final Color background;
    if (wrong) {
      background = GameColors.danger.withValues(alpha: 0.28);
    } else if (selected) {
      background = GameColors.warning.withValues(alpha: 0.30);
    } else if (fixed) {
      background = surface.gridLine.withValues(alpha: 0.40);
    } else {
      background = surface.cell;
    }

    return Semantics(
      label: 'Row ${row + 1} column ${col + 1}, '
          '${value == kEmpty ? "empty" : "number $value"}'
          '${fixed ? ", given" : ""}'
          '${selected ? ", selected" : ""}'
          '${duplicated ? ", repeated" : ""}'
          '${brokenLink ? ", does not touch the next" : ""}',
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
                color: wrong
                    ? GameColors.danger
                    : selected
                        ? GameColors.warning
                        : surface.gridLine.withValues(alpha: 0.6),
                width: wrong || selected ? 2 : 1,
              ),
            ),
            child: Center(
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Padding(
                  padding: const EdgeInsets.all(2),
                  child: Text(
                    value == kEmpty ? '' : '$value',
                    style: TextStyle(
                      fontWeight: fixed ? FontWeight.w800 : FontWeight.w500,
                      fontSize: 18,
                      color: wrong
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
