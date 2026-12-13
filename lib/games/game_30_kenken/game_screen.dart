import 'dart:math';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/design/design.dart';
import 'logic.dart';

/// KenKen — a Latin square where every cage hits its arithmetic target.
///
/// Presentation only; the rules live in [KenKenGame].
class GameScreen extends StatefulWidget {
  /// Seeded deal, injected by tests so a board is reproducible.
  final Random? random;

  /// The name in the app bar.
  ///
  /// Calcudoku (game 59) is this screen under another name: the same
  /// puzzle, with the cage operator written before the target rather
  /// than after. These last four are parameters for that reason.
  final String title;

  /// Where best scores are stored.
  final String bestScoreKey;

  /// The how-to-play content.
  final GameRules rules;

  /// How a cage's requirement is written.
  final String Function(Cage cage) cageLabel;

  const GameScreen({
    super.key,
    this.random,
    this.title = 'KenKen',
    this.bestScoreKey = 'game_30_bestscore',
    this.rules = _rules,
    this.cageLabel = kenKenCageLabel,
  });

  @override
  State<GameScreen> createState() => _GameScreenState();
}

/// KenKen writes the target first, then the operator: `12+`.
String kenKenCageLabel(Cage cage) => cage.label;

const _rules = GameRules(
  objective:
      'Fill the grid so every row and column holds each digit once, '
      'and every cage hits its target.',
  rules: [
    'Tap a cell, then tap a digit to place it.',
    'A cage is the group outlined in bold; its label gives the target and '
        'the operator.',
    'Subtraction and division work either way round.',
    'A cage with a bare number simply holds that digit.',
  ],
  tips: [
    'Single-cell cages are free — fill them in first.',
    'A cage of two cells with a large product usually has few options.',
  ],
);

class _GameScreenState extends State<GameScreen> {
  late KenKenGame _game;
  KenKenLevel _level = KenKenLevel.easy;

  /// Boards completed, persisted across sessions.
  int _solvedCount = 0;

  /// Counted once per board, so replaying does not inflate the total.
  bool _counted = false;

  Cell? _selected;

  @override
  void initState() {
    super.initState();
    _game = KenKenGame(level: _level, random: widget.random);
    _selected = (0, 0);
    _loadBest();
  }

  Future<void> _loadBest() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() => _solvedCount = prefs.getInt(widget.bestScoreKey) ?? 0);
  }

  Future<void> _saveBest(int value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(widget.bestScoreKey, value);
  }

  void _newGame([KenKenLevel? level]) {
    setState(() {
      if (level != null && level != _level) {
        _level = level;
        _game = KenKenGame(level: _level, random: widget.random);
      } else {
        _game.newGame();
      }
      _selected = (0, 0);
      _counted = false;
    });
  }

  void _onCellTap(Cell cell) {
    GameFeel.tick();
    setState(() => _selected = cell);
  }

  void _onDigit(int digit) {
    final cell = _selected;
    if (cell == null) return;
    if (!_game.enter(cell, digit)) return;

    GameFeel.tick();
    setState(_recordIfSolved);
  }

  void _onErase() {
    final cell = _selected;
    if (cell == null) return;
    if (!_game.enter(cell, null)) return;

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
    final selected = _selected;
    final cage = selected == null ? null : _game.cageAt(selected);

    return GameScaffold(
      title: widget.title,
      rules: widget.rules,
      onRestart: _newGame,
      confirmRestart: _game.filledCount > 0 && !_game.isSolved,
      actions: [
        PopupMenuButton<KenKenLevel>(
          icon: const Icon(Icons.tune),
          tooltip: 'Board size',
          initialValue: _level,
          onSelected: _newGame,
          itemBuilder: (_) => [
            for (final level in KenKenLevel.values)
              PopupMenuItem(
                value: level,
                child: Text('${level.label} · ${level.size}×${level.size}'),
              ),
          ],
        ),
        IconButton(
          icon: const Icon(Icons.lightbulb_outline),
          tooltip: 'Fill one cell',
          onPressed: _game.isSolved ? null : _onHint,
        ),
      ],
      statusBar: ScoreBar(
        pills: [
          ScorePill(
            label: 'Filled',
            value: '${_game.filledCount}/${_game.cellCount}',
            highlighted: true,
          ),
          ScorePill(label: 'Cages', value: '${_game.cages.length}'),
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
              message: 'Every cage adds up',
              onPlayAgain: _newGame,
              playAgainLabel: 'New Board',
            )
          : null,
      body: Column(
        children: [
          Expanded(
            child: GameBoard(
              innerPadding: const EdgeInsets.all(Insets.sm),
              child: _Grid(
                game: _game,
                selected: _selected,
                onTap: _onCellTap,
                cageLabel: widget.cageLabel,
              ),
            ),
          ),
          if (cage != null) ...[
            const SizedBox(height: Insets.sm),
            Text(
              cage.op == CageOp.given
                  ? 'This cell holds ${cage.target}.'
                  : 'This cage makes ${widget.cageLabel(cage)} from '
                        '${cage.size} cells.',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ],
      ),
      footer: _DigitPad(
        max: _game.size,
        onDigit: _game.isSolved ? null : _onDigit,
        onErase: _game.isSolved ? null : _onErase,
      ),
    );
  }
}

/// The KenKen grid, with heavy borders around each cage.
class _Grid extends StatelessWidget {
  final KenKenGame game;
  final Cell? selected;
  final ValueChanged<Cell> onTap;

  /// How a cage's requirement is written. Calcudoku puts the operator
  /// first, KenKen last.
  final String Function(Cage cage) cageLabel;

  const _Grid({
    required this.game,
    required this.selected,
    required this.onTap,
    required this.cageLabel,
  });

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
                        cageLabel: cageLabel,
                        cell: (row, col),
                        isSelected: selected == (row, col),
                        inSelectedCage:
                            selected != null &&
                            game.cageAt(selected!).cells.contains((row, col)),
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

/// A single cell, drawing its own share of the cage outline.
class _Square extends StatelessWidget {
  final KenKenGame game;
  final Cell cell;
  final bool isSelected;
  final bool inSelectedCage;
  final ValueChanged<Cell> onTap;
  final String Function(Cage cage) cageLabel;

  const _Square({
    required this.game,
    required this.cell,
    required this.isSelected,
    required this.inSelectedCage,
    required this.onTap,
    required this.cageLabel,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final surface = GameSurface.of(context);

    final (row, col) = cell;
    final cage = game.cageAt(cell);
    final entry = game.entryAt(cell);
    final isConflict = game.isConflictAt(cell);
    final cageBroken = game.isCageBroken(cage);

    // A cage is outlined by giving each of its cells a heavy edge wherever
    // its neighbour belongs to a different cage.
    BorderSide side(Cell neighbour) => game.isCageBoundary(cell, neighbour)
        ? BorderSide(color: scheme.onSurface, width: 2)
        : BorderSide(color: surface.gridLine, width: 0.5);

    return Semantics(
      label: _describe(entry: entry, cage: cage, isConflict: isConflict),
      button: true,
      excludeSemantics: true,
      child: GestureDetector(
        onTap: () => onTap(cell),
        child: AnimatedContainer(
          duration: motion(context, Motion.instant),
          decoration: BoxDecoration(
            color: isSelected
                ? scheme.primary.withValues(alpha: 0.3)
                : inSelectedCage
                ? scheme.primary.withValues(alpha: 0.1)
                : surface.cell,
            border: Border(
              top: side((row - 1, col)),
              bottom: side((row + 1, col)),
              left: side((row, col - 1)),
              right: side((row, col + 1)),
            ),
          ),
          child: Stack(
            children: [
              if (game.isCageAnchor(cell))
                Positioned(
                  left: 3,
                  top: 1,
                  child: Text(
                    cageLabel(cage),
                    style: TextStyle(
                      fontSize: 10,
                      height: 1.1,
                      fontWeight: FontWeight.bold,
                      // A finished cage that does not add up is flagged, so
                      // a wrong answer is caught before it spreads.
                      color: cageBroken
                          ? GameColors.danger
                          : scheme.onSurfaceVariant,
                    ),
                  ),
                ),
              // A digit grows in as it is entered.
              Pop(
                trigger: entry,
                child: Center(
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Padding(
                      padding: const EdgeInsets.all(6),
                      child: Text(
                        entry?.toString() ?? '',
                        style: theme.textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: isConflict
                              ? GameColors.danger
                              : scheme.onSurface,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _describe({
    required int? entry,
    required Cage cage,
    required bool isConflict,
  }) {
    final (row, col) = cell;
    final content = entry?.toString() ?? 'empty';
    final anchor = game.isCageAnchor(cell) ? ', cage ${cageLabel(cage)}' : '';

    return 'Row ${row + 1}, column ${col + 1}, $content$anchor'
        '${isConflict ? ', conflict' : ''}';
  }
}

/// The digit pad, sized to the board.
class _DigitPad extends StatelessWidget {
  final int max;
  final ValueChanged<int>? onDigit;
  final VoidCallback? onErase;

  const _DigitPad({
    required this.max,
    required this.onDigit,
    required this.onErase,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        // Digits plus erase, sized from the available width so the pad never
        // overflows on a narrow phone.
        final count = max + 1;
        const spacing = 3.0;
        final width = ((constraints.maxWidth - spacing * count) / count).clamp(
          20.0,
          46.0,
        );

        return Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            for (var digit = 1; digit <= max; digit++)
              _PadKey(
                label: '$digit',
                width: width,
                onTap: onDigit == null ? null : () => onDigit!(digit),
              ),
            _PadKey(
              label: '⌫',
              width: width,
              onTap: onErase,
              semanticLabel: 'Erase',
            ),
          ],
        );
      },
    );
  }
}

/// One pad key.
class _PadKey extends StatelessWidget {
  final String label;
  final double width;
  final VoidCallback? onTap;
  final String? semanticLabel;

  const _PadKey({
    required this.label,
    required this.width,
    required this.onTap,
    this.semanticLabel,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Semantics(
      label: semanticLabel ?? 'Digit $label',
      button: true,
      enabled: onTap != null,
      excludeSemantics: true,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 1.5),
        child: SizedBox(
          width: width,
          height: 46,
          child: Material(
            color: theme.colorScheme.surfaceContainerHighest,
            borderRadius: BorderRadius.circular(Corners.sm),
            child: InkWell(
              onTap: onTap,
              borderRadius: BorderRadius.circular(Corners.sm),
              child: Center(
                child: Text(
                  label,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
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
