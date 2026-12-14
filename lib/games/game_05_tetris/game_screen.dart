import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/design/design.dart';
import 'logic.dart';

/// Tetris — stack falling pieces and clear lines.
///
/// Presentation and the drop loop only; the rules live in [TetrisGame].
class GameScreen extends StatefulWidget {
  const GameScreen({super.key});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

const _rules = GameRules(
  objective: 'Clear as many lines as you can before the stack reaches the top.',
  rules: [
    'Swipe left or right to move the falling piece; tap to rotate it.',
    'Swipe down to drop the piece instantly.',
    'Fill an entire row to clear it and score.',
    'Clearing several rows at once scores much more.',
    'Every ten lines raises the level and the pieces fall faster.',
  ],
  tips: [
    'The faint outline shows where the piece will land.',
    'Hold a piece you cannot place yet and bring it back later.',
    'Keep one column open for a long piece to score a four-line clear.',
  ],
);

/// Piece colours, indexed by [PieceType.index].
/// The comic hues, one per piece, as players expect them.
const _pieceColors = <Color>[
  Color(0xFF00B8D9), // I — cyan
  Color(0xFFFFD60A), // O — yellow
  Color(0xFF995EF9), // T — purple
  Color(0xFF20C05C), // S — green
  Color(0xFFFF3B3B), // Z — red
  Color(0xFF2D7FF9), // J — blue
  Color(0xFFFF7A1A), // L — orange
];

class _GameScreenState extends State<GameScreen> {
  static const _bestScoreKey = 'game_05_bestscore';

  late TetrisGame _game;
  final FocusNode _focusNode = FocusNode();

  Timer? _timer;
  Timer? _flashTimer;
  bool _running = false;
  int _best = 0;

  /// Rows flashing white just after they completed.
  List<int> _clearingRows = const [];

  @override
  void initState() {
    super.initState();
    _game = TetrisGame();
    _loadBest();
  }

  @override
  void dispose() {
    _timer?.cancel();
    _flashTimer?.cancel();
    _focusNode.dispose();
    super.dispose();
  }

  Future<void> _loadBest() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() => _best = prefs.getInt(_bestScoreKey) ?? 0);
  }

  Future<void> _saveBest(int value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_bestScoreKey, value);
  }

  void _newGame() {
    _timer?.cancel();
    _flashTimer?.cancel();
    setState(() {
      _game.reset();
      _running = false;
      _clearingRows = const [];
    });
  }

  void _start() {
    if (_running || _game.isOver) return;
    setState(() => _running = true);
    _scheduleTick();
  }

  void _pause() {
    _timer?.cancel();
    setState(() => _running = false);
  }

  /// Rescheduled each tick, since the interval shortens with the level.
  void _scheduleTick() {
    _timer?.cancel();
    _timer = Timer(_game.dropInterval, _onTick);
  }

  void _onTick() {
    if (!_running || !mounted) return;
    _afterLock(_game.tick());
    setState(() {});
    if (!_game.isOver) _scheduleTick();
  }

  /// Shared handling for any action that may have locked a piece.
  void _afterLock(LockResult? result) {
    if (result == null) return;

    if (result.linesCleared > 0) {
      GameFeel.success();
      _clearingRows = result.clearedRows;
      // The rows are already gone from the board; this is a visual accent.
      _flashTimer?.cancel();
      _flashTimer = Timer(Motion.quick, () {
        if (mounted) setState(() => _clearingRows = const []);
      });
    }

    if (result.topOut) {
      GameFeel.error();
      _timer?.cancel();
      _running = false;
      if (_game.score > _best) {
        _best = _game.score;
        _saveBest(_best);
      }
    }
  }

  /// Runs [action], starting the game if it has not begun yet.
  void _play(void Function() action) {
    if (_game.isOver) return;
    if (!_running) {
      _start();
      return;
    }
    setState(action);
  }

  void _move(int delta) => _play(() => _game.moveHorizontal(delta));

  void _rotate() => _play(_game.rotate);

  void _softDrop() => _play(() {
    if (!_game.softDrop()) _afterLock(_game.lockPiece());
  });

  void _hardDrop() => _play(() => _afterLock(_game.hardDrop()));

  void _hold() => _play(_game.hold);

  void _handleKey(KeyEvent event) {
    if (event is! KeyDownEvent) return;

    if (event.logicalKey == LogicalKeyboardKey.keyP) {
      _running ? _pause() : _start();
      return;
    }

    switch (event.logicalKey) {
      case LogicalKeyboardKey.arrowLeft:
        _move(-1);
      case LogicalKeyboardKey.arrowRight:
        _move(1);
      case LogicalKeyboardKey.arrowDown:
        _softDrop();
      case LogicalKeyboardKey.arrowUp:
        _rotate();
      case LogicalKeyboardKey.space:
        _hardDrop();
      case LogicalKeyboardKey.keyC:
        _hold();
    }
  }

  @override
  Widget build(BuildContext context) {
    return KeyboardListener(
      focusNode: _focusNode,
      autofocus: true,
      onKeyEvent: _handleKey,
      child: GameScaffold(
        title: 'Tetris',
        rules: _rules,
        onRestart: _newGame,
        confirmRestart: _running && _game.score > 0,
        actions: [
          if (!_game.isOver)
            IconButton(
              icon: Icon(_running ? Icons.pause : Icons.play_arrow),
              tooltip: _running ? 'Pause' : 'Play',
              onPressed: _running ? _pause : _start,
            ),
        ],
        statusBar: ScoreBar(
          pills: [
            ScorePill.number(
              label: 'Score',
              value: _game.score,
              highlighted: true,
            ),
            ScorePill.number(label: 'Lines', value: _game.lines),
            ScorePill.number(label: 'Level', value: _game.level),
            ScorePill.number(
              label: 'Best',
              value: _best,
              icon: Icons.emoji_events,
            ),
          ],
        ),
        banner: _game.isOver
            ? WinBanner(
                outcome: GameOutcome.lost,
                message: 'Stack topped out',
                detail: '${_game.lines} lines · level ${_game.level}',
                isNewRecord: _game.score >= _best && _game.score > 0,
                onPlayAgain: _newGame,
              )
            : null,
        body: _PlayArea(
          game: _game,
          running: _running,
          clearingRows: _clearingRows,
          onStart: _start,
          onRotate: _rotate,
          onMove: _move,
          onHardDrop: _hardDrop,
          onHold: _hold,
        ),
        footer: _Controls(
          enabled: !_game.isOver,
          canHold: _game.canHold,
          onLeft: () => _move(-1),
          onRight: () => _move(1),
          onRotate: _rotate,
          onDrop: _hardDrop,
          onHold: _hold,
        ),
      ),
    );
  }
}

/// The board plus its hold and next previews.
class _PlayArea extends StatelessWidget {
  final TetrisGame game;
  final bool running;
  final List<int> clearingRows;
  final VoidCallback onStart;
  final VoidCallback onRotate;
  final ValueChanged<int> onMove;
  final VoidCallback onHardDrop;
  final VoidCallback onHold;

  const _PlayArea({
    required this.game,
    required this.running,
    required this.clearingRows,
    required this.onStart,
    required this.onRotate,
    required this.onMove,
    required this.onHardDrop,
    required this.onHold,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: Insets.md),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Center(
              child: AspectRatio(
                aspectRatio: game.cols / game.rows,
                child: Stack(
                  children: [
                    Positioned.fill(
                      child: Semantics(
                        label: running
                            ? 'Playing field. Tap to rotate; swipe to move or '
                                  'drop.'
                            : 'Playing field. Tap to start.',
                        child: GestureDetector(
                          onTap: running ? onRotate : onStart,
                          onHorizontalDragEnd: (details) {
                            if (!running) return;
                            final dx = details.velocity.pixelsPerSecond.dx;
                            if (dx.abs() < 80) return;
                            onMove(dx > 0 ? 1 : -1);
                          },
                          onVerticalDragEnd: (details) {
                            if (!running) return;
                            if (details.velocity.pixelsPerSecond.dy > 120) {
                              onHardDrop();
                            }
                          },
                          child: DecoratedBox(
                            decoration: ComicInk.of(context).tile(
                              fill: GameSurface.of(context).board,
                              radius: 6,
                              width: 3,
                              depth: 4,
                            ),
                            // Cleared rows flash and fade.
                            child: TweenAnimationBuilder<double>(
                              key: ValueKey(clearingRows),
                              tween: Tween(begin: 1, end: 0),
                              duration: motion(context, Motion.quick),
                              builder: (context, flash, child) => CustomPaint(
                                painter: _BoardPainter(
                                  game: game,
                                  clearingRows: clearingRows,
                                  flash: flash,
                                  ink: ComicInk.of(context),
                                  gridColor: GameSurface.of(
                                    context,
                                  ).gridLine.withValues(alpha: 0.2),
                                ),
                                child: child,
                              ),
                              child: const SizedBox.expand(),
                            ),
                          ),
                        ),
                      ),
                    ),
                    if (!running && !game.isOver)
                      Positioned.fill(
                        child: Center(
                          child: FilledButton.icon(
                            onPressed: onStart,
                            icon: const Icon(Icons.play_arrow),
                            label: const Text('Start'),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(width: Insets.md),
          SizedBox(
            width: 64,
            child: Column(
              children: [
                _PreviewSlot(
                  label: 'Hold',
                  type: game.held?.type,
                  dimmed: !game.canHold,
                  onTap: onHold,
                ),
                const SizedBox(height: Insets.md),
                _PreviewSlot(label: 'Next', type: game.nextPiece),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// A labelled mini-board showing one piece.
class _PreviewSlot extends StatelessWidget {
  final String label;
  final PieceType? type;
  final bool dimmed;
  final VoidCallback? onTap;

  const _PreviewSlot({
    required this.label,
    required this.type,
    this.dimmed = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          label.toUpperCase(),
          textAlign: TextAlign.center,
          style: theme.textTheme.labelSmall,
        ),
        const SizedBox(height: Insets.xs),
        Semantics(
          label: type == null
              ? '$label: empty'
              : '$label: ${type!.name.toUpperCase()} piece',
          button: onTap != null,
          excludeSemantics: true,
          child: GestureDetector(
            onTap: onTap,
            child: AspectRatio(
              aspectRatio: 1,
              child: DecoratedBox(
                decoration: ComicInk.of(context).tile(
                  fill: GameSurface.of(context).board,
                  radius: 6,
                  width: 2.5,
                  depth: 3,
                ),
                child: type == null
                    ? null
                    : Opacity(
                        opacity: dimmed ? 0.35 : 1,
                        child: CustomPaint(painter: _PiecePainter(type: type!)),
                      ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// On-screen controls, so the game is playable without a keyboard.
class _Controls extends StatelessWidget {
  final bool enabled;
  final bool canHold;
  final VoidCallback onLeft;
  final VoidCallback onRight;
  final VoidCallback onRotate;
  final VoidCallback onDrop;
  final VoidCallback onHold;

  const _Controls({
    required this.enabled,
    required this.canHold,
    required this.onLeft,
    required this.onRight,
    required this.onRotate,
    required this.onDrop,
    required this.onHold,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        _ControlButton(
          icon: Icons.chevron_left,
          tooltip: 'Move left',
          onPressed: enabled ? onLeft : null,
        ),
        _ControlButton(
          icon: Icons.rotate_right,
          tooltip: 'Rotate',
          onPressed: enabled ? onRotate : null,
        ),
        _ControlButton(
          icon: Icons.keyboard_double_arrow_down,
          tooltip: 'Hard drop',
          onPressed: enabled ? onDrop : null,
        ),
        _ControlButton(
          icon: Icons.swap_horiz,
          tooltip: 'Hold',
          onPressed: enabled && canHold ? onHold : null,
        ),
        _ControlButton(
          icon: Icons.chevron_right,
          tooltip: 'Move right',
          onPressed: enabled ? onRight : null,
        ),
      ],
    );
  }
}

class _ControlButton extends StatelessWidget {
  final IconData icon;
  final String tooltip;
  final VoidCallback? onPressed;

  const _ControlButton({
    required this.icon,
    required this.tooltip,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final ink = ComicInk.of(context);
    return IconButton.filledTonal(
      icon: Icon(icon),
      tooltip: tooltip,
      onPressed: onPressed,
      style: IconButton.styleFrom(
        side: BorderSide(color: ink.line, width: 2.5),
      ),
    );
  }
}

/// Draws the stack, the ghost, and the falling piece.
class _BoardPainter extends CustomPainter {
  final TetrisGame game;
  final List<int> clearingRows;

  /// How bright the cleared rows still are, fading 1 to 0.
  final double flash;
  final Color gridColor;
  final ComicInk ink;

  const _BoardPainter({
    required this.ink,
    required this.game,
    required this.clearingRows,
    this.flash = 1,
    required this.gridColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final cellWidth = size.width / game.cols;
    final cellHeight = size.height / game.rows;

    final grid = Paint()
      ..color = gridColor
      ..strokeWidth = 0.5;
    for (var c = 1; c < game.cols; c++) {
      final x = c * cellWidth;
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), grid);
    }
    for (var r = 1; r < game.rows; r++) {
      final y = r * cellHeight;
      canvas.drawLine(Offset(0, y), Offset(size.width, y), grid);
    }

    void drawCell(int row, int col, Color color, {bool outline = false}) {
      final rect = Rect.fromLTWH(
        col * cellWidth + 1,
        row * cellHeight + 1,
        cellWidth - 2,
        cellHeight - 2,
      );
      if (outline) {
        canvas.drawRRect(
          RRect.fromRectAndRadius(rect, const Radius.circular(2)),
          Paint()
            ..color = color
            ..style = PaintingStyle.stroke
            ..strokeWidth = 2,
        );
      } else {
        // An inked comic block.
        ink.paintTile(
          canvas,
          rect,
          fill: color,
          radius: 2,
          width: 1.5,
          depth: 0,
        );
      }
    }

    // Settled blocks.
    final board = game.board;
    for (var r = 0; r < game.rows; r++) {
      for (var c = 0; c < game.cols; c++) {
        final value = board[r][c];
        if (value >= 0) drawCell(r, c, _pieceColors[value]);
      }
    }

    // Flash rows that just completed.
    for (final row in clearingRows) {
      canvas.drawRect(
        Rect.fromLTWH(0, row * cellHeight, size.width, cellHeight),
        Paint()..color = const Color(0xFFFFD60A).withValues(alpha: 0.8 * flash),
      );
    }

    if (game.isOver) return;

    // Ghost shows the landing position.
    final ghostColor = _pieceColors[game.current.type.index].withValues(
      alpha: 0.45,
    );
    for (final (r, c) in game.ghost.cells) {
      if (r >= 0) drawCell(r, c, ghostColor, outline: true);
    }

    // The falling piece.
    final color = _pieceColors[game.current.type.index];
    for (final (r, c) in game.current.cells) {
      if (r >= 0) drawCell(r, c, color);
    }
  }

  @override
  bool shouldRepaint(_BoardPainter oldDelegate) => true;
}

/// Draws a single piece centred in its box, for the previews.
class _PiecePainter extends CustomPainter {
  final PieceType type;

  const _PiecePainter({required this.type});

  @override
  void paint(Canvas canvas, Size size) {
    final cells = Piece(type: type).localCells;

    final rows = [for (final cell in cells) cell.$1];
    final cols = [for (final cell in cells) cell.$2];
    final minRow = rows.reduce((a, b) => a < b ? a : b);
    final maxRow = rows.reduce((a, b) => a > b ? a : b);
    final minCol = cols.reduce((a, b) => a < b ? a : b);
    final maxCol = cols.reduce((a, b) => a > b ? a : b);

    final width = maxCol - minCol + 1;
    final height = maxRow - minRow + 1;
    // Fit whichever dimension is tighter, leaving a small margin.
    final byWidth = size.width / (width + 1);
    final byHeight = size.height / (height + 1);
    final cell = byWidth < byHeight ? byWidth : byHeight;

    final originX = (size.width - cell * width) / 2;
    final originY = (size.height - cell * height) / 2;
    final fill = _pieceColors[type.index];

    for (final (r, c) in cells) {
      final rect = Rect.fromLTWH(
        originX + (c - minCol) * cell + 1,
        originY + (r - minRow) * cell + 1,
        cell - 2,
        cell - 2,
      );
      // Inked blocks; the previews sit in panels that have the look's own
      // ink, so the block outline is always dark.
      canvas.drawRRect(
        RRect.fromRectAndRadius(rect, const Radius.circular(2)),
        Paint()..color = fill,
      );
      canvas.drawRRect(
        RRect.fromRectAndRadius(rect.deflate(0.75), const Radius.circular(2)),
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.5
          ..color = GameColors.ink,
      );
    }
  }

  @override
  bool shouldRepaint(_PiecePainter oldDelegate) => oldDelegate.type != type;
}
