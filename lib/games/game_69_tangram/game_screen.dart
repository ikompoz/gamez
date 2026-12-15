import 'dart:math';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/design/design.dart';
import 'logic.dart';

/// Tangram — fill the silhouette with the seven classic pieces.
///
/// Presentation only; the rules live in [TangramGame].
class GameScreen extends StatefulWidget {
  /// Which puzzle to open. Tests use this.
  final int? puzzle;

  const GameScreen({super.key, this.puzzle});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

GameRules _rules(AppLocalizations l) => GameRules(
  objective: l.g69Objective,
  rules: [l.g69Rule1, l.g69Rule2, l.g69Rule3, l.g69Rule4],
  tips: [l.g69Tip1, l.g69Tip2, l.g69Tip3],
);

/// A silhouette's name, from its id.
String puzzleName(AppLocalizations l, TangramPuzzle puzzle) =>
    switch (puzzle.id) {
      'square' => l.g69Square,
      'rectangle' => l.g69Rectangle,
      'triangle' => l.g69Triangle,
      'parallelogram' => l.g69Parallelogram,
      'trapezoid' => l.g69Trapezoid,
      'house' => l.g69House,
      'arrow' => l.g69Arrow,
      'hexagon' => l.g69Hexagon,
      'sailboat' => l.g69Sailboat,
      'tent' => l.g69Tent,
      'steps' => l.g69Steps,
      'bridge' => l.g69Bridge,
      'letterT' => l.g69LetterT,
      'boot' => l.g69Boot,
      'rocket' => l.g69Rocket,
      'hourglass' => l.g69Hourglass,
      'lamp' => l.g69Lamp,
      'chevron' => l.g69Chevron,
      'signpost' => l.g69Signpost,
      'turtle' => l.g69Turtle,
      _ => throw ArgumentError.value(puzzle.id, 'puzzle'),
    };

/// A piece's name, for screen readers.
String tanName(AppLocalizations l, TanKind kind) => switch (kind) {
  TanKind.large => l.g69PieceLarge,
  TanKind.medium => l.g69PieceMedium,
  TanKind.small => l.g69PieceSmall,
  TanKind.square => l.g69PieceSquare,
  TanKind.parallelogram => l.g69PieceParallelogram,
};

/// Colours for the pieces, in [kTans] order.
const _pieceColors = [
  Color(0xFFEF5350),
  Color(0xFF42A5F5),
  Color(0xFF66BB6A),
  Color(0xFFFFCA28),
  Color(0xFFAB47BC),
  Color(0xFFFF7043),
  Color(0xFF26C6DA),
];

class _GameScreenState extends State<GameScreen> {
  late TangramGame _game;

  /// Fewest moves per puzzle, by index; missing means not yet solved.
  final Map<int, int> _bests = {};

  bool _recorded = false;
  bool _usedHint = false;

  int? _selected;

  /// Pieces in drawing order, last on top.
  final List<int> _stack = [];

  /// A piece being dragged on the board, and where it would land.
  int? _dragging;
  Offset _dragDelta = Offset.zero;
  (int, int)? _dragFrom;

  /// A tray piece being dragged over the board, and where it would land.
  (int, int, int)? _incoming;

  final _boardKey = GlobalKey();
  double _cell = 30;

  @override
  void initState() {
    super.initState();
    _game = TangramGame(index: widget.puzzle ?? 0);
    _loadBests();
  }

  String _bestKey(int index) => 'game_69_bestscore_${index + 1}';

  Future<void> _loadBests() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() {
      for (var i = 0; i < _game.puzzles.length; i++) {
        final value = prefs.getInt(_bestKey(i));
        if (value != null) _bests[i] = value;
      }
    });
  }

  Future<void> _saveBest(int index, int value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_bestKey(index), value);
  }

  void _clearRound() {
    _recorded = false;
    _usedHint = false;
    _selected = null;
    _stack.clear();
    _dragging = null;
    _incoming = null;
  }

  void _selectPuzzle(int index) {
    if (index < 0 || index >= _game.puzzles.length) return;
    setState(() {
      _game.selectPuzzle(index);
      _clearRound();
    });
  }

  void _reset() {
    setState(() {
      _game.reset();
      _clearRound();
    });
  }

  void _raise(int piece) {
    _stack
      ..remove(piece)
      ..add(piece);
  }

  void _select(int piece) {
    if (_game.isSolved) return;
    setState(() => _selected = _selected == piece ? null : piece);
  }

  void _afterMove() {
    if (!_game.isSolved || _recorded) return;
    _recorded = true;
    _selected = null;
    GameFeel.success();
    if (_usedHint) return;
    final index = _game.index;
    final best = _bests[index];
    if (best == null || _game.moves < best) {
      _bests[index] = _game.moves;
      _saveBest(index, _game.moves);
    }
  }

  void _place(int piece, int top, int left) {
    final shape = _game.shapeOf(piece);
    final t = top.clamp(0, TangramGame.boardSize - shape.height);
    final l = left.clamp(0, TangramGame.boardSize - shape.width);
    setState(() {
      if (_game.place(piece, t, l)) GameFeel.tick();
      _raise(piece);
      _selected = piece;
      _afterMove();
    });
  }

  void _rotate() {
    final piece = _selected;
    if (piece == null) return;
    setState(() {
      _game.rotate(piece);
      _afterMove();
    });
  }

  void _flip() {
    final piece = _selected;
    if (piece == null) return;
    setState(() {
      _game.flip(piece);
      _afterMove();
    });
  }

  void _returnToTray() {
    final piece = _selected;
    if (piece == null) return;
    setState(() {
      _game.remove(piece);
      _stack.remove(piece);
      _selected = null;
    });
  }

  void _hint() {
    setState(() {
      final piece = _game.hint();
      if (piece == null) return;
      _usedHint = true;
      for (var i = 0; i < kTans.length; i++) {
        if (!_game.isPlaced(i)) _stack.remove(i);
      }
      _raise(piece);
      _selected = piece;
      GameFeel.success();
      _afterMove();
    });
  }

  // ── Board gestures ─────────────────────────────────────────────────────

  /// The topmost placed piece covering board point [p], in grid units.
  int? _pieceAt(Offset p) {
    final r = p.dy.floor();
    final c = p.dx.floor();
    final dx = p.dx - c - 0.5;
    final dy = p.dy - r - 0.5;
    final k = dy.abs() > dx.abs() ? (dy < 0 ? 0 : 2) : (dx > 0 ? 1 : 3);
    for (final piece in _stack.reversed) {
      if (_game.quartersOfPiece(piece).contains((r, c, k))) return piece;
    }
    return null;
  }

  Offset _toGrid(Offset local) => local / _cell;

  void _tapBoard(Offset local) {
    if (_game.isSolved) return;
    final p = _toGrid(local);
    final hit = _pieceAt(p);
    if (hit != null) {
      setState(() {
        _selected = hit;
        _raise(hit);
      });
      return;
    }
    final piece = _selected;
    if (piece == null) return;
    // Centre the selected piece on the tap.
    final shape = _game.shapeOf(piece);
    _place(
      piece,
      (p.dy - shape.height / 2).round(),
      (p.dx - shape.width / 2).round(),
    );
  }

  void _panStart(DragStartDetails details) {
    if (_game.isSolved) return;
    final hit = _pieceAt(_toGrid(details.localPosition));
    if (hit == null) return;
    setState(() {
      _dragging = hit;
      _dragFrom = _game.positionOf(hit);
      _dragDelta = Offset.zero;
      _selected = hit;
      _raise(hit);
    });
  }

  (int, int)? get _dragTarget {
    final piece = _dragging;
    final from = _dragFrom;
    if (piece == null || from == null) return null;
    final shape = _game.shapeOf(piece);
    final step = _dragDelta / _cell;
    return (
      (from.$1 + step.dy.round()).clamp(
        0,
        TangramGame.boardSize - shape.height,
      ),
      (from.$2 + step.dx.round()).clamp(0, TangramGame.boardSize - shape.width),
    );
  }

  void _panUpdate(DragUpdateDetails details) {
    if (_dragging == null) return;
    setState(() => _dragDelta += details.delta);
  }

  void _panEnd(DragEndDetails details) {
    final piece = _dragging;
    final target = _dragTarget;
    setState(() {
      _dragging = null;
      _dragFrom = null;
    });
    if (piece != null && target != null) _place(piece, target.$1, target.$2);
  }

  (int, int)? _originForDrop(int piece, Offset feedbackTopLeft) {
    final box = _boardKey.currentContext?.findRenderObject() as RenderBox?;
    if (box == null) return null;
    final local = box.globalToLocal(feedbackTopLeft) / _cell;
    final shape = _game.shapeOf(piece);
    final top = local.dy.round();
    final left = local.dx.round();
    // Off the board entirely: not a drop on it.
    if (top + shape.height <= 0 ||
        left + shape.width <= 0 ||
        top >= TangramGame.boardSize ||
        left >= TangramGame.boardSize) {
      return null;
    }
    return (top, left);
  }

  // ── Building ───────────────────────────────────────────────────────────

  String _status(AppLocalizations l) {
    if (_game.isSolved) return l.g69Filled;
    if (_game.overlaps.isNotEmpty) return l.g69Overlap;
    if (_game.spill.isNotEmpty) return l.g69Spill;
    final placed = _game.placedCount;
    if (placed == 0) return l.g69DragHint;
    return l.commonPiecesPlaced(placed, 7);
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final index = _game.index;
    final best = _bests[index];
    final solvedCount = _bests.length;
    final selected = _selected;

    return GameScaffold(
      title: l.game69Name,
      rules: _rules(l),
      onRestart: _reset,
      confirmRestart: _game.moves > 0 && !_game.isSolved,
      statusBar: ScoreBar(
        pills: [
          ScorePill.number(
            label: l.commonMoves,
            value: _game.moves,
            highlighted: true,
          ),
          ScorePill(
            label: l.commonBest,
            value: best == null ? '—' : '$best',
            icon: Icons.emoji_events,
          ),
          ScorePill(
            label: l.commonSolved,
            value: '$solvedCount/${_game.puzzles.length}',
          ),
        ],
      ),
      banner: _game.isSolved
          ? WinBanner(
              outcome: GameOutcome.won,
              message: l.commonSolvedInMoves(_game.moves),
              detail: _usedHint
                  ? l.commonNotRecordedHint
                  : puzzleName(l, _game.puzzle),
              isNewRecord: !_usedHint && best == _game.moves,
              onPlayAgain: index + 1 < _game.puzzles.length
                  ? () => _selectPuzzle(index + 1)
                  : _reset,
              playAgainLabel: index + 1 < _game.puzzles.length
                  ? l.commonNextPuzzle
                  : l.commonPlayAgain,
            )
          : null,
      // The drop zone is the whole play area, not just the board: a piece
      // rides a cell above the finger, so dropping it on the bottom row
      // needs the finger below the board, which a board-only target
      // ignored.
      body: DragTarget<int>(
        onMove: (details) {
          final at = _originForDrop(details.data, details.offset);
          final next = at == null ? null : (details.data, at.$1, at.$2);
          if (next != _incoming) setState(() => _incoming = next);
        },
        onLeave: (_) => setState(() => _incoming = null),
        onAcceptWithDetails: (details) {
          setState(() => _incoming = null);
          final at = _originForDrop(details.data, details.offset);
          if (at != null) _place(details.data, at.$1, at.$2);
        },
        builder: (context, _, _) => Column(
          children: [
            _PuzzlePicker(
              index: index,
              count: _game.puzzles.length,
              name: puzzleName(l, _game.puzzle),
              solved: best != null,
              onChanged: _selectPuzzle,
            ),
            Expanded(
              child: GameBoard(
                innerPadding: const EdgeInsets.all(Insets.sm),
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final side = min(
                      constraints.maxWidth,
                      constraints.maxHeight,
                    );
                    _cell = side / TangramGame.boardSize;
                    return Center(
                      child: Semantics(
                        label: l.g69Board(
                          puzzleName(l, _game.puzzle),
                          32 - _game.uncovered,
                        ),
                        child: GestureDetector(
                          key: _boardKey,
                          behavior: HitTestBehavior.opaque,
                          // Report a drag from where the finger first
                          // touched, not from where it was recognised as
                          // a drag: otherwise a small piece is missed and a
                          // picked-up piece trails the finger.
                          dragStartBehavior: DragStartBehavior.down,
                          onTapUp: (d) => _tapBoard(d.localPosition),
                          onPanStart: _panStart,
                          onPanUpdate: _panUpdate,
                          onPanEnd: _panEnd,
                          // A piece dropped, moved or turned settles into
                          // place from slightly larger.
                          child: FreshBuilder<String>(
                            items: {
                              for (var p = 0; p < 7; p++)
                                if (_game.isPlaced(p))
                                  '$p:${_game.cornersOfPiece(p)}',
                            },
                            duration: Motion.quick,
                            builder: (context, fresh, t, _) => CustomPaint(
                              size: Size.square(side),
                              painter: _BoardPainter(
                                game: _game,
                                settling: {
                                  for (final k in fresh)
                                    int.parse(k.split(':').first),
                                },
                                settle: t,
                                stack: List.of(_stack),
                                selected: selected,
                                dragging: _dragging,
                                dragTarget: _dragTarget,
                                incoming: _incoming,
                                surface: GameSurface.of(context),
                                scheme: Theme.of(context).colorScheme,
                                version: _game.moves,
                              ),
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
            _Tray(
              game: _game,
              selected: selected,
              cell: () => _cell,
              onSelect: _select,
            ),
          ],
        ),
      ),
      footer: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            _status(l),
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium,
            textDirection: context.languageDirection,
          ),
          const SizedBox(height: Insets.xs),
          Wrap(
            alignment: WrapAlignment.center,
            spacing: Insets.xs,
            children: [
              IconButton.outlined(
                tooltip: l.commonTurn,
                onPressed: selected == null ? null : _rotate,
                icon: const Icon(Icons.rotate_right),
              ),
              IconButton.outlined(
                tooltip: l.commonFlip,
                onPressed: selected == null ? null : _flip,
                icon: const Icon(Icons.flip),
              ),
              IconButton.outlined(
                tooltip: l.g69BackToTray,
                onPressed: selected == null || !_game.isPlaced(selected)
                    ? null
                    : _returnToTray,
                icon: const Icon(Icons.move_down),
              ),
              OutlinedButton.icon(
                onPressed: _game.isSolved ? null : _hint,
                icon: const Icon(Icons.lightbulb_outline, size: 18),
                label: Text(
                  l.commonHint,
                  textDirection: context.languageDirection,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _PuzzlePicker extends StatelessWidget {
  final int index;
  final int count;
  final String name;
  final bool solved;
  final ValueChanged<int> onChanged;

  const _PuzzlePicker({
    required this.index,
    required this.count,
    required this.name,
    required this.solved,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        IconButton(
          tooltip: context.l10n.commonPuzzlePrevious,
          onPressed: index > 0 ? () => onChanged(index - 1) : null,
          icon: const Icon(Icons.chevron_left),
        ),
        Flexible(
          child: Text(
            '${index + 1}. $name',
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.titleMedium,
            textDirection: context.languageDirection,
          ),
        ),
        if (solved) ...[
          const SizedBox(width: Insets.xs),
          Icon(Icons.check_circle, size: 18, color: scheme.primary),
        ],
        IconButton(
          tooltip: context.l10n.commonPuzzleNext,
          onPressed: index + 1 < count ? () => onChanged(index + 1) : null,
          icon: const Icon(Icons.chevron_right),
        ),
      ],
    );
  }
}

Path _piecePath(
  List<(int, int)> corners,
  double cell, [
  Offset at = Offset.zero,
]) {
  return Path()..addPolygon([
    for (final (x, y) in corners) at + Offset(x * cell, y * cell),
  ], true);
}

class _BoardPainter extends CustomPainter {
  /// Pieces just placed or moved, drawn shrinking into place as [settle]
  /// goes from 0 to 1.
  final Set<int> settling;
  final double settle;

  final TangramGame game;
  final List<int> stack;
  final int? selected;
  final int? dragging;
  final (int, int)? dragTarget;
  final (int, int, int)? incoming;
  final GameSurface surface;
  final ColorScheme scheme;

  /// Bumped on every move, so a repaint follows each change.
  final int version;

  _BoardPainter({
    required this.game,
    this.settling = const {},
    this.settle = 1,
    required this.stack,
    required this.selected,
    required this.dragging,
    required this.dragTarget,
    required this.incoming,
    required this.surface,
    required this.scheme,
    required this.version,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final cell = size.width / TangramGame.boardSize;

    // Grid points, faintly.
    final dot = Paint()..color = surface.gridLine.withValues(alpha: 0.5);
    for (var r = 0; r <= TangramGame.boardSize; r++) {
      for (var c = 0; c <= TangramGame.boardSize; c++) {
        canvas.drawCircle(Offset(c * cell, r * cell), 1.2, dot);
      }
    }

    // The silhouette: every quarter in one path, so no seams show between
    // neighbouring quarters, then the outline on top.
    final silhouette = Path();
    for (final (r, c, k) in game.target) {
      final x = c * cell, y = r * cell;
      final centre = Offset(x + cell / 2, y + cell / 2);
      silhouette.addPolygon(switch (k) {
        0 => [Offset(x, y), Offset(x + cell, y), centre],
        1 => [Offset(x + cell, y), Offset(x + cell, y + cell), centre],
        2 => [Offset(x + cell, y + cell), Offset(x, y + cell), centre],
        _ => [Offset(x, y + cell), Offset(x, y), centre],
      }, true);
    }
    canvas.drawPath(
      silhouette,
      Paint()..color = scheme.onSurface.withValues(alpha: 0.18),
    );
    final border = Paint()
      ..color = scheme.onSurface
      ..strokeWidth = 2.5
      ..strokeCap = StrokeCap.round;
    for (final (a, b) in outlineOf(game.target)) {
      canvas.drawLine(
        Offset(a.$1 * cell, a.$2 * cell),
        Offset(b.$1 * cell, b.$2 * cell),
        border,
      );
    }

    // Pieces, in stacking order.
    final wrong = game.isSolved ? const <int>{} : game.misplacedPieces;
    for (final piece in stack) {
      if (!game.isPlaced(piece)) continue;
      var corners = game.cornersOfPiece(piece);
      if (piece == dragging && dragTarget != null) {
        final (top, left) = game.positionOf(piece)!;
        final (nt, nl) = dragTarget!;
        corners = [for (final (x, y) in corners) (x + nl - left, y + nt - top)];
      }
      final growing = settling.contains(piece) && settle < 1;
      if (growing) {
        // Scale about the piece's middle.
        final xs = corners.map((c) => c.$1), ys = corners.map((c) => c.$2);
        final mid = Offset(
          (xs.reduce(min) + xs.reduce(max)) / 2 * cell,
          (ys.reduce(min) + ys.reduce(max)) / 2 * cell,
        );
        final k = 1 + 0.12 * (1 - settle);
        canvas.save();
        canvas.translate(mid.dx, mid.dy);
        canvas.scale(k);
        canvas.translate(-mid.dx, -mid.dy);
      }
      _drawPiece(
        canvas,
        cell,
        piece,
        corners,
        selected: piece == selected,
        wrong: wrong.contains(piece),
      );
      if (growing) canvas.restore();
    }

    // A tray piece hovering over the board.
    if (incoming case (final piece, final top, final left)) {
      final shape = game.shapeOf(piece);
      final path = _piecePath([
        for (final (x, y) in shape.corners) (x + left, y + top),
      ], cell);
      canvas.drawPath(
        path,
        Paint()..color = _pieceColors[piece].withValues(alpha: 0.45),
      );
    }
  }

  void _drawPiece(
    Canvas canvas,
    double cell,
    int piece,
    List<(int, int)> corners, {
    required bool selected,
    required bool wrong,
  }) {
    // Pieces are inked card: a selected one is lifted onto a hard shadow.
    final path = _piecePath(corners, cell);
    if (selected) {
      canvas.drawPath(
        path.shift(const Offset(3, 3)),
        Paint()..color = GameColors.ink,
      );
    }
    canvas.drawPath(path, Paint()..color = _pieceColors[piece]);
    canvas.drawPath(
      path,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeJoin = StrokeJoin.round
        ..strokeWidth = selected || wrong ? 3 : 2
        ..color = wrong ? GameColors.danger : GameColors.ink,
    );
  }

  @override
  bool shouldRepaint(_BoardPainter old) =>
      old.version != version ||
      old.settle != settle ||
      old.selected != selected ||
      old.dragging != dragging ||
      old.dragTarget != dragTarget ||
      old.incoming != incoming ||
      old.game.index != game.index ||
      old.stack.length != stack.length ||
      old.stack.join() != stack.join() ||
      old.surface != surface;
}

/// All seven pieces, always: each in its current turn, dimmed once it is
/// on the board, so the tray also reads as a checklist.
class _Tray extends StatelessWidget {
  final TangramGame game;
  final int? selected;
  final double Function() cell;
  final ValueChanged<int> onSelect;

  const _Tray({
    required this.game,
    required this.selected,
    required this.cell,
    required this.onSelect,
  });

  static const double _trayCell = 14;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: _trayCell * 2 + Insets.lg * 2,
      child: Row(
        children: [
          for (var i = 0; i < kTans.length; i++)
            Expanded(child: _slot(context, i)),
        ],
      ),
    );
  }

  Widget _slot(BuildContext context, int piece) {
    final shape = game.shapeOf(piece);
    final placed = game.isPlaced(piece);
    final isSelected = selected == piece;
    final color = _pieceColors[piece];

    final drawing = CustomPaint(
      size: Size(shape.width * _trayCell, shape.height * _trayCell),
      painter: _ShapePainter(
        corners: shape.corners,
        cell: _trayCell,
        color: placed ? color.withValues(alpha: 0.25) : color,
      ),
    );

    final position = game.positionOf(piece);
    final l = context.l10n;
    return Semantics(
      label: joinStates(l, [
        l.commonPiece(piece + 1),
        tanName(l, kTans[piece]),
        if (position == null)
          l.commonInTray
        else
          l.commonOnBoardAt(position.$1 + 1, position.$2 + 1),
        l.commonTurnNumber(game.orientationOf(piece)),
        if (isSelected) l.commonSelected,
      ]),
      button: true,
      selected: isSelected,
      excludeSemantics: true,
      onTap: () => onSelect(piece),
      child: GestureDetector(
        onTap: () => onSelect(piece),
        child: Draggable<int>(
          data: piece,
          maxSimultaneousDrags: game.isSolved ? 0 : 1,
          dragAnchorStrategy: (draggable, context, position) =>
              Offset(shape.width * cell() / 2, shape.height * cell() + cell()),
          feedback: CustomPaint(
            size: Size(shape.width * cell(), shape.height * cell()),
            painter: _ShapePainter(
              corners: shape.corners,
              cell: cell(),
              color: color.withValues(alpha: 0.85),
            ),
          ),
          child: Container(
            margin: const EdgeInsets.all(2),
            decoration: BoxDecoration(
              color: isSelected
                  ? GameSurface.of(context).highlight
                  : Colors.transparent,
              borderRadius: BorderRadius.circular(Corners.sm),
              border: Border.all(
                color: isSelected
                    ? ComicInk.of(context).line
                    : Colors.transparent,
                width: 2.5,
              ),
            ),
            alignment: Alignment.center,
            child: FittedBox(fit: BoxFit.scaleDown, child: drawing),
          ),
        ),
      ),
    );
  }
}

class _ShapePainter extends CustomPainter {
  final List<(int, int)> corners;
  final double cell;
  final Color color;

  const _ShapePainter({
    required this.corners,
    required this.cell,
    required this.color,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final path = _piecePath(corners, cell);
    canvas.drawPath(path, Paint()..color = color);
    canvas.drawPath(
      path,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeJoin = StrokeJoin.round
        ..strokeWidth = 1.5
        ..color = GameColors.ink.withValues(alpha: color.a),
    );
  }

  @override
  bool shouldRepaint(_ShapePainter old) =>
      old.color != color || old.cell != cell || old.corners != corners;
}
