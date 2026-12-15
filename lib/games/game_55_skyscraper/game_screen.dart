import 'dart:math';

import 'package:flutter/material.dart';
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

GameRules _rules(AppLocalizations l) => GameRules(
  objective: l.g55Objective,
  rules: [l.g55Rule1, l.g55Rule2, l.g55Rule3, l.g55Rule4],
  tips: [l.g55Tip1, l.g55Tip2, l.g55Tip3],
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

  void _enterHeight(int height) {
    final row = _selectedRow;
    final col = _selectedCol;
    if (row == null || col == null) return;

    setState(() {
      if (!_game.toggleHeight(row, col, height)) return;
      GameFeel.tick();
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

  String _status(AppLocalizations l) {
    if (_game.isSolved) return l.g55AllClues;

    if (_checkWork) {
      final repeats = _game.duplicates.length;
      if (repeats > 0) {
        return l.g55HeightRepeated;
      }
      final broken = _game.brokenClues.length;
      if (broken > 0) {
        return l.g55LinesWrong(broken);
      }
    }

    if (_selectedRow != null) return l.g55ChooseHeight;

    final left = _game.emptyCount;
    return l.commonCellsLeftToFill(left);
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final duplicates = _checkWork && !_game.isSolved
        ? _game.duplicates
        : const <(int, int)>{};
    final broken = _checkWork && !_game.isSolved
        ? _game.brokenClues
        : const <(Edge, int)>{};

    return GameScaffold(
      title: l.game55Name,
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
            _status(l),
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium,
            textDirection: context.languageDirection,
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
                label: enabled
                    ? context.l10n.g55HeightButton(height)
                    : context.l10n.commonCellState(
                        context.l10n.g55HeightButton(height),
                        context.l10n.commonPickCellFirst,
                      ),
                button: true,
                excludeSemantics: true,
                onTap: enabled ? () => onHeight(height) : null,
                child: ComicKey(
                  label: '$height',
                  width: 44,
                  onTap: enabled ? () => onHeight(height) : null,
                ),
              ),
            ),
          Semantics(
            label: context.l10n.commonClearCell,
            button: true,
            excludeSemantics: true,
            onTap: enabled ? onClear : null,
            child: ComicKey(
              icon: Icons.backspace_outlined,
              width: 44,
              onTap: enabled ? onClear : null,
            ),
          ),
        ],
      ),
    );
  }
}

class _Board extends StatelessWidget {
  String _clueLabel(AppLocalizations l, Edge edge, int index, bool wrong) {
    final clue = game.clueAt(edge, index);
    final seen = game.visibleFrom(edge, index);
    final label = switch (edge) {
      Edge.top => l.g55ClueTop(index + 1, clue, seen),
      Edge.bottom => l.g55ClueBottom(index + 1, clue, seen),
      Edge.left => l.g55ClueLeft(index + 1, clue, seen),
      Edge.right => l.g55ClueRight(index + 1, clue, seen),
    };
    return wrong ? l.commonCellState(label, l.g55NoMatch) : label;
  }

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
              label: _clueLabel(context.l10n, edge, index, wrong),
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
                      textDirection: context.languageDirection,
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
    final ink = ComicInk.of(context);
    final scheme = Theme.of(context).colorScheme;

    final value = game.valueAt(row, col);
    final fixed = game.isFixed(row, col);

    final Color background;
    if (duplicated) {
      background = Color.alphaBlend(
        GameColors.danger.withValues(alpha: 0.28),
        surface.cell,
      );
    } else if (selected) {
      background = surface.highlight;
    } else if (fixed) {
      background = Color.alphaBlend(
        ink.line.withValues(alpha: 0.12),
        surface.cell,
      );
    } else {
      background = surface.cell;
    }

    final l = context.l10n;
    var label = l.commonCellState(
      l.commonCellAt(row + 1, col + 1),
      value == kEmpty ? l.commonEmpty : l.g55HeightCell(value),
    );
    if (fixed) label = l.commonCellState(label, l.commonGiven);
    if (selected) label = l.commonCellState(label, l.commonSelected);
    if (duplicated) label = l.commonCellState(label, l.commonRepeated);

    return Semantics(
      label: label,
      button: !fixed,
      selected: selected,
      excludeSemantics: true,
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.all(1),
        child: GestureDetector(
          onTap: onTap,
          child: AnimatedContainer(
            duration: motion(context, Motion.instant),
            curve: Motion.standard,
            decoration: BoxDecoration(
              color: background,
              borderRadius: Corners.smAll,
              border: Border.all(
                color: duplicated
                    ? GameColors.danger
                    : selected
                    ? ink.line
                    : ink.line,
                width: duplicated || selected ? 2.5 : 1.5,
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
                      color: duplicated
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
      ),
    );
  }
}
