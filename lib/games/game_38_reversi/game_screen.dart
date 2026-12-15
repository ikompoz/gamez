import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/design/design.dart';
import 'logic.dart';

/// Reversi (Othello) — 8×8, flip the opponent's discs, most discs wins.
///
/// Presentation only; the rules live in [ReversiGame].
class GameScreen extends StatefulWidget {
  /// Injected by tests so a game plays out predictably.
  final Random? random;

  /// Which level to open on. Injected by tests.
  final Difficulty difficulty;

  const GameScreen({
    super.key,
    this.random,
    this.difficulty = Difficulty.medium,
  });

  @override
  State<GameScreen> createState() => _GameScreenState();
}

GameRules _rules(AppLocalizations l) => GameRules(
  objective: l.g38Objective,
  rules: [l.g38Rule1, l.g38Rule2, l.g38Rule3, l.g38Rule4, l.g38Rule5],
  tips: [l.g38Tip1, l.g38Tip2, l.g38Tip3],
);

class _GameScreenState extends State<GameScreen> {
  static const _bestScoreKey = 'game_38_bestscore';

  /// How long the computer appears to think, so its move is noticed.
  static const _thinkingDelay = Duration(milliseconds: 380);

  late ReversiGame _game;

  /// Best run of player wins, persisted across sessions.
  int _bestStreak = 0;

  /// Player wins in a row right now.
  int _streak = 0;

  /// True while the computer's move is pending.
  bool _thinking = false;

  /// Guards a pending move against a restart landing mid-think.
  ///
  /// The shipped version had neither this nor a dispose(), so leaving the
  /// screen while the computer was thinking threw
  /// "setState() called after dispose()".
  int _runToken = 0;

  @override
  void initState() {
    super.initState();
    _game = ReversiGame(difficulty: widget.difficulty, random: widget.random);
    _loadBest();
  }

  @override
  void dispose() {
    // Invalidates any in-flight computer move.
    _runToken++;
    super.dispose();
  }

  Future<void> _loadBest() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() => _bestStreak = prefs.getInt(_bestScoreKey) ?? 0);
  }

  Future<void> _saveBest(int value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_bestScoreKey, value);
  }

  void _newGame() {
    _runToken++;
    setState(() {
      _game.newGame();
      _thinking = false;
    });
  }

  void _setDifficulty(Difficulty difficulty) {
    if (difficulty == _game.difficulty) return;

    _runToken++;
    setState(() {
      _game.difficulty = difficulty;
      _game.newGame();
      _streak = 0;
      _thinking = false;
    });
  }

  void _onCellTap(int row, int col) {
    if (_game.isOver || _thinking) return;
    if (_game.turn != Disc.black) return;
    if (!_game.play(Move(row, col))) return;

    GameFeel.tick();
    setState(() {
      if (_game.isOver) {
        _recordResult();
      } else if (_game.turn == Disc.white) {
        _thinking = true;
      }
      // When white has to pass the turn is still black's, so no delay is
      // scheduled and the player simply moves again.
    });

    if (!_game.isOver && _game.turn == Disc.white) {
      unawaited(_runComputerMove());
    }
  }

  /// Plays the computer's reply, repeating while the player has to pass.
  Future<void> _runComputerMove() async {
    final token = ++_runToken;

    while (true) {
      await Future<void>.delayed(_thinkingDelay);
      if (!mounted || token != _runToken) return;

      if (_game.playComputerMove() == null) break;

      // The player may have no reply, in which case the computer moves
      // again rather than the game stalling.
      if (_game.isOver || _game.turn == Disc.black) break;
    }

    if (!mounted || token != _runToken) return;

    setState(() {
      _thinking = false;
      if (_game.isOver) _recordResult();
    });

    GameFeel.tick();
  }

  void _recordResult() {
    final winner = _game.winner;
    if (winner == Disc.black) {
      GameFeel.success();
      _streak++;
      if (_streak > _bestStreak) {
        _bestStreak = _streak;
        _saveBest(_bestStreak);
      }
    } else if (winner == Disc.white) {
      GameFeel.error();
      _streak = 0;
    }
    // A draw leaves the streak alone — it is neither won nor lost.
  }

  String _status(AppLocalizations l) {
    if (_game.isOver) {
      if (_game.isDraw) return l.g38DrawEach(_game.blackCount);
      return _game.winner == Disc.black
          ? l.g38YouWin(_game.blackCount, _game.whiteCount)
          : l.g38ComputerWins(_game.whiteCount, _game.blackCount);
    }
    if (_thinking) return l.commonComputerThinking;
    if (_game.lastTurnPassed) {
      return l.g38Passed;
    }
    return l.commonYourTurnBlack;
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final legal = _game.turn == Disc.black && !_game.isOver && !_thinking
        ? _game.legalMoves.toSet()
        : <Move>{};

    return GameScaffold(
      title: l.game38Name,
      rules: _rules(l),
      onRestart: _newGame,
      confirmRestart: !_game.isOver && _game.emptyCount < 60,
      actions: [
        PopupMenuButton<Difficulty>(
          icon: const Icon(Icons.tune),
          tooltip: l.commonDifficulty,
          initialValue: _game.difficulty,
          onSelected: _setDifficulty,
          itemBuilder: (_) => [
            for (final difficulty in Difficulty.values)
              PopupMenuItem(
                value: difficulty,
                child: Text(
                  levelName(l, difficulty),
                  textDirection: context.languageDirection,
                ),
              ),
          ],
        ),
      ],
      statusBar: ScoreBar(
        pills: [
          ScorePill(
            label: '${l.commonYou} ●',
            value: '${_game.blackCount}',
            highlighted: true,
          ),
          ScorePill(label: '${l.commonCpu} ○', value: '${_game.whiteCount}'),
          ScorePill(
            label: l.commonBest,
            value: '$_bestStreak',
            icon: Icons.emoji_events,
          ),
        ],
      ),
      banner: _game.isOver
          ? WinBanner(
              outcome: _game.winner == Disc.black
                  ? GameOutcome.won
                  : GameOutcome.lost,
              message: _game.isDraw
                  ? l.g38DrawBanner
                  : _game.winner == Disc.black
                  ? l.g38Won
                  : l.g38Lost,
              isNewRecord: _game.winner == Disc.black && _streak == _bestStreak,
              onPlayAgain: _newGame,
              playAgainLabel: l.commonPlayAgain,
            )
          : null,
      body: GameBoard(
        innerPadding: const EdgeInsets.all(Insets.sm),
        child: _Board(game: _game, legal: legal, onTap: _onCellTap),
      ),
      footer: Text(
        _status(l),
        textAlign: TextAlign.center,
        style: Theme.of(context).textTheme.bodyMedium,
        textDirection: context.languageDirection,
      ),
    );
  }
}

/// The 8×8 board.
class _Board extends StatelessWidget {
  final ReversiGame game;
  final Set<Move> legal;
  final void Function(int row, int col) onTap;

  const _Board({required this.game, required this.legal, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 1,
      child: DecoratedBox(
        // The classic green table as a comic panel: the ink shows through
        // the gaps as the grid lines.
        decoration: ComicInk.of(
          context,
        ).tile(fill: GameColors.ink, radius: Corners.md, width: 3, depth: 4),
        child: Padding(
          padding: const EdgeInsets.all(Insets.xs),
          child: Column(
            children: [
              for (var row = 0; row < ReversiGame.size; row++)
                Expanded(
                  child: Row(
                    children: [
                      for (var col = 0; col < ReversiGame.size; col++)
                        Expanded(
                          child: _Square(
                            disc: game.discAt(row, col),
                            row: row,
                            col: col,
                            isLegal: legal.contains(Move(row, col)),
                            onTap: onTap,
                          ),
                        ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

/// A single square, with its disc or a hint dot.
class _Square extends StatelessWidget {
  final Disc? disc;
  final int row;
  final int col;
  final bool isLegal;
  final void Function(int row, int col) onTap;

  const _Square({
    required this.disc,
    required this.row,
    required this.col,
    required this.isLegal,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: _describe(context.l10n),
      button: isLegal,
      excludeSemantics: true,
      onTap: () => onTap(row, col),
      child: GestureDetector(
        onTap: () => onTap(row, col),
        child: Padding(
          padding: const EdgeInsets.all(1),
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: GameColors.success,
              borderRadius: BorderRadius.circular(Corners.xs),
            ),
            child: Center(
              child: disc == null
                  ? (isLegal
                        ? FractionallySizedBox(
                            widthFactor: 0.28,
                            heightFactor: 0.28,
                            child: DecoratedBox(
                              decoration: BoxDecoration(
                                color: const Color(
                                  0xFFFFFBF0,
                                ).withValues(alpha: 0.55),
                                shape: BoxShape.circle,
                              ),
                            ),
                          )
                        : null)
                  : FractionallySizedBox(
                      widthFactor: 0.82,
                      heightFactor: 0.82,
                      child: AnimatedContainer(
                        duration: motion(context, Motion.quick),
                        curve: Motion.standard,
                        decoration: BoxDecoration(
                          // Inked discs on a hard shadow.
                          color: disc == Disc.black
                              ? GameColors.ink
                              : const Color(0xFFFFFBF0),
                          shape: BoxShape.circle,
                          border: Border.all(color: GameColors.ink, width: 2),
                          boxShadow: const [
                            BoxShadow(
                              offset: Offset(2, 2),
                              color: Color(0xFF04040C),
                            ),
                          ],
                        ),
                      ),
                    ),
            ),
          ),
        ),
      ),
    );
  }

  String _describe(AppLocalizations l) {
    final content = switch (disc) {
      Disc.black => l.g38BlackDisc,
      Disc.white => l.g38WhiteDisc,
      null =>
        isLegal
            ? l.commonCellState(l.commonEmpty, l.g38Playable)
            : l.commonEmpty,
    };

    return l.commonCellState(l.commonCellAt(row + 1, col + 1), content);
  }
}
