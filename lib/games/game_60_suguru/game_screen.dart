import 'dart:math';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/design/design.dart';
import 'logic.dart';

/// Suguru — fill each region of K cells with 1 to K.
///
/// Presentation only; the rules live in [SuguruGame].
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
  objective: l.g60Objective,
  rules: [l.g60Rule1, l.g60Rule2, l.g57Rule3, l.g60Rule4],
  tips: [l.g60Tip1, l.g60Tip2, l.g60Tip3],
);

class _GameScreenState extends State<GameScreen> {
  late SuguruGame _game;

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
    _game = SuguruGame(
      difficulty: widget.difficulty ?? Difficulty.easy,
      random: widget.random,
    );
    _loadBest();
  }

  /// Best moves are kept per size — a 7×7 has twice the cells of a 5×5,
  /// so one number would only ever record the smallest grid.
  String get _bestKey => 'game_60_bestscore_${_game.difficulty.name}';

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
      GameFeel.tap();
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
      GameFeel.tick();
    });
  }

  void _enterValue(int value) {
    final row = _selectedRow;
    final col = _selectedCol;
    if (row == null || col == null) return;

    setState(() {
      if (!_game.toggleValue(row, col, value)) return;
      GameFeel.tick();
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
      GameFeel.success();
      _recordIfSolved();
    });
  }

  void _recordIfSolved() {
    if (!_game.isSolved || _recorded) return;
    _recorded = true;
    _selectedRow = null;
    _selectedCol = null;
    GameFeel.success();

    if (_usedHint) return;
    if (_best < 0 || _game.moves < _best) {
      _best = _game.moves;
      _saveBest(_best);
    }
  }

  /// The largest number any region on this board holds.
  ///
  /// The pad is sized to this, with buttons above the selected cell's own
  /// region size disabled rather than hidden, so it does not reflow on
  /// every tap.
  int get _padHighest {
    var highest = SuguruGame.minRegionSize;
    for (var region = 0; region < _game.regionCount; region++) {
      highest = max(highest, _game.sizeOfRegion(region));
    }
    return highest;
  }

  /// How many numbers the selected cell may hold, or null if none is
  /// selected.
  int? get _selectedHighest {
    final row = _selectedRow;
    final col = _selectedCol;
    if (row == null || col == null) return null;
    return _game.highestFor(row, col);
  }

  String _status(AppLocalizations l) {
    if (_game.isSolved) return l.g60AllRegions;

    if (_checkWork) {
      final repeats = _game.regionRepeats.length;
      if (repeats > 0) {
        return l.g60RepeatedInRegion;
      }
      final touching = _game.touchingRepeats.length;
      if (touching > 0) {
        return l.g60PairsTouching(touching ~/ 2 + touching % 2);
      }
    }

    final row = _selectedRow;
    if (row != null) {
      final highest = _selectedHighest!;
      return l.g60RegionHolds(highest);
    }

    final left = _game.emptyCount;
    return l.g60CellsLeft(left);
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final showMistakes = _checkWork && !_game.isSolved;
    final mistakes = showMistakes ? _game.mistakes : const <(int, int)>{};

    return GameScaffold(
      title: l.game60Name,
      rules: _rules(l),
      onRestart: _newGame,
      confirmRestart: _game.moves > 0 && !_game.isSolved,
      actions: [
        IconButton(
          icon: Icon(_checkWork ? Icons.visibility : Icons.visibility_off),
          tooltip: _checkWork ? l.commonHideMistakes : l.commonShowMistakes,
          onPressed: () => setState(() => _checkWork = !_checkWork),
        ),
        IconButton(
          icon: const Icon(Icons.restart_alt),
          tooltip: l.commonClearEntries,
          onPressed: _game.moves > 0 ? _reset : null,
        ),
      ],
      statusBar: ScoreBar(
        pills: [
          ScorePill(
            label: l.commonLeft,
            value: '${_game.emptyCount}',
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
            child: _Board(
              game: _game,
              selectedRow: _selectedRow,
              selectedCol: _selectedCol,
              mistakes: mistakes,
              onCellTap: _selectCell,
            ),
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
          _NumberPad(
            highest: _padHighest,
            allowedUpTo: _selectedHighest,
            enabled: _selectedRow != null && !_game.isSolved,
            onValue: _enterValue,
            onClear: _clearSelected,
          ),
          const SizedBox(height: Insets.xs),
          OutlinedButton.icon(
            onPressed: _game.isSolved ? null : _hint,
            icon: const Icon(Icons.lightbulb_outline, size: 18),
            label: Text(
              l.commonRevealCell,
              textDirection: context.languageDirection,
            ),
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

/// The number pad.
///
/// Sized to the largest region on the board. Numbers above the selected
/// cell's own region size are disabled rather than removed, so the pad
/// keeps its shape as the selection moves between regions.
class _NumberPad extends StatelessWidget {
  final int highest;
  final int? allowedUpTo;
  final bool enabled;
  final ValueChanged<int> onValue;
  final VoidCallback onClear;

  const _NumberPad({
    required this.highest,
    required this.allowedUpTo,
    required this.enabled,
    required this.onValue,
    required this.onClear,
  });

  @override
  Widget build(BuildContext context) {
    final limit = allowedUpTo ?? highest;

    return Wrap(
      alignment: WrapAlignment.center,
      spacing: Insets.xs,
      runSpacing: Insets.xs,
      children: [
        for (var value = 1; value <= highest; value++)
          _PadButton(
            label: '$value',
            semanticLabel: value > limit
                ? context.l10n.commonCellState(
                    context.l10n.commonNumberButton(value),
                    context.l10n.g60TooLarge,
                  )
                : context.l10n.commonNumberButton(value),
            onPressed: enabled && value <= limit ? () => onValue(value) : null,
          ),
        _PadButton(
          icon: Icons.backspace_outlined,
          semanticLabel: context.l10n.commonClearCell,
          onPressed: enabled ? onClear : null,
        ),
      ],
    );
  }
}

class _PadButton extends StatelessWidget {
  final String? label;
  final IconData? icon;
  final String semanticLabel;
  final VoidCallback? onPressed;

  const _PadButton({
    this.label,
    this.icon,
    required this.semanticLabel,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: semanticLabel,
      button: true,
      enabled: onPressed != null,
      excludeSemantics: true,
      child: ComicKey(label: label, icon: icon, width: 48, onTap: onPressed),
    );
  }
}

class _Board extends StatelessWidget {
  final SuguruGame game;
  final int? selectedRow;
  final int? selectedCol;
  final Set<(int, int)> mistakes;
  final void Function(int row, int col) onCellTap;

  const _Board({
    required this.game,
    required this.selectedRow,
    required this.selectedCol,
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
                                selected: selectedRow == r && selectedCol == c,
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
/// Region shape carries much of a Suguru's information, so each region
/// gets a tint and the borders between regions are drawn heavier than
/// those inside one.
class _Cell extends StatelessWidget {
  final SuguruGame game;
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

  /// Tints for region fills, cycled by region id.
  ///
  /// Low opacity so the numbers stay legible in either theme, and chosen
  /// to stay distinguishable where several regions meet.
  static const List<Color> _tints = [
    Color(0x403F51B5),
    Color(0x4000897B),
    Color(0x40F4511E),
    Color(0x408E24AA),
    Color(0x4039842A),
    Color(0x40F9A825),
    Color(0x400277BD),
    Color(0x40C2185B),
  ];

  bool _sameRegion(int r, int c) {
    if (r < 0 || r >= game.size || c < 0 || c >= game.size) return false;
    return game.regionAt(r, c) == game.regionAt(row, col);
  }

  @override
  Widget build(BuildContext context) {
    final surface = GameSurface.of(context);
    final ink = ComicInk.of(context);
    final scheme = Theme.of(context).colorScheme;

    final value = game.valueAt(row, col);
    final fixed = game.isFixed(row, col);
    final region = game.regionAt(row, col);

    final Color background;
    if (wrong) {
      background = Color.alphaBlend(
        GameColors.danger.withValues(alpha: 0.28),
        surface.cell,
      );
    } else if (selected) {
      background = surface.highlight;
    } else {
      // Opaque, so the tint reads the same over paper and over navy.
      background = Color.alphaBlend(
        _tints[region % _tints.length],
        surface.cell,
      );
    }

    // Heavy where the region ends, light where it continues.
    BorderSide edge(bool continues) => continues
        ? BorderSide(color: ink.line.withValues(alpha: 0.3), width: 0.75)
        : BorderSide(color: ink.line, width: 2.5);

    final l = context.l10n;
    var label = l.commonCellState(
      l.commonCellState(
        l.commonCellAt(row + 1, col + 1),
        l.g60Region(region + 1, game.sizeOfRegion(region)),
      ),
      value == kEmpty ? l.commonEmpty : l.commonNumberCell(value),
    );
    if (fixed) label = l.commonCellState(label, l.commonGiven);
    if (selected) label = l.commonCellState(label, l.commonSelected);
    if (wrong) label = l.commonCellState(label, l.commonBreaksRule);

    return Semantics(
      label: label,
      button: !fixed,
      selected: selected,
      excludeSemantics: true,
      onTap: onTap,
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: motion(context, Motion.instant),
          curve: Motion.standard,
          decoration: BoxDecoration(
            color: background,
            border: Border(
              top: edge(_sameRegion(row - 1, col)),
              bottom: edge(_sameRegion(row + 1, col)),
              left: edge(_sameRegion(row, col - 1)),
              right: edge(_sameRegion(row, col + 1)),
            ),
          ),
          child: Center(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Padding(
                padding: const EdgeInsets.all(3),
                child: Text(
                  value == kEmpty ? '' : '$value',
                  // Given digits in ink, the player's in comic blue.
                  style: AppTypography.numeric(
                    weight: fixed ? FontWeight.w900 : FontWeight.w800,
                    size: 20,
                    color: wrong
                        ? GameColors.danger
                        : fixed
                        ? scheme.onSurface
                        : GameColors.info,
                  ),
                  textDirection: context.languageDirection,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
