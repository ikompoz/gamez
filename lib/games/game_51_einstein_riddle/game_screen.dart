import 'dart:math';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/design/design.dart';
import 'generator.dart';
import 'logic.dart';

/// Einstein's Riddle — deduce the whole arrangement from the clues.
///
/// Presentation only; the rules live in [EinsteinRiddleGame]. The classic
/// riddle is always the same; Easy, Medium and Hard are dealt fresh.
class GameScreen extends StatefulWidget {
  /// The size to open on; null is the classic riddle.
  final RiddleSize? size;

  /// Fixes the dealt riddles. Tests use this.
  final Random? random;

  const GameScreen({super.key, this.size, this.random});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

const _rules = GameRules(
  objective:
      'Work out which house holds each value of every category — then '
      'answer the question.',
  rules: [
    'The houses stand in a row, numbered from 1 on the left.',
    'Classic is the famous five-house riddle. Easy, Medium and Hard deal a '
        'new riddle of 3, 4 or 5 houses each time.',
    'Every value appears in exactly one house, so no value repeats in a '
        'row of the grid.',
    'Tap a cell to cycle through that category’s values.',
    'The clues are enough to pin down one arrangement and no other.',
  ],
  tips: [
    '"The Norwegian lives in the first house" and "the centre house '
        'drinks milk" each fix a cell outright — start there.',
    '"Next to" means either side; "immediately left of" does not.',
    'The clue list is always a tap away, and highlights the ones your '
        'grid currently contradicts.',
  ],
);

class _GameScreenState extends State<GameScreen> {
  late final Random _random = widget.random ?? Random();

  /// The riddle being played: null is the classic one.
  late RiddleSize? _size = widget.size;
  late EinsteinRiddleGame _game = _deal();

  /// Fewest moves used to solve. -1 means none yet.
  int _best = -1;
  bool _recorded = false;
  bool _usedHint = false;

  /// True while the clue list is showing instead of the grid.
  bool _showingClues = false;

  /// Whether wrong entries should be marked.
  bool _checkWork = false;

  @override
  void initState() {
    super.initState();
    _loadBest();
  }

  /// The classic riddle keeps the key it always had.
  String get _bestKey =>
      _size == null ? 'game_51_bestscore' : 'game_51_bestscore_${_size!.name}';

  EinsteinRiddleGame _deal() => EinsteinRiddleGame(
    riddle: _size == null ? null : makeRiddle(_size!, _random.nextInt(1 << 30)),
  );

  Future<void> _loadBest() async {
    final key = _bestKey;
    final prefs = await SharedPreferences.getInstance();
    if (!mounted || key != _bestKey) return;
    setState(() => _best = prefs.getInt(key) ?? -1);
  }

  Future<void> _saveBest(int value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_bestKey, value);
  }

  /// A fresh riddle: the classic one starts over, the others are dealt
  /// anew.
  void _newGame() {
    setState(() {
      _game = _deal();
      _recorded = false;
      _usedHint = false;
    });
  }

  void _clearGrid() {
    setState(() {
      _game.reset();
      _recorded = false;
      _usedHint = false;
    });
  }

  void _setSize(RiddleSize? size) {
    if (size == _size) return;
    _size = size;
    _best = -1;
    _newGame();
    _loadBest();
  }

  void _onCellTap(int category, int house) {
    setState(() {
      _game.cycleCell(category, house);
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

  String get _status {
    if (_game.isSolved) {
      return '${_game.riddle.question} ${_game.questionAnswer}.';
    }

    final broken = _game.brokenClues.length;
    if (broken > 0) {
      return '$broken ${broken == 1 ? "clue is" : "clues are"} contradicted.';
    }

    final repeated = _game.duplicates.length;
    if (repeated > 0) {
      return 'A value is used twice in the same row.';
    }

    final left = _game.emptyCount;
    return '$left ${left == 1 ? "cell" : "cells"} left to work out.';
  }

  @override
  Widget build(BuildContext context) {
    final broken = _game.brokenClues.toSet();

    return GameScaffold(
      title: "Einstein's Riddle",
      rules: _rules,
      onRestart: _newGame,
      confirmRestart: _game.moves > 0 && !_game.isSolved,
      actions: [
        // 0 is the classic riddle; 1 to 3 the dealt sizes. (A null value
        // would read as a cancelled menu.)
        PopupMenuButton<int>(
          icon: const Icon(Icons.tune),
          tooltip: 'Riddle',
          initialValue: _size == null ? 0 : _size!.index + 1,
          onSelected: (i) => _setSize(i == 0 ? null : RiddleSize.values[i - 1]),
          itemBuilder: (_) => [
            const PopupMenuItem(value: 0, child: Text('Classic (5 houses)')),
            for (final s in RiddleSize.values)
              PopupMenuItem(
                value: s.index + 1,
                child: Text('${s.label} (${s.houses} houses, new each time)'),
              ),
          ],
        ),
        IconButton(
          icon: const Icon(Icons.restart_alt),
          tooltip: 'Clear the grid',
          onPressed: _game.moves > 0 && !_game.isSolved ? _clearGrid : null,
        ),
        IconButton(
          icon: Icon(_checkWork ? Icons.spellcheck : Icons.check_box_outlined),
          tooltip: _checkWork ? 'Stop checking' : 'Check my work',
          onPressed: () => setState(() => _checkWork = !_checkWork),
        ),
      ],
      statusBar: ScoreBar(
        pills: [
          ScorePill(
            label: 'Left',
            value: '${_game.emptyCount}',
            highlighted: true,
          ),
          ScorePill.number(label: 'Moves', value: _game.moves),
          ScorePill(
            label: 'Best',
            value: _best < 0 ? '—' : '$_best',
            icon: Icons.emoji_events,
          ),
        ],
      ),
      banner: _game.isSolved
          ? WinBanner(
              outcome: GameOutcome.won,
              message: '${_game.riddle.question} ${_game.questionAnswer}.',
              detail: _usedHint
                  ? 'Not recorded — you used a hint'
                  : 'Solved in ${_game.moves} moves',
              isNewRecord: !_usedHint && _best == _game.moves,
              onPlayAgain: _newGame,
              playAgainLabel: _size == null ? 'Start Over' : 'New Riddle',
            )
          : null,
      body: Column(
        children: [
          Text(
            _size == null
                ? 'Classic riddle · 5 houses'
                : '${_size!.label} riddle · ${_size!.houses} houses',
            style: Theme.of(context).textTheme.labelLarge,
          ),
          const SizedBox(height: Insets.xs),
          Expanded(
            child: _showingClues
                ? _ClueList(game: _game, broken: broken)
                : _Grid(
                    game: _game,
                    showMistakes: _checkWork,
                    onCellTap: _onCellTap,
                  ),
          ),
        ],
      ),
      footer: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            _status,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: Insets.sm),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Flexible(
                child: OutlinedButton.icon(
                  onPressed: () =>
                      setState(() => _showingClues = !_showingClues),
                  icon: Icon(
                    _showingClues ? Icons.grid_on : Icons.list_alt,
                    size: 18,
                  ),
                  label: Text(
                    _showingClues ? 'Grid' : 'Clues',
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
              const SizedBox(width: Insets.sm),
              Flexible(
                child: TextButton.icon(
                  onPressed: _game.isSolved ? null : _hint,
                  icon: const Icon(Icons.lightbulb_outline, size: 18),
                  label: const Text(
                    'Reveal a cell',
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// The clue list, with contradicted clues called out.
class _ClueList extends StatelessWidget {
  final EinsteinRiddleGame game;
  final Set<Clue> broken;

  const _ClueList({required this.game, required this.broken});

  @override
  Widget build(BuildContext context) {
    final clues = game.riddle.clues;

    return ListView.separated(
      padding: const EdgeInsets.all(Insets.md),
      itemCount: clues.length,
      separatorBuilder: (context, index) => const SizedBox(height: Insets.xs),
      itemBuilder: (context, index) {
        final clue = clues[index];
        final contradicted = broken.contains(clue);

        return Semantics(
          label:
              'Clue ${index + 1}. ${clue.text}'
              '${contradicted ? " Your grid contradicts this." : ""}',
          excludeSemantics: true,
          child: Container(
            padding: const EdgeInsets.all(Insets.sm),
            decoration: BoxDecoration(
              color: contradicted
                  ? GameColors.danger.withValues(alpha: 0.12)
                  : GameSurface.of(context).cell,
              borderRadius: Corners.smAll,
              border: Border.all(
                color: contradicted
                    ? GameColors.danger
                    : ComicInk.of(context).line,
                width: contradicted ? 2.5 : 1.5,
              ),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: 26,
                  child: Text(
                    '${index + 1}.',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: contradicted ? GameColors.danger : null,
                    ),
                  ),
                ),
                Expanded(
                  child: Text(
                    clue.text,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ),
                if (contradicted)
                  const Padding(
                    padding: EdgeInsets.only(left: Insets.xs),
                    child: Icon(
                      Icons.error_outline,
                      size: 18,
                      color: GameColors.danger,
                    ),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }
}

/// The five-by-five grid.
///
/// Scrolls both ways: five categories of five houses will not fit a phone
/// at a size where the value names stay readable, and the shipped version
/// solved that by setting the type to 9pt.
class _Grid extends StatelessWidget {
  final EinsteinRiddleGame game;
  final bool showMistakes;
  final void Function(int category, int house) onCellTap;

  const _Grid({
    required this.game,
    required this.showMistakes,
    required this.onCellTap,
  });

  /// Below this a value name stops being legible.
  static const double minCellWidth = 74;

  /// Space for the category names down the side.
  static const double labelWidth = 84;

  @override
  Widget build(BuildContext context) {
    final mistakes = showMistakes ? game.mistakes : const <(int, int)>{};
    final duplicates = game.duplicates;

    return LayoutBuilder(
      builder: (context, constraints) {
        final available = constraints.maxWidth - labelWidth - Insets.md * 2;
        final natural = available / game.houseCount;
        final cellWidth = natural < minCellWidth ? minCellWidth : natural;

        return SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: Insets.md),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const SizedBox(width: labelWidth),
                    for (var h = 0; h < game.houseCount; h++)
                      SizedBox(
                        width: cellWidth,
                        child: Center(
                          child: Text(
                            'House ${h + 1}',
                            style: Theme.of(context).textTheme.labelMedium
                                ?.copyWith(fontWeight: FontWeight.w700),
                          ),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: Insets.xs),
                for (var c = 0; c < game.categoryCount; c++)
                  Padding(
                    padding: const EdgeInsets.only(bottom: Insets.xs),
                    child: Row(
                      children: [
                        SizedBox(
                          width: labelWidth,
                          child: Text(
                            game.riddle.categories[c].name,
                            style: Theme.of(context).textTheme.labelMedium
                                ?.copyWith(fontWeight: FontWeight.w700),
                          ),
                        ),
                        for (var h = 0; h < game.houseCount; h++)
                          SizedBox(
                            width: cellWidth,
                            child: _Cell(
                              game: game,
                              category: c,
                              house: h,
                              wrong: mistakes.contains((c, h)),
                              repeated: duplicates.contains((c, h)),
                              onTap: () => onCellTap(c, h),
                            ),
                          ),
                      ],
                    ),
                  ),
                const SizedBox(height: Insets.md),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _Cell extends StatelessWidget {
  final EinsteinRiddleGame game;
  final int category;
  final int house;
  final bool wrong;
  final bool repeated;
  final VoidCallback onTap;

  const _Cell({
    required this.game,
    required this.category,
    required this.house,
    required this.wrong,
    required this.repeated,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final surface = GameSurface.of(context);
    final scheme = Theme.of(context).colorScheme;

    final label = game.labelAt(category, house);
    final flagged = wrong || repeated;

    return Semantics(
      label:
          '${game.riddle.categories[category].name}, house ${house + 1}, '
          '${label ?? "empty"}'
          '${repeated ? ", used twice" : ""}'
          '${wrong ? ", wrong" : ""}',
      button: true,
      excludeSemantics: true,
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.all(2),
        child: GestureDetector(
          onTap: onTap,
          child: AnimatedContainer(
            duration: motion(context, Motion.instant),
            curve: Motion.standard,
            height: 44,
            // A decided cell stands up on its shadow; an open one is flat.
            decoration: ComicInk.of(context)
                .tile(
                  fill: flagged
                      ? Color.alphaBlend(
                          GameColors.danger.withValues(alpha: 0.2),
                          surface.cell,
                        )
                      : surface.cell,
                  radius: Corners.sm,
                  width: flagged ? 2.5 : 2,
                  depth: label == null ? 0 : 2,
                )
                .copyWith(
                  border: flagged
                      ? Border.all(color: GameColors.danger, width: 2.5)
                      : null,
                ),
            child: Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    label ?? '—',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: label == null
                          ? FontWeight.w400
                          : FontWeight.w800,
                      color: label == null
                          ? scheme.onSurface.withValues(alpha: 0.35)
                          : flagged
                          ? GameColors.danger
                          : scheme.onSurface,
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
}
