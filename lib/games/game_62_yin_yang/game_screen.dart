import 'dart:math';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/design/design.dart';
import 'logic.dart';

/// Yin-Yang — two connected regions, no 2×2 block of one colour.
///
/// Presentation only; the rules live in [YinYangGame].
class GameScreen extends StatefulWidget {
  /// Injected by tests so a puzzle is generated predictably.
  final Random? random;

  /// Starting difficulty. Tests use this to skip the picker.
  final Difficulty? difficulty;

  const GameScreen({super.key, this.random, this.difficulty});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

GameRules _rules(AppLocalizations l) => GameRules(
  objective: l.g62Objective,
  rules: [l.g62Rule1, l.g62Rule2, l.g62Rule3, l.g62Rule4],
  tips: [l.g62Tip1, l.g62Tip2, l.g62Tip3],
);

class _GameScreenState extends State<GameScreen> {
  late YinYangGame _game;

  /// Fewest moves used to solve at this size. -1 means none yet.
  int _best = -1;
  bool _recorded = false;
  bool _usedHint = false;

  /// Whether mistakes should be marked.
  bool _checkWork = true;

  @override
  void initState() {
    super.initState();
    _game = YinYangGame(
      difficulty: widget.difficulty ?? Difficulty.easy,
      random: widget.random,
    );
    _loadBest();
  }

  /// Best moves are kept per size — a 10×10 has nearly three times the
  /// cells of a 6×6, so one number would only record the smallest.
  String get _bestKey => 'game_62_bestscore_${_game.difficulty.name}';

  Future<void> _loadBest() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() => _best = prefs.getInt(_bestKey) ?? -1);
  }

  Future<void> _saveBest(int value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_bestKey, value);
  }

  void _newGame() {
    setState(() {
      _game.newGame();
      _recorded = false;
      _usedHint = false;
    });
  }

  void _setDifficulty(Difficulty value) {
    if (value == _game.difficulty) return;
    setState(() {
      _game.setDifficulty(value);
      _recorded = false;
      _usedHint = false;
      _best = -1;
    });
    _loadBest();
  }

  void _reset() {
    setState(() {
      _game.reset();
      _recorded = false;
      _usedHint = false;
    });
  }

  void _tapCell(int row, int col) {
    if (_game.isGiven(row, col)) {
      GameFeel.tap();
      return;
    }
    setState(() {
      if (_game.cycle(row, col)) GameFeel.tick();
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

  String _status(AppLocalizations l) {
    if (_game.isSolved) return l.g62AllWhole;

    if (_checkWork) {
      final blocks = _game.squareBlocks.length;
      if (blocks > 0) {
        return l.g62Blocks(blocks);
      }

      // Only worth reporting once the board is full: a half-coloured
      // region is split by definition, which is not yet a mistake.
      if (_game.emptyCount == 0) {
        final split = _game.splitColours;
        if (split.isNotEmpty) {
          if (split.length > 1) return l.g62BothSplit;
          return split.first == kWhite ? l.g62LightSplit : l.g62DarkSplit;
        }
      }
    }

    final left = _game.emptyCount;
    return l.g62CellsLeft(left);
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final showMistakes = _checkWork && !_game.isSolved;
    final mistakes = showMistakes ? _game.mistakes : const <(int, int)>{};

    return GameScaffold(
      title: l.game62Name,
      rules: _rules(l),
      onRestart: _newGame,
      confirmRestart: _game.moves > 0 && !_game.isSolved,
      actions: [
        IconButton(
          icon: Icon(_checkWork ? Icons.visibility : Icons.visibility_off),
          tooltip: _checkWork ? l.commonHideMistakes : l.commonShowMistakes,
          onPressed: () => setState(() => _checkWork = !_checkWork),
        ),
        IconButton(
          icon: const Icon(Icons.restart_alt),
          tooltip: l.commonClearColours,
          onPressed: _game.moves > 0 ? _reset : null,
        ),
      ],
      statusBar: ScoreBar(
        pills: [
          ScorePill(
            label: l.commonLeft,
            value: '${_game.emptyCount}',
            highlighted: true,
          ),
          ScorePill.number(label: l.commonMoves, value: _game.moves),
          ScorePill(
            label: l.commonBest,
            value: _best < 0 ? '—' : '$_best',
            icon: Icons.emoji_events,
          ),
        ],
      ),
      banner: _game.isSolved
          ? WinBanner(
              outcome: GameOutcome.won,
              message: l.commonSolvedInMoves(_game.moves),
              detail: _usedHint
                  ? l.commonNotRecordedHint
                  : _game.difficulty.summary,
              isNewRecord: !_usedHint && _best == _game.moves,
              onPlayAgain: _newGame,
              playAgainLabel: l.commonNewPuzzle,
            )
          : null,
      body: Column(
        children: [
          _DifficultyPicker(
            selected: _game.difficulty,
            onChanged: _setDifficulty,
          ),
          Expanded(
            child: _Board(game: _game, mistakes: mistakes, onCellTap: _tapCell),
          ),
        ],
      ),
      footer: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            _status(l),
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium,
            textDirection: context.languageDirection,
          ),
          const SizedBox(height: Insets.xs),
          OutlinedButton.icon(
            onPressed: _game.isSolved ? null : _hint,
            icon: const Icon(Icons.lightbulb_outline, size: 18),
            label: Text(
              l.commonRevealCell,
              textDirection: context.languageDirection,
            ),
          ),
        ],
      ),
    );
  }
}

class _DifficultyPicker extends StatelessWidget {
  final Difficulty selected;
  final ValueChanged<Difficulty> onChanged;

  const _DifficultyPicker({required this.selected, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: Insets.md),
      child: SegmentedButton<Difficulty>(
        segments: [
          for (final difficulty in Difficulty.values)
            ButtonSegment(
              value: difficulty,
              label: Text(
                difficulty.summary,
                textDirection: context.languageDirection,
              ),
            ),
        ],
        selected: {selected},
        onSelectionChanged: (values) => onChanged(values.first),
        showSelectedIcon: false,
      ),
    );
  }
}

class _Board extends StatelessWidget {
  final YinYangGame game;
  final Set<(int, int)> mistakes;
  final void Function(int row, int col) onCellTap;

  const _Board({
    required this.game,
    required this.mistakes,
    required this.onCellTap,
  });

  @override
  Widget build(BuildContext context) {
    return GameBoard(
      innerPadding: const EdgeInsets.all(Insets.xs),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final side = min(constraints.maxWidth, constraints.maxHeight);

          return Center(
            child: SizedBox(
              width: side,
              height: side,
              child: Column(
                children: [
                  for (var r = 0; r < game.size; r++)
                    Expanded(
                      child: Row(
                        children: [
                          for (var c = 0; c < game.size; c++)
                            Expanded(
                              child: _Cell(
                                game: game,
                                row: r,
                                col: c,
                                wrong: mistakes.contains((r, c)),
                                onTap: () => onCellTap(r, c),
                              ),
                            ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

/// A single cell.
///
/// Drawn as a disc rather than a filled square, which is how Yin-Yang is
/// usually printed: the grid stays visible underneath and a 2×2 block of
/// one colour is easy to spot.
class _Cell extends StatelessWidget {
  final YinYangGame game;
  final int row;
  final int col;
  final bool wrong;
  final VoidCallback onTap;

  const _Cell({
    required this.game,
    required this.row,
    required this.col,
    required this.wrong,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final surface = GameSurface.of(context);

    final colour = game.colourAt(row, col);
    final given = game.isGiven(row, col);

    // Stones are physical, paper and ink by day and night; the look's
    // ink line outlines them, so each still reads against the board.
    final ink = ComicInk.of(context);
    final Color? disc = switch (colour) {
      kWhite => ComicCards.paper,
      kBlack => GameColors.ink,
      _ => null,
    };

    final l = context.l10n;
    return Semantics(
      label: joinStates(l, [
        l.commonCellAt(row + 1, col + 1),
        switch (colour) {
          kWhite => l.g62Light,
          kBlack => l.g62Dark,
          _ => l.commonBlank,
        },
        if (given) l.commonGiven,
        if (wrong) l.g62InBlock,
      ]),
      button: !given,
      excludeSemantics: true,
      onTap: onTap,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          decoration: BoxDecoration(
            color: wrong
                ? Color.alphaBlend(
                    GameColors.danger.withValues(alpha: 0.22),
                    surface.cell,
                  )
                : surface.cell,
            border: Border.all(
              color: wrong
                  ? GameColors.danger
                  : surface.gridLine.withValues(alpha: 0.55),
              width: wrong ? 2 : 0.5,
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(2),
            child: disc == null
                ? const SizedBox.expand()
                : AnimatedContainer(
                    duration: motion(context, Motion.instant),
                    curve: Motion.standard,
                    decoration: BoxDecoration(
                      color: disc,
                      shape: BoxShape.circle,
                      border: Border.all(color: ink.line, width: 2),
                      // A given cell carries a blue ring, so it is
                      // distinguishable from one the player placed
                      // without relying on colour alone, and never reads
                      // as the red of a mistake.
                      boxShadow: given
                          ? const [
                              BoxShadow(
                                color: GameColors.info,
                                spreadRadius: 2,
                              ),
                            ]
                          : null,
                    ),
                  ),
          ),
        ),
      ),
    );
  }
}
