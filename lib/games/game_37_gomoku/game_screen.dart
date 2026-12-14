import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/design/design.dart';
import 'logic.dart';

/// Gomoku — five in a row on a 15×15 board against the computer.
///
/// Presentation only; the rules live in [GomokuGame].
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
  objective: 'Get five of your stones in a row before the computer does.',
  rules: [
    'You are black (●) and always move first.',
    'Tap an intersection to place a stone.',
    'A line of five may run across, down or diagonally.',
    'Stones are never captured or removed.',
  ],
  tips: [
    'An open three — three stones with space at both ends — becomes an '
        'unstoppable four if it is ignored.',
    'Watch both ends of every line you build; a run walled off on both '
        'sides can never reach five.',
    'Undo takes back your move and the computer’s reply together.',
  ],
);

class _GameScreenState extends State<GameScreen> {
  static const _bestScoreKey = 'game_37_bestscore';

  /// How long the computer appears to think, so its move is noticed.
  static const _thinkingDelay = Duration(milliseconds: 320);

  late GomokuGame _game;

  /// Best run of player wins, persisted across sessions.
  int _bestStreak = 0;

  /// Player wins in a row right now.
  int _streak = 0;

  /// True while the computer's move is pending.
  bool _thinking = false;

  /// Guards a pending move against a restart landing mid-think.
  int _runToken = 0;

  @override
  void initState() {
    super.initState();
    _game = GomokuGame(difficulty: widget.difficulty, random: widget.random);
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
    if (_game.turn != Stone.black) return;
    if (!_game.play(Move(row, col))) return;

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

  void _undo() {
    if (_thinking) return;
    if (!_game.undo()) return;

    _runToken++;
    setState(() {});
    GameFeel.tick();
  }

  void _recordResult() {
    if (_game.winner == Stone.black) {
      GameFeel.success();
      _streak++;
      if (_streak > _bestStreak) {
        _bestStreak = _streak;
        _saveBest(_bestStreak);
      }
    } else if (_game.winner == Stone.white) {
      GameFeel.error();
      _streak = 0;
    }
  }

  String get _status {
    if (_game.isDraw) return 'The board is full — a draw.';
    if (_game.winner == Stone.black) return 'You win!';
    if (_game.winner == Stone.white) return 'The computer wins.';
    if (_thinking) return 'The computer is thinking…';
    return 'Your turn — you are black.';
  }

  @override
  Widget build(BuildContext context) {
    return GameScaffold(
      title: 'Gomoku',
      rules: _rules,
      onRestart: _newGame,
      confirmRestart: !_game.isOver && _game.stonesPlaced > 0,
      actions: [
        IconButton(
          icon: const Icon(Icons.undo),
          tooltip: 'Undo',
          onPressed: _game.stonesPlaced > 0 && !_thinking ? _undo : null,
        ),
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
          ScorePill.number(label: 'Streak', value: _streak, highlighted: true),
          ScorePill(
            label: 'W/L',
            value: '${_game.playerWins}/${_game.computerWins}',
          ),
          ScorePill(
            label: 'Best',
            value: '$_bestStreak',
            icon: Icons.emoji_events,
          ),
        ],
      ),
      banner: _game.isOver
          ? WinBanner(
              outcome: _game.winner == Stone.black
                  ? GameOutcome.won
                  : GameOutcome.lost,
              message: _game.isDraw
                  ? 'Neither side could make five'
                  : _game.winner == Stone.black
                  ? 'Five in a row'
                  : 'The computer got five first',
              isNewRecord:
                  _game.winner == Stone.black && _streak == _bestStreak,
              onPlayAgain: _newGame,
              playAgainLabel: 'Play Again',
            )
          : null,
      // A warm comic board, the same by day and night.
      body: GameBoard(
        innerPadding: const EdgeInsets.all(Insets.sm),
        background: const Color(0xFFF5C46B),
        child: _Board(game: _game, onTap: _onCellTap),
      ),
      footer: Text(
        _status,
        textAlign: TextAlign.center,
        style: Theme.of(context).textTheme.bodyMedium,
      ),
    );
  }
}

/// The 15×15 lattice.
///
/// Stones sit on intersections, so the whole board is one painted surface
/// rather than 225 widgets — at this size a widget per cell is wasteful.
/// Semantics are still emitted per intersection so the board is reachable
/// without sight and can be driven by tests.
class _Board extends StatelessWidget {
  final GomokuGame game;
  final void Function(int row, int col) onTap;

  const _Board({required this.game, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return AspectRatio(
      aspectRatio: 1,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final extent = constraints.biggest.shortestSide;
          final step = extent / GomokuGame.size;

          return GestureDetector(
            // Each square or edge carries its own labelled node; the board-wide
            // detector would only add an unlabelled tap for screen readers.
            excludeFromSemantics: true,
            behavior: HitTestBehavior.opaque,
            onTapUp: (details) {
              final col = (details.localPosition.dx / step).floor();
              final row = (details.localPosition.dy / step).floor();
              if (row < 0 || row >= GomokuGame.size) return;
              if (col < 0 || col >= GomokuGame.size) return;

              onTap(row, col);
            },
            child: Stack(
              children: [
                Positioned.fill(
                  // The newest stone grows onto the board.
                  child: TweenAnimationBuilder<double>(
                    key: ValueKey(game.stonesPlaced),
                    tween: Tween(begin: 0, end: 1),
                    duration: motion(context, Motion.normal),
                    curve: Motion.emphasized,
                    builder: (context, grow, _) => CustomPaint(
                      painter: _BoardPainter(
                        game: game,
                        grow: grow,
                        gridLine: GameColors.ink.withValues(alpha: 0.75),
                        boardColor: const Color(0xFFF5C46B),
                        lastMoveColor: scheme.primary,
                        winColor: GameColors.success,
                      ),
                    ),
                  ),
                ),
                // One semantics node per intersection, laid out invisibly
                // over the painting.
                for (var row = 0; row < GomokuGame.size; row++)
                  for (var col = 0; col < GomokuGame.size; col++)
                    Positioned(
                      left: col * step,
                      top: row * step,
                      width: step,
                      height: step,
                      child: Semantics(
                        label: _describe(row, col),
                        button: game.stoneAt(row, col) == null && !game.isOver,
                        excludeSemantics: true,
                        onTap: () => onTap(row, col),
                        child: const SizedBox.expand(),
                      ),
                    ),
              ],
            ),
          );
        },
      ),
    );
  }

  String _describe(int row, int col) {
    final stone = game.stoneAt(row, col);
    final content = switch (stone) {
      Stone.black => 'black',
      Stone.white => 'white',
      null => 'empty',
    };

    final winning = game.winningLine.contains(Move(row, col));

    return 'Row ${row + 1}, column ${col + 1}, $content'
        '${winning ? ', winning line' : ''}';
  }
}

class _BoardPainter extends CustomPainter {
  final GomokuGame game;

  /// How far the newest stone has grown, 0 to about 1.
  final double grow;
  final Color gridLine;
  final Color boardColor;
  final Color lastMoveColor;
  final Color winColor;

  _BoardPainter({
    required this.game,
    required this.gridLine,
    required this.boardColor,
    required this.lastMoveColor,
    this.grow = 1,
    required this.winColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    const n = GomokuGame.size;
    final step = size.width / n;
    final half = step / 2;
    final radius = half * 0.82;

    final linePaint = Paint()
      ..color = gridLine
      ..strokeWidth = 1.2;

    for (var i = 0; i < n; i++) {
      final offset = i * step + half;
      canvas.drawLine(
        Offset(offset, half),
        Offset(offset, size.height - half),
        linePaint,
      );
      canvas.drawLine(
        Offset(half, offset),
        Offset(size.width - half, offset),
        linePaint,
      );
    }

    // Star points, the traditional markers on a 15×15 board.
    final starPaint = Paint()..color = gridLine;
    for (final (row, col) in const [
      (3, 3),
      (3, 11),
      (11, 3),
      (11, 11),
      (7, 7),
    ]) {
      canvas.drawCircle(
        Offset(col * step + half, row * step + half),
        step * 0.09,
        starPaint,
      );
    }

    final winning = game.winningLine.toSet();

    for (var row = 0; row < n; row++) {
      for (var col = 0; col < n; col++) {
        final stone = game.stoneAt(row, col);
        if (stone == null) continue;

        final centre = Offset(col * step + half, row * step + half);

        if (winning.contains(Move(row, col))) {
          canvas.drawCircle(centre, radius * 1.3, Paint()..color = winColor);
        }

        final r = Move(row, col) == game.lastMove ? radius * grow : radius;
        canvas.drawCircle(
          centre,
          r,
          Paint()
            ..color = stone == Stone.black
                ? GameColors.ink
                : const Color(0xFFFFFBF0),
        );
        // Every stone is inked.
        canvas.drawCircle(
          centre,
          r - 0.75,
          Paint()
            ..color = GameColors.ink
            ..style = PaintingStyle.stroke
            ..strokeWidth = 1.5,
        );
      }
    }

    // A dot on the last stone played, so the computer's reply is easy to
    // find on a board this size.
    final last = game.lastMove;
    if (last != null && !game.isOver) {
      canvas.drawCircle(
        Offset(last.col * step + half, last.row * step + half),
        radius * 0.28,
        Paint()..color = lastMoveColor,
      );
    }
  }

  @override
  bool shouldRepaint(_BoardPainter old) =>
      old.game.stonesPlaced != game.stonesPlaced ||
      old.grow != grow ||
      old.game.winner != game.winner ||
      old.gridLine != gridLine;
}
