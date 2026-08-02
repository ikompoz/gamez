import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/design/design.dart';
import 'logic.dart';

/// Simon Says — watch a growing colour sequence, then repeat it.
///
/// Presentation only; the rules live in [SimonGame].
class GameScreen extends StatefulWidget {
  /// Seeded source for the sequence, injected by tests so a run is
  /// reproducible. Production uses an unseeded [Random].
  final Random? random;

  const GameScreen({super.key, this.random});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

const _rules = GameRules(
  objective: 'Repeat the colour sequence. It grows by one every round.',
  rules: [
    'Watch the pads light up in order.',
    'Tap them back in the same order.',
    'One wrong pad ends the run.',
    'The sequence speeds up every five rounds.',
  ],
  tips: [
    'Say the colours out loud — sound is easier to hold than sight.',
    'Chunk long sequences into pairs rather than memorising a list.',
  ],
);

/// Pad colours, in the order of [Pad.values].
const _padColors = <Color>[
  Color(0xFFE53935),
  Color(0xFF1E88E5),
  Color(0xFF43A047),
  Color(0xFFFDD835),
];

class _GameScreenState extends State<GameScreen> {
  static const _bestScoreKey = 'game_16_bestscore';

  late SimonGame _game;
  int _bestLevel = 0;
  Pad? _lit;

  /// Guards async playback against a restart landing mid-sequence.
  ///
  /// Every scheduled step captures this and bails if it has moved on, so a
  /// cancelled playback cannot light pads on the new game.
  int _runToken = 0;

  @override
  void initState() {
    super.initState();
    _game = SimonGame(random: widget.random);
    _loadBest();
  }

  @override
  void dispose() {
    // Invalidates any in-flight playback step.
    _runToken++;
    super.dispose();
  }

  Future<void> _loadBest() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() => _bestLevel = prefs.getInt(_bestScoreKey) ?? 0);
  }

  Future<void> _saveBest(int value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_bestScoreKey, value);
  }

  void _newGame() {
    _runToken++;
    setState(() {
      _game.newGame();
      _lit = null;
    });
  }

  void _start() {
    if (!_game.startRound()) return;
    setState(() {});
    unawaited(_playSequence());
  }

  /// Lights each pad in turn, then hands control to the player.
  Future<void> _playSequence() async {
    final token = ++_runToken;

    // A beat before playback so the round change registers.
    if (!await _wait(const Duration(milliseconds: 600), token)) return;

    for (final pad in _game.sequence) {
      setState(() => _lit = pad);
      HapticFeedback.selectionClick();
      if (!await _wait(_game.showDuration, token)) return;

      setState(() => _lit = null);
      if (!await _wait(_game.pauseDuration, token)) return;
    }

    if (!mounted || token != _runToken) return;
    setState(_game.finishShowing);
  }

  /// Sleeps, returning false if the widget went away or playback was
  /// superseded while waiting.
  Future<bool> _wait(Duration duration, int token) async {
    await Future<void>.delayed(duration);
    return mounted && token == _runToken;
  }

  void _press(Pad pad) {
    final result = _game.press(pad);
    if (result == PressResult.ignored) return;

    setState(() => _lit = pad);
    final token = _runToken;
    unawaited(
      _wait(const Duration(milliseconds: 180), token).then((alive) {
        if (alive) setState(() => _lit = null);
      }),
    );

    switch (result) {
      case PressResult.correct:
        HapticFeedback.selectionClick();
      case PressResult.roundComplete:
        HapticFeedback.lightImpact();
        _recordBest();
        unawaited(
          _wait(const Duration(milliseconds: 550), token).then((alive) {
            // startRound refuses once the game is over, so a stale timer
            // cannot resurrect a lost run.
            if (alive && _game.startRound()) {
              setState(() {});
              unawaited(_playSequence());
            }
          }),
        );
      case PressResult.wrong:
        HapticFeedback.heavyImpact();
        setState(() {});
      case PressResult.ignored:
        break;
    }
  }

  void _recordBest() {
    if (_game.level <= _bestLevel) return;
    _bestLevel = _game.level;
    _saveBest(_bestLevel);
  }

  bool get _isNewRecord => _game.level > 0 && _game.level == _bestLevel;

  String get _statusText => switch (_game.phase) {
        SimonPhase.idle => 'Press Start to play',
        SimonPhase.showing => 'Watch the sequence…',
        SimonPhase.input => 'Your turn — ${_game.remaining} to go',
        SimonPhase.gameOver => 'Game over',
      };

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return GameScaffold(
      title: 'Simon Says',
      rules: _rules,
      onRestart: _newGame,
      confirmRestart: _game.level > 0 && !_game.isGameOver,
      statusBar: ScoreBar(
        pills: [
          ScorePill.number(
            label: 'Level',
            value: _game.level,
            highlighted: true,
          ),
          ScorePill(
            label: 'Best',
            value: _bestLevel == 0 ? '—' : '$_bestLevel',
            icon: Icons.emoji_events,
          ),
        ],
      ),
      banner: _game.isGameOver
          ? WinBanner(
              outcome: GameOutcome.lost,
              message: 'You reached level ${_game.level}',
              isNewRecord: _isNewRecord,
              onPlayAgain: _newGame,
              playAgainLabel: 'Play Again',
            )
          : null,
      body: GameBoard(
        innerPadding: const EdgeInsets.all(Insets.sm),
        child: _PadGrid(
          lit: _lit,
          interactive: _game.phase == SimonPhase.input,
          onPress: _press,
        ),
      ),
      footer: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            _statusText,
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium,
          ),
          if (_game.phase == SimonPhase.idle) ...[
            const SizedBox(height: Insets.sm),
            FilledButton.icon(
              onPressed: _start,
              icon: const Icon(Icons.play_arrow),
              label: const Text('Start'),
            ),
          ],
        ],
      ),
    );
  }
}

/// The 2×2 grid of coloured pads.
class _PadGrid extends StatelessWidget {
  final Pad? lit;
  final bool interactive;
  final ValueChanged<Pad> onPress;

  const _PadGrid({
    required this.lit,
    required this.interactive,
    required this.onPress,
  });

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 1,
      child: Column(
        children: [
          for (var row = 0; row < 2; row++)
            Expanded(
              child: Row(
                children: [
                  for (var col = 0; col < 2; col++)
                    Expanded(
                      child: _PadButton(
                        pad: Pad.values[row * 2 + col],
                        isLit: lit == Pad.values[row * 2 + col],
                        interactive: interactive,
                        onPress: onPress,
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

/// A single colour pad.
class _PadButton extends StatelessWidget {
  final Pad pad;
  final bool isLit;
  final bool interactive;
  final ValueChanged<Pad> onPress;

  const _PadButton({
    required this.pad,
    required this.isLit,
    required this.interactive,
    required this.onPress,
  });

  @override
  Widget build(BuildContext context) {
    final color = _padColors[pad.index];

    return Semantics(
      label: '${pad.label}${isLit ? ', lit' : ''}',
      button: true,
      enabled: interactive,
      excludeSemantics: true,
      child: GestureDetector(
        // Always wired: the logic refuses out-of-turn presses, and a dead
        // gesture area makes the pads feel broken while the sequence plays.
        onTap: () => onPress(pad),
        child: Padding(
          padding: const EdgeInsets.all(Insets.xs),
          child: AnimatedContainer(
            duration: Motion.instant,
            decoration: BoxDecoration(
              // Three states read at a glance: lit, ready, and waiting.
              color: color.withValues(
                alpha: isLit
                    ? 1.0
                    : interactive
                        ? 0.72
                        : 0.32,
              ),
              borderRadius: BorderRadius.circular(Corners.lg),
              boxShadow: isLit
                  ? [
                      BoxShadow(
                        color: color.withValues(alpha: 0.8),
                        blurRadius: 24,
                        spreadRadius: 2,
                      ),
                    ]
                  : const [],
            ),
            child: Center(
              child: Text(
                pad.label,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.white.withValues(alpha: isLit ? 1.0 : 0.7),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
