import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/design/design.dart';
import 'logic.dart';
import 'puzzles.dart';

/// Chess Puzzles — twenty verified mate-in-1 and mate-in-2 positions.
///
/// Presentation only; the rules live in [ChessPuzzleGame].
class GameScreen extends StatefulWidget {
  /// Injected by tests to open on a particular puzzle.
  final int initialPuzzle;

  const GameScreen({super.key, this.initialPuzzle = 0});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

const _rules = GameRules(
  objective:
      'Find the move that forces checkmate. White always moves '
      'first.',
  rules: [
    'Tap one of your pieces, then tap where it should go.',
    'The squares it can legally reach are marked.',
    'A mate-in-1 needs a single move; a mate-in-2 needs a second after '
        'Black replies.',
    'Any move that actually mates is accepted, not just one stored answer.',
  ],
  tips: [
    'Look for checks first, then ask which of them the king cannot answer.',
    'A king with no escape squares is often mated by a piece its own '
        'pieces are blocking in.',
    'Reveal plays the solution out if you would rather see it.',
  ],
);

class _GameScreenState extends State<GameScreen> {
  /// Which puzzles to play: 0 for all, else mate in 1 or mate in 2.
  int _mateIn = 0;

  String get _bestScoreKey =>
      _mateIn == 0 ? 'game_39_bestscore' : 'game_39_bestscore_m$_mateIn';

  late ChessPuzzleGame _game;

  /// Most puzzles solved in one run, persisted across sessions.
  int _best = 0;

  @override
  void initState() {
    super.initState();
    _game = ChessPuzzleGame();
    for (var i = 0; i < widget.initialPuzzle; i++) {
      _game.next();
    }
    _loadBest();
  }

  Future<void> _loadBest() async {
    final key = _bestScoreKey;
    final prefs = await SharedPreferences.getInstance();
    if (!mounted || key != _bestScoreKey) return;
    setState(() => _best = prefs.getInt(key) ?? 0);
  }

  /// Plays only mate-in-[mateIn] puzzles, or all when it is 0.
  void _filter(int mateIn) {
    if (mateIn == _mateIn) return;
    setState(() {
      _mateIn = mateIn;
      _game = ChessPuzzleGame(
        puzzles: [
          for (final p in kChessPuzzles)
            if (mateIn == 0 || p.movesToMate == mateIn) p,
        ],
      );
      _best = 0;
    });
    _loadBest();
  }

  Future<void> _saveBest(int value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_bestScoreKey, value);
  }

  void _onSquareTap(Square square) {
    final wasSolved = _game.isSolved;

    setState(() {
      _game.tapSquare(square);
    });

    if (!wasSolved && _game.isSolved) {
      GameFeel.success();
      if (_game.solvedCount > _best) {
        _best = _game.solvedCount;
        _saveBest(_best);
      }
    } else if (_game.lastMoveWrong) {
      GameFeel.tap();
    } else {
      GameFeel.tick();
    }
  }

  void _next() => setState(_game.next);

  void _previous() => setState(_game.previous);

  void _reveal() => setState(_game.revealSolution);

  void _restart() => setState(_game.reset);

  String get _status {
    if (_game.isSolved) return 'Checkmate — well played.';
    if (_game.awaitingFinish) {
      final reply = _game.reply;
      return reply == null
          ? 'Now finish it.'
          : 'Black replied ${reply.notation}. Now finish it.';
    }
    if (_game.lastMoveWrong) return 'Not that one — try again.';
    return _game.puzzle.hint;
  }

  @override
  Widget build(BuildContext context) {
    final selected = _game.selected;
    final destinations = selected == null
        ? const <Square>[]
        : _game.destinationsFrom(selected);

    return GameScaffold(
      title: 'Chess Puzzles',
      rules: _rules,
      onRestart: _restart,
      actions: [
        PopupMenuButton<int>(
          icon: const Icon(Icons.tune),
          tooltip: 'Puzzles',
          initialValue: _mateIn,
          onSelected: _filter,
          itemBuilder: (_) => [
            for (final (v, label) in [
              (0, 'All puzzles'),
              (1, 'Mate in one'),
              (2, 'Mate in two — harder'),
            ])
              PopupMenuItem(
                value: v,
                child: Text(
                  '$label (${kChessPuzzles.where((p) => v == 0 || p.movesToMate == v).length})',
                ),
              ),
          ],
        ),
        IconButton(
          icon: const Icon(Icons.lightbulb_outline),
          tooltip: 'Reveal the solution',
          onPressed: _game.isSolved ? null : _reveal,
        ),
      ],
      statusBar: ScoreBar(
        pills: [
          ScorePill(
            label: 'Puzzle',
            value: '${_game.index + 1}/${_game.puzzleCount}',
          ),
          ScorePill.number(
            label: 'Solved',
            value: _game.solvedCount,
            highlighted: true,
          ),
          ScorePill(label: 'Best', value: '$_best', icon: Icons.emoji_events),
        ],
      ),
      banner: _game.isSolved
          ? WinBanner(
              outcome: GameOutcome.won,
              message: _game.puzzle.movesToMate == 1
                  ? 'Mate in one'
                  : 'Mate in two',
              isNewRecord: _game.solvedCount == _best && _best > 0,
              onPlayAgain: _next,
              playAgainLabel: 'Next Puzzle',
            )
          : null,
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: Insets.md),
              child: Text(
                _game.puzzle.title,
                textAlign: TextAlign.center,
                style: Theme.of(
                  context,
                ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
              ),
            ),
            const SizedBox(height: Insets.sm),
            GameBoard(
              innerPadding: const EdgeInsets.all(Insets.xs),
              child: _Board(
                board: _game.board,
                selected: selected,
                destinations: destinations.toSet(),
                onTap: _onSquareTap,
              ),
            ),
          ],
        ),
      ),
      // The puzzle arrows live in the footer rather than under the board.
      // Inside the scroll view they landed 400px below the fold on a
      // short screen and could not be tapped at all; GameScaffold pins the
      // footer outside the scrolling area.
      footer: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            _status,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: _game.lastMoveWrong
                  ? GameColors.danger
                  : _game.isSolved
                  ? GameColors.success
                  : null,
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(
                icon: const Icon(Icons.chevron_left),
                tooltip: 'Previous puzzle',
                onPressed: _previous,
              ),
              const SizedBox(width: Insets.lg),
              IconButton(
                icon: const Icon(Icons.chevron_right),
                tooltip: 'Next puzzle',
                onPressed: _next,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// The 8×8 board.
class _Board extends StatelessWidget {
  final ChessBoard board;
  final Square? selected;
  final Set<Square> destinations;
  final ValueChanged<Square> onTap;

  const _Board({
    required this.board,
    required this.selected,
    required this.destinations,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 1,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(Corners.sm),
        child: Column(
          children: [
            for (var row = 0; row < 8; row++)
              Expanded(
                // Stretched, so a square with a piece is as tall as an
                // empty one rather than as tall as its piece.
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    for (var col = 0; col < 8; col++)
                      Expanded(
                        child: _SquareTile(
                          square: Square(row, col),
                          piece: board.pieceAt(Square(row, col)),
                          isSelected: selected == Square(row, col),
                          isDestination: destinations.contains(
                            Square(row, col),
                          ),
                          onTap: onTap,
                        ),
                      ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// One square of the board.
class _SquareTile extends StatelessWidget {
  final Square square;
  final String piece;
  final bool isSelected;
  final bool isDestination;
  final ValueChanged<Square> onTap;

  const _SquareTile({
    required this.square,
    required this.piece,
    required this.isSelected,
    required this.isDestination,
    required this.onTap,
  });

  /// Unicode chess figures, as the spec asks for.
  static const _glyphs = {
    'K': '♔',
    'Q': '♕',
    'R': '♖',
    'B': '♗',
    'N': '♘',
    'P': '♙',
    'k': '♚',
    'q': '♛',
    'r': '♜',
    'b': '♝',
    'n': '♞',
    'p': '♟',
  };

  static const _names = {
    'k': 'king',
    'q': 'queen',
    'r': 'rook',
    'b': 'bishop',
    'n': 'knight',
    'p': 'pawn',
  };

  @override
  Widget build(BuildContext context) {
    final isLight = (square.row + square.col).isEven;

    return Semantics(
      label: _describe(),
      button: isDestination || piece != '.',
      selected: isSelected,
      excludeSemantics: true,
      onTap: () => onTap(square),
      child: GestureDetector(
        onTap: () => onTap(square),
        child: ColoredBox(
          // Comic squares: paper and warm tan; the selection is lit yellow.
          color: isSelected
              ? context.look.colors.accent
              : isLight
              ? ChessSquares.light
              : ChessSquares.dark,
          child: Stack(
            alignment: Alignment.center,
            children: [
              BoardCoordinates(
                row: square.row,
                col: square.col,
                size: 8,
                onHighlight: isSelected,
              ),
              if (isDestination)
                // A dot on an empty square, a ring on a capture, which is
                // the convention every chess app uses.
                FractionallySizedBox(
                  widthFactor: piece == '.' ? 0.3 : 0.9,
                  heightFactor: piece == '.' ? 0.3 : 0.9,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: piece == '.'
                          ? GameColors.ink.withValues(alpha: 0.35)
                          : Colors.transparent,
                      border: piece == '.'
                          ? null
                          : Border.all(color: GameColors.ink, width: 3),
                    ),
                  ),
                ),
              if (piece != '.')
                Pop(
                  trigger: piece,
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Padding(
                      padding: const EdgeInsets.all(2),
                      child: Text(
                        _glyphs[piece] ?? '',
                        style: TextStyle(
                          fontSize: 30,
                          height: 1,
                          // Outlined glyphs are drawn dark so white pieces
                          // read as white against either square colour.
                          color: piece == piece.toUpperCase()
                              ? const Color(0xFFFFFBF0)
                              : GameColors.ink,
                          // An ink outline all round, then a hard shadow.
                          shadows: const [
                            Shadow(
                              offset: Offset(-1, 0),
                              color: GameColors.ink,
                            ),
                            Shadow(offset: Offset(1, 0), color: GameColors.ink),
                            Shadow(
                              offset: Offset(0, -1),
                              color: GameColors.ink,
                            ),
                            Shadow(offset: Offset(0, 1), color: GameColors.ink),
                            Shadow(
                              offset: Offset(2, 2),
                              color: Color(0x6616161D),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  String _describe() {
    final buffer = StringBuffer(square.name);

    if (piece == '.') {
      buffer.write(', empty');
    } else {
      final side = piece == piece.toUpperCase() ? 'white' : 'black';
      buffer.write(', $side ${_names[piece.toLowerCase()] ?? 'piece'}');
    }

    if (isSelected) buffer.write(', selected');
    if (isDestination) buffer.write(', can move here');

    return buffer.toString();
  }
}
