import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/design/design.dart';
import 'logic.dart';

/// Dots & Boxes — draw edges, close boxes, take another turn.
///
/// Presentation only; the rules live in [DotsAndBoxesGame].
class GameScreen extends StatefulWidget {
  /// Seeded deal, injected by tests so a game is reproducible.
  final Random? random;

  const GameScreen({super.key, this.random});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

GameRules _rules(AppLocalizations l) => GameRules(
  objective: l.g35Objective,
  rules: [l.g35Rule1, l.g35Rule2, l.g35Rule3, l.g35Rule4],
  tips: [l.g35Tip1, l.g35Tip2],
);

class _GameScreenState extends State<GameScreen> {
  static const _bestScoreKey = 'game_35_bestscore';

  /// How long the computer appears to think, so its move is noticed.
  static const _thinkingDelay = Duration(milliseconds: 420);

  late DotsAndBoxesGame _game;
  Difficulty _difficulty = Difficulty.medium;

  int _bestStreak = 0;

  /// True while the computer's move is pending.
  bool _thinking = false;

  /// Guards the pending move against a restart landing mid-think.
  int _runToken = 0;

  @override
  void initState() {
    super.initState();
    _game = DotsAndBoxesGame(difficulty: _difficulty, random: widget.random);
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

  void _newGame([Difficulty? difficulty]) {
    _runToken++;
    setState(() {
      if (difficulty != null && difficulty != _difficulty) {
        _difficulty = difficulty;
        _game = DotsAndBoxesGame(
          difficulty: _difficulty,
          random: widget.random,
        );
      } else {
        _game.newGame();
      }
      _thinking = false;
    });
  }

  void _onEdgeTap(Edge edge) {
    if (_game.isOver || _thinking) return;
    if (_game.turn != Player.human) return;
    if (_game.isDrawn(edge)) return;

    final claimed = _game.play(edge);
    GameFeel.tick();

    setState(() {
      if (_game.isOver) {
        _recordIfWon();
      } else if (_game.turn == Player.computer) {
        _thinking = true;
      }
    });

    // A capture keeps the turn, so the computer only replies when the turn
    // actually passed.
    if (!_game.isOver && claimed.isEmpty) {
      unawaited(_runComputerTurn());
    }
  }

  /// Plays the computer's moves until the turn comes back.
  ///
  /// It may capture several boxes in a row, and each capture keeps its
  /// turn, so this loops rather than moving once.
  Future<void> _runComputerTurn() async {
    final token = ++_runToken;

    while (true) {
      await Future<void>.delayed(_thinkingDelay);
      if (!mounted || token != _runToken) return;

      if (_game.isOver || _game.turn != Player.computer) break;

      _game.playComputerMove();
      setState(() {});
      GameFeel.tick();
    }

    if (!mounted || token != _runToken) return;

    setState(() {
      _thinking = false;
      if (_game.isOver) _recordIfWon();
    });
  }

  void _recordIfWon() {
    if (_game.winner == Player.human) {
      GameFeel.success();
      if (_game.humanWins > _bestStreak) {
        _bestStreak = _game.humanWins;
        _saveBest(_bestStreak);
      }
    } else if (_game.winner == Player.computer) {
      GameFeel.error();
    }
  }

  String _status(AppLocalizations l) {
    if (_game.isOver) {
      if (_game.isDraw) return l.commonDraw;
      return _game.winner == Player.human
          ? l.commonYouWin
          : l.commonComputerWins;
    }
    if (_thinking) return l.commonComputerThinking;
    return l.g35YourTurn;
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return GameScaffold(
      title: l.game35Name,
      rules: _rules(l),
      onRestart: _newGame,
      confirmRestart:
          !_game.isOver && _game.availableEdges.length < _game.allEdges.length,
      actions: [
        PopupMenuButton<Difficulty>(
          icon: const Icon(Icons.tune),
          tooltip: l.commonDifficulty,
          initialValue: _difficulty,
          onSelected: _newGame,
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
          ScorePill.number(
            label: l.commonYou,
            value: _game.humanScore,
            highlighted: true,
          ),
          ScorePill.number(label: l.commonCpu, value: _game.computerScore),
          ScorePill(
            label: l.commonBest,
            value: '$_bestStreak',
            icon: Icons.emoji_events,
          ),
        ],
      ),
      banner: _game.isOver
          ? WinBanner(
              outcome: _game.winner == Player.human
                  ? GameOutcome.won
                  : GameOutcome.lost,
              message: _game.isDraw
                  ? l.g35Level(_game.humanScore)
                  : '${_game.humanScore}–${_game.computerScore}',
              isNewRecord:
                  _game.winner == Player.human &&
                  _game.humanWins == _bestStreak,
              onPlayAgain: _newGame,
              playAgainLabel: l.commonNewGame,
            )
          : null,
      body: GameBoard(
        innerPadding: const EdgeInsets.all(Insets.lg),
        child: _Board(game: _game, onEdgeTap: _onEdgeTap),
      ),
      footer: Text(
        _status(l),
        textAlign: TextAlign.center,
        style: Theme.of(context).textTheme.bodySmall,
        textDirection: context.languageDirection,
      ),
    );
  }
}

/// The dot lattice, drawn edges and claimed boxes.
///
/// Painted as one surface with a single hit-test picking the nearest edge:
/// edges are thin, so each needs a generous tap zone, and those zones
/// overlap.
class _Board extends StatelessWidget {
  final DotsAndBoxesGame game;
  final ValueChanged<Edge> onEdgeTap;

  const _Board({required this.game, required this.onEdgeTap});

  @override
  Widget build(BuildContext context) {
    final drawnEdges = {
      for (final e in game.allEdges)
        if (game.isDrawn(e)) e,
    };

    return AspectRatio(
      aspectRatio: 1,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final n = game.size;
          final step = constraints.maxWidth / n;

          Edge? edgeAt(Offset position) {
            final col = (position.dx / step).floor().clamp(0, n - 1);
            final row = (position.dy / step).floor().clamp(0, n - 1);

            final dx = position.dx - col * step;
            final dy = position.dy - row * step;

            final distances = <Edge, double>{
              Edge(EdgeKind.horizontal, row, col): dy,
              Edge(EdgeKind.horizontal, row + 1, col): step - dy,
              Edge(EdgeKind.vertical, row, col): dx,
              Edge(EdgeKind.vertical, row, col + 1): step - dx,
            };

            var best = distances.entries.first;
            for (final entry in distances.entries) {
              if (entry.value < best.value) best = entry;
            }

            // A tap well inside a box hits nothing, so a stray touch does
            // not draw an edge the player did not mean.
            return best.value <= step * 0.34 ? best.key : null;
          }

          return GestureDetector(
            // Each square or edge carries its own labelled node; the board-wide
            // detector would only add an unlabelled tap for screen readers.
            excludeFromSemantics: true,
            onTapDown: (details) {
              final edge = edgeAt(details.localPosition);
              if (edge != null) onEdgeTap(edge);
            },
            // The player's line and the computer's replies grow in.
            child: FreshBuilder<Edge>(
              items: drawnEdges,
              builder: (context, fresh, t, child) => CustomPaint(
                painter: _BoardPainter(
                  game: game,
                  fresh: fresh,
                  grow: t,
                  // Blue for you, red for the computer, in every colour set.
                  dotColor: ComicInk.of(context).line,
                  inkColor: ComicInk.of(context).line,
                  humanColor: GameColors.info,
                  computerColor: GameColors.danger,
                  emptyEdgeColor: ComicInk.of(
                    context,
                  ).line.withValues(alpha: 0.18),
                ),
                child: child,
              ),
              child: _EdgeSemantics(game: game, onEdgeTap: onEdgeTap),
            ),
          );
        },
      ),
    );
  }
}

/// Per-edge semantics so screen readers and tests can address individual
/// edges, which a single painted surface would otherwise hide.
class _EdgeSemantics extends StatelessWidget {
  final DotsAndBoxesGame game;
  final ValueChanged<Edge> onEdgeTap;

  const _EdgeSemantics({required this.game, required this.onEdgeTap});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        for (final edge in game.allEdges)
          Semantics(
            label: _describe(context.l10n, edge),
            button: true,
            excludeSemantics: true,
            onTap: () => onEdgeTap(edge),
            child: const SizedBox.shrink(),
          ),
      ],
    );
  }

  String _describe(AppLocalizations l, Edge edge) {
    final where = edge.kind == EdgeKind.horizontal
        ? l.g35EdgeAcross(edge.row + 1, edge.col + 1)
        : l.g35EdgeDown(edge.row + 1, edge.col + 1);

    return l.commonCellState(
      where,
      game.isDrawn(edge) ? l.g35Drawn : l.g35Open,
    );
  }
}

/// Draws the boxes, edges and dots.
class _BoardPainter extends CustomPainter {
  final DotsAndBoxesGame game;

  /// Edges just drawn, shown [grow] of the way from their first dot.
  final Set<Edge> fresh;
  final double grow;
  final Color dotColor;
  final Color humanColor;
  final Color computerColor;
  final Color emptyEdgeColor;
  final Color inkColor;

  const _BoardPainter({
    required this.inkColor,
    required this.game,
    this.fresh = const {},
    this.grow = 1,
    required this.dotColor,
    required this.humanColor,
    required this.computerColor,
    required this.emptyEdgeColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final n = game.size;
    final step = size.width / n;

    Offset dotAt(int row, int col) => Offset(col * step, row * step);

    // Claimed boxes, tinted by owner.
    for (var r = 0; r < n; r++) {
      for (var c = 0; c < n; c++) {
        final owner = game.ownerOf(r, c);
        if (owner == null) continue;

        canvas.drawRect(
          Rect.fromLTWH(c * step, r * step, step, step).deflate(step * 0.08),
          Paint()
            ..color = (owner == Player.human ? humanColor : computerColor)
                .withValues(alpha: 0.6),
        );
      }
    }

    // Undrawn edges, faint, so the lattice reads as tappable.
    final faint = Paint()
      ..color = emptyEdgeColor
      ..strokeWidth = step * 0.035
      ..strokeCap = StrokeCap.round;

    // Drawn edges are inked, whoever drew them.
    final drawn = Paint()
      ..color = inkColor
      ..strokeWidth = step * 0.08
      ..strokeCap = StrokeCap.round;

    for (final edge in game.allEdges) {
      final from = dotAt(edge.row, edge.col);
      final to = edge.kind == EdgeKind.horizontal
          ? dotAt(edge.row, edge.col + 1)
          : dotAt(edge.row + 1, edge.col);

      if (!game.isDrawn(edge)) {
        canvas.drawLine(from, to, faint);
      } else if (fresh.contains(edge)) {
        canvas.drawLine(from, to, faint);
        canvas.drawLine(from, Offset.lerp(from, to, grow)!, drawn);
      } else {
        canvas.drawLine(from, to, drawn);
      }
    }

    // Dots last, so they sit on top of the lines.
    final dot = Paint()..color = dotColor;
    for (var r = 0; r <= n; r++) {
      for (var c = 0; c <= n; c++) {
        canvas.drawCircle(dotAt(r, c), step * 0.065, dot);
      }
    }
  }

  @override
  bool shouldRepaint(_BoardPainter oldDelegate) => true;
}
