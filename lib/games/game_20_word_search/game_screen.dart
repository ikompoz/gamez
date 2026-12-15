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

GameRules _rules(AppLocalizations l) => GameRules(
  objective: l.g20Objective,
  rules: [l.g20Rule1, l.g20Rule2, l.g20Rule3, l.g20Rule4, l.g20Rule5],
  tips: [l.g20Tip1, l.g20Tip2],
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

  /// The language the puzzle's words are in.
  String _language = 'en';

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // A new language before any word is found: hide words in it.
    final language = context.languageCode;
    if (language == _language) return;
    _language = language;
    if (_game.foundCount == 0) {
      _game = WordSearchGame.forLevel(
        _level,
        random: widget.random,
        language: language,
      );
      _dragStart = null;
      _dragEnd = null;
    }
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
      _game = WordSearchGame.forLevel(
        _level,
        random: widget.random,
        language: _language,
      );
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
    final l = context.l10n;
    return GameScaffold(
      title: l.game20Name,
      rules: _rules(l),
      onRestart: _newGame,
      confirmRestart: _game.foundCount > 0 && !_game.isSolved,
      actions: [
        PopupMenuButton<WordSearchLevel>(
          icon: const Icon(Icons.tune),
          tooltip: l.commonLevel,
          initialValue: _level,
          onSelected: _newGame,
          itemBuilder: (_) => [
            for (final level in WordSearchLevel.values)
              PopupMenuItem(
                value: level,
                child: Text(
                  (level == WordSearchLevel.easy
                      ? l.g20LevelOptionForwards
                      : l.g20LevelOption)(
                    levelName(l, level),
                    level.size,
                    level.words,
                  ),
                  textDirection: context.languageDirection,
                ),
              ),
          ],
        ),
      ],
      statusBar: ScoreBar(
        pills: [
          ScorePill(
            label: l.commonFound,
            value: '${_game.foundCount}/${_game.words.length}',
            highlighted: true,
          ),
          ScorePill.time(label: l.commonTime, value: _stopwatch.elapsed),
          ScorePill(
            label: l.commonBest,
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
              message: l.g20Won(ScorePill.formatDuration(_stopwatch.elapsed)),
              isNewRecord: _isNewRecord,
              onPlayAgain: _newGame,
              playAgainLabel: l.commonNewPuzzle,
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
      label: context.l10n.commonCellState(
        context.l10n.commonCellAt(cell.$1 + 1, cell.$2 + 1),
        isFound ? context.l10n.g20LetterFound(letter) : letter,
      ),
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
                  textDirection: context.languageDirection,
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
              textDirection: context.languageDirection,
            ),
          ),
      ],
    );
  }
}
