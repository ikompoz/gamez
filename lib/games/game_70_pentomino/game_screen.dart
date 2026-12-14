import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/design/design.dart';
import 'logic.dart';

/// Pentomino Fit — pack all twelve pentominoes into a rectangle.
///
/// Presentation only; the rules live in [PentominoGame].
class GameScreen extends StatefulWidget {
  /// Starting board. Tests use this.
  final Board? board;

  const GameScreen({super.key, this.board});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

const _rules = GameRules(
  objective:
      'Fit all twelve pentominoes into the rectangle, with no gaps '
      'and no overlaps.',
  rules: [
    'Pick a piece from the tray. Turn or flip it with the buttons, then '
        'drag it onto the board or tap where its middle should go.',
    'Tap a piece on the board to pick it back up.',
    'Every board holds exactly 60 squares — twelve pieces of five.',
    'The clock starts with your first piece. Your best time is kept for '
        'each board.',
  ],
  tips: [
    'Fill the corners and edges first; the X and the U are awkward there.',
    'An enclosed gap that is not a multiple of five squares can never be '
        'filled — the hint will tell you when your pieces cannot be '
        'completed.',
    '3×20 has just two answers. 6×10 has 2,339.',
  ],
);

/// Colours for the pieces, in [kPentominoes] order.
const _pieceColors = [
  Color(0xFFEF5350),
  Color(0xFFAB47BC),
  Color(0xFF5C6BC0),
  Color(0xFF29B6F6),
  Color(0xFF26A69A),
  Color(0xFF9CCC65),
  Color(0xFFFFEE58),
  Color(0xFFFFA726),
  Color(0xFF8D6E63),
  Color(0xFFEC407A),
  Color(0xFF78909C),
  Color(0xFF66BB6A),
];

String _clock(int seconds) =>
    '${seconds ~/ 60}:${(seconds % 60).toString().padLeft(2, '0')}';

class _GameScreenState extends State<GameScreen> {
  late PentominoGame _game;

  /// Best time per board, in seconds; missing means never solved.
  final Map<Board, int> _bests = {};

  bool _recorded = false;
  bool _usedHint = false;
  int? _selected;
  (int, int, int)? _hover;
  String? _notice;

  Timer? _timer;

  final _boardKey = GlobalKey();
  double _cell = 24;

  @override
  void initState() {
    super.initState();
    _game = PentominoGame(board: widget.board ?? Board.sixByTen);
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!_game.isStarted || _game.isSolved) return;
      setState(_game.tick);
    });
    _loadBests();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  String _bestKey(Board board) => 'game_70_besttime_${board.name}';

  Future<void> _loadBests() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() {
      for (final board in Board.values) {
        final value = prefs.getInt(_bestKey(board));
        if (value != null) _bests[board] = value;
      }
    });
  }

  Future<void> _saveBest(Board board, int seconds) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_bestKey(board), seconds);
  }

  void _clearRound() {
    _recorded = false;
    _usedHint = false;
    _selected = null;
    _hover = null;
    _notice = null;
  }

  void _reset() {
    setState(() {
      _game.reset();
      _clearRound();
    });
  }

  void _setBoard(Board board) {
    if (board == _game.board) return;
    setState(() {
      _game.setBoard(board);
      _clearRound();
    });
  }

  void _select(int piece) {
    if (_game.isSolved) return;
    setState(() {
      _notice = null;
      if (_game.isPlaced(piece)) {
        _game.remove(piece);
        _selected = piece;
      } else {
        _selected = _selected == piece ? null : piece;
      }
    });
  }

  void _afterMove() {
    if (!_game.isSolved || _recorded) return;
    _recorded = true;
    _selected = null;
    GameFeel.success();
    if (_usedHint) return;
    final board = _game.board;
    final best = _bests[board];
    if (best == null || _game.seconds < best) {
      _bests[board] = _game.seconds;
      _saveBest(board, _game.seconds);
    }
  }

  void _place(int piece, int top, int left) {
    setState(() {
      _hover = null;
      if (!_game.place(piece, top, left)) {
        _notice = 'That piece does not fit there.';
        GameFeel.tap();
        return;
      }
      GameFeel.tick();
      _notice = null;
      _selected = null;
      _afterMove();
    });
  }

  void _tapSquare(int row, int col) {
    if (_game.isSolved) return;
    final here = _game.pieceAt(row, col);
    if (here != null) {
      // Pick the piece back up.
      _select(here);
      return;
    }
    final piece = _selected;
    if (piece == null) {
      setState(() => _notice = 'Pick a piece first.');
      return;
    }
    final (top, left) = _game.originFor(piece, row, col);
    _place(piece, top, left);
  }

  void _rotate() {
    final piece = _selected;
    if (piece == null) return;
    setState(() => _game.rotate(piece));
  }

  void _flip() {
    final piece = _selected;
    if (piece == null) return;
    setState(() => _game.flip(piece));
  }

  void _hint() {
    final result = _game.hint();
    setState(() {
      switch (result) {
        case HintResult.placed:
          _usedHint = true;
          _notice = null;
          _selected = null;
          GameFeel.success();
          _afterMove();
        case HintResult.deadEnd:
          _notice = 'These pieces cannot all stay — no answer keeps them.';
        case HintResult.unknown:
          _notice = 'No hint found in time. Try again.';
        case HintResult.solved:
          break;
      }
    });
  }

  (int, int)? _originForDrag(Offset feedbackTopLeft) {
    final box = _boardKey.currentContext?.findRenderObject() as RenderBox?;
    if (box == null) return null;
    final local = box.globalToLocal(feedbackTopLeft);
    final cell = box.size.width / _game.cols;
    return ((local.dy / cell).round(), (local.dx / cell).round());
  }

  /// Whether a piece with its top-left at [at] would touch the board at
  /// all. A drop wholly off it — back on the tray, say — is no attempt.
  bool _overlapsBoard(int piece, (int, int) at) {
    final shape = _game.shapeOf(piece);
    return at.$1 < _game.rows &&
        at.$2 < _game.cols &&
        at.$1 + shape.height > 0 &&
        at.$2 + shape.width > 0;
  }

  String get _status {
    if (_game.isSolved) return 'All twelve pieces fit.';
    if (_notice != null) return _notice!;
    if (_selected != null) {
      return 'Turn or flip it, then drag it on or tap where it goes.';
    }
    return '${_game.placedCount} of 12 pieces placed.';
  }

  @override
  Widget build(BuildContext context) {
    final best = _bests[_game.board];
    final selected = _selected;

    return GameScaffold(
      title: 'Pentomino Fit',
      rules: _rules,
      onRestart: _reset,
      confirmRestart: _game.moves > 0 && !_game.isSolved,
      statusBar: ScoreBar(
        pills: [
          ScorePill(
            label: 'Time',
            value: _clock(_game.seconds),
            highlighted: true,
          ),
          ScorePill.number(label: 'Placed', value: _game.placedCount),
          ScorePill(
            label: 'Best',
            value: best == null ? '—' : _clock(best),
            icon: Icons.emoji_events,
          ),
        ],
      ),
      banner: _game.isSolved
          ? WinBanner(
              outcome: GameOutcome.won,
              message: 'Solved in ${_clock(_game.seconds)}',
              detail: _usedHint
                  ? 'Not recorded — you used a hint'
                  : _game.board.label,
              isNewRecord: !_usedHint && best == _game.seconds,
              onPlayAgain: _reset,
              playAgainLabel: 'Play Again',
            )
          : null,
      // The drop zone is the whole play area, not just the board: a piece
      // rides a cell above the finger, so dropping it on the bottom rows
      // needs the finger below the board. With the board alone as the
      // target, those drops were ignored.
      body: DragTarget<int>(
        onMove: (details) {
          final at = _originForDrag(details.offset);
          final next = at != null && _game.canPlace(details.data, at.$1, at.$2)
              ? (details.data, at.$1, at.$2)
              : null;
          if (next != _hover) setState(() => _hover = next);
        },
        onLeave: (_) => setState(() => _hover = null),
        onAcceptWithDetails: (details) {
          final at = _originForDrag(details.offset);
          if (at == null || !_overlapsBoard(details.data, at)) {
            setState(() => _hover = null);
            return;
          }
          _place(details.data, at.$1, at.$2);
        },
        builder: (context, _, _) => Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: Insets.md),
              child: SegmentedButton<Board>(
                segments: [
                  for (final board in Board.values)
                    ButtonSegment(value: board, label: Text(board.label)),
                ],
                selected: {_game.board},
                onSelectionChanged: (values) => _setBoard(values.first),
                showSelectedIcon: false,
              ),
            ),
            Expanded(
              child: GameBoard(
                // The frame takes the board's own shape: a square frame
                // left a 3×20 board 130px wide on a small phone.
                aspectRatio: _game.cols / _game.rows,
                // No inner padding: on a 3-row board it takes a larger share
                // of the short side and shrank the cells by a third.
                innerPadding: EdgeInsets.zero,
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final cell = min(
                      constraints.maxWidth / _game.cols,
                      constraints.maxHeight / _game.rows,
                    );
                    _cell = cell;
                    return Center(
                      child: SizedBox(
                        key: _boardKey,
                        width: cell * _game.cols,
                        height: cell * _game.rows,
                        child: _Grid(
                          game: _game,
                          hover: _hover,
                          onTap: _tapSquare,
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
            _status,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: Insets.xs),
          Wrap(
            alignment: WrapAlignment.center,
            spacing: Insets.xs,
            children: [
              IconButton.outlined(
                tooltip: 'Turn',
                onPressed: selected == null ? null : _rotate,
                icon: const Icon(Icons.rotate_right),
              ),
              IconButton.outlined(
                tooltip: 'Flip',
                onPressed: selected == null ? null : _flip,
                icon: const Icon(Icons.flip),
              ),
              OutlinedButton.icon(
                onPressed: _game.isSolved ? null : _hint,
                icon: const Icon(Icons.lightbulb_outline, size: 18),
                label: const Text('Hint'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Grid extends StatelessWidget {
  final PentominoGame game;
  final (int, int, int)? hover;
  final void Function(int row, int col) onTap;

  const _Grid({required this.game, required this.hover, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final ghost = <(int, int)>{};
    Color? ghostColor;
    if (hover case (final piece, final top, final left)) {
      ghostColor = _pieceColors[piece];
      for (final (r, c) in game.shapeOf(piece).cells) {
        ghost.add((top + r, left + c));
      }
    }

    return Column(
      children: [
        for (var r = 0; r < game.rows; r++)
          Expanded(
            child: Row(
              children: [
                for (var c = 0; c < game.cols; c++)
                  Expanded(
                    child: _Square(
                      row: r,
                      col: c,
                      game: game,
                      ghost: ghost.contains((r, c)) ? ghostColor : null,
                      onTap: () => onTap(r, c),
                    ),
                  ),
              ],
            ),
          ),
      ],
    );
  }
}

class _Square extends StatelessWidget {
  final int row;
  final int col;
  final PentominoGame game;
  final Color? ghost;
  final VoidCallback onTap;

  const _Square({
    required this.row,
    required this.col,
    required this.game,
    required this.ghost,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final surface = GameSurface.of(context);
    final piece = game.pieceAt(row, col);

    // Borders are drawn only where a square meets a different piece or
    // the edge, so each piece reads as one shape rather than five cells.
    bool same(int r, int c) =>
        r >= 0 &&
        r < game.rows &&
        c >= 0 &&
        c < game.cols &&
        game.pieceAt(r, c) == piece;
    // Pieces are outlined in ink, by day and night alike.
    const edge = BorderSide(color: GameColors.ink, width: 2);
    final border = piece == null
        ? Border.all(color: surface.gridLine.withValues(alpha: 0.5), width: 0.5)
        : Border(
            top: same(row - 1, col) ? BorderSide.none : edge,
            bottom: same(row + 1, col) ? BorderSide.none : edge,
            left: same(row, col - 1) ? BorderSide.none : edge,
            right: same(row, col + 1) ? BorderSide.none : edge,
          );

    return Semantics(
      label:
          'Row ${row + 1} column ${col + 1}, '
          '${piece == null ? "empty" : "piece ${kPentominoes[piece]}"}',
      button: true,
      excludeSemantics: true,
      onTap: onTap,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: AnimatedContainer(
          duration: motion(context, Motion.quick),
          decoration: BoxDecoration(
            color: piece != null
                ? _pieceColors[piece]
                : ghost == null
                ? surface.cell
                : Color.alphaBlend(
                    ghost!.withValues(alpha: 0.45),
                    surface.cell,
                  ),
            border: border,
          ),
        ),
      ),
    );
  }
}

/// The twelve pieces, in two rows. A piece on the board shows faintly,
/// so the tray doubles as a checklist.
class _Tray extends StatelessWidget {
  final PentominoGame game;
  final int? selected;
  final double Function() cell;
  final ValueChanged<int> onSelect;

  const _Tray({
    required this.game,
    required this.selected,
    required this.cell,
    required this.onSelect,
  });

  static const double _trayCell = 9;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (var row = 0; row < 2; row++)
          SizedBox(
            height: _trayCell * 5 + Insets.sm,
            child: Row(
              children: [
                for (var i = row * 6; i < row * 6 + 6; i++)
                  Expanded(child: _slot(context, i)),
              ],
            ),
          ),
      ],
    );
  }

  Widget _slot(BuildContext context, int piece) {
    final shape = game.shapeOf(piece);
    final placed = game.isPlaced(piece);
    final isSelected = selected == piece;
    final color = _pieceColors[piece];
    final letter = kPentominoes[piece];

    Widget drawing(double size, Color fill) => SizedBox(
      width: shape.width * size,
      height: shape.height * size,
      child: Stack(
        children: [
          for (final (r, c) in shape.cells)
            Positioned(
              top: r * size,
              left: c * size,
              width: size,
              height: size,
              child: Container(
                decoration: BoxDecoration(
                  color: fill,
                  border: Border.all(
                    color: GameColors.ink.withValues(alpha: fill.a),
                    width: 1,
                  ),
                ),
              ),
            ),
        ],
      ),
    );

    final position = game.positionOf(piece);
    return Semantics(
      label:
          'Piece $letter, '
          '${position == null ? "in the tray" : "on the board at row ${position.$1 + 1} column ${position.$2 + 1}"}'
          ', turn ${game.orientationOf(piece)}'
          '${isSelected ? ", selected" : ""}',
      button: true,
      selected: isSelected,
      excludeSemantics: true,
      onTap: () => onSelect(piece),
      child: GestureDetector(
        onTap: () => onSelect(piece),
        child: Draggable<int>(
          data: piece,
          maxSimultaneousDrags: placed || game.isSolved ? 0 : 1,
          dragAnchorStrategy: (draggable, context, position) =>
              Offset(shape.width * cell() / 2, shape.height * cell() + cell()),
          feedback: drawing(cell(), color.withValues(alpha: 0.85)),
          child: AnimatedContainer(
            duration: motion(context, Motion.quick),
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
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: drawing(
                _trayCell,
                placed ? color.withValues(alpha: 0.2) : color,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
