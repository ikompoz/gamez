import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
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

GameRules _rules(AppLocalizations l) => GameRules(
  objective: l.g40Objective,
  rules: [
    l.g40Rule1,
    l.g40Rule2,
    l.g40Rule3,
    l.g40Rule4,
    l.g40Rule5,
    l.g40Rule6,
  ],
  tips: [l.g40Tip1, l.g40Tip2, l.g40Tip3],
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
    _game = CheckersGame(difficulty: widget.difficulty, random: widget.random);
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
      GameFeel.tick();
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

    GameFeel.tick();
    if (wasCapture) GameFeel.tap();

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
      GameFeel.tick();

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
      GameFeel.success();
      _streak++;
      if (_streak > _bestStreak) {
        _bestStreak = _streak;
        _saveBest(_bestStreak);
      }
    } else if (winner == Side.black) {
      GameFeel.error();
      _streak = 0;
    }
    // A draw leaves the streak alone.
  }

  String _status(AppLocalizations l) {
    if (_game.isOver) {
      if (_game.isDraw) return l.g40DrawStatus;
      return _game.winner == Side.red ? l.commonYouWin : l.commonComputerWins;
    }
    if (_thinking) return l.commonComputerThinking;
    if (_game.chainingFrom != null) return l.g40KeepJumping;
    if (_game.legalMoves.every((move) => move.isCapture)) {
      return l.g40MustCapture;
    }
    return l.g40YourTurn;
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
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
      title: l.game40Name,
      rules: _rules(l),
      onRestart: _newGame,
      confirmRestart: !_game.isOver && _game.redCount + _game.blackCount < 24,
      actions: [
        PopupMenuButton<Difficulty>(
          icon: const Icon(Icons.tune),
          tooltip: l.commonDifficulty,
          initialValue: _game.difficulty,
          onSelected: _setDifficulty,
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
          ScorePill(
            label: l.commonYou,
            value: '${_game.redCount}',
            highlighted: true,
          ),
          ScorePill(label: l.commonCpu, value: '${_game.blackCount}'),
          ScorePill(
            label: l.commonBest,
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
                  ? l.g40DrawBanner
                  : _game.winner == Side.red
                  ? l.g40Won
                  : l.g40Lost,
              isNewRecord: _game.winner == Side.red && _streak == _bestStreak,
              onPlayAgain: _newGame,
              playAgainLabel: l.commonPlayAgain,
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
        _status(l),
        textAlign: TextAlign.center,
        style: Theme.of(context).textTheme.bodyMedium,
        textDirection: context.languageDirection,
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
                          isDestination: destinations.contains(
                            Square(row, col),
                          ),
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
    final dark = square.isPlayable;

    // The tournament green and buff, in comic hues; the selection is lit
    // yellow and a square you can move to turns lime.
    var background = dark ? GameColors.success : const Color(0xFFFCEBC4);
    if (isSelected) {
      background = context.look.colors.accent;
    } else if (isDestination) {
      background = const Color(0xFF9BD02A);
    }

    return Semantics(
      label: _describe(context.l10n),
      button: isMovable || isDestination,
      selected: isSelected,
      excludeSemantics: true,
      onTap: () => onTap(square),
      child: GestureDetector(
        onTap: () => onTap(square),
        child: AnimatedContainer(
          duration: motion(context, Motion.quick),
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
                              color: GameColors.ink.withValues(alpha: 0.45),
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

  String _describe(AppLocalizations l) {
    final current = piece;
    final content = switch ((current?.side, current?.isKing)) {
      (null, _) => l.commonEmpty,
      (Side.red, true) => l.g40RedKing,
      (Side.red, _) => l.g40RedPiece,
      (_, true) => l.g40BlackKing,
      _ => l.g40BlackPiece,
    };

    return [
      l.commonCellAt(square.row + 1, square.col + 1),
      content,
      if (isSelected) l.commonSelected,
      if (isDestination) l.commonCanMoveHere,
      if (isMovable && !isSelected) l.g40Movable,
    ].join(', ');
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
          // Inked draughts on a hard shadow. One you may move wears a
          // thick paper ring.
          color: isRed ? GameColors.danger : GameColors.ink,
          border: Border.all(
            color: highlight ? const Color(0xFFFFFBF0) : GameColors.ink,
            width: highlight ? 3.5 : 2,
          ),
          boxShadow: const [
            BoxShadow(offset: Offset(2, 2), color: Color(0xFF04040C)),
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
                        color: Color(0xFFFFD60A),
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
