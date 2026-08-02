import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/design/design.dart';
import 'logic.dart';

/// Memory Match — turn cards two at a time and find every pair.
///
/// Presentation only; the rules live in [MemoryGame].
class GameScreen extends StatefulWidget {
  /// Seeded shuffle, injected by tests so a deal is reproducible.
  final Random? random;

  const GameScreen({super.key, this.random});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

const _rules = GameRules(
  objective: 'Find every matching pair in as few moves as you can.',
  rules: [
    'Tap a card to turn it face up.',
    'Turn two cards: if they match they stay up.',
    'If they do not match, both turn back over.',
    'A move is one pair of cards turned.',
  ],
  tips: [
    'Work a corner at a time — position is easier to recall than symbol.',
    'When you turn a new card, name what it is and where it sits.',
  ],
);

/// Symbols used for the card faces, indexed by [MemoryCard.symbol].
const _symbols = <String>[
  '🐶', '🐱', '🐭', '🐹', '🐰', '🦊', '🐻', '🐼', //
  '🐨', '🐯', '🦁', '🐮', '🐷', '🐸', '🐵', '🦉',
];

class _GameScreenState extends State<GameScreen> {
  static const _bestTimeKey = 'game_17_besttime';
  static const _bestScoreKey = 'game_17_bestscore';

  /// How long a mismatched pair stays visible before turning back.
  static const _peekDuration = Duration(milliseconds: 900);

  late MemoryGame _game;
  MemoryLevel _level = MemoryLevel.easy;

  final Stopwatch _stopwatch = Stopwatch();
  Timer? _ticker;
  Timer? _peekTimer;

  int? _bestMoves;
  int? _bestSeconds;

  @override
  void initState() {
    super.initState();
    _game = MemoryGame(level: _level, random: widget.random);
    _loadBest();
  }

  @override
  void dispose() {
    _ticker?.cancel();
    _peekTimer?.cancel();
    _stopwatch.stop();
    super.dispose();
  }

  Future<void> _loadBest() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;

    setState(() {
      final moves = prefs.getInt(_bestScoreKey);
      final seconds = prefs.getInt(_bestTimeKey);
      _bestMoves = (moves == null || moves == 0) ? null : moves;
      _bestSeconds = (seconds == null || seconds == 0) ? null : seconds;
    });
  }

  Future<void> _saveBest() async {
    final prefs = await SharedPreferences.getInstance();
    if (_bestMoves != null) await prefs.setInt(_bestScoreKey, _bestMoves!);
    if (_bestSeconds != null) await prefs.setInt(_bestTimeKey, _bestSeconds!);
  }

  /// Starts the clock on the first flip, so staring at the board is free.
  void _startClockIfNeeded() {
    if (_stopwatch.isRunning) return;

    _stopwatch.start();
    _ticker = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted) setState(() {});
    });
  }

  void _stopClock() {
    _ticker?.cancel();
    _ticker = null;
    _stopwatch.stop();
  }

  void _newGame([MemoryLevel? level]) {
    _peekTimer?.cancel();
    _stopClock();
    _stopwatch.reset();

    setState(() {
      if (level != null && level != _level) {
        _level = level;
        _game = MemoryGame(level: _level, random: widget.random);
      } else {
        _game.newGame();
      }
    });
  }

  void _onTap(int index) {
    final result = _game.flip(index);
    if (result == FlipResult.ignored) return;

    _startClockIfNeeded();
    setState(() {});

    switch (result) {
      case FlipResult.firstCard:
        HapticFeedback.selectionClick();
      case FlipResult.matched:
        HapticFeedback.lightImpact();
        if (_game.isWon) _onWin();
      case FlipResult.mismatched:
        // Held face up long enough to memorise, then turned back.
        _peekTimer = Timer(_peekDuration, () {
          if (!mounted) return;
          setState(_game.resolve);
        });
      case FlipResult.ignored:
        break;
    }
  }

  void _onWin() {
    _stopClock();
    HapticFeedback.mediumImpact();

    // Moves and time are tracked separately: a careful player and a fast one
    // each have a record worth chasing.
    if (_bestMoves == null || _game.moves < _bestMoves!) {
      _bestMoves = _game.moves;
    }
    final seconds = _stopwatch.elapsed.inSeconds;
    if (_bestSeconds == null || seconds < _bestSeconds!) {
      _bestSeconds = seconds;
    }
    _saveBest();
  }

  bool get _isNewRecord => _game.isWon && _bestMoves == _game.moves;

  @override
  Widget build(BuildContext context) {
    return GameScaffold(
      title: 'Memory Match',
      rules: _rules,
      onRestart: _newGame,
      confirmRestart: _game.moves > 0 && !_game.isWon,
      actions: [
        PopupMenuButton<MemoryLevel>(
          icon: const Icon(Icons.tune),
          tooltip: 'Board size',
          initialValue: _level,
          onSelected: _newGame,
          itemBuilder: (_) => [
            for (final level in MemoryLevel.values)
              PopupMenuItem(
                value: level,
                child: Text(
                  '${level.label} · ${level.columns}×${level.rows}',
                ),
              ),
          ],
        ),
      ],
      statusBar: ScoreBar(
        pills: [
          ScorePill.number(
            label: 'Moves',
            value: _game.moves,
            highlighted: true,
          ),
          ScorePill.time(label: 'Time', value: _stopwatch.elapsed),
          ScorePill(
            label: 'Pairs',
            value: '${_game.pairsFound}/${_game.pairCount}',
          ),
          ScorePill(
            label: 'Best',
            value: _bestMoves == null ? '—' : '$_bestMoves',
            icon: Icons.emoji_events,
          ),
        ],
      ),
      banner: _game.isWon
          ? WinBanner(
              outcome: GameOutcome.won,
              message: 'All pairs found in ${_game.moves} moves · '
                  '${ScorePill.formatDuration(_stopwatch.elapsed)}',
              isNewRecord: _isNewRecord,
              onPlayAgain: _newGame,
              playAgainLabel: 'New Deal',
            )
          : null,
      body: GameBoard(
        innerPadding: const EdgeInsets.all(Insets.xs),
        child: _CardGrid(game: _game, level: _level, onTap: _onTap),
      ),
      footer: Text(
        _bestSeconds == null
            ? 'Tap two cards to find a pair.'
            : 'Best time: ${ScorePill.formatDuration(
                Duration(seconds: _bestSeconds!),
              )}',
        textAlign: TextAlign.center,
        style: Theme.of(context).textTheme.bodySmall,
      ),
    );
  }
}

/// The grid of cards.
class _CardGrid extends StatelessWidget {
  final MemoryGame game;
  final MemoryLevel level;
  final ValueChanged<int> onTap;

  const _CardGrid({
    required this.game,
    required this.level,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: level.columns / level.rows,
      child: Column(
        children: [
          for (var row = 0; row < level.rows; row++)
            Expanded(
              child: Row(
                children: [
                  for (var col = 0; col < level.columns; col++)
                    Expanded(
                      child: _CardTile(
                        index: row * level.columns + col,
                        card: game.cardAt(row * level.columns + col),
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

/// A single card, flipping between its back and its face.
class _CardTile extends StatelessWidget {
  final int index;
  final MemoryCard card;
  final ValueChanged<int> onTap;

  const _CardTile({
    required this.index,
    required this.card,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final surface = GameSurface.of(context);
    final revealed = card.isRevealed;

    return Semantics(
      label: _describe(),
      button: true,
      excludeSemantics: true,
      child: GestureDetector(
        onTap: () => onTap(index),
        child: Padding(
          padding: const EdgeInsets.all(3),
          child: AnimatedContainer(
            duration: Motion.quick,
            curve: Motion.standard,
            decoration: BoxDecoration(
              // Matched cards settle into a calm green so found pairs stop
              // competing for attention with the ones still in play.
              color: card.matched
                  ? GameColors.success.withValues(alpha: 0.28)
                  : revealed
                      ? surface.cell
                      : scheme.primary.withValues(alpha: 0.75),
              borderRadius: BorderRadius.circular(Corners.md),
              border: Border.all(
                color: card.matched
                    ? GameColors.success
                    : surface.gridLine,
                width: card.matched ? 2 : 1,
              ),
            ),
            child: Center(
              child: AnimatedSwitcher(
                duration: Motion.quick,
                child: revealed
                    ? FittedBox(
                        key: ValueKey(card.symbol),
                        fit: BoxFit.scaleDown,
                        child: Padding(
                          padding: const EdgeInsets.all(Insets.xs),
                          child: Text(
                            _symbols[card.symbol % _symbols.length],
                            style: const TextStyle(fontSize: 32),
                          ),
                        ),
                      )
                    : Icon(
                        Icons.question_mark,
                        key: const ValueKey('back'),
                        color: scheme.onPrimary.withValues(alpha: 0.55),
                      ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// Cards are identified by position, which is both what a screen reader
  /// needs and how the widget tests target a specific card.
  String _describe() {
    final state = card.matched
        ? 'matched'
        : card.faceUp
            ? 'face up'
            : 'face down';
    final face = card.isRevealed
        ? ', symbol ${card.symbol + 1}'
        : '';

    return 'Card ${index + 1}, $state$face';
  }
}
