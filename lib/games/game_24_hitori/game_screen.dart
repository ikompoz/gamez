import 'dart:math';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/design/design.dart';
import 'logic.dart';

/// Hitori — shade the repeats until every row and column is clean.
///
/// Presentation only; the rules live in [HitoriGame].
class GameScreen extends StatefulWidget {
  /// Seeded deal, injected by tests so a board is reproducible.
  final Random? random;

  const GameScreen({super.key, this.random});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

GameRules _rules(AppLocalizations l) => GameRules(
  objective: l.g24Objective,
  rules: [l.g24Rule1, l.g24Rule2, l.g24Rule3, l.g24Rule4],
  tips: [l.g24Tip1, l.g24Tip2],
);

class _GameScreenState extends State<GameScreen> {
  static const _bestScoreKey = 'game_24_bestscore';

  late HitoriGame _game;
  HitoriLevel _level = HitoriLevel.easy;

  /// Boards completed, persisted across sessions.
  int _solvedCount = 0;

  /// Counted once per board, so replaying does not inflate the total.
  bool _counted = false;

  @override
  void initState() {
    super.initState();
    _game = HitoriGame(level: _level, random: widget.random);
    _loadBest();
  }

  Future<void> _loadBest() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() => _solvedCount = prefs.getInt(_bestScoreKey) ?? 0);
  }

  Future<void> _saveBest(int value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_bestScoreKey, value);
  }

  void _newGame([HitoriLevel? level]) {
    setState(() {
      if (level != null && level != _level) {
        _level = level;
        _game = HitoriGame(level: _level, random: widget.random);
      } else {
        _game.newGame();
      }
      _counted = false;
    });
  }

  void _onTap(Cell cell) {
    if (!_game.cycle(cell)) return;

    GameFeel.tick();
    setState(_recordIfSolved);
  }

  void _onHint() {
    if (!_game.applyHint()) return;

    GameFeel.tap();
    setState(_recordIfSolved);
  }

  void _recordIfSolved() {
    if (!_game.isSolved || _counted) return;

    _counted = true;
    GameFeel.success();
    _solvedCount++;
    _saveBest(_solvedCount);
  }

  /// A short description of what is still wrong, or null when nothing is.
  String? _problem(AppLocalizations l) {
    final violations = _game.violations();
    if (violations.isEmpty) return null;

    if (violations.contains(HitoriViolation.duplicate)) {
      return l.g24Repeats;
    }
    if (violations.contains(HitoriViolation.adjacentShaded)) {
      return l.g24Touching;
    }
    if (violations.contains(HitoriViolation.pointlessShading)) {
      return l.g24NotRepeat;
    }
    return l.g24Split;
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final theme = Theme.of(context);

    return GameScaffold(
      title: l.game24Name,
      rules: _rules(l),
      onRestart: _newGame,
      confirmRestart: _game.shadedCells.isNotEmpty && !_game.isSolved,
      actions: [
        PopupMenuButton<HitoriLevel>(
          icon: const Icon(Icons.tune),
          tooltip: l.commonBoardSize,
          initialValue: _level,
          onSelected: _newGame,
          itemBuilder: (_) => [
            for (final level in HitoriLevel.values)
              PopupMenuItem(
                value: level,
                child: Text(
                  l.commonLevelWithSize(
                    levelName(l, level),
                    level.size,
                    level.size,
                  ),
                  textDirection: context.languageDirection,
                ),
              ),
          ],
        ),
        IconButton(
          icon: const Icon(Icons.lightbulb_outline),
          tooltip: l.g24ShadeOne,
          onPressed: _game.isSolved ? null : _onHint,
        ),
      ],
      statusBar: ScoreBar(
        pills: [
          ScorePill(
            label: l.g24Shaded,
            value: '${_game.shadedCells.length}',
            highlighted: true,
          ),
          ScorePill(label: l.commonNeeded, value: '${_game.requiredShadings}'),
          ScorePill(
            label: l.commonSolved,
            value: '$_solvedCount',
            icon: Icons.emoji_events,
          ),
        ],
      ),
      banner: _game.isSolved
          ? WinBanner(
              outcome: GameOutcome.won,
              message: l.g24Won,
              onPlayAgain: _newGame,
              playAgainLabel: l.commonNewBoard,
            )
          : null,
      body: GameBoard(
        innerPadding: const EdgeInsets.all(Insets.sm),
        child: _Grid(game: _game, onTap: _onTap),
      ),
      footer: Text(
        _problem(l) ?? l.g24Hint,
        textAlign: TextAlign.center,
        style: theme.textTheme.bodySmall,
        textDirection: context.languageDirection,
      ),
    );
  }
}

/// The number grid.
class _Grid extends StatelessWidget {
  final HitoriGame game;
  final ValueChanged<Cell> onTap;

  const _Grid({required this.game, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 1,
      child: Column(
        children: [
          for (var row = 0; row < game.size; row++)
            Expanded(
              child: Row(
                children: [
                  for (var col = 0; col < game.size; col++)
                    Expanded(
                      child: _Square(
                        game: game,
                        cell: (row, col),
                        onTap: onTap,
                      ),
                    ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

/// A single numbered square.
class _Square extends StatelessWidget {
  final HitoriGame game;
  final Cell cell;
  final ValueChanged<Cell> onTap;

  const _Square({required this.game, required this.cell, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final surface = GameSurface.of(context);

    final mark = game.markAt(cell);
    final isShaded = mark == CellMark.shaded;
    final isCircled = mark == CellMark.circled;
    final isConflict = game.isConflictAt(cell);

    return Semantics(
      label: _describe(context.l10n, mark: mark, isConflict: isConflict),
      button: true,
      excludeSemantics: true,
      child: GestureDetector(
        onTap: () => onTap(cell),
        child: Padding(
          padding: const EdgeInsets.all(1),
          child: AnimatedContainer(
            duration: motion(context, Motion.quick),
            curve: Motion.standard,
            decoration: BoxDecoration(
              // Shaded squares are solid ink.
              color: isShaded ? surface.block : surface.cell,
              borderRadius: BorderRadius.circular(Corners.sm),
              border: Border.all(
                // A conflict is outlined rather than filled, so the number
                // underneath stays readable while the player works it out.
                color: isConflict && !isShaded
                    ? GameColors.danger
                    : surface.gridLine,
                width: isConflict && !isShaded ? 3 : 0.75,
              ),
            ),
            child: Center(
              child: Stack(
                alignment: Alignment.center,
                children: [
                  if (isCircled)
                    FractionallySizedBox(
                      widthFactor: 0.86,
                      heightFactor: 0.86,
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: GameColors.success,
                            width: 3,
                          ),
                        ),
                      ),
                    ),
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Padding(
                      padding: const EdgeInsets.all(4),
                      child: Text(
                        '${game.valueAt(cell)}',
                        style: AppTypography.numeric(
                          size: 18,
                          weight: FontWeight.w900,
                          // A shaded number stays faintly visible, which is
                          // how printed Hitori prints them.
                          color: isShaded
                              ? surface.onBlock.withValues(alpha: 0.45)
                              : scheme.onSurface,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  String _describe(
    AppLocalizations l, {
    required CellMark mark,
    required bool isConflict,
  }) {
    final (row, col) = cell;
    return l.commonCellState(
      l.commonCellAt(row + 1, col + 1),
      [
        '${game.valueAt(cell)}',
        if (mark == CellMark.shaded) l.g24ShadedState,
        if (mark == CellMark.circled) l.g24CircledState,
        if (isConflict) l.commonConflict,
      ].join(', '),
    );
  }
}
