import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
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

GameRules _rules(AppLocalizations l) => GameRules(
  objective: l.g17Objective,
  rules: [l.g17Rule1, l.g17Rule2, l.g17Rule3, l.g17Rule4],
  tips: [l.g17Tip1, l.g17Tip2],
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
        GameFeel.tick();
      case FlipResult.matched:
        GameFeel.tap();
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
    GameFeel.success();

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
    final l = context.l10n;
    return GameScaffold(
      title: l.game17Name,
      rules: _rules(l),
      onRestart: _newGame,
      confirmRestart: _game.moves > 0 && !_game.isWon,
      actions: [
        PopupMenuButton<MemoryLevel>(
          icon: const Icon(Icons.tune),
          tooltip: l.commonBoardSize,
          initialValue: _level,
          onSelected: _newGame,
          itemBuilder: (_) => [
            for (final level in MemoryLevel.values)
              PopupMenuItem(
                value: level,
                child: Text(
                  l.commonLevelWithSize(
                    levelName(l, level),
                    level.columns,
                    level.rows,
                  ),
                  textDirection: context.languageDirection,
                ),
              ),
          ],
        ),
      ],
      statusBar: ScoreBar(
        pills: [
          ScorePill.number(
            label: l.commonMoves,
            value: _game.moves,
            highlighted: true,
          ),
          ScorePill.time(label: l.commonTime, value: _stopwatch.elapsed),
          ScorePill(
            label: l.commonPairs,
            value: '${_game.pairsFound}/${_game.pairCount}',
          ),
          ScorePill(
            label: l.commonBest,
            value: _bestMoves == null ? '—' : '$_bestMoves',
            icon: Icons.emoji_events,
          ),
        ],
      ),
      banner: _game.isWon
          ? WinBanner(
              outcome: GameOutcome.won,
              message: l.g17Won(
                _game.moves,
                ScorePill.formatDuration(_stopwatch.elapsed),
              ),
              isNewRecord: _isNewRecord,
              onPlayAgain: _newGame,
              playAgainLabel: l.g17NewDeal,
            )
          : null,
      body: GameBoard(
        innerPadding: const EdgeInsets.all(Insets.xs),
        child: _CardGrid(game: _game, level: _level, onTap: _onTap),
      ),
      footer: Text(
        _bestSeconds == null
            ? l.g17Hint
            : l.commonBestTime(
                ScorePill.formatDuration(Duration(seconds: _bestSeconds!)),
              ),
        textAlign: TextAlign.center,
        style: Theme.of(context).textTheme.bodySmall,
        textDirection: context.languageDirection,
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
      label: _describe(context.l10n),
      button: true,
      excludeSemantics: true,
      child: GestureDetector(
        onTap: () => onTap(index),
        child: Padding(
          padding: const EdgeInsets.all(3),
          child: AnimatedContainer(
            duration: motion(context, Motion.quick),
            curve: Motion.standard,
            // Inked cards: backs stand raised, faces lie on paper, and
            // matched pairs settle flat into green so found pairs stop
            // competing for attention with the ones still in play.
            decoration: ComicInk.of(context).tile(
              fill: card.matched
                  ? GameColors.successLight.withValues(alpha: 0.45)
                  : revealed
                  ? surface.cell
                  : scheme.primary,
              radius: Corners.md,
              width: 2.5,
              depth: card.matched ? 0 : 3,
            ),
            child: Center(
              child: AnimatedSwitcher(
                duration: motion(context, Motion.quick),
                child: revealed
                    ? FittedBox(
                        key: ValueKey(card.symbol),
                        fit: BoxFit.scaleDown,
                        child: Padding(
                          padding: const EdgeInsets.all(Insets.xs),
                          child: Text(
                            _symbols[card.symbol % _symbols.length],
                            style: const TextStyle(fontSize: 32),
                            textDirection: context.languageDirection,
                          ),
                        ),
                      )
                    : FittedBox(
                        key: const ValueKey('back'),
                        fit: BoxFit.scaleDown,
                        child: Text(
                          '?',
                          style: context.look.text.display(
                            34,
                            color: scheme.onPrimary,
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

  /// Cards are identified by position, which is both what a screen reader
  /// needs and how the widget tests target a specific card.
  String _describe(AppLocalizations l) {
    final state = card.matched
        ? l.g17Matched
        : card.faceUp
        ? l.g17FaceUp
        : l.g17FaceDown;

    return card.isRevealed
        ? l.g17CardSymbol(index + 1, state, card.symbol + 1)
        : l.g17Card(index + 1, state);
  }
}
