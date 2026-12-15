import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/design/design.dart';
import 'logic.dart';

/// Mancala (Kalah) — sow stones anticlockwise and fill your store.
///
/// Presentation only; the rules live in [MancalaGame].
class GameScreen extends StatefulWidget {
  /// Injected by tests so the opponent plays predictably.
  final Random? random;

  /// Set false in tests so the opponent replies without a timer.
  final bool animateOpponent;

  const GameScreen({super.key, this.random, this.animateOpponent = true});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

GameRules _rules(AppLocalizations l) => GameRules(
  objective: l.g45Objective,
  rules: [l.g45Rule1, l.g45Rule2, l.g45Rule3, l.g45Rule4, l.g45Rule5],
  tips: [l.g45Tip1, l.g45Tip2, l.g45Tip3],
);

class _GameScreenState extends State<GameScreen> {
  static const _bestScoreKey = 'game_45_bestscore';

  late MancalaGame _game;

  /// Highest score reached in a win, persisted. -1 means nothing yet.
  int _best = -1;
  bool _recorded = false;

  /// Set while the opponent's reply is pending, so taps are ignored.
  bool _thinking = false;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _game = MancalaGame(random: widget.random);
    _loadBest();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  Future<void> _loadBest() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() => _best = prefs.getInt(_bestScoreKey) ?? -1);
  }

  Future<void> _saveBest(int value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_bestScoreKey, value);
  }

  void _newGame() {
    _timer?.cancel();
    setState(() {
      _game.newGame();
      _recorded = false;
      _thinking = false;
    });
  }

  void _setDifficulty(Difficulty value) {
    setState(() => _game.difficulty = value);
  }

  void _recordIfWon() {
    if (!_game.isGameOver || _recorded) return;
    _recorded = true;
    if (_game.winner == Side.south) {
      GameFeel.success();
      if (_game.southScore > _best) {
        _best = _game.southScore;
        _saveBest(_best);
      }
    }
  }

  void _onPitTap(int index) {
    if (_thinking || !_game.canSow(index)) return;

    setState(() {
      final result = _game.sow(index)!;
      GameFeel.tick();
      if (result.captured > 0) GameFeel.success();
      _recordIfWon();
    });

    _scheduleOpponent();
  }

  /// Lets the opponent reply, pausing between moves so a chain of free
  /// turns is legible rather than resolving in one frame.
  ///
  /// [_thinking] is set once here and cleared in exactly one place, when
  /// the reply is over. Clearing it at each step instead leaves it stuck on
  /// whenever the opponent chains a free turn.
  void _scheduleOpponent() {
    if (_game.isGameOver || _game.turn != Side.north) return;

    if (!widget.animateOpponent) {
      while (!_game.isGameOver && _game.turn == Side.north) {
        if (_game.playOpponent() == null) break;
      }
      setState(_recordIfWon);
      return;
    }

    setState(() => _thinking = true);
    _playOpponentStep();
  }

  /// Plays one opponent move after a pause, then either continues the chain
  /// or hands the turn back.
  void _playOpponentStep() {
    _timer?.cancel();
    _timer = Timer(Motion.slow, () {
      if (!mounted) return;
      final moved = _game.playOpponent() != null;
      setState(_recordIfWon);

      if (moved && !_game.isGameOver && _game.turn == Side.north) {
        _playOpponentStep();
        return;
      }
      setState(() => _thinking = false);
    });
  }

  String _status(AppLocalizations l) {
    if (_game.isGameOver) {
      return _result(l);
    }
    if (_thinking) return l.g45Thinking;

    final last = _game.lastMove;
    if (last != null && last.captured > 0) {
      return l.g45Captured(last.captured);
    }
    if (last != null && last.extraTurn) {
      return _game.turn == Side.south ? l.g45FreeTurn : l.g45OpponentFreeTurn;
    }
    return l.g45YourTurn;
  }

  /// How the game ended.
  String _result(AppLocalizations l) => switch (_game.winner) {
    Side.south => l.g45YouWin(_game.southScore, _game.northScore),
    Side.north => l.g45OpponentWins(_game.northScore, _game.southScore),
    null => l.g45Draw(_game.southScore),
  };

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return GameScaffold(
      title: l.game45Name,
      rules: _rules(l),
      onRestart: _newGame,
      confirmRestart: _game.lastMove != null && !_game.isGameOver,
      actions: [
        PopupMenuButton<Difficulty>(
          icon: const Icon(Icons.tune),
          tooltip: l.commonDifficulty,
          onSelected: _setDifficulty,
          itemBuilder: (context) => [
            for (final level in Difficulty.values)
              CheckedPopupMenuItem(
                value: level,
                checked: _game.difficulty == level,
                child: Text(
                  levelName(l, level),
                  textDirection: context.languageDirection,
                ),
              ),
          ],
        ),
      ],
      statusBar: ScoreBar(
        pills: [
          ScorePill.number(
            label: l.commonYou,
            value: _game.southScore,
            highlighted: true,
          ),
          ScorePill.number(label: l.commonOpponent, value: _game.northScore),
          ScorePill(
            label: l.commonBest,
            value: _best < 0 ? '—' : '$_best',
            icon: Icons.emoji_events,
          ),
        ],
      ),
      banner: _game.isGameOver
          ? WinBanner(
              outcome: switch (_game.winner) {
                Side.south => GameOutcome.won,
                Side.north => GameOutcome.lost,
                null => GameOutcome.draw,
              },
              message: _result(l),
              detail: l.commonPlayingLevel(levelName(l, _game.difficulty)),
              isNewRecord:
                  _game.winner == Side.south && _best == _game.southScore,
              onPlayAgain: _newGame,
            )
          : null,
      body: _Board(
        game: _game,
        onPitTap: _onPitTap,
        enabled: !_thinking && !_game.isGameOver,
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

/// The two rows of pits with a store at each end.
///
/// North's row is drawn right to left so the sowing direction reads as a
/// single anticlockwise loop, which is how a physical board works.
class _Board extends StatelessWidget {
  final MancalaGame game;
  final ValueChanged<int> onPitTap;
  final bool enabled;

  const _Board({
    required this.game,
    required this.onPitTap,
    required this.enabled,
  });

  @override
  Widget build(BuildContext context) {
    return GameBoard(
      aspectRatio: 8 / 5,
      innerPadding: const EdgeInsets.all(Insets.sm),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final storeWidth = constraints.maxWidth * 0.15;

          return Row(
            children: [
              SizedBox(
                width: storeWidth,
                child: _Store(
                  side: Side.north,
                  count: game.northScore,
                  highlighted: game.turn == Side.north && !game.isGameOver,
                ),
              ),
              Expanded(
                child: Column(
                  children: [
                    Expanded(
                      child: Row(
                        children: [
                          // Right to left: pit 12 first.
                          for (var i = MancalaGame.pitsPerSide - 1; i >= 0; i--)
                            Expanded(
                              child: _Pit(
                                index: MancalaGame.pitIndex(Side.north, i),
                                label: context.l10n.g45OpponentPit(i + 1),
                                count: game.stonesAt(
                                  MancalaGame.pitIndex(Side.north, i),
                                ),
                                playable: false,
                                active:
                                    game.turn == Side.north && !game.isGameOver,
                                onTap: null,
                              ),
                            ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: Insets.sm,
                      ),
                      child: Divider(
                        height: 2,
                        thickness: 2,
                        color: ComicInk.of(context).line.withValues(alpha: 0.5),
                      ),
                    ),
                    Expanded(
                      child: Row(
                        children: [
                          for (var i = 0; i < MancalaGame.pitsPerSide; i++)
                            Expanded(
                              child: _Pit(
                                index: MancalaGame.pitIndex(Side.south, i),
                                label: context.l10n.g45YourPit(i + 1),
                                count: game.stonesAt(
                                  MancalaGame.pitIndex(Side.south, i),
                                ),
                                playable:
                                    enabled &&
                                    game.canSow(
                                      MancalaGame.pitIndex(Side.south, i),
                                    ),
                                active:
                                    game.turn == Side.south && !game.isGameOver,
                                onTap: () => onPitTap(
                                  MancalaGame.pitIndex(Side.south, i),
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(
                width: storeWidth,
                child: _Store(
                  side: Side.south,
                  count: game.southScore,
                  highlighted: game.turn == Side.south && !game.isGameOver,
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _Pit extends StatelessWidget {
  final int index;
  final String label;
  final int count;

  /// True when tapping this pit would make a move.
  final bool playable;

  /// True when this pit's owner is to move, used only for emphasis.
  final bool active;

  final VoidCallback? onTap;

  const _Pit({
    required this.index,
    required this.label,
    required this.count,
    required this.playable,
    required this.active,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final surface = GameSurface.of(context);
    final ink = ComicInk.of(context);
    final textColor = Theme.of(context).colorScheme.onSurface;

    return Semantics(
      label: playable
          ? context.l10n.commonCellState(
              context.l10n.g45Stones(count, label),
              context.l10n.commonPlayable,
            )
          : context.l10n.g45Stones(count, label),
      button: playable,
      excludeSemantics: true,
      onTap: playable ? onTap : null,
      child: Padding(
        padding: const EdgeInsets.all(Insets.xs / 2),
        child: GestureDetector(
          onTap: playable ? onTap : null,
          child: AnimatedContainer(
            duration: motion(context, Motion.quick),
            curve: Motion.standard,
            decoration: BoxDecoration(
              color: playable
                  ? Color.alphaBlend(
                      GameColors.success.withValues(alpha: 0.3),
                      surface.cell,
                    )
                  : surface.cell,
              shape: BoxShape.circle,
              border: Border.all(
                color: playable
                    ? GameColors.success
                    : ink.line.withValues(alpha: active ? 0.9 : 0.45),
                width: playable ? 2.5 : 1.6,
              ),
              boxShadow: playable
                  ? [BoxShadow(color: ink.shadow, offset: const Offset(2, 2))]
                  : null,
            ),
            child: Center(
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Padding(
                  padding: const EdgeInsets.all(Insets.xs),
                  child: Text(
                    '$count',
                    style: AppTypography.numeric(
                      size: 14,
                      weight: FontWeight.w900,
                      color: count == 0
                          ? textColor.withValues(alpha: 0.35)
                          : textColor,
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

class _Store extends StatelessWidget {
  final Side side;
  final int count;
  final bool highlighted;

  const _Store({
    required this.side,
    required this.count,
    required this.highlighted,
  });

  @override
  Widget build(BuildContext context) {
    final surface = GameSurface.of(context);
    final ink = ComicInk.of(context);
    final textColor = Theme.of(context).colorScheme.onSurface;
    final name = side == Side.south
        ? context.l10n.g45YourStore
        : context.l10n.g45OpponentStore;

    return Semantics(
      label: context.l10n.g45Stones(count, name),
      excludeSemantics: true,
      child: Padding(
        padding: const EdgeInsets.all(Insets.xs),
        child: AnimatedContainer(
          duration: motion(context, Motion.quick),
          curve: Motion.standard,
          decoration: ink.tile(
            fill: highlighted ? surface.highlight : surface.cell,
            radius: Corners.pill,
            width: highlighted ? 2.5 : 2,
            depth: highlighted ? 3 : 0,
          ),
          child: Center(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Padding(
                padding: const EdgeInsets.all(Insets.xs),
                child: Text(
                  '$count',
                  style: AppTypography.numeric(
                    size: 24,
                    weight: FontWeight.w900,
                    color: textColor,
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
