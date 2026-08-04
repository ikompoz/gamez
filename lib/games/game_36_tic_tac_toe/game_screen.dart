import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/design/design.dart';
import 'logic.dart';

/// Tic-Tac-Toe — classic 3×3 against a perfect opponent, plus a 5×5
/// Gomoku variant.
///
/// Presentation only; the rules live in [TicTacToeGame].
class GameScreen extends StatefulWidget {
  /// Which variant to open on. Injected by tests.
  final Variant variant;

  const GameScreen({super.key, this.variant = Variant.classic});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

const _rules = GameRules(
  objective: 'Get your marks in a line before the computer does.',
  rules: [
    'You are X and always move first.',
    'Tap an empty square to place your mark.',
    'Classic needs three in a row; Gomoku needs four on a 5×5 board.',
    'A line may run across, down or diagonally.',
  ],
  tips: [
    'The 3×3 computer plays perfectly — the best you can force is a draw.',
    'On 3×3, taking the centre first is the strongest opening.',
  ],
);

class _GameScreenState extends State<GameScreen> {
  static const _bestScoreKey = 'game_36_bestscore';

  /// How long the computer appears to think, so its move is noticed.
  static const _thinkingDelay = Duration(milliseconds: 380);

  late TicTacToeGame _game;
  late Variant _variant;

  /// Best run of player wins, persisted across sessions.
  int _bestStreak = 0;

  /// Player wins in a row right now.
  int _streak = 0;

  /// True while the computer's move is pending.
  bool _thinking = false;

  /// Guards the pending move against a restart landing mid-think.
  int _runToken = 0;

  @override
  void initState() {
    super.initState();
    _variant = widget.variant;
    _game = TicTacToeGame(variant: _variant);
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

  void _newGame([Variant? variant]) {
    _runToken++;
    setState(() {
      if (variant != null && variant != _variant) {
        _variant = variant;
        _game = TicTacToeGame(variant: _variant);
        _streak = 0;
      } else {
        _game.newGame();
      }
      _thinking = false;
    });
  }

  void _onCellTap(int index) {
    if (_game.isOver || _thinking) return;
    if (_game.turn != Mark.x) return;
    if (!_game.play(index)) return;

    HapticFeedback.selectionClick();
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

    HapticFeedback.selectionClick();
  }

  void _recordResult() {
    if (_game.winner == Mark.x) {
      HapticFeedback.mediumImpact();
      _streak++;
      if (_streak > _bestStreak) {
        _bestStreak = _streak;
        _saveBest(_bestStreak);
      }
    } else if (_game.winner == Mark.o) {
      HapticFeedback.heavyImpact();
      _streak = 0;
    }
    // A draw leaves the streak alone — it is neither won nor lost.
  }

  String get _status {
    if (_game.isDraw) return 'A draw.';
    if (_game.winner == Mark.x) return 'You win!';
    if (_game.winner == Mark.o) return 'The computer wins.';
    if (_thinking) return 'The computer is thinking…';
    return 'Your turn — you are X.';
  }

  @override
  Widget build(BuildContext context) {
    return GameScaffold(
      title: _variant.label,
      rules: _rules,
      onRestart: _newGame,
      confirmRestart:
          !_game.isOver && _game.availableCells.length < _game.cellCount,
      actions: [
        PopupMenuButton<Variant>(
          icon: const Icon(Icons.grid_view),
          tooltip: 'Variant',
          initialValue: _variant,
          onSelected: _newGame,
          itemBuilder: (_) => [
            for (final variant in Variant.values)
              PopupMenuItem(value: variant, child: Text(variant.label)),
          ],
        ),
      ],
      statusBar: ScoreBar(
        pills: [
          ScorePill.number(
            label: 'Streak',
            value: _streak,
            highlighted: true,
          ),
          ScorePill(
            label: 'W/D/L',
            value: '${_game.playerWins}/${_game.draws}/'
                '${_game.computerWins}',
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
              outcome:
                  _game.winner == Mark.x ? GameOutcome.won : GameOutcome.lost,
              message: _game.isDraw
                  ? 'Nobody could force a line'
                  : _game.winner == Mark.x
                      ? 'You got there first'
                      : 'The computer got there first',
              isNewRecord: _game.winner == Mark.x && _streak == _bestStreak,
              onPlayAgain: _newGame,
              playAgainLabel: 'Play Again',
            )
          : null,
      body: GameBoard(
        innerPadding: const EdgeInsets.all(Insets.sm),
        child: _Grid(game: _game, onTap: _onCellTap),
      ),
      footer: Text(
        _status,
        textAlign: TextAlign.center,
        style: Theme.of(context).textTheme.bodyMedium,
      ),
    );
  }
}

/// The board.
class _Grid extends StatelessWidget {
  final TicTacToeGame game;
  final ValueChanged<int> onTap;

  const _Grid({required this.game, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final winning = game.winningLine.toSet();

    return AspectRatio(
      aspectRatio: 1,
      child: Column(
        children: [
          for (var row = 0; row < game.size; row++)
            Expanded(
              child: Row(
                children: [
                  for (var col = 0; col < game.size; col++)
                    Expanded(
                      child: _Cell(
                        game: game,
                        index: row * game.size + col,
                        row: row,
                        col: col,
                        isWinning: winning.contains(row * game.size + col),
                        onTap: onTap,
                      ),
                    ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

/// A single square.
class _Cell extends StatelessWidget {
  final TicTacToeGame game;
  final int index;
  final int row;
  final int col;
  final bool isWinning;
  final ValueChanged<int> onTap;

  const _Cell({
    required this.game,
    required this.index,
    required this.row,
    required this.col,
    required this.isWinning,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final surface = GameSurface.of(context);
    final mark = game.markAt(index);

    return Semantics(
      label: _describe(mark),
      button: mark == null && !game.isOver,
      excludeSemantics: true,
      child: GestureDetector(
        onTap: () => onTap(index),
        child: Padding(
          padding: const EdgeInsets.all(2),
          child: AnimatedContainer(
            duration: Motion.quick,
            curve: Motion.standard,
            decoration: BoxDecoration(
              // The winning line lights up so the result is legible at a
              // glance rather than needing to be read off the board.
              color: isWinning
                  ? GameColors.success.withValues(alpha: 0.3)
                  : surface.cell,
              borderRadius: BorderRadius.circular(Corners.md),
              border: Border.all(color: surface.gridLine, width: 0.5),
            ),
            child: Center(
              child: mark == null
                  ? null
                  : FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Padding(
                        padding: const EdgeInsets.all(6),
                        child: Text(
                          mark.symbol,
                          style: theme.textTheme.displaySmall?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: mark == Mark.x
                                ? scheme.primary
                                : GameColors.danger,
                          ),
                        ),
                      ),
                    ),
            ),
          ),
        ),
      ),
    );
  }

  String _describe(Mark? mark) {
    final position = 'Row ${row + 1}, column ${col + 1}';
    final content = mark?.symbol ?? 'empty';

    return '$position, $content${isWinning ? ', winning line' : ''}';
  }
}
