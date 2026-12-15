import 'dart:math';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/design/design.dart';
import 'logic.dart';

/// Star Battle — two stars in every row, column and region.
///
/// Presentation only; the rules live in [StarBattleGame].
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
  objective: l.g52Objective,
  rules: [l.g52Rule1, l.g52Rule2, l.g52Rule3, l.g52Rule4],
  tips: [l.g52Tip1, l.g52Tip2, l.g52Tip3],
);

class _GameScreenState extends State<GameScreen> {
  late StarBattleGame _game;

  /// Fewest moves used to solve at this size. -1 means none yet.
  int _best = -1;
  bool _recorded = false;
  bool _usedHint = false;

  @override
  void initState() {
    super.initState();
    _game = StarBattleGame(
      difficulty: widget.difficulty ?? Difficulty.easy,
      random: widget.random,
    );
    _loadBest();
  }

  /// Best moves are kept per size — a 9×9 board needs four more stars than
  /// an 8×8, so one number would only ever record the smaller grid.
  String get _bestKey => 'game_52_bestscore_${_game.difficulty.name}';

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
      _game.cycleCell(row, col);
      GameFeel.tick();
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

  String _status(AppLocalizations l) {
    if (_game.isSolved) return l.g52AllStars;

    final wrong = _game.conflicts().length;
    if (wrong > 0) {
      return l.g52StarsBreaking(wrong);
    }

    final left = _game.totalStars - _game.starCount;
    if (left <= 0) return l.g52AllPlacedWrong;
    return l.g52StarsLeft(left);
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final conflicts = _game.isSolved ? const <(int, int)>{} : _game.conflicts();

    return GameScaffold(
      title: l.game52Name,
      rules: _rules(l),
      onRestart: _newGame,
      confirmRestart: _game.moves > 0 && !_game.isSolved,
      actions: [
        IconButton(
          icon: const Icon(Icons.restart_alt),
          tooltip: l.commonClearMarks,
          onPressed: _game.moves > 0 ? _reset : null,
        ),
      ],
      statusBar: ScoreBar(
        pills: [
          ScorePill(
            label: l.g52Stars,
            value: '${_game.starCount}/${_game.totalStars}',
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
                  : l.g52Summary(
                      _game.difficulty.starsPerLine,
                      _game.difficulty.size,
                    ),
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
            _status(l),
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium,
            textDirection: context.languageDirection,
          ),
          const SizedBox(height: Insets.sm),
          OutlinedButton.icon(
            onPressed: _game.isSolved ? null : _hint,
            icon: const Icon(Icons.lightbulb_outline, size: 18),
            label: Text(
              l.g52RevealStar,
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
                '${difficulty.size}×${difficulty.size}',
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
  final StarBattleGame game;
  final Set<(int, int)> conflicts;
  final void Function(int row, int col) onCellTap;

  const _Board({
    required this.game,
    required this.conflicts,
    required this.onCellTap,
  });

  /// One tint per region. Regions are what the player reasons about, so
  /// they need to be distinguishable at a glance, not merely outlined.
  static const List<Color> regionTints = [
    Color(0xFFEF9A9A),
    Color(0xFFA5D6A7),
    Color(0xFF90CAF9),
    Color(0xFFFFF59D),
    Color(0xFFCE93D8),
    Color(0xFFFFAB91),
    Color(0xFF80CBC4),
    Color(0xFFF48FB1),
    Color(0xFFB0BEC5),
    Color(0xFFFFCC80),
  ];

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
  final StarBattleGame game;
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

  /// Whether the cell across this edge belongs to another region.
  bool _isBorder(int dRow, int dCol) {
    final r = row + dRow;
    final c = col + dCol;
    if (r < 0 || r >= game.size || c < 0 || c >= game.size) return true;
    return game.regionAt(r, c) != game.regionAt(row, col);
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final region = game.regionAt(row, col);
    final mark = game.markAt(row, col);

    final tint = _Board.regionTints[region % _Board.regionTints.length];
    final isDark = Theme.of(context).brightness == Brightness.dark;

    // Region borders are drawn thick and the shared edges thin, so the
    // shapes read without a separate outline pass.
    final edge = BorderSide(
      color: scheme.onSurface.withValues(alpha: 0.9),
      width: 2,
    );
    final inner = BorderSide(
      color: scheme.onSurface.withValues(alpha: 0.18),
      width: 0.5,
    );

    final l = context.l10n;
    var label = l.commonCellState(
      l.commonCellState(
        l.commonCellAt(row + 1, col + 1),
        l.g52Region(region + 1),
      ),
      switch (mark) {
        CellMark.star => l.g52Star,
        CellMark.excluded => l.g52RuledOut,
        CellMark.empty => l.commonEmpty,
      },
    );
    if (conflicted) label = l.commonCellState(label, l.commonBreaksRule);

    return Semantics(
      label: label,
      button: true,
      excludeSemantics: true,
      onTap: onTap,
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: motion(context, Motion.instant),
          curve: Motion.standard,
          decoration: BoxDecoration(
            color: conflicted
                ? GameColors.danger.withValues(alpha: 0.55)
                : tint.withValues(alpha: isDark ? 0.35 : 0.55),
            border: Border(
              top: _isBorder(-1, 0) ? edge : inner,
              bottom: _isBorder(1, 0) ? edge : inner,
              left: _isBorder(0, -1) ? edge : inner,
              right: _isBorder(0, 1) ? edge : inner,
            ),
          ),
          child: Center(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Padding(
                padding: const EdgeInsets.all(3),
                child: switch (mark) {
                  CellMark.star => Icon(
                    Icons.star_rounded,
                    size: 28,
                    color: conflicted
                        ? Colors.white
                        : (isDark ? Colors.white : Colors.black87),
                  ),
                  CellMark.excluded => Icon(
                    Icons.close_rounded,
                    size: 18,
                    color: scheme.onSurface.withValues(alpha: 0.45),
                  ),
                  CellMark.empty => const SizedBox(width: 20, height: 20),
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}
