import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/design/design.dart';
import 'logic.dart';
import 'puzzles.dart';

/// Mini Crossword — a 5×5 grid with across and down clues.
///
/// Presentation only; the rules live in [CrosswordGame].
class GameScreen extends StatefulWidget {
  /// Which puzzle to open on. Injected by tests; defaults to the first.
  final int puzzleIndex;

  const GameScreen({super.key, this.puzzleIndex = 0});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

const _rules = GameRules(
  objective: 'Fill every white square so the across and down answers fit '
      'their clues.',
  rules: [
    'Tap a square to select it; tap it again to switch across/down.',
    'Type with the keyboard below.',
    'The highlighted clue is the one you are answering.',
    'Check marks any wrong letters in red.',
  ],
  tips: [
    'Start with the answers you are sure of; the crossings do the rest.',
    'A crossing letter you trust rules out most of the alternatives.',
  ],
);

class _GameScreenState extends State<GameScreen> {
  static const _bestScoreKey = 'game_21_bestscore';

  late CrosswordGame _game;
  late int _index;

  /// Puzzles completed, persisted across sessions.
  int _solvedCount = 0;

  /// True once this puzzle has been counted, so replaying it does not
  /// inflate the total.
  bool _counted = false;

  @override
  void initState() {
    super.initState();
    _index = widget.puzzleIndex;
    _game = CrosswordGame.atIndex(_index);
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

  void _restart() {
    setState(() {
      _game.clear();
      _counted = false;
    });
  }

  void _openPuzzle(int index) {
    setState(() {
      _index = index;
      _game = CrosswordGame.atIndex(index);
      _counted = false;
    });
  }

  void _nextPuzzle() => _openPuzzle((_index + 1) % kCrosswordPuzzles.length);

  void _onCellTap(Cell cell) {
    if (!_game.moveTo(cell)) return;
    HapticFeedback.selectionClick();
    setState(() {});
  }

  void _onKey(String letter) {
    if (!_game.enter(letter)) return;
    setState(_recordIfSolved);
  }

  void _onDelete() {
    if (!_game.delete()) return;
    HapticFeedback.selectionClick();
    setState(() {});
  }

  void _onCheck() {
    HapticFeedback.lightImpact();
    setState(_game.check);
  }

  void _onReveal() {
    if (!_game.revealSlot()) return;
    HapticFeedback.lightImpact();
    setState(_recordIfSolved);
  }

  /// Counts a completed puzzle exactly once.
  void _recordIfSolved() {
    if (!_game.isSolved || _counted) return;

    _counted = true;
    HapticFeedback.mediumImpact();
    _solvedCount++;
    _saveBest(_solvedCount);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return GameScaffold(
      title: 'Mini Crossword',
      rules: _rules,
      onRestart: _restart,
      confirmRestart: _game.filledCount > 0 && !_game.isSolved,
      actions: [
        PopupMenuButton<int>(
          icon: const Icon(Icons.list),
          tooltip: 'Choose puzzle',
          initialValue: _index,
          onSelected: _openPuzzle,
          itemBuilder: (_) => [
            for (var i = 0; i < kCrosswordPuzzles.length; i++)
              PopupMenuItem(
                value: i,
                child: Text('${i + 1}. ${kCrosswordPuzzles[i].name}'),
              ),
          ],
        ),
        IconButton(
          icon: const Icon(Icons.spellcheck),
          tooltip: 'Check letters',
          onPressed: _game.filledCount == 0 ? null : _onCheck,
        ),
        IconButton(
          icon: const Icon(Icons.lightbulb_outline),
          tooltip: 'Reveal this answer',
          onPressed: _game.isSolved ? null : _onReveal,
        ),
      ],
      statusBar: ScoreBar(
        pills: [
          ScorePill(
            label: 'Filled',
            value: '${_game.filledCount}/${_game.openCount}',
            highlighted: true,
          ),
          ScorePill(
            label: 'Puzzle',
            value: '${_index + 1}/${kCrosswordPuzzles.length}',
          ),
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
              message: '"${_game.puzzle.name}" complete',
              onPlayAgain: _nextPuzzle,
              playAgainLabel: 'Next Puzzle',
            )
          : null,
      body: Column(
        children: [
          Expanded(
            child: GameBoard(
              innerPadding: const EdgeInsets.all(Insets.xs),
              child: _Grid(game: _game, onTap: _onCellTap),
            ),
          ),
          const SizedBox(height: Insets.sm),
          _ClueBar(slot: _game.currentSlot, theme: theme),
        ],
      ),
      footer: _Keyboard(
        onKey: _game.isSolved ? null : _onKey,
        onDelete: _game.isSolved ? null : _onDelete,
      ),
    );
  }
}

/// The clue for the slot the cursor is in.
class _ClueBar extends StatelessWidget {
  final Slot? slot;
  final ThemeData theme;

  const _ClueBar({required this.slot, required this.theme});

  @override
  Widget build(BuildContext context) {
    if (slot == null) return const SizedBox.shrink();

    final label = slot!.direction == Direction.across ? 'Across' : 'Down';

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        horizontal: Insets.md,
        vertical: Insets.sm,
      ),
      decoration: BoxDecoration(
        color: theme.colorScheme.primaryContainer,
        borderRadius: BorderRadius.circular(Corners.md),
      ),
      child: Text(
        '${slot!.number} $label — ${slot!.clue}',
        textAlign: TextAlign.center,
        style: theme.textTheme.bodyMedium?.copyWith(
          color: theme.colorScheme.onPrimaryContainer,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

/// The 5×5 grid.
class _Grid extends StatelessWidget {
  final CrosswordGame game;
  final ValueChanged<Cell> onTap;

  const _Grid({required this.game, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final slot = game.currentSlot;
    final highlighted = slot?.cells.toSet() ?? const <Cell>{};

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
                      child: _GridCell(
                        game: game,
                        cell: (row, col),
                        isCursor: game.cursor == (row, col),
                        isInSlot: highlighted.contains((row, col)),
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
class _GridCell extends StatelessWidget {
  final CrosswordGame game;
  final Cell cell;
  final bool isCursor;
  final bool isInSlot;
  final ValueChanged<Cell> onTap;

  const _GridCell({
    required this.game,
    required this.cell,
    required this.isCursor,
    required this.isInSlot,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final surface = GameSurface.of(context);

    if (game.isBlack(cell)) {
      return Semantics(
        label: 'Row ${cell.$1 + 1}, column ${cell.$2 + 1}, blocked',
        excludeSemantics: true,
        child: Padding(
          padding: const EdgeInsets.all(1),
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: scheme.onSurface.withValues(alpha: 0.75),
              borderRadius: BorderRadius.circular(2),
            ),
          ),
        ),
      );
    }

    final entry = game.entryAt(cell);
    final isWrong = game.isWrongAt(cell);
    final number = game.numberAt(cell);

    // Three levels of emphasis: the cursor cell, the rest of its answer, and
    // everything else — so the player can see what they are typing into.
    final background = isCursor
        ? scheme.primary.withValues(alpha: 0.35)
        : isInSlot
            ? scheme.primary.withValues(alpha: 0.14)
            : surface.cell;

    return Semantics(
      label: _describe(entry: entry, isWrong: isWrong, number: number),
      button: true,
      excludeSemantics: true,
      child: GestureDetector(
        onTap: () => onTap(cell),
        child: Padding(
          padding: const EdgeInsets.all(1),
          child: AnimatedContainer(
            duration: Motion.instant,
            decoration: BoxDecoration(
              color: background,
              borderRadius: BorderRadius.circular(2),
              border: Border.all(
                color: isCursor ? scheme.primary : surface.gridLine,
                width: isCursor ? 2 : 1,
              ),
            ),
            child: Stack(
              children: [
                if (number != null)
                  Positioned(
                    left: 2,
                    top: 1,
                    child: Text(
                      '$number',
                      style: TextStyle(
                        fontSize: 8,
                        height: 1.1,
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ),
                Center(
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Padding(
                      padding: const EdgeInsets.all(2),
                      child: Text(
                        entry,
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                          color:
                              isWrong ? GameColors.danger : scheme.onSurface,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  String _describe({
    required String entry,
    required bool isWrong,
    required int? number,
  }) {
    final (row, col) = cell;
    final position = 'Row ${row + 1}, column ${col + 1}';
    final numbered = number == null ? '' : ', clue $number';
    final content = entry.isEmpty ? 'empty' : entry;
    final wrong = isWrong ? ', wrong' : '';

    return '$position$numbered, $content$wrong';
  }
}

/// The A–Z keyboard plus backspace.
class _Keyboard extends StatelessWidget {
  final ValueChanged<String>? onKey;
  final VoidCallback? onDelete;

  const _Keyboard({required this.onKey, required this.onDelete});

  static const _rows = ['QWERTYUIOP', 'ASDFGHJKL', 'ZXCVBNM'];

  /// Widest row, including the backspace key — the keys are sized so this
  /// row fits, which keeps every row on a single line at 320px.
  static const int _widestRow = 10;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        // Derived from the available width rather than fixed, so the bottom
        // row cannot overflow on a narrow phone.
        const spacing = 3.0;
        final keyWidth =
            ((constraints.maxWidth - spacing * _widestRow) / _widestRow)
                .clamp(18.0, 34.0);

        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (final row in _rows)
              Padding(
                padding: const EdgeInsets.only(bottom: Insets.xs),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    for (final letter in row.split(''))
                      _Key(
                        label: letter,
                        width: keyWidth,
                        onTap: onKey == null ? null : () => onKey!(letter),
                      ),
                    if (row == _rows.last)
                      _Key(
                        label: '⌫',
                        width: keyWidth,
                        onTap: onDelete,
                        semanticLabel: 'Delete',
                      ),
                  ],
                ),
              ),
          ],
        );
      },
    );
  }
}

/// One keyboard key.
class _Key extends StatelessWidget {
  final String label;
  final double width;
  final VoidCallback? onTap;
  final String? semanticLabel;

  const _Key({
    required this.label,
    required this.width,
    required this.onTap,
    this.semanticLabel,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Semantics(
      label: semanticLabel ?? 'Key $label',
      button: true,
      enabled: onTap != null,
      excludeSemantics: true,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 1.5),
        child: SizedBox(
          width: width,
          height: 38,
          child: Material(
            color: theme.colorScheme.surfaceContainerHighest,
            borderRadius: BorderRadius.circular(Corners.sm),
            child: InkWell(
              onTap: onTap,
              borderRadius: BorderRadius.circular(Corners.sm),
              child: Center(
                child: Text(
                  label,
                  style: theme.textTheme.titleSmall?.copyWith(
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
