import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/design/design.dart';
import 'logic.dart';

/// Checkers — English draughts on an 8×8 board against the computer.
///
/// Presentation only; the rules live in [CheckersGame].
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
  objective: 'Take every one of the computer’s pieces, or leave it with '
      'no move.',
  rules: [
    'You are red and move first, up the board.',
    'Pieces move one square diagonally onto a dark square.',
    'Jump an adjacent enemy piece to capture it.',
    'Capturing is compulsory — if a jump exists you must take it.',
    'A jump that can continue must continue, in the same turn.',
    'Reaching the far row crowns a piece, and a king moves both ways.',
  ],
  tips: [
    'Because captures are forced, offering a piece can drag the computer '
        'somewhere it did not want to go.',
    'Holding your back row stops the computer crowning.',
    'With no capture or man move for 80 turns the game is a draw.',
  ],
);

class _GameScreenState extends State<GameScreen> {
  static const _bestScoreKey = 'game_40_bestscore';

  /// How long the computer appears to think, so its move is noticed.
  static const _thinkingDelay = Duration(milliseconds: 420);

  /// Pause between the hops of a multi-jump, so it can be followed.
  static const _hopDelay = Duration(milliseconds: 280);

  late CheckersGame _game;

  /// Best run of player wins, persisted across sessions.
  int _bestStreak = 0;

  /// Player wins in a row right now.
  int _streak = 0;

  /// The square the player has picked up.
  Square? _selected;

  /// True while the computer's turn is pending.
  bool _thinking = false;

  /// Guards a pending move against a restart landing mid-think.
  int _runToken = 0;

  @override
  void initState() {
    super.initState();
    _game = CheckersGame(
      difficulty: widget.difficulty,
      random: widget.random,
    );
    _loadBest();
  }

  @override
  void dispose() {
    // Invalidates any in-flight computer turn.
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
      _selected = null;
      _thinking = false;
    });
  }

  void _setDifficulty(Difficulty difficulty) {
    if (difficulty == _game.difficulty) return;

    _runToken++;
    setState(() {
      _game.difficulty = difficulty;
      _game.newGame();
      _selected = null;
      _streak = 0;
      _thinking = false;
    });
  }

  void _onSquareTap(Square square) {
    if (_game.isOver || _thinking) return;
    if (_game.turn != Side.red) return;

    final current = _selected;

    if (square == current) {
      setState(() => _selected = null);
      return;
    }

    // Picking up: only a piece with a legal move can be selected, which is
    // what enforces the compulsory capture at the UI level too. Tapping
    // another movable piece re-selects rather than failing.
    if (_game.movesFrom(square).isNotEmpty) {
      setState(() => _selected = square);
      HapticFeedback.selectionClick();
      return;
    }

    if (current == null) return;

    final move = _game
        .movesFrom(current)
        .where((m) => m.to == square)
        .firstOrNull;
    if (move == null) return;

    final wasCapture = move.isCapture;
    setState(() {
      _game.play(move);
      // A chained jump keeps the same piece selected so the next hop is
      // one tap away.
      _selected = _game.chainingFrom;
      if (!_game.isOver && _game.turn == Side.black) _thinking = true;
    });

    HapticFeedback.selectionClick();
    if (wasCapture) HapticFeedback.lightImpact();

    if (_game.isOver) {
      _recordResult();
      setState(() {});
      return;
    }

    if (_game.turn == Side.black) unawaited(_runComputerTurn());
  }

  /// Plays the computer's turn, one visible hop at a time.
  Future<void> _runComputerTurn() async {
    final token = ++_runToken;

    await Future<void>.delayed(_thinkingDelay);
    if (!mounted || token != _runToken) return;

    var guard = 0;
    while (_game.turn == Side.black && !_game.isOver && guard++ < 20) {
      final move = _game.bestMove();
      if (move == null) break;

      setState(() => _game.play(move));
      HapticFeedback.selectionClick();

      if (_game.turn != Side.black || _game.isOver) break;

      await Future<void>.delayed(_hopDelay);
      if (!mounted || token != _runToken) return;
    }

    if (!mounted || token != _runToken) return;

    setState(() {
      _thinking = false;
      if (_game.isOver) _recordResult();
    });
  }

  void _recordResult() {
    final winner = _game.winner;
    if (winner == Side.red) {
      HapticFeedback.mediumImpact();
      _streak++;
      if (_streak > _bestStreak) {
        _bestStreak = _streak;
        _saveBest(_bestStreak);
      }
    } else if (winner == Side.black) {
      HapticFeedback.heavyImpact();
      _streak = 0;
    }
    // A draw leaves the streak alone.
  }

  String get _status {
    if (_game.isOver) {
      if (_game.isDraw) return 'A draw — no progress for a while.';
      return _game.winner == Side.red
          ? 'You win!'
          : 'The computer wins.';
    }
    if (_thinking) return 'The computer is thinking…';
    if (_game.chainingFrom != null) return 'Keep jumping — you must.';
    if (_game.legalMoves.every((move) => move.isCapture)) {
      return 'You must capture.';
    }
    return 'Your turn — you are red.';
  }

  @override
  Widget build(BuildContext context) {
    final selected = _selected;
    final destinations = selected == null
        ? const <Square>{}
        : _game.movesFrom(selected).map((m) => m.to).toSet();

    // Pieces that may legally move, so a forced capture is visible before
    // anything is picked up.
    final movable = _game.turn == Side.red && !_game.isOver && !_thinking
        ? _game.legalMoves.map((m) => m.from).toSet()
        : const <Square>{};

    return GameScaffold(
      title: 'Checkers',
      rules: _rules,
      onRestart: _newGame,
      confirmRestart: !_game.isOver && _game.redCount + _game.blackCount < 24,
      actions: [
        PopupMenuButton<Difficulty>(
          icon: const Icon(Icons.tune),
          tooltip: 'Difficulty',
          initialValue: _game.difficulty,
          onSelected: _setDifficulty,
          itemBuilder: (_) => [
            for (final difficulty in Difficulty.values)
              PopupMenuItem(
                value: difficulty,
                child: Text(difficulty.label),
              ),
          ],
        ),
      ],
      statusBar: ScoreBar(
        pills: [
          ScorePill(
            label: 'You',
            value: '${_game.redCount}',
            highlighted: true,
          ),
          ScorePill(label: 'CPU', value: '${_game.blackCount}'),
          ScorePill(
            label: 'Best',
            value: '$_bestStreak',
            icon: Icons.emoji_events,
          ),
        ],
      ),
      banner: _game.isOver
          ? WinBanner(
              outcome: _game.winner == Side.red
                  ? GameOutcome.won
                  : GameOutcome.lost,
              message: _game.isDraw
                  ? 'Neither side could make progress'
                  : _game.winner == Side.red
                      ? 'You cleared the board'
                      : 'The computer cleared the board',
              isNewRecord:
                  _game.winner == Side.red && _streak == _bestStreak,
              onPlayAgain: _newGame,
              playAgainLabel: 'Play Again',
            )
          : null,
      body: GameBoard(
        innerPadding: const EdgeInsets.all(Insets.xs),
        child: _Board(
          game: _game,
          selected: selected,
          destinations: destinations,
          movable: movable,
          onTap: _onSquareTap,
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

/// The 8×8 board.
class _Board extends StatelessWidget {
  final CheckersGame game;
  final Square? selected;
  final Set<Square> destinations;
  final Set<Square> movable;
  final ValueChanged<Square> onTap;

  const _Board({
    required this.game,
    required this.selected,
    required this.destinations,
    required this.movable,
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
            for (var row = 0; row < CheckersGame.size; row++)
              Expanded(
                child: Row(
                  children: [
                    for (var col = 0; col < CheckersGame.size; col++)
                      Expanded(
                        child: _SquareTile(
                          square: Square(row, col),
                          piece: game.pieceAt(Square(row, col)),
                          isSelected: selected == Square(row, col),
                          isDestination:
                              destinations.contains(Square(row, col)),
                          isMovable: movable.contains(Square(row, col)),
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

/// One square, with its piece and any hint markers.
class _SquareTile extends StatelessWidget {
  final Square square;
  final Piece? piece;
  final bool isSelected;
  final bool isDestination;
  final bool isMovable;
  final ValueChanged<Square> onTap;

  const _SquareTile({
    required this.square,
    required this.piece,
    required this.isSelected,
    required this.isDestination,
    required this.isMovable,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final dark = square.isPlayable;

    var background = dark ? const Color(0xFF5D4037) : const Color(0xFFD7CCC8);
    if (isSelected) {
      background = scheme.primary.withValues(alpha: 0.6);
    } else if (isDestination) {
      background = GameColors.success.withValues(alpha: 0.45);
    }

    return Semantics(
      label: _describe(),
      button: isMovable || isDestination,
      selected: isSelected,
      excludeSemantics: true,
      onTap: () => onTap(square),
      child: GestureDetector(
        onTap: () => onTap(square),
        child: AnimatedContainer(
          duration: Motion.quick,
          curve: Motion.standard,
          color: background,
          child: Center(
            child: piece == null
                ? (isDestination
                    ? FractionallySizedBox(
                        widthFactor: 0.3,
                        heightFactor: 0.3,
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.white.withValues(alpha: 0.6),
                          ),
                        ),
                      )
                    : null)
                : _Disc(piece: piece!, highlight: isMovable && !isSelected),
          ),
        ),
      ),
    );
  }

  String _describe() {
    final buffer = StringBuffer('Row ${square.row + 1}, '
        'column ${square.col + 1}');

    final current = piece;
    if (current == null) {
      buffer.write(', empty');
    } else {
      buffer.write(', ${current.side == Side.red ? 'red' : 'black'} '
          '${current.isKing ? 'king' : 'piece'}');
    }

    if (isSelected) buffer.write(', selected');
    if (isDestination) buffer.write(', can move here');
    if (isMovable && !isSelected) buffer.write(', movable');

    return buffer.toString();
  }
}

/// A single draught.
class _Disc extends StatelessWidget {
  final Piece piece;

  /// Ringed when the piece is one the player may move.
  final bool highlight;

  const _Disc({required this.piece, required this.highlight});

  @override
  Widget build(BuildContext context) {
    final isRed = piece.side == Side.red;

    return FractionallySizedBox(
      widthFactor: 0.78,
      heightFactor: 0.78,
      child: DecoratedBox(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: isRed ? const Color(0xFFC62828) : const Color(0xFF212121),
          border: Border.all(
            color: highlight
                ? GameColors.success
                : Colors.white.withValues(alpha: 0.45),
            width: highlight ? 2.5 : 1.5,
          ),
          boxShadow: const [
            BoxShadow(
              blurRadius: 3,
              offset: Offset(0, 1),
              color: Colors.black45,
            ),
          ],
        ),
        child: piece.isKing
            ? const Center(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Padding(
                    padding: EdgeInsets.all(4),
                    child: Text(
                      '♛',
                      style: TextStyle(
                        fontSize: 22,
                        height: 1,
                        color: Color(0xFFFFD54F),
                      ),
                    ),
                  ),
                ),
              )
            : null,
      ),
    );
  }
}
