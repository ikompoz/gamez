import 'dart:math';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/design/design.dart';
import 'logic.dart';

/// Magic Square — arrange the numbers so every line sums the same.
///
/// Presentation only; the rules live in [MagicSquareGame].
class GameScreen extends StatefulWidget {
  /// Seeded deal, injected by tests so a board is reproducible.
  final Random? random;

  const GameScreen({super.key, this.random});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

GameRules _rules(AppLocalizations l) => GameRules(
  objective: l.g32Objective,
  rules: [l.g32Rule1, l.g32Rule2, l.g32Rule3, l.g32Rule4],
  tips: [l.g32Tip1, l.g32Tip2],
);

class _GameScreenState extends State<GameScreen> {
  static const _bestScoreKey = 'game_32_bestscore';

  late MagicSquareGame _game;
  MagicLevel _level = MagicLevel.three;

  /// Boards completed, persisted across sessions.
  int _solvedCount = 0;

  /// Counted once per board, so replaying does not inflate the total.
  bool _counted = false;

  int? _selected;

  @override
  void initState() {
    super.initState();
    _game = MagicSquareGame(level: _level, random: widget.random);
    _selectFirstEmpty();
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

  /// Puts the cursor somewhere useful so the number pad is live on open.
  void _selectFirstEmpty() {
    for (var i = 0; i < _game.cellCount; i++) {
      if (!_game.isGiven(i)) {
        _selected = i;
        return;
      }
    }
    _selected = null;
  }

  void _newGame([MagicLevel? level]) {
    setState(() {
      if (level != null && level != _level) {
        _level = level;
        _game = MagicSquareGame(level: _level, random: widget.random);
      } else {
        _game.newGame();
      }
      _selectFirstEmpty();
      _counted = false;
    });
  }

  void _onCellTap(int index) {
    if (_game.isGiven(index)) return;

    GameFeel.tick();
    setState(() => _selected = index);
  }

  void _onNumber(int value) {
    final index = _selected;
    if (index == null) return;
    if (!_game.place(index, value)) return;

    GameFeel.tick();
    setState(_recordIfSolved);
  }

  void _onErase() {
    final index = _selected;
    if (index == null) return;
    if (!_game.place(index, null)) return;

    GameFeel.tick();
    setState(() {});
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

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return GameScaffold(
      title: l.game32Name,
      rules: _rules(l),
      onRestart: _newGame,
      confirmRestart:
          _game.placedCount > _game.givens.length && !_game.isSolved,
      actions: [
        PopupMenuButton<MagicLevel>(
          icon: const Icon(Icons.tune),
          tooltip: l.commonBoardSize,
          initialValue: _level,
          onSelected: _newGame,
          itemBuilder: (_) => [
            for (final level in MagicLevel.values)
              PopupMenuItem(
                value: level,
                child: Text(
                  l.g32LevelOption(level.size, level.size, level.magicConstant),
                  textDirection: context.languageDirection,
                ),
              ),
          ],
        ),
        IconButton(
          icon: const Icon(Icons.lightbulb_outline),
          tooltip: l.g32FillOne,
          onPressed: _game.isSolved ? null : _onHint,
        ),
      ],
      statusBar: ScoreBar(
        pills: [
          ScorePill(
            label: l.commonPlaced,
            value: '${_game.placedCount}/${_game.cellCount}',
            highlighted: true,
          ),
          ScorePill(
            label: l.g32Lines,
            value: '${_game.satisfiedLines}/${_game.lineCount}',
          ),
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
              message: l.g32Won(_game.magicConstant),
              onPlayAgain: _newGame,
              playAgainLabel: l.commonNewBoard,
            )
          : null,
      body: Column(
        children: [
          Expanded(
            child: GameBoard(
              innerPadding: const EdgeInsets.all(Insets.sm),
              child: _Grid(game: _game, selected: _selected, onTap: _onCellTap),
            ),
          ),
          const SizedBox(height: Insets.sm),
          Text(
            l.g32MustSum(_game.magicConstant),
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodySmall,
            textDirection: context.languageDirection,
          ),
        ],
      ),
      footer: _NumberPad(
        game: _game,
        onNumber: _game.isSolved ? null : _onNumber,
        onErase: _game.isSolved ? null : _onErase,
      ),
    );
  }
}

/// The grid of squares.
class _Grid extends StatelessWidget {
  final MagicSquareGame game;
  final int? selected;
  final ValueChanged<int> onTap;

  const _Grid({
    required this.game,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final n = game.size;

    return AspectRatio(
      aspectRatio: 1,
      child: Column(
        children: [
          for (var row = 0; row < n; row++)
            Expanded(
              child: Row(
                children: [
                  for (var col = 0; col < n; col++)
                    Expanded(
                      child: _Square(
                        game: game,
                        index: row * n + col,
                        row: row,
                        col: col,
                        isSelected: selected == row * n + col,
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

/// A single square.
class _Square extends StatelessWidget {
  final MagicSquareGame game;
  final int index;
  final int row;
  final int col;
  final bool isSelected;
  final ValueChanged<int> onTap;

  const _Square({
    required this.game,
    required this.index,
    required this.row,
    required this.col,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final surface = GameSurface.of(context);

    final value = game.valueAt(index);
    final given = game.isGiven(index);

    // A square shows red when any line through it is full and wrong, which
    // is the earliest point a mistake can be proved.
    final broken =
        game.isLineBroken(game.rowAt(row)) ||
        game.isLineBroken(game.columnAt(col)) ||
        (row == col && game.isLineBroken(game.mainDiagonal)) ||
        (row + col == game.size - 1 && game.isLineBroken(game.antiDiagonal));

    return Semantics(
      label: _describe(
        context.l10n,
        value: value,
        given: given,
        broken: broken,
      ),
      button: !given,
      excludeSemantics: true,
      child: GestureDetector(
        onTap: () => onTap(index),
        child: Padding(
          padding: const EdgeInsets.all(2),
          child: AnimatedContainer(
            duration: motion(context, Motion.quick),
            curve: Motion.standard,
            decoration: BoxDecoration(
              color: given
                  ? surface.board
                  : isSelected
                  ? context.look.colors.accent
                  : surface.cell,
              borderRadius: BorderRadius.circular(Corners.md),
              border: Border.all(
                color: broken
                    ? GameColors.danger
                    : isSelected
                    ? ComicInk.of(context).line
                    : surface.gridLine,
                width: broken || isSelected ? 3 : 0.75,
              ),
            ),
            child: Center(
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Padding(
                  padding: const EdgeInsets.all(6),
                  child: Text(
                    value?.toString() ?? '',
                    style: theme.textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      // Given numbers read quieter than the player's own.
                      color: isSelected
                          ? GameColors.ink
                          : given
                          ? scheme.onSurfaceVariant
                          : scheme.onSurface,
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

  String _describe(
    AppLocalizations l, {
    required int? value,
    required bool given,
    required bool broken,
  }) {
    return [
      l.commonCellAt(row + 1, col + 1),
      value?.toString() ?? l.commonEmpty,
      if (given) l.g32Given,
      if (broken) l.g32LineWrong,
    ].join(', ');
  }
}

/// The pad of numbers still to place, plus erase.
class _NumberPad extends StatelessWidget {
  final MagicSquareGame game;
  final ValueChanged<int>? onNumber;
  final VoidCallback? onErase;

  const _NumberPad({
    required this.game,
    required this.onNumber,
    required this.onErase,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final placed = game.grid.whereType<int>().toSet();

    return Wrap(
      alignment: WrapAlignment.center,
      spacing: Insets.xs,
      runSpacing: Insets.xs,
      children: [
        for (var value = 1; value <= game.cellCount; value++)
          _PadKey(
            label: '$value',
            // A number already on the board is still tappable — it moves —
            // but it reads as placed.
            used: placed.contains(value),
            onTap: onNumber == null ? null : () => onNumber!(value),
            theme: theme,
          ),
        _PadKey(
          label: '⌫',
          used: false,
          onTap: onErase,
          semanticLabel: context.l10n.commonErase,
          theme: theme,
        ),
      ],
    );
  }
}

/// One pad key.
class _PadKey extends StatelessWidget {
  final String label;
  final bool used;
  final VoidCallback? onTap;
  final String? semanticLabel;
  final ThemeData theme;

  const _PadKey({
    required this.label,
    required this.used,
    required this.onTap,
    required this.theme,
    this.semanticLabel,
  });

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label:
          semanticLabel ??
          (used
              ? context.l10n.commonCellState(
                  context.l10n.g32Number(label),
                  context.l10n.g32PlacedState,
                )
              : context.l10n.g32Number(label)),
      button: true,
      enabled: onTap != null,
      excludeSemantics: true,
      child: // A number already placed is still a key, but a pale, faded one.
      ComicKey(
        label: label,
        icon: label == '⌫' ? Icons.backspace_outlined : null,
        width: 38,
        height: 40,
        fontSize: 15,
        fill: used ? theme.colorScheme.surfaceContainerHighest : null,
        foreground: used ? theme.colorScheme.onSurfaceVariant : null,
        onTap: onTap,
      ),
    );
  }
}
