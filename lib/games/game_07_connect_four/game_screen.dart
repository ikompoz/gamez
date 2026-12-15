import 'dart:async';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/design/design.dart';
import 'logic.dart';

/// Connect Four — drop discs and line up four in a row against the AI.
///
/// Presentation only; the rules and the opponent live in [ConnectFourGame].
class GameScreen extends StatefulWidget {
  const GameScreen({super.key});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

GameRules _rules(AppLocalizations l) => GameRules(
  objective: l.g07Objective,
  rules: [l.g07Rule1, l.g07Rule2, l.g07Rule3, l.g07Rule4],
  tips: [l.g07Tip1, l.g07Tip2],
);

class _GameScreenState extends State<GameScreen> {
  static const _winsKey = 'game_07_bestscore';

  late ConnectFourGame _game;
  Timer? _aiTimer;

  int _playerWins = 0;
  int _aiWins = 0;

  /// The column the AI is considering, so the board can show it thinking.
  bool _aiThinking = false;

  @override
  void initState() {
    super.initState();
    _game = ConnectFourGame();
    _loadWins();
  }

  @override
  void dispose() {
    _aiTimer?.cancel();
    super.dispose();
  }

  Future<void> _loadWins() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() => _playerWins = prefs.getInt(_winsKey) ?? 0);
  }

  Future<void> _saveWins() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_winsKey, _playerWins);
  }

  void _newGame([AiLevel? level]) {
    _aiTimer?.cancel();
    setState(() {
      if (level != null) _game.aiLevel = level;
      _game.reset();
      _aiThinking = false;
    });
  }

  void _drop(int col) {
    if (!_game.isPlayerTurn || _game.isOver || _aiThinking) return;
    if (_game.dropPlayer(col) == null) return;

    GameFeel.tick();
    setState(() {});

    if (_game.isOver) {
      _recordResult();
      return;
    }

    // A brief pause before the AI replies reads as deliberate rather than
    // instantaneous.
    setState(() => _aiThinking = true);
    _aiTimer?.cancel();
    _aiTimer = Timer(const Duration(milliseconds: 350), _playAi);
  }

  void _playAi() {
    if (!mounted) return;

    _game.playAiTurn();
    GameFeel.tap();
    setState(() => _aiThinking = false);

    if (_game.isOver) _recordResult();
  }

  void _recordResult() {
    switch (_game.result) {
      case ConnectFourResult.playerWins:
        GameFeel.success();
        _playerWins++;
        _saveWins();
      case ConnectFourResult.aiWins:
        GameFeel.error();
        _aiWins++;
      case ConnectFourResult.draw:
      case null:
        break;
    }
    setState(() {});
  }

  Widget? _buildBanner(AppLocalizations l) {
    return switch (_game.result) {
      ConnectFourResult.playerWins => WinBanner(
        outcome: GameOutcome.won,
        message: l.commonYouWin,
        detail: l.g07FourInRow,
        onPlayAgain: _newGame,
      ),
      ConnectFourResult.aiWins => WinBanner(
        outcome: GameOutcome.lost,
        message: l.g07AiWins,
        detail: l.g07TryCentre,
        onPlayAgain: _newGame,
      ),
      ConnectFourResult.draw => WinBanner(
        outcome: GameOutcome.draw,
        message: l.commonDrawBoardFull,
        onPlayAgain: _newGame,
      ),
      null => null,
    };
  }

  String _statusText(AppLocalizations l) {
    if (_game.isOver) return l.commonTapNewGame;
    if (_aiThinking) return l.commonAiThinking;
    return l.g07YourTurn;
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return GameScaffold(
      title: l.game07Name,
      rules: _rules(l),
      onRestart: _newGame,
      confirmRestart:
          !_game.isOver &&
          _game.board.expand((r) => r).any((d) => d != Disc.empty),
      actions: [
        PopupMenuButton<AiLevel>(
          icon: const Icon(Icons.tune),
          tooltip: l.commonAiDifficulty,
          initialValue: _game.aiLevel,
          onSelected: _newGame,
          itemBuilder: (_) => [
            for (final level in AiLevel.values)
              PopupMenuItem(
                value: level,
                child: Text(
                  levelName(l, level),
                  textDirection: context.languageDirection,
                ),
              ),
          ],
        ),
      ],
      statusBar: ScoreBar(
        pills: [
          ScorePill.number(
            label: l.commonYou,
            value: _playerWins,
            highlighted: true,
          ),
          ScorePill.number(label: l.commonAi, value: _aiWins),
          ScorePill(label: l.commonLevel, value: levelName(l, _game.aiLevel)),
        ],
      ),
      banner: _buildBanner(l),
      body: _Board(
        game: _game,
        enabled: _game.isPlayerTurn && !_game.isOver && !_aiThinking,
        onDrop: _drop,
      ),
      footer: Text(
        _statusText(l),
        textAlign: TextAlign.center,
        style: Theme.of(context).textTheme.bodySmall,
        textDirection: context.languageDirection,
      ),
    );
  }
}

/// The seven-column grid.
class _Board extends StatelessWidget {
  final ConnectFourGame game;
  final bool enabled;
  final ValueChanged<int> onDrop;

  const _Board({
    required this.game,
    required this.enabled,
    required this.onDrop,
  });

  @override
  Widget build(BuildContext context) {
    final winning = game.winningLine.toSet();

    // The classic blue rack, inked.
    return GameBoard(
      aspectRatio: game.cols / game.rows,
      background: GameColors.info,
      child: Row(
        children: [
          for (var c = 0; c < game.cols; c++)
            Expanded(
              child: _Column(
                game: game,
                col: c,
                enabled: enabled && game.canDrop(c),
                winning: winning,
                onTap: () => onDrop(c),
              ),
            ),
        ],
      ),
    );
  }
}

/// One tappable column of cells.
class _Column extends StatelessWidget {
  final ConnectFourGame game;
  final int col;
  final bool enabled;
  final Set<(int, int)> winning;
  final VoidCallback onTap;

  const _Column({
    required this.game,
    required this.col,
    required this.enabled,
    required this.winning,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: enabled
          ? context.l10n.g07ColumnDrop(col + 1)
          : context.l10n.g07ColumnFull(col + 1),
      button: enabled,
      excludeSemantics: true,
      child: GestureDetector(
        onTap: enabled ? onTap : null,
        // Transparent hit test so taps land anywhere in the column, not only
        // on a disc.
        behavior: HitTestBehavior.opaque,
        child: Column(
          children: [
            for (var r = 0; r < game.rows; r++)
              Expanded(
                child: _Cell(
                  disc: game.board[r][col],
                  isWinning: winning.contains((r, col)),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// A single slot.
class _Cell extends StatelessWidget {
  final Disc disc;
  final bool isWinning;

  const _Cell({required this.disc, required this.isWinning});

  @override
  Widget build(BuildContext context) {
    final ink = ComicInk.of(context);

    // The player's discs are red, the computer's yellow; an empty slot is a
    // hole through the rack to the page.
    final color = switch (disc) {
      Disc.player => GameColors.danger,
      Disc.ai => const Color(0xFFFFD60A),
      Disc.empty => context.look.colors.background,
    };

    return Padding(
      padding: const EdgeInsets.all(3),
      child: AnimatedContainer(
        duration: motion(context, Motion.quick),
        curve: Motion.standard,
        decoration: BoxDecoration(
          color: color,
          shape: BoxShape.circle,
          // Every slot is inked; winning discs get a thick ring and a glow
          // of paper so the line is unmistakable.
          border: Border.all(color: GameColors.ink, width: isWinning ? 4 : 2.5),
          boxShadow: isWinning
              ? const [BoxShadow(color: Color(0xFFFFFBF0), spreadRadius: 3)]
              : disc == Disc.empty
              ? null
              : [BoxShadow(color: ink.shadow, offset: const Offset(2, 2))],
        ),
      ),
    );
  }
}
