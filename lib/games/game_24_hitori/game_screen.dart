import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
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

const _rules = GameRules(
  objective: 'Shade squares so no number repeats in any row or column.',
  rules: [
    'Tap once to shade a square, again to circle it, again to clear it.',
    'Two shaded squares may never share an edge.',
    'All unshaded squares must stay connected as one region.',
    'Only a repeated number is ever worth shading.',
  ],
  tips: [
    'Three of the same number in a line means the middle one stays.',
    'Circling is a note to yourself — use it for squares you have proved '
        'must remain.',
  ],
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

    HapticFeedback.selectionClick();
    setState(_recordIfSolved);
  }

  void _onHint() {
    if (!_game.applyHint()) return;

    HapticFeedback.lightImpact();
    setState(_recordIfSolved);
  }

  void _recordIfSolved() {
    if (!_game.isSolved || _counted) return;

    _counted = true;
    HapticFeedback.mediumImpact();
    _solvedCount++;
    _saveBest(_solvedCount);
  }

  /// A short description of what is still wrong, or null when nothing is.
  String? get _problem {
    final violations = _game.violations();
    if (violations.isEmpty) return null;

    if (violations.contains(HitoriViolation.duplicate)) {
      return 'A number still repeats in a row or column.';
    }
    if (violations.contains(HitoriViolation.adjacentShaded)) {
      return 'Two shaded squares are touching.';
    }
    if (violations.contains(HitoriViolation.pointlessShading)) {
      return 'A shaded square was not a repeat.';
    }
    return 'The unshaded squares are split into separate regions.';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return GameScaffold(
      title: 'Hitori',
      rules: _rules,
      onRestart: _newGame,
      confirmRestart: _game.shadedCells.isNotEmpty && !_game.isSolved,
      actions: [
        PopupMenuButton<HitoriLevel>(
          icon: const Icon(Icons.tune),
          tooltip: 'Board size',
          initialValue: _level,
          onSelected: _newGame,
          itemBuilder: (_) => [
            for (final level in HitoriLevel.values)
              PopupMenuItem(
                value: level,
                child: Text('${level.label} · ${level.size}×${level.size}'),
              ),
          ],
        ),
        IconButton(
          icon: const Icon(Icons.lightbulb_outline),
          tooltip: 'Shade one square',
          onPressed: _game.isSolved ? null : _onHint,
        ),
      ],
      statusBar: ScoreBar(
        pills: [
          ScorePill(
            label: 'Shaded',
            value: '${_game.shadedCells.length}',
            highlighted: true,
          ),
          ScorePill(label: 'Needed', value: '${_game.requiredShadings}'),
          ScorePill(
            label: 'Solved',
            value: '$_solvedCount',
            icon: Icons.emoji_events,
          ),
        ],
      ),
      banner: _game.isSolved
          ? WinBanner(
              outcome: GameOutcome.won,
              message: 'Every row and column is clean',
              onPlayAgain: _newGame,
              playAgainLabel: 'New Board',
            )
          : null,
      body: GameBoard(
        innerPadding: const EdgeInsets.all(Insets.sm),
        child: _Grid(game: _game, onTap: _onTap),
      ),
      footer: Text(
        _problem ?? 'Tap a square to shade it.',
        textAlign: TextAlign.center,
        style: theme.textTheme.bodySmall,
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

  const _Square({
    required this.game,
    required this.cell,
    required this.onTap,
  });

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
      label: _describe(mark: mark, isConflict: isConflict),
      button: true,
      excludeSemantics: true,
      child: GestureDetector(
        onTap: () => onTap(cell),
        child: Padding(
          padding: const EdgeInsets.all(1),
          child: AnimatedContainer(
            duration: Motion.quick,
            curve: Motion.standard,
            decoration: BoxDecoration(
              color: isShaded
                  ? scheme.onSurface.withValues(alpha: 0.82)
                  : surface.cell,
              borderRadius: BorderRadius.circular(Corners.sm),
              border: Border.all(
                // A conflict is outlined rather than filled, so the number
                // underneath stays readable while the player works it out.
                color: isConflict && !isShaded
                    ? GameColors.danger
                    : surface.gridLine,
                width: isConflict && !isShaded ? 2 : 0.5,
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
                            width: 2,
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
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                          // A shaded number stays faintly visible, which is
                          // how printed Hitori prints them.
                          color: isShaded
                              ? scheme.surface.withValues(alpha: 0.45)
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

  String _describe({required CellMark mark, required bool isConflict}) {
    final (row, col) = cell;
    final state = switch (mark) {
      CellMark.none => '',
      CellMark.shaded => ', shaded',
      CellMark.circled => ', circled',
    };

    return 'Row ${row + 1}, column ${col + 1}, ${game.valueAt(cell)}'
        '$state${isConflict ? ', conflict' : ''}';
  }
}
