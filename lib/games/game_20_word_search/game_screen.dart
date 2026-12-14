import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/design/design.dart';
import 'logic.dart';

/// Word Search — sweep a finger across the grid to claim hidden words.
///
/// Presentation only; the rules live in [WordSearchGame].
class GameScreen extends StatefulWidget {
  /// Seeded puzzle generation, injected by tests so a board is reproducible.
  final Random? random;

  /// The level to open on. Tests use this.
  final WordSearchLevel level;

  const GameScreen({
    super.key,
    this.random,
    this.level = WordSearchLevel.normal,
  });

  @override
  State<GameScreen> createState() => _GameScreenState();
}

const _rules = GameRules(
  objective: 'Find all ten hidden words in the letter grid.',
  rules: [
    'Words run in any direction, including backwards and diagonally — '
        'except on Easy, where they only run left to right or downwards.',
    'Pick Easy (10×10), Normal (12×12) or Hard (14×14) from the menu.',
    'Drag from the first letter to the last to claim a word.',
    'Found words are highlighted and crossed off the list.',
    'The puzzle is done when every word is found.',
  ],
  tips: [
    'Scan for unusual letters — Q, X and Z narrow things down fast.',
    'Check the diagonals; they are the easiest to overlook.',
  ],
);

class _GameScreenState extends State<GameScreen> {
  late WordSearchLevel _level = widget.level;

  /// Normal keeps the key it always had.
  String get _bestTimeKey => _level == WordSearchLevel.normal
      ? 'game_20_besttime'
      : 'game_20_besttime_${_level.name}';

  late WordSearchGame _game;

  final Stopwatch _stopwatch = Stopwatch();
  Timer? _ticker;

  int? _bestSeconds;

  /// The drag in progress, if any.
  Cell? _dragStart;
  Cell? _dragEnd;

  @override
  void initState() {
    super.initState();
    _game = WordSearchGame.forLevel(_level, random: widget.random);
    _loadBest();
    _startClock();
  }

  @override
  void dispose() {
    _ticker?.cancel();
    _stopwatch.stop();
    super.dispose();
  }

  Future<void> _loadBest() async {
    final key = _bestTimeKey;
    final prefs = await SharedPreferences.getInstance();
    if (!mounted || key != _bestTimeKey) return;

    final stored = prefs.getInt(key);
    setState(
      () => _bestSeconds = (stored == null || stored == 0) ? null : stored,
    );
  }

  Future<void> _saveBest(int seconds) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_bestTimeKey, seconds);
  }

  void _startClock() {
    _stopwatch
      ..reset()
      ..start();
    _ticker?.cancel();
    _ticker = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted) setState(() {});
    });
  }

  void _stopClock() {
    _ticker?.cancel();
    _ticker = null;
    _stopwatch.stop();
  }

  void _newGame([WordSearchLevel? level]) {
    setState(() {
      if (level != null && level != _level) {
        _level = level;
        _bestSeconds = null;
        _loadBest();
      }
      _game = WordSearchGame.forLevel(_level, random: widget.random);
      _dragStart = null;
      _dragEnd = null;
    });
    _startClock();
  }

  /// The cells currently under the player's finger.
  List<Cell> get _dragLine {
    if (_dragStart == null || _dragEnd == null) return const [];
    return _game.lineBetween(_dragStart!, _dragEnd!) ?? const [];
  }

  void _onDragStart(Cell cell) {
    if (_game.isSolved) return;
    setState(() {
      _dragStart = cell;
      _dragEnd = cell;
    });
  }

  void _onDragUpdate(Cell cell) {
    if (_dragStart == null || cell == _dragEnd) return;
    setState(() => _dragEnd = cell);
  }

  void _onDragEnd() {
    final start = _dragStart;
    final end = _dragEnd;

    setState(() {
      _dragStart = null;
      _dragEnd = null;
    });

    if (start == null || end == null) return;

    final found = _game.select(start, end);
    if (found == null) return;

    GameFeel.success();
    setState(() {});

    if (_game.isSolved) _onSolved();
  }

  void _onSolved() {
    _stopClock();
    GameFeel.success();

    final seconds = _stopwatch.elapsed.inSeconds;
    if (_bestSeconds == null || seconds < _bestSeconds!) {
      _bestSeconds = seconds;
      _saveBest(seconds);
    }
    setState(() {});
  }

  bool get _isNewRecord =>
      _game.isSolved && _bestSeconds == _stopwatch.elapsed.inSeconds;

  @override
  Widget build(BuildContext context) {
    return GameScaffold(
      title: 'Word Search',
      rules: _rules,
      onRestart: _newGame,
      confirmRestart: _game.foundCount > 0 && !_game.isSolved,
      actions: [
        PopupMenuButton<WordSearchLevel>(
          icon: const Icon(Icons.tune),
          tooltip: 'Level',
          initialValue: _level,
          onSelected: _newGame,
          itemBuilder: (_) => [
            for (final l in WordSearchLevel.values)
              PopupMenuItem(
                value: l,
                child: Text(
                  '${l.label} — ${l.size}×${l.size}, ${l.words} words'
                  '${l == WordSearchLevel.easy ? ", forwards only" : ""}',
                ),
              ),
          ],
        ),
      ],
      statusBar: ScoreBar(
        pills: [
          ScorePill(
            label: 'Found',
            value: '${_game.foundCount}/${_game.words.length}',
            highlighted: true,
          ),
          ScorePill.time(label: 'Time', value: _stopwatch.elapsed),
          ScorePill(
            label: 'Best',
            value: _bestSeconds == null
                ? '—'
                : ScorePill.formatDuration(Duration(seconds: _bestSeconds!)),
            icon: Icons.emoji_events,
          ),
        ],
      ),
      banner: _game.isSolved
          ? WinBanner(
              outcome: GameOutcome.won,
              message:
                  'All words found in '
                  '${ScorePill.formatDuration(_stopwatch.elapsed)}',
              isNewRecord: _isNewRecord,
              onPlayAgain: _newGame,
              playAgainLabel: 'New Puzzle',
            )
          : null,
      body: GameBoard(
        innerPadding: const EdgeInsets.all(Insets.xs),
        child: _LetterGrid(
          game: _game,
          dragLine: _dragLine,
          onDragStart: _onDragStart,
          onDragUpdate: _onDragUpdate,
          onDragEnd: _onDragEnd,
        ),
      ),
      footer: _WordList(words: _game.words),
    );
  }
}

/// The letter grid, with a single gesture recogniser mapping touch position
/// to cells.
///
/// One recogniser for the whole grid rather than one per cell: a drag has to
/// track continuously across cell boundaries, which per-cell gestures cannot
/// do once the pointer leaves the cell it started in.
class _LetterGrid extends StatelessWidget {
  final WordSearchGame game;
  final List<Cell> dragLine;
  final ValueChanged<Cell> onDragStart;
  final ValueChanged<Cell> onDragUpdate;
  final VoidCallback onDragEnd;

  const _LetterGrid({
    required this.game,
    required this.dragLine,
    required this.onDragStart,
    required this.onDragUpdate,
    required this.onDragEnd,
  });

  @override
  Widget build(BuildContext context) {
    final found = game.foundCells;
    final selected = dragLine.toSet();

    return AspectRatio(
      aspectRatio: 1,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final cellSize = constraints.maxWidth / game.size;

          Cell? cellAt(Offset position) {
            final col = (position.dx / cellSize).floor();
            final row = (position.dy / cellSize).floor();
            final cell = (row, col);
            return game.inBounds(cell) ? cell : null;
          }

          return GestureDetector(
            onPanStart: (details) {
              final cell = cellAt(details.localPosition);
              if (cell != null) onDragStart(cell);
            },
            onPanUpdate: (details) {
              final cell = cellAt(details.localPosition);
              if (cell != null) onDragUpdate(cell);
            },
            onPanEnd: (_) => onDragEnd(),
            onPanCancel: onDragEnd,
            child: Column(
              children: [
                for (var row = 0; row < game.size; row++)
                  Expanded(
                    child: Row(
                      children: [
                        for (var col = 0; col < game.size; col++)
                          Expanded(
                            child: _LetterCell(
                              letter: game.letterAt((row, col)),
                              cell: (row, col),
                              isFound: found.contains((row, col)),
                              isSelected: selected.contains((row, col)),
                            ),
                          ),
                      ],
                    ),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}

/// A single letter.
class _LetterCell extends StatelessWidget {
  final String letter;
  final Cell cell;
  final bool isFound;
  final bool isSelected;

  const _LetterCell({
    required this.letter,
    required this.cell,
    required this.isFound,
    required this.isSelected,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final surface = GameSurface.of(context);

    // Selection is the brighter state so the sweep stays legible as it
    // crosses words already found.
    final ink = ComicInk.of(context);
    final background = isSelected
        ? context.look.colors.accent
        : isFound
        ? GameColors.successLight.withValues(alpha: 0.55)
        : surface.cell;

    final foreground = isSelected ? ink.onLight : scheme.onSurface;

    return Semantics(
      label:
          'Row ${cell.$1 + 1}, column ${cell.$2 + 1}, $letter'
          '${isFound ? ', found' : ''}',
      excludeSemantics: true,
      child: Padding(
        padding: const EdgeInsets.all(1),
        child: AnimatedContainer(
          duration: motion(context, Motion.instant),
          decoration: BoxDecoration(
            color: background,
            borderRadius: BorderRadius.circular(Corners.sm),
            border: isSelected ? Border.all(color: ink.line, width: 2) : null,
          ),
          child: Center(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Padding(
                padding: const EdgeInsets.all(2),
                child: Text(
                  letter,
                  style: theme.textTheme.titleSmall?.copyWith(
                    color: foreground,
                    fontWeight: FontWeight.w900,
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

/// The list of words still to find.
class _WordList extends StatelessWidget {
  final List<PlacedWord> words;

  const _WordList({required this.words});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Wrap(
      alignment: WrapAlignment.center,
      spacing: Insets.sm,
      runSpacing: Insets.xs,
      children: [
        for (final word in words)
          // Inked tags. Found words turn green and are struck through rather
          // than removed, so the list does not reflow under the finger.
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
            decoration: ComicInk.of(context).tile(
              fill: word.found
                  ? GameColors.successLight
                  : theme.colorScheme.surface,
              radius: 4,
              width: 2,
              depth: word.found ? 0 : 2,
            ),
            child: Text(
              word.word,
              style: theme.textTheme.labelMedium?.copyWith(
                decoration: word.found ? TextDecoration.lineThrough : null,
                decorationThickness: 2,
                color: word.found
                    ? GameColors.ink
                    : theme.colorScheme.onSurface,
                fontWeight: FontWeight.w900,
              ),
            ),
          ),
      ],
    );
  }
}
