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

const _rules = GameRules(
  objective: 'Finish with more discs on the board than the computer.',
  rules: [
    'You are black (●) and always move first.',
    'A move must trap a line of the computer’s discs between the disc '
        'you place and one of your own.',
    'Every trapped disc flips to your colour, in all directions at once.',
    'With no legal move you pass, and the other side plays again.',
    'The game ends when neither side can move.',
  ],
  tips: [
    'Corners can never be flipped back — they are the strongest squares '
        'on the board.',
    'Avoid the squares next to an empty corner; they usually hand it over.',
    'Holding a big lead early is a trap. Fewer discs mid-game often means '
        'more choices later.',
  ],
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

  String get _status {
    if (_game.isOver) {
      if (_game.isDraw) return 'A draw — ${_game.blackCount} each.';
      return _game.winner == Disc.black
          ? 'You win ${_game.blackCount}–${_game.whiteCount}.'
          : 'The computer wins ${_game.whiteCount}–${_game.blackCount}.';
    }
    if (_thinking) return 'The computer is thinking…';
    if (_game.lastTurnPassed) {
      return 'The computer had no move — your turn again.';
    }
    return 'Your turn — you are black.';
  }

  @override
  Widget build(BuildContext context) {
    final legal = _game.turn == Disc.black && !_game.isOver && !_thinking
        ? _game.legalMoves.toSet()
        : <Move>{};

    return GameScaffold(
      title: 'Reversi',
      rules: _rules,
      onRestart: _newGame,
      confirmRestart: !_game.isOver && _game.emptyCount < 60,
      actions: [
        PopupMenuButton<Difficulty>(
          icon: const Icon(Icons.tune),
          tooltip: 'Difficulty',
          initialValue: _game.difficulty,
          onSelected: _setDifficulty,
          itemBuilder: (_) => [
            for (final difficulty in Difficulty.values)
              PopupMenuItem(value: difficulty, child: Text(difficulty.label)),
          ],
        ),
      ],
      statusBar: ScoreBar(
        pills: [
          ScorePill(
            label: 'You ●',
            value: '${_game.blackCount}',
            highlighted: true,
          ),
          ScorePill(label: 'CPU ○', value: '${_game.whiteCount}'),
          ScorePill(
            label: 'Best',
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
                  ? 'The board split evenly'
                  : _game.winner == Disc.black
                  ? 'You finished with more discs'
                  : 'The computer finished with more discs',
              isNewRecord: _game.winner == Disc.black && _streak == _bestStreak,
              onPlayAgain: _newGame,
              playAgainLabel: 'Play Again',
            )
          : null,
      body: GameBoard(
        innerPadding: const EdgeInsets.all(Insets.sm),
        child: _Board(game: _game, legal: legal, onTap: _onCellTap),
      ),
      footer: Text(
        _status,
        textAlign: TextAlign.center,
        style: Theme.of(context).textTheme.bodyMedium,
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
      label: _describe(),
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

  String _describe() {
    final content = switch (disc) {
      Disc.black => 'black',
      Disc.white => 'white',
      null => isLegal ? 'empty, playable' : 'empty',
    };

    return 'Row ${row + 1}, column ${col + 1}, $content';
  }
}
