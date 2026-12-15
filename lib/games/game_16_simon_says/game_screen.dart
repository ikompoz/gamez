import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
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

GameRules _rules(AppLocalizations l) => GameRules(
  objective: l.g16Objective,
  rules: [l.g16Rule1, l.g16Rule2, l.g16Rule3, l.g16Rule4],
  tips: [l.g16Tip1, l.g16Tip2],
);

/// Pad colours, in the order of [Pad.values].
const _padColors = <Color>[
  Color(0xFFFF3B3B),
  Color(0xFF2D7FF9),
  Color(0xFF20C05C),
  Color(0xFFFFD60A),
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
      GameFeel.tick();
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
        GameFeel.tick();
      case PressResult.roundComplete:
        GameFeel.tap();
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
        GameFeel.error();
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

  String _statusText(AppLocalizations l) => switch (_game.phase) {
    SimonPhase.idle => l.g16PressStart,
    SimonPhase.showing => l.g16Watch,
    SimonPhase.input => l.g16YourTurn(_game.remaining),
    SimonPhase.gameOver => l.commonGameOver,
  };

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final theme = Theme.of(context);

    return GameScaffold(
      title: l.game16Name,
      rules: _rules(l),
      onRestart: _newGame,
      confirmRestart: _game.level > 0 && !_game.isGameOver,
      statusBar: ScoreBar(
        pills: [
          ScorePill.number(
            label: l.commonLevel,
            value: _game.level,
            highlighted: true,
          ),
          ScorePill(
            label: l.commonBest,
            value: _bestLevel == 0 ? '—' : '$_bestLevel',
            icon: Icons.emoji_events,
          ),
        ],
      ),
      banner: _game.isGameOver
          ? WinBanner(
              outcome: GameOutcome.lost,
              message: l.g16Reached(_game.level),
              isNewRecord: _isNewRecord,
              onPlayAgain: _newGame,
              playAgainLabel: l.commonPlayAgain,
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
            _statusText(l),
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium,
            textDirection: context.languageDirection,
          ),
          if (_game.phase == SimonPhase.idle) ...[
            const SizedBox(height: Insets.sm),
            FilledButton.icon(
              onPressed: _start,
              icon: const Icon(Icons.play_arrow),
              label: Text(
                l.commonStart,
                textDirection: context.languageDirection,
              ),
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
    final ink = ComicInk.of(context);
    final l = context.l10n;
    final name = padName(l, pad);
    const depth = 6.0;

    return Semantics(
      label: isLit ? l.g16Lit(name) : name,
      button: true,
      enabled: interactive,
      excludeSemantics: true,
      child: GestureDetector(
        // Always wired: the logic refuses out-of-turn presses, and a dead
        // gesture area makes the pads feel broken while the sequence plays.
        onTap: () => onPress(pad),
        child: Padding(
          padding: const EdgeInsets.all(Insets.xs),
          // Three states read at a glance: lit (full colour, pressed down
          // into its shadow), ready (pale, raised) and waiting (paler).
          child: AnimatedContainer(
            duration: motion(context, Motion.instant),
            transform: Matrix4.translationValues(
              isLit ? depth : 0,
              isLit ? depth : 0,
              0,
            ),
            decoration: ink.tile(
              fill: isLit
                  ? color
                  : Color.lerp(
                      color,
                      const Color(0xFFFFFBF0),
                      interactive ? 0.45 : 0.7,
                    )!,
              radius: Corners.lg,
              width: 3,
              depth: isLit ? 0 : depth,
            ),
            child: Center(
              child: Text(
                name,
                style: context.look.text.display(
                  22,
                  // Every pad, lit or resting, is light enough for ink.
                  color: GameColors.ink,
                ),
                textDirection: context.languageDirection,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// A pad's colour in the player's language.
String padName(AppLocalizations l, Pad pad) => switch (pad) {
  Pad.red => l.commonColorRed,
  Pad.blue => l.commonColorBlue,
  Pad.green => l.commonColorGreen,
  Pad.yellow => l.commonColorYellow,
};
