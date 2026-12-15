import 'dart:async';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/design/design.dart';
import 'logic.dart';

/// Tic-Tac-Toe — classic 3×3 against a perfect opponent, plus a 5×5
/// Gomoku variant.
///
/// Presentation only; the rules live in [TicTacToeGame].
class GameScreen extends StatefulWidget {
  /// Which variant to open on. Injected by tests.
  final Variant variant;

  const GameScreen({super.key, this.variant = Variant.classic});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

GameRules _rules(AppLocalizations l) => GameRules(
  objective: l.g36Objective,
  rules: [l.g36Rule1, l.g36Rule2, l.g36Rule3, l.g36Rule4],
  tips: [l.g36Tip1, l.g36Tip2],
);

class _GameScreenState extends State<GameScreen> {
  static const _bestScoreKey = 'game_36_bestscore';

  /// How long the computer appears to think, so its move is noticed.
  static const _thinkingDelay = Duration(milliseconds: 380);

  late TicTacToeGame _game;
  late Variant _variant;

  /// Best run of player wins, persisted across sessions.
  int _bestStreak = 0;

  /// Player wins in a row right now.
  int _streak = 0;

  /// True while the computer's move is pending.
  bool _thinking = false;

  /// Guards the pending move against a restart landing mid-think.
  int _runToken = 0;

  @override
  void initState() {
    super.initState();
    _variant = widget.variant;
    _game = TicTacToeGame(variant: _variant);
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

  void _newGame([Variant? variant]) {
    _runToken++;
    setState(() {
      if (variant != null && variant != _variant) {
        _variant = variant;
        _game = TicTacToeGame(variant: _variant);
        _streak = 0;
      } else {
        _game.newGame();
      }
      _thinking = false;
    });
  }

  void _onCellTap(int index) {
    if (_game.isOver || _thinking) return;
    if (_game.turn != Mark.x) return;
    if (!_game.play(index)) return;

    GameFeel.tick();
    setState(() {
      if (_game.isOver) {
        _recordResult();
      } else {
        _thinking = true;
      }
    });

    if (!_game.isOver) unawaited(_runComputerMove());
  }

  /// Plays the computer's reply after a beat.
  Future<void> _runComputerMove() async {
    final token = ++_runToken;

    await Future<void>.delayed(_thinkingDelay);
    if (!mounted || token != _runToken) return;

    _game.playComputerMove();

    setState(() {
      _thinking = false;
      if (_game.isOver) _recordResult();
    });

    GameFeel.tick();
  }

  void _recordResult() {
    if (_game.winner == Mark.x) {
      GameFeel.success();
      _streak++;
      if (_streak > _bestStreak) {
        _bestStreak = _streak;
        _saveBest(_bestStreak);
      }
    } else if (_game.winner == Mark.o) {
      GameFeel.error();
      _streak = 0;
    }
    // A draw leaves the streak alone — it is neither won nor lost.
  }

  String _status(AppLocalizations l) {
    if (_game.isDraw) return l.commonDraw;
    if (_game.winner == Mark.x) return l.commonYouWin;
    if (_game.winner == Mark.o) return l.commonComputerWins;
    if (_thinking) return l.commonComputerThinking;
    return l.g36YourTurn;
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return GameScaffold(
      title: variantName(l, _variant),
      rules: _rules(l),
      onRestart: _newGame,
      confirmRestart:
          !_game.isOver && _game.availableCells.length < _game.cellCount,
      actions: [
        PopupMenuButton<Variant>(
          icon: const Icon(Icons.grid_view),
          tooltip: l.g36Variant,
          initialValue: _variant,
          onSelected: _newGame,
          itemBuilder: (_) => [
            for (final variant in Variant.values)
              PopupMenuItem(
                value: variant,
                child: Text(
                  variantName(l, variant),
                  textDirection: context.languageDirection,
                ),
              ),
          ],
        ),
      ],
      statusBar: ScoreBar(
        pills: [
          ScorePill.number(
            label: l.commonStreak,
            value: _streak,
            highlighted: true,
          ),
          ScorePill(
            label: l.g36WinDrawLoss,
            value:
                '${_game.playerWins}/${_game.draws}/'
                '${_game.computerWins}',
          ),
          ScorePill(
            label: l.commonBest,
            value: '$_bestStreak',
            icon: Icons.emoji_events,
          ),
        ],
      ),
      banner: _game.isOver
          ? WinBanner(
              outcome: _game.winner == Mark.x
                  ? GameOutcome.won
                  : GameOutcome.lost,
              message: _game.isDraw
                  ? l.g36DrawBanner
                  : _game.winner == Mark.x
                  ? l.g36Won
                  : l.g36Lost,
              isNewRecord: _game.winner == Mark.x && _streak == _bestStreak,
              onPlayAgain: _newGame,
              playAgainLabel: l.commonPlayAgain,
            )
          : null,
      body: GameBoard(
        innerPadding: const EdgeInsets.all(Insets.sm),
        child: _Grid(game: _game, onTap: _onCellTap),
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

/// The board.
class _Grid extends StatelessWidget {
  final TicTacToeGame game;
  final ValueChanged<int> onTap;

  const _Grid({required this.game, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final winning = game.winningLine.toSet();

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
                      child: _Cell(
                        game: game,
                        index: row * game.size + col,
                        row: row,
                        col: col,
                        isWinning: winning.contains(row * game.size + col),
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
class _Cell extends StatelessWidget {
  final TicTacToeGame game;
  final int index;
  final int row;
  final int col;
  final bool isWinning;
  final ValueChanged<int> onTap;

  const _Cell({
    required this.game,
    required this.index,
    required this.row,
    required this.col,
    required this.isWinning,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final surface = GameSurface.of(context);
    final mark = game.markAt(index);

    return Semantics(
      label: _describe(context.l10n, mark),
      button: mark == null && !game.isOver,
      excludeSemantics: true,
      child: GestureDetector(
        onTap: () => onTap(index),
        child: Padding(
          padding: const EdgeInsets.all(2),
          child: AnimatedContainer(
            duration: motion(context, Motion.quick),
            curve: Motion.standard,
            // Inked comic tiles. The winning line lights up green so the
            // result is legible at a glance rather than read off the board.
            decoration: ComicInk.of(context).tile(
              fill: isWinning ? GameColors.successLight : surface.cell,
              radius: Corners.md,
              width: 2.5,
              depth: mark == null ? 0 : 3,
            ),
            child: Center(
              child: mark == null
                  ? null
                  : FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Padding(
                        padding: const EdgeInsets.all(6),
                        child: Text(
                          mark.symbol,
                          // Blue X, red O, in every colour set.
                          style: context.look.text.display(
                            48,
                            color: mark == Mark.x
                                ? GameColors.info
                                : GameColors.danger,
                          ),
                          textDirection: context.languageDirection,
                        ),
                      ),
                    ),
            ),
          ),
        ),
      ),
    );
  }

  String _describe(AppLocalizations l, Mark? mark) {
    return [
      l.commonCellAt(row + 1, col + 1),
      mark?.symbol ?? l.commonEmpty,
      if (isWinning) l.commonWinningLine,
    ].join(', ');
  }
}

/// [variant]'s name in [l]'s language.
String variantName(AppLocalizations l, Variant variant) => switch (variant) {
  Variant.classic => l.game36Name,
  Variant.gomoku => l.g36Gomoku,
};
