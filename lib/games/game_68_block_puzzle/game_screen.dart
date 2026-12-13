import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/design/design.dart';
import 'logic.dart';

/// Block Puzzle — drop pieces onto the grid and clear full lines.
///
/// Presentation only; the rules live in [BlockPuzzleGame].
class GameScreen extends StatefulWidget {
  /// Injected by tests so hands are dealt predictably.
  final Random? random;

  const GameScreen({super.key, this.random});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

const _rules = GameRules(
  objective:
      'Fit pieces onto the board and clear lines for as long as '
      'you can.',
  rules: [
    'Drag a piece from the tray onto the board. Or tap a piece, then tap '
        'where its middle should go.',
    'A row or column with every square filled clears at once.',
    'Pieces cannot be turned. A new set of three arrives when all three '
        'are placed.',
    'The game ends when none of the pieces left will fit.',
    'Each square placed scores 1. Lines score 10, and clearing several at '
        'once scores more: 30 for two, 60 for three.',
  ],
  tips: [
    'Keep room for the big 3×3 square and the straight five — they need '
        'the most space.',
    'Clearing a row and a column together counts as two lines.',
  ],
);

/// Colours for the piece families, in [kFamilies] order.
const _familyColors = [
  Color(0xFFE57373),
  Color(0xFFFFB74D),
  Color(0xFFFFD54F),
  Color(0xFFAED581),
  Color(0xFF4DD0E1),
  Color(0xFF64B5F6),
  Color(0xFF9575CD),
  Color(0xFFF06292),
  Color(0xFF4DB6AC),
  Color(0xFF7986CB),
  Color(0xFFFF8A65),
  Color(0xFFBA68C8),
];

Color _colorFor(int family) => _familyColors[family % _familyColors.length];

class _GameScreenState extends State<GameScreen> {
  static const _bestKey = 'game_68_bestscore';

  late BlockPuzzleGame _game;

  int _best = 0;

  /// The best when this game began, so a new record is told apart from
  /// merely matching the old one.
  int _bestBefore = 0;

  /// The hand slot picked by a tap, waiting for a square.
  int? _selected;

  /// Where a dragged piece would land: slot, top, left.
  (int, int, int)? _hover;

  /// Squares cleared by the last placement, flashed once.
  Set<(int, int)> _justCleared = {};

  String? _notice;

  final _boardKey = GlobalKey();

  /// The size of one board square, read when a drag begins.
  double _cell = 24;

  @override
  void initState() {
    super.initState();
    _game = BlockPuzzleGame(random: widget.random);
    _loadBest();
  }

  Future<void> _loadBest() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() {
      _best = max(_best, prefs.getInt(_bestKey) ?? 0);
      _bestBefore = prefs.getInt(_bestKey) ?? 0;
    });
  }

  Future<void> _saveBest(int value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_bestKey, value);
  }

  void _newGame() {
    setState(() {
      _game.reset();
      _bestBefore = _best;
      _selected = null;
      _hover = null;
      _justCleared = {};
      _notice = null;
    });
  }

  void _select(int index) {
    if (_game.isGameOver || _game.pieceAt(index) == null) return;
    setState(() {
      _selected = _selected == index ? null : index;
      _notice = null;
    });
  }

  /// A tap on a board square places the selected piece centred there.
  void _tapSquare(int row, int col) {
    final index = _selected;
    if (index == null) {
      setState(() => _notice = 'Pick a piece first.');
      return;
    }
    final piece = _game.pieceAt(index)!;
    final (top, left) = BlockPuzzleGame.originFor(piece, row, col);
    _place(index, top, left);
  }

  void _place(int index, int top, int left) {
    final result = _game.place(index, top, left);
    setState(() {
      _hover = null;
      if (result == null) {
        _notice = 'That piece does not fit there.';
        HapticFeedback.lightImpact();
        return;
      }
      _selected = null;
      _notice = null;
      _justCleared = {
        for (final r in result.rowsCleared)
          for (var c = 0; c < BlockPuzzleGame.boardSize; c++) (r, c),
        for (final c in result.colsCleared)
          for (var r = 0; r < BlockPuzzleGame.boardSize; r++) (r, c),
      };
      if (result.linesCleared > 0) {
        HapticFeedback.mediumImpact();
      } else {
        HapticFeedback.selectionClick();
      }
      if (_game.score > _best) {
        _best = _game.score;
        _saveBest(_best);
      }
    });
  }

  /// Where a dragged piece's top-left lands, from its on-screen position.
  (int, int)? _originForDrag(Offset feedbackTopLeft) {
    final box = _boardKey.currentContext?.findRenderObject() as RenderBox?;
    if (box == null) return null;
    final local = box.globalToLocal(feedbackTopLeft);
    final cell = box.size.width / BlockPuzzleGame.boardSize;
    return ((local.dy / cell).round(), (local.dx / cell).round());
  }

  void _dragMove(int index, Offset feedbackTopLeft) {
    final origin = _originForDrag(feedbackTopLeft);
    final piece = _game.pieceAt(index);
    final next =
        origin == null ||
            piece == null ||
            !_game.canPlace(piece, origin.$1, origin.$2)
        ? null
        : (index, origin.$1, origin.$2);
    if (next != _hover) setState(() => _hover = next);
  }

  void _dragDrop(int index, Offset feedbackTopLeft) {
    final origin = _originForDrag(feedbackTopLeft);
    final piece = _game.pieceAt(index);
    if (origin == null || piece == null) return;
    // A drop wholly off the board — back on the tray, say — is no attempt.
    const n = BlockPuzzleGame.boardSize;
    final (top, left) = origin;
    if (top >= n ||
        left >= n ||
        top + piece.height <= 0 ||
        left + piece.width <= 0) {
      setState(() => _hover = null);
      return;
    }
    _place(index, top, left);
  }

  String get _status {
    if (_game.isGameOver) return 'No room left for any piece.';
    if (_notice != null) return _notice!;
    if (_selected != null) return 'Tap where the middle of the piece goes.';
    return 'Drag a piece onto the board, or tap it and then a square.';
  }

  @override
  Widget build(BuildContext context) {
    final record = _game.score > _bestBefore && _game.score == _best;

    return GameScaffold(
      title: 'Block Puzzle',
      rules: _rules,
      onRestart: _newGame,
      confirmRestart: _game.piecesPlaced > 0 && !_game.isGameOver,
      statusBar: ScoreBar(
        pills: [
          ScorePill.number(
            label: 'Score',
            value: _game.score,
            highlighted: true,
          ),
          ScorePill.number(label: 'Lines', value: _game.lines),
          ScorePill.number(
            label: 'Best',
            value: _best,
            icon: Icons.emoji_events,
          ),
        ],
      ),
      banner: _game.isGameOver
          ? WinBanner(
              outcome: GameOutcome.lost,
              message: 'No room left',
              detail:
                  'Final score: ${_game.score} · '
                  '${_game.lines} ${_game.lines == 1 ? "line" : "lines"}',
              isNewRecord: record,
              onPlayAgain: _newGame,
            )
          : null,
      // The drop zone is the whole play area, not just the board: a piece
      // rides above the finger, so dropping it on the bottom rows needs the
      // finger below the board. With the board alone as the target, those
      // drops were ignored — the bottom row could only be reached by tap.
      body: DragTarget<int>(
        onMove: (details) => _dragMove(details.data, details.offset),
        onLeave: (_) => setState(() => _hover = null),
        onAcceptWithDetails: (details) =>
            _dragDrop(details.data, details.offset),
        builder: (context, _, _) => Column(
          children: [
            Expanded(
              child: GameBoard(
                innerPadding: const EdgeInsets.all(Insets.sm),
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final side = min(
                      constraints.maxWidth,
                      constraints.maxHeight,
                    );
                    _cell = side / BlockPuzzleGame.boardSize;
                    return Center(
                      child: SizedBox(
                        key: _boardKey,
                        width: side,
                        height: side,
                        child: _Grid(
                          game: _game,
                          hover: _hover,
                          justCleared: _justCleared,
                          onTap: _tapSquare,
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
            const SizedBox(height: Insets.sm),
            _Tray(
              game: _game,
              selected: _selected,
              cell: () => _cell,
              onSelect: _select,
            ),
          ],
        ),
      ),
      footer: Text(
        _status,
        textAlign: TextAlign.center,
        style: Theme.of(context).textTheme.bodyMedium,
      ),
    );
  }
}

class _Grid extends StatelessWidget {
  final BlockPuzzleGame game;
  final (int, int, int)? hover;
  final Set<(int, int)> justCleared;
  final void Function(int row, int col) onTap;

  const _Grid({
    required this.game,
    required this.hover,
    required this.justCleared,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    const n = BlockPuzzleGame.boardSize;

    // Squares the dragged piece would cover.
    final ghost = <(int, int)>{};
    Color? ghostColor;
    if (hover case (final index, final top, final left)) {
      final piece = game.pieceAt(index);
      if (piece != null) {
        ghostColor = _colorFor(piece.family);
        for (final (r, c) in piece.cells) {
          ghost.add((top + r, left + c));
        }
      }
    }

    return Column(
      children: [
        for (var r = 0; r < n; r++)
          Expanded(
            child: Row(
              children: [
                for (var c = 0; c < n; c++)
                  Expanded(
                    child: _Square(
                      row: r,
                      col: c,
                      family: game.isFilled(r, c)
                          ? game.cellAt(r, c) - 1
                          : null,
                      ghost: ghost.contains((r, c)) ? ghostColor : null,
                      flash: justCleared.contains((r, c)),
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
  final int? family;
  final Color? ghost;
  final bool flash;
  final VoidCallback onTap;

  const _Square({
    required this.row,
    required this.col,
    required this.family,
    required this.ghost,
    required this.flash,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final surface = GameSurface.of(context);
    final scheme = Theme.of(context).colorScheme;

    final Color color;
    if (family != null) {
      color = _colorFor(family!);
    } else if (ghost != null) {
      color = ghost!.withValues(alpha: 0.45);
    } else if (flash) {
      color = scheme.primary.withValues(alpha: 0.35);
    } else {
      color = surface.cell;
    }

    return Semantics(
      label:
          'Row ${row + 1} column ${col + 1}, '
          '${family != null ? "filled" : "empty"}',
      button: true,
      excludeSemantics: true,
      onTap: onTap,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(1),
          child: AnimatedContainer(
            duration: Motion.instant,
            curve: Motion.standard,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(3),
              border: family != null
                  ? Border.all(color: Colors.white.withValues(alpha: 0.35))
                  : null,
            ),
          ),
        ),
      ),
    );
  }
}

/// The three pieces waiting to be placed.
class _Tray extends StatelessWidget {
  final BlockPuzzleGame game;
  final int? selected;
  final double Function() cell;
  final ValueChanged<int> onSelect;

  const _Tray({
    required this.game,
    required this.selected,
    required this.cell,
    required this.onSelect,
  });

  /// Small enough for a 5-long or 3×3 piece to fit three across a phone.
  static const double _trayCell = 16;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: _trayCell * 5 + Insets.md,
      child: Row(
        children: [
          for (var i = 0; i < BlockPuzzleGame.handSize; i++)
            Expanded(child: _slot(context, i)),
        ],
      ),
    );
  }

  Widget _slot(BuildContext context, int index) {
    final piece = game.pieceAt(index);
    final scheme = Theme.of(context).colorScheme;

    if (piece == null) {
      return Semantics(
        label: 'Piece ${index + 1} of 3, placed',
        excludeSemantics: true,
        child: const SizedBox.expand(),
      );
    }

    final fits = game.fitsAnywhere(piece);
    final isSelected = selected == index;
    final color = _colorFor(piece.family);
    final shape = _PieceShape(
      piece: piece,
      cell: _trayCell,
      color: fits ? color : color.withValues(alpha: 0.3),
    );

    return Semantics(
      label:
          'Piece ${index + 1} of 3, ${piece.size} '
          '${piece.size == 1 ? "square" : "squares"}, '
          '${piece.width} wide by ${piece.height} tall'
          '${fits ? "" : ", does not fit anywhere"}'
          '${isSelected ? ", selected" : ""}',
      button: true,
      selected: isSelected,
      excludeSemantics: true,
      onTap: () => onSelect(index),
      child: GestureDetector(
        onTap: () => onSelect(index),
        child: Draggable<int>(
          data: index,
          maxSimultaneousDrags: game.isGameOver ? 0 : 1,
          // The piece rides above the finger, so the finger does not hide
          // where it is going.
          dragAnchorStrategy: (draggable, context, position) => Offset(
            piece.width * cell() / 2,
            piece.height * cell() + cell() * 1.5,
          ),
          feedback: _PieceShape(
            piece: piece,
            cell: cell(),
            color: color.withValues(alpha: 0.9),
          ),
          childWhenDragging: Opacity(
            opacity: 0.25,
            child: Center(child: shape),
          ),
          child: AnimatedContainer(
            duration: Motion.instant,
            margin: const EdgeInsets.symmetric(horizontal: Insets.xs),
            decoration: BoxDecoration(
              color: isSelected
                  ? scheme.primary.withValues(alpha: 0.18)
                  : Colors.transparent,
              borderRadius: BorderRadius.circular(Corners.md),
              border: Border.all(
                color: isSelected ? scheme.primary : Colors.transparent,
                width: 2,
              ),
            ),
            child: Center(child: shape),
          ),
        ),
      ),
    );
  }
}

class _PieceShape extends StatelessWidget {
  final Piece piece;
  final double cell;
  final Color color;

  const _PieceShape({
    required this.piece,
    required this.cell,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: piece.width * cell,
      height: piece.height * cell,
      child: Stack(
        children: [
          for (final (r, c) in piece.cells)
            Positioned(
              top: r * cell,
              left: c * cell,
              width: cell,
              height: cell,
              child: Padding(
                padding: const EdgeInsets.all(1),
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: color,
                    borderRadius: BorderRadius.circular(3),
                    border: Border.all(
                      color: Colors.white.withValues(alpha: 0.35),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
