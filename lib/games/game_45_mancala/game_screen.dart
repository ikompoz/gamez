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

const _rules = GameRules(
  objective: 'Finish with more stones in your store than your opponent.',
  rules: [
    'Tap one of your six pits to pick up its stones.',
    'Stones are dropped one per pit going anticlockwise, into your own '
        'store but never your opponent’s.',
    'If the last stone lands in your store, you play again.',
    'If it lands in an empty pit on your side, you capture that stone and '
        'everything in the pit opposite.',
    'When one side runs out of stones, the other keeps what is left.',
  ],
  tips: [
    'Free turns chain — look for a pit whose count reaches your store '
        'exactly, then look again.',
    'An empty pit on your side is a trap waiting for a capture.',
    'Watch what a move leaves opposite your opponent’s empty pits.',
  ],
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

  String get _status {
    if (_game.isGameOver) {
      return switch (_game.winner) {
        Side.south => 'You win ${_game.southScore}–${_game.northScore}.',
        Side.north => 'Opponent wins ${_game.northScore}–${_game.southScore}.',
        null => 'A draw at ${_game.southScore} each.',
      };
    }
    if (_thinking) return 'Opponent thinking…';

    final last = _game.lastMove;
    if (last != null && last.captured > 0) {
      return 'Captured ${last.captured} stones.';
    }
    if (last != null && last.extraTurn) {
      return _game.turn == Side.south
          ? 'Free turn — go again.'
          : 'Opponent earned a free turn.';
    }
    return 'Your turn — tap one of your pits.';
  }

  @override
  Widget build(BuildContext context) {
    return GameScaffold(
      title: 'Mancala',
      rules: _rules,
      onRestart: _newGame,
      confirmRestart: _game.lastMove != null && !_game.isGameOver,
      actions: [
        PopupMenuButton<Difficulty>(
          icon: const Icon(Icons.tune),
          tooltip: 'Difficulty',
          onSelected: _setDifficulty,
          itemBuilder: (context) => [
            for (final level in Difficulty.values)
              CheckedPopupMenuItem(
                value: level,
                checked: _game.difficulty == level,
                child: Text(level.label),
              ),
          ],
        ),
      ],
      statusBar: ScoreBar(
        pills: [
          ScorePill.number(
            label: 'You',
            value: _game.southScore,
            highlighted: true,
          ),
          ScorePill.number(label: 'Opponent', value: _game.northScore),
          ScorePill(
            label: 'Best',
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
              message: switch (_game.winner) {
                Side.south => 'You win ${_game.southScore}–${_game.northScore}',
                Side.north =>
                  'Opponent wins ${_game.northScore}–${_game.southScore}',
                null => 'Drawn at ${_game.southScore} each',
              },
              detail: 'Playing ${_game.difficulty.label}',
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
        _status,
        textAlign: TextAlign.center,
        style: Theme.of(context).textTheme.bodyMedium,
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
    final surface = GameSurface.of(context);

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
                                label: 'Opponent pit ${i + 1}',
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
                        height: 1,
                        color: surface.gridLine.withValues(alpha: 0.6),
                      ),
                    ),
                    Expanded(
                      child: Row(
                        children: [
                          for (var i = 0; i < MancalaGame.pitsPerSide; i++)
                            Expanded(
                              child: _Pit(
                                index: MancalaGame.pitIndex(Side.south, i),
                                label: 'Your pit ${i + 1}',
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
    final textColor = Theme.of(context).colorScheme.onSurface;

    return Semantics(
      label:
          '$label, $count ${count == 1 ? "stone" : "stones"}'
          '${playable ? ", playable" : ""}',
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
                  ? GameColors.success.withValues(alpha: 0.20)
                  : surface.cell,
              shape: BoxShape.circle,
              border: Border.all(
                color: playable
                    ? GameColors.success
                    : surface.gridLine.withValues(alpha: active ? 0.8 : 0.4),
                width: playable ? 2 : 1,
              ),
            ),
            child: Center(
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Padding(
                  padding: const EdgeInsets.all(Insets.xs),
                  child: Text(
                    '$count',
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      fontFeatures: const [FontFeature.tabularFigures()],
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
    final textColor = Theme.of(context).colorScheme.onSurface;
    final name = side == Side.south ? 'Your store' : 'Opponent store';

    return Semantics(
      label: '$name, $count ${count == 1 ? "stone" : "stones"}',
      excludeSemantics: true,
      child: Padding(
        padding: const EdgeInsets.all(Insets.xs),
        child: AnimatedContainer(
          duration: motion(context, Motion.quick),
          curve: Motion.standard,
          decoration: BoxDecoration(
            color: highlighted
                ? GameColors.success.withValues(alpha: 0.16)
                : surface.cell,
            borderRadius: Corners.pillAll,
            border: Border.all(
              color: highlighted
                  ? GameColors.success
                  : surface.gridLine.withValues(alpha: 0.5),
              width: highlighted ? 2 : 1,
            ),
          ),
          child: Center(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Padding(
                padding: const EdgeInsets.all(Insets.xs),
                child: Text(
                  '$count',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w800,
                    fontFeatures: const [FontFeature.tabularFigures()],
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
