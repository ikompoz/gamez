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

GameRules _rules(AppLocalizations l) => GameRules(
  objective: l.g39Objective,
  rules: [l.g39Rule1, l.g39Rule2, l.g39Rule3, l.g39Rule4],
  tips: [l.g39Tip1, l.g39Tip2, l.g39Tip3],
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

  String _status(AppLocalizations l) {
    if (_game.isSolved) return l.g39Solved;
    if (_game.awaitingFinish) {
      final reply = _game.reply;
      return reply == null ? l.g39FinishIt : l.g39Replied(reply.notation);
    }
    if (_game.lastMoveWrong) return l.g39Wrong;
    return chessPuzzleHint(l, _game.puzzle);
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final selected = _game.selected;
    final destinations = selected == null
        ? const <Square>[]
        : _game.destinationsFrom(selected);

    return GameScaffold(
      title: l.game39Name,
      rules: _rules(l),
      onRestart: _restart,
      actions: [
        PopupMenuButton<int>(
          icon: const Icon(Icons.tune),
          tooltip: l.g39Puzzles,
          initialValue: _mateIn,
          onSelected: _filter,
          itemBuilder: (_) => [
            for (final (v, label) in [
              (0, l.g39AllOption),
              (1, l.g39MateIn1Option),
              (2, l.g39MateIn2Option),
            ])
              PopupMenuItem(
                value: v,
                child: Text(
                  label(
                    kChessPuzzles
                        .where((p) => v == 0 || p.movesToMate == v)
                        .length,
                  ),
                  textDirection: context.languageDirection,
                ),
              ),
          ],
        ),
        IconButton(
          icon: const Icon(Icons.lightbulb_outline),
          tooltip: l.g39Reveal,
          onPressed: _game.isSolved ? null : _reveal,
        ),
      ],
      statusBar: ScoreBar(
        pills: [
          ScorePill(
            label: l.commonPuzzle,
            value: '${_game.index + 1}/${_game.puzzleCount}',
          ),
          ScorePill.number(
            label: l.commonSolved,
            value: _game.solvedCount,
            highlighted: true,
          ),
          ScorePill(
            label: l.commonBest,
            value: '$_best',
            icon: Icons.emoji_events,
          ),
        ],
      ),
      banner: _game.isSolved
          ? WinBanner(
              outcome: GameOutcome.won,
              message: _game.puzzle.movesToMate == 1
                  ? l.g39MateIn1
                  : l.g39MateIn2,
              isNewRecord: _game.solvedCount == _best && _best > 0,
              onPlayAgain: _next,
              playAgainLabel: l.commonNextPuzzle,
            )
          : null,
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: Insets.md),
              child: Text(
                chessPuzzleTitle(l, _game.puzzle),
                textAlign: TextAlign.center,
                style: Theme.of(
                  context,
                ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
                textDirection: context.languageDirection,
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
            _status(l),
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: _game.lastMoveWrong
                  ? GameColors.danger
                  : _game.isSolved
                  ? GameColors.success
                  : null,
            ),
            textDirection: context.languageDirection,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(
                icon: const Icon(Icons.chevron_left),
                tooltip: l.commonPuzzlePrevious,
                onPressed: _previous,
              ),
              const SizedBox(width: Insets.lg),
              IconButton(
                icon: const Icon(Icons.chevron_right),
                tooltip: l.commonPuzzleNext,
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

  @override
  Widget build(BuildContext context) {
    final isLight = (square.row + square.col).isEven;

    return Semantics(
      label: _describe(context.l10n),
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
                        textDirection: context.languageDirection,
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

  String _describe(AppLocalizations l) {
    return [
      square.name,
      if (piece == '.') l.commonEmpty else _pieceName(l, piece),
      if (isSelected) l.commonSelected,
      if (isDestination) l.commonCanMoveHere,
    ].join(', ');
  }
}

/// A board letter (uppercase white, lowercase black) as a coloured piece
/// in [l]'s language.
String _pieceName(AppLocalizations l, String piece) => switch (piece) {
  'K' => l.g39WhiteKing,
  'Q' => l.g39WhiteQueen,
  'R' => l.g39WhiteRook,
  'B' => l.g39WhiteBishop,
  'N' => l.g39WhiteKnight,
  'P' => l.g39WhitePawn,
  'k' => l.g39BlackKing,
  'q' => l.g39BlackQueen,
  'r' => l.g39BlackRook,
  'b' => l.g39BlackBishop,
  'n' => l.g39BlackKnight,
  _ => l.g39BlackPawn,
};

/// The name of the piece that makes [puzzle]'s key move.
String _keyPieceName(AppLocalizations l, ChessPuzzle puzzle) =>
    switch (puzzle.keyPiece) {
      'k' => l.g39King,
      'q' => l.g39Queen,
      'r' => l.g39Rook,
      'b' => l.g39Bishop,
      'n' => l.g39Knight,
      _ => l.g39Pawn,
    };

/// [puzzle]'s heading in [l]'s language, e.g. "Mate in 1 — Rook".
String chessPuzzleTitle(AppLocalizations l, ChessPuzzle puzzle) {
  final piece = _keyPieceName(l, puzzle);
  return puzzle.movesToMate == 1 ? l.g39Title1(piece) : l.g39Title2(piece);
}

/// A nudge towards [puzzle]'s idea that names the piece but not the move.
String chessPuzzleHint(AppLocalizations l, ChessPuzzle puzzle) {
  final piece = _keyPieceName(l, puzzle);
  return puzzle.movesToMate == 1
      ? l.g39Hint1(piece, puzzle.keySquare)
      : l.g39Hint2(piece, puzzle.keySquare);
}
