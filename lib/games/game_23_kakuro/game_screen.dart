import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/design/design.dart';
import 'boards.dart';
import 'logic.dart';

/// Kakuro — fill each run so it sums to its clue, with no repeated digits.
///
/// Presentation only; the rules live in [KakuroGame].
class GameScreen extends StatefulWidget {
  /// Seeded deal, injected by tests so a board is reproducible.
  final Random? random;

  const GameScreen({super.key, this.random});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

const _rules = GameRules(
  objective: 'Fill every white square with 1–9 so each run adds up to its '
      'clue.',
  rules: [
    'A clue above the diagonal is the sum of the run to its right.',
    'A clue below the diagonal is the sum of the run beneath it.',
    'No digit may repeat within a single run.',
    'Tap a square, then tap a digit to place it.',
  ],
  tips: [
    'Short runs with extreme sums are the way in: 3 across two squares can '
        'only be 1 and 2.',
    'A square shared by two runs is constrained twice — start there.',
  ],
);

class _GameScreenState extends State<GameScreen> {
  static const _bestScoreKey = 'game_23_bestscore';

  late KakuroGame _game;

  /// Boards completed, persisted across sessions.
  int _solvedCount = 0;

  /// Counted once per board, so replaying does not inflate the total.
  bool _counted = false;

  Cell? _selected;

  @override
  void initState() {
    super.initState();
    _game = KakuroGame(random: widget.random);
    _selectFirstSquare();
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

  /// Puts the cursor somewhere useful so the digit pad is live on open.
  void _selectFirstSquare() {
    for (var r = 0; r < _game.rows; r++) {
      for (var c = 0; c < _game.cols; c++) {
        if (_game.kindAt((r, c)) == CellKind.entry) {
          _selected = (r, c);
          return;
        }
      }
    }
    _selected = null;
  }

  void _newGame() {
    setState(() {
      _game.newGame();
      _counted = false;
      _selectFirstSquare();
    });
  }

  void _onCellTap(Cell cell) {
    if (_game.kindAt(cell) != CellKind.entry) return;

    HapticFeedback.selectionClick();
    setState(() => _selected = cell);
  }

  void _onDigit(int digit) {
    final cell = _selected;
    if (cell == null) return;
    if (!_game.enter(cell, digit)) return;

    HapticFeedback.selectionClick();
    setState(_recordIfSolved);
  }

  void _onErase() {
    final cell = _selected;
    if (cell == null) return;
    if (!_game.enter(cell, null)) return;

    HapticFeedback.selectionClick();
    setState(() {});
  }

  void _onReveal() {
    HapticFeedback.lightImpact();
    setState(() {
      _game.revealAll();
      _recordIfSolved();
    });
  }

  void _recordIfSolved() {
    if (!_game.isSolved || _counted) return;

    _counted = true;
    HapticFeedback.mediumImpact();
    _solvedCount++;
    _saveBest(_solvedCount);
  }

  @override
  Widget build(BuildContext context) {
    return GameScaffold(
      title: 'Kakuro',
      rules: _rules,
      onRestart: _newGame,
      confirmRestart: _game.filledCount > 0 && !_game.isSolved,
      actions: [
        IconButton(
          icon: const Icon(Icons.lightbulb_outline),
          tooltip: 'Reveal the answer',
          onPressed: _game.isSolved ? null : _onReveal,
        ),
      ],
      statusBar: ScoreBar(
        pills: [
          ScorePill(
            label: 'Filled',
            value: '${_game.filledCount}/${_game.entryCount}',
            highlighted: true,
          ),
          ScorePill(label: 'Boards', value: '${kKakuroBoards.length}'),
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
              message: 'Every run adds up',
              onPlayAgain: _newGame,
              playAgainLabel: 'New Board',
            )
          : null,
      body: GameBoard(
        innerPadding: const EdgeInsets.all(Insets.xs),
        child: _Grid(game: _game, selected: _selected, onTap: _onCellTap),
      ),
      footer: _DigitPad(
        onDigit: _game.isSolved ? null : _onDigit,
        onErase: _game.isSolved ? null : _onErase,
      ),
    );
  }
}

/// The Kakuro grid.
class _Grid extends StatelessWidget {
  final KakuroGame game;
  final Cell? selected;
  final ValueChanged<Cell> onTap;

  const _Grid({
    required this.game,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    // Squares sharing a run with the cursor are highlighted, which is what
    // makes the sum being worked on visible.
    final related = <Cell>{
      if (selected != null)
        for (final run in game.runsThrough(selected!)) ...run.cells,
    };

    return AspectRatio(
      aspectRatio: game.cols / game.rows,
      child: Column(
        children: [
          for (var row = 0; row < game.rows; row++)
            Expanded(
              child: Row(
                children: [
                  for (var col = 0; col < game.cols; col++)
                    Expanded(
                      child: _Square(
                        game: game,
                        cell: (row, col),
                        isSelected: selected == (row, col),
                        isRelated: related.contains((row, col)),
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

/// A single square: block, clue, or entry.
class _Square extends StatelessWidget {
  final KakuroGame game;
  final Cell cell;
  final bool isSelected;
  final bool isRelated;
  final ValueChanged<Cell> onTap;

  const _Square({
    required this.game,
    required this.cell,
    required this.isSelected,
    required this.isRelated,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final surface = GameSurface.of(context);
    final kind = game.kindAt(cell);

    if (kind != CellKind.entry) {
      return Semantics(
        label: _describeClue(),
        excludeSemantics: true,
        child: Padding(
          padding: const EdgeInsets.all(0.5),
          child: CustomPaint(
            painter: _CluePainter(
              clue: game.clueAt(cell),
              background: scheme.onSurface.withValues(alpha: 0.8),
              lineColor: scheme.surface.withValues(alpha: 0.6),
              textColor: scheme.surface,
            ),
            child: const SizedBox.expand(),
          ),
        ),
      );
    }

    final digit = game.entryAt(cell);
    final isConflict = game.isConflictAt(cell);

    final background = isSelected
        ? scheme.primary.withValues(alpha: 0.35)
        : isRelated
            ? scheme.primary.withValues(alpha: 0.12)
            : surface.cell;

    return Semantics(
      label: _describeEntry(digit: digit, isConflict: isConflict),
      button: true,
      excludeSemantics: true,
      child: GestureDetector(
        onTap: () => onTap(cell),
        child: Padding(
          padding: const EdgeInsets.all(0.5),
          child: AnimatedContainer(
            duration: Motion.instant,
            decoration: BoxDecoration(
              color: background,
              border: Border.all(
                color: isSelected ? scheme.primary : surface.gridLine,
                width: isSelected ? 2 : 0.5,
              ),
            ),
            child: Center(
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Padding(
                  padding: const EdgeInsets.all(2),
                  child: Text(
                    digit?.toString() ?? '',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      // A conflict shows as it happens, so a wrong digit is
                      // caught before it poisons the rest of the board.
                      color:
                          isConflict ? GameColors.danger : scheme.onSurface,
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

  String _describeClue() {
    final clue = game.clueAt(cell);
    if (clue == null) return 'Block';

    final parts = [
      if (clue.down != null) 'down ${clue.down}',
      if (clue.across != null) 'across ${clue.across}',
    ];
    return 'Clue: ${parts.join(', ')}';
  }

  String _describeEntry({required int? digit, required bool isConflict}) {
    final (row, col) = cell;
    return 'Row ${row + 1}, column ${col + 1}, '
        '${digit?.toString() ?? 'empty'}'
        '${isConflict ? ', conflict' : ''}';
  }
}

/// Draws a clue square: a diagonal with the across sum above-right and the
/// down sum below-left, which is how printed Kakuro sets them.
///
/// The old screen had these the other way round.
class _CluePainter extends CustomPainter {
  final ClueValues? clue;
  final Color background;
  final Color lineColor;
  final Color textColor;

  const _CluePainter({
    required this.clue,
    required this.background,
    required this.lineColor,
    required this.textColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(Offset.zero & size, Paint()..color = background);

    if (clue == null) return;

    canvas.drawLine(
      Offset.zero,
      Offset(size.width, size.height),
      Paint()
        ..color = lineColor
        ..strokeWidth = 1,
    );

    final fontSize = size.shortestSide * 0.34;

    void draw(String text, Offset topLeft) {
      TextPainter(
        text: TextSpan(
          text: text,
          style: TextStyle(
            color: textColor,
            fontSize: fontSize,
            fontWeight: FontWeight.bold,
          ),
        ),
        textDirection: TextDirection.ltr,
      )
        ..layout()
        ..paint(canvas, topLeft);
    }

    if (clue!.across != null) {
      draw('${clue!.across}', Offset(size.width * 0.52, size.height * 0.06));
    }
    if (clue!.down != null) {
      draw('${clue!.down}', Offset(size.width * 0.1, size.height * 0.52));
    }
  }

  @override
  bool shouldRepaint(_CluePainter oldDelegate) =>
      oldDelegate.clue?.across != clue?.across ||
      oldDelegate.clue?.down != clue?.down ||
      oldDelegate.background != background;
}

/// The 1–9 pad plus erase.
class _DigitPad extends StatelessWidget {
  final ValueChanged<int>? onDigit;
  final VoidCallback? onErase;

  const _DigitPad({required this.onDigit, required this.onErase});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        // Ten cells across, sized from the available width so the pad never
        // overflows on a narrow phone.
        const count = 10;
        const spacing = 3.0;
        final width = ((constraints.maxWidth - spacing * count) / count)
            .clamp(18.0, 38.0);

        return Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            for (var digit = 1; digit <= 9; digit++)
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
          height: 44,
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
