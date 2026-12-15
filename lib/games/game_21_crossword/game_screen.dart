import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/design/design.dart';
import 'logic.dart';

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

GameRules _rules(AppLocalizations l) => GameRules(
  objective: l.g21Objective,
  rules: [l.g21Rule1, l.g21Rule2, l.g21Rule3, l.g21Rule4],
  tips: [l.g21Tip1, l.g21Tip2],
);

class _GameScreenState extends State<GameScreen> {
  static const _bestScoreKey = 'game_21_bestscore';

  late CrosswordGame _game;
  late int _index;

  /// The puzzles and keyboard of the player's language.
  List<CrosswordPuzzle> _puzzles = kCrosswordPuzzles;
  List<String> _keyRows = crosswordKeyRows('en');
  String _language = 'en';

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

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final language = context.languageCode;
    if (language == _language) return;
    _language = language;
    _puzzles = crosswordPuzzles(language);
    _keyRows = crosswordKeyRows(language);
    // A puzzle not yet begun opens in the new language; one under way stays.
    if (_game.filledCount == 0) {
      _game = CrosswordGame.atIndex(_index, _puzzles);
      _counted = false;
    }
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
      _game = CrosswordGame.atIndex(index, _puzzles);
      _counted = false;
    });
  }

  void _nextPuzzle() => _openPuzzle((_index + 1) % _puzzles.length);

  void _onCellTap(Cell cell) {
    if (!_game.moveTo(cell)) return;
    GameFeel.tick();
    setState(() {});
  }

  void _onKey(String letter) {
    if (!_game.enter(letter)) return;
    setState(_recordIfSolved);
  }

  void _onDelete() {
    if (!_game.delete()) return;
    GameFeel.tick();
    setState(() {});
  }

  void _onCheck() {
    GameFeel.tap();
    setState(_game.check);
  }

  void _onReveal() {
    if (!_game.revealSlot()) return;
    GameFeel.tap();
    setState(_recordIfSolved);
  }

  /// Counts a completed puzzle exactly once.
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
    final theme = Theme.of(context);

    return GameScaffold(
      title: l.game21Name,
      rules: _rules(l),
      onRestart: _restart,
      confirmRestart: _game.filledCount > 0 && !_game.isSolved,
      actions: [
        PopupMenuButton<int>(
          icon: const Icon(Icons.list),
          tooltip: l.g21ChoosePuzzle,
          initialValue: _index,
          onSelected: _openPuzzle,
          itemBuilder: (_) => [
            for (var i = 0; i < _puzzles.length; i++)
              PopupMenuItem(
                value: i,
                child: Text(
                  '${i + 1}. ${_puzzles[i].name}',
                  textDirection: context.languageDirection,
                ),
              ),
          ],
        ),
        IconButton(
          icon: const Icon(Icons.spellcheck),
          tooltip: l.g21CheckLetters,
          onPressed: _game.filledCount == 0 ? null : _onCheck,
        ),
        IconButton(
          icon: const Icon(Icons.lightbulb_outline),
          tooltip: l.g21RevealAnswer,
          onPressed: _game.isSolved ? null : _onReveal,
        ),
      ],
      statusBar: ScoreBar(
        pills: [
          ScorePill(
            label: l.commonFilled,
            value: '${_game.filledCount}/${_game.openCount}',
            highlighted: true,
          ),
          ScorePill(
            label: l.commonPuzzle,
            value: '${_index % _puzzles.length + 1}/${_puzzles.length}',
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
              message: l.g21PuzzleComplete(_game.puzzle.name),
              onPlayAgain: _nextPuzzle,
              playAgainLabel: l.commonNextPuzzle,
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
        rows: _keyRows,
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

    final l = context.l10n;
    final label = slot!.direction == Direction.across ? l.g21Across : l.g21Down;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        horizontal: Insets.md,
        vertical: Insets.sm,
      ),
      // The clue sits in an inked caption box, as a comic panel's does.
      decoration: ComicInk.of(context).tile(
        fill: context.look.colors.surfaceVariant,
        radius: 4,
        width: 2.5,
        depth: 3,
      ),
      child: Text(
        l.g21ClueLine(slot!.number, label, slot!.clue),
        textAlign: TextAlign.center,
        textDirection: context.languageDirection,
        style: theme.textTheme.bodyMedium?.copyWith(
          color: theme.colorScheme.onSurface,
          fontWeight: FontWeight.w800,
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
        label: joinStates(context.l10n, [
          context.l10n.commonCellAt(cell.$1 + 1, cell.$2 + 1),
          context.l10n.g21Blocked,
        ]),
        excludeSemantics: true,
        child: Padding(
          padding: const EdgeInsets.all(1),
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: surface.block,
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
    final accent = context.look.colors.accent;
    final background = isCursor
        ? accent
        : isInSlot
        ? surface.highlight
        : surface.cell;

    return Semantics(
      label: _describe(
        context.l10n,
        entry: entry,
        isWrong: isWrong,
        number: number,
      ),
      button: true,
      excludeSemantics: true,
      child: GestureDetector(
        onTap: () => onTap(cell),
        child: Padding(
          padding: const EdgeInsets.all(1),
          child: AnimatedContainer(
            duration: motion(context, Motion.instant),
            decoration: BoxDecoration(
              color: background,
              borderRadius: BorderRadius.circular(2),
              border: Border.all(
                color: isCursor ? ComicInk.of(context).line : surface.gridLine,
                width: isCursor ? 2.5 : 1,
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
                        fontWeight: FontWeight.w800,
                        color: isCursor
                            ? GameColors.ink
                            : scheme.onSurfaceVariant,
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
                        style: context.look.text.display(
                          22,
                          color: isWrong
                              ? GameColors.danger
                              : isCursor
                              ? GameColors.ink
                              : scheme.onSurface,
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

  String _describe(
    AppLocalizations l, {
    required String entry,
    required bool isWrong,
    required int? number,
  }) {
    final (row, col) = cell;
    return joinStates(l, [
      l.commonCellAt(row + 1, col + 1),
      if (number != null) l.g21ClueNumber(number),
      entry.isEmpty ? l.commonEmpty : entry,
      if (isWrong) l.g21Wrong,
    ]);
  }
}

/// The language's keyboard plus backspace.
class _Keyboard extends StatelessWidget {
  final List<String> rows;
  final ValueChanged<String>? onKey;
  final VoidCallback? onDelete;

  const _Keyboard({
    required this.rows,
    required this.onKey,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        // Derived from the available width rather than fixed, so the bottom
        // row cannot overflow on a narrow phone.
        // The widest row, the backspace key included on the last, fits on
        // one line at 320px.
        final widest = [
          for (var i = 0; i < rows.length; i++)
            rows[i].length + (i == rows.length - 1 ? 1 : 0),
        ].reduce((a, b) => a > b ? a : b);
        const spacing = 3.0;
        final keyWidth = ((constraints.maxWidth - spacing * widest) / widest)
            .clamp(18.0, 34.0);

        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (final row in rows)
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
                    if (row == rows.last)
                      _Key(
                        label: '⌫',
                        width: keyWidth,
                        onTap: onDelete,
                        semanticLabel: context.l10n.commonDelete,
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
    return Semantics(
      label: semanticLabel ?? context.l10n.g21Key(label),
      button: true,
      enabled: onTap != null,
      excludeSemantics: true,
      child: ComicKey(
        label: label,
        icon: label == '⌫' ? Icons.backspace_outlined : null,
        width: width,
        height: 38,
        fontSize: 15,
        onTap: onTap,
      ),
    );
  }
}
