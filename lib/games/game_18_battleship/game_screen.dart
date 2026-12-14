import 'dart:math';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/design/design.dart';
import 'logic.dart';

/// Battleship — hunt the computer's fleet before it sinks yours.
///
/// Presentation only; the rules live in [BattleshipGame].
class GameScreen extends StatefulWidget {
  /// Seeded fleet placement, injected by tests so a game is reproducible.
  final Random? random;

  /// How the computer aims at first. Tests use this.
  final AiLevel aiLevel;

  const GameScreen({super.key, this.random, this.aiLevel = AiLevel.normal});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

const _rules = GameRules(
  objective: 'Sink all five enemy ships before the computer sinks yours.',
  rules: [
    'Tap a square on the enemy grid to fire.',
    'A red square is a hit, a pale dot is a miss.',
    'Ships are 5, 4, 3, 3 and 2 squares long.',
    'The computer fires back after every shot you take. Choose how well '
        'it aims from the menu: Easy fires at random, Normal hunts around '
        'a hit, Hard aims where your ships could still be.',
  ],
  tips: [
    'Sweep in a diagonal lattice — no ship can hide from it.',
    'Once you hit, work along the row and column to find the rest.',
  ],
);

class _GameScreenState extends State<GameScreen> {
  static const _bestScoreKey = 'game_18_bestscore';

  late BattleshipGame _game;
  late AiLevel _level = widget.aiLevel;
  int _wins = 0;

  /// The most recent event, shown so the player knows what just happened.
  String _lastEvent = 'Take your first shot.';

  @override
  void initState() {
    super.initState();
    _game = BattleshipGame(aiLevel: _level, random: widget.random);
    _loadBest();
  }

  Future<void> _loadBest() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() => _wins = prefs.getInt(_bestScoreKey) ?? 0);
  }

  Future<void> _saveBest(int value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_bestScoreKey, value);
  }

  void _newGame([AiLevel? level]) {
    setState(() {
      if (level != null && level != _level) {
        _level = level;
        _game = BattleshipGame(aiLevel: level, random: widget.random);
      } else {
        _game.newGame();
      }
      _lastEvent = 'Take your first shot.';
    });
  }

  void _fireAt(Cell cell) {
    final playerShipsBefore = _game.playerShipsRemaining;

    final result = _game.fireAtEnemy(cell);
    if (result == ShotResult.invalid) return;

    switch (result) {
      case ShotResult.hit:
        GameFeel.success();
      case ShotResult.sunk:
        GameFeel.impact();
      case ShotResult.miss:
        GameFeel.tick();
      case ShotResult.invalid:
        break;
    }

    setState(() {
      _lastEvent = _describeTurn(result, playerShipsBefore: playerShipsBefore);
    });

    if (_game.phase == BattleshipPhase.won) {
      _wins++;
      _saveBest(_wins);
    }
  }

  /// Narrates the player's shot and the computer's reply.
  String _describeTurn(ShotResult result, {required int playerShipsBefore}) {
    final yours = switch (result) {
      ShotResult.sunk => 'You sank an enemy ship!',
      ShotResult.hit => 'Direct hit!',
      ShotResult.miss => 'You missed.',
      ShotResult.invalid => '',
    };

    if (_game.phase == BattleshipPhase.won) return yours;

    // The AI's reply is inferred from what changed on your board, which
    // avoids threading its result back through the game object.
    if (_game.playerShipsRemaining < playerShipsBefore) {
      return '$yours They sank one of yours.';
    }
    return yours;
  }

  bool get _isNewRecord => _game.phase == BattleshipPhase.won && _wins > 0;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return GameScaffold(
      title: 'Battleship',
      rules: _rules,
      onRestart: _newGame,
      confirmRestart: _game.shotsFired > 0 && !_game.isOver,
      actions: [
        PopupMenuButton<AiLevel>(
          icon: const Icon(Icons.tune),
          tooltip: 'Opponent',
          initialValue: _level,
          onSelected: _newGame,
          itemBuilder: (_) => [
            for (final l in AiLevel.values)
              PopupMenuItem(
                value: l,
                child: Text(switch (l) {
                  AiLevel.easy => 'Easy — fires at random',
                  AiLevel.normal => 'Normal — hunts after a hit',
                  AiLevel.hard => 'Hard — aims where ships fit',
                }),
              ),
          ],
        ),
      ],
      statusBar: ScoreBar(
        pills: [
          ScorePill.number(
            label: 'Shots',
            value: _game.shotsFired,
            highlighted: true,
          ),
          ScorePill(
            label: 'Enemy',
            value: '${_game.enemyShipsRemaining}/${kFleet.length}',
          ),
          ScorePill(
            label: 'Yours',
            value: '${_game.playerShipsRemaining}/${kFleet.length}',
          ),
          ScorePill(label: 'Wins', value: '$_wins', icon: Icons.emoji_events),
        ],
      ),
      banner: switch (_game.phase) {
        BattleshipPhase.won => WinBanner(
          outcome: GameOutcome.won,
          message: 'Enemy fleet destroyed in ${_game.shotsFired} shots',
          isNewRecord: _isNewRecord,
          onPlayAgain: _newGame,
          playAgainLabel: 'New Battle',
        ),
        BattleshipPhase.lost => WinBanner(
          outcome: GameOutcome.lost,
          message: 'Your fleet was sunk',
          onPlayAgain: _newGame,
          playAgainLabel: 'New Battle',
        ),
        BattleshipPhase.playing => null,
      },
      // Two 10x10 grids will not fit a phone side by side, so they stack and
      // the pair scrolls rather than being squeezed until they are untappable.
      body: SingleChildScrollView(
        child: Column(
          children: [
            _BoardSection(
              title: 'Enemy waters',
              subtitle: 'Tap to fire',
              board: _game.enemyBoard,
              revealShips: _game.isOver,
              onTap: _game.isOver ? null : _fireAt,
            ),
            const SizedBox(height: Insets.md),
            _BoardSection(
              title: 'Your fleet',
              subtitle: 'Incoming fire',
              board: _game.playerBoard,
              revealShips: true,
              onTap: null,
            ),
          ],
        ),
      ),
      footer: Text(
        _lastEvent,
        textAlign: TextAlign.center,
        style: theme.textTheme.bodySmall,
      ),
    );
  }
}

/// A titled grid.
class _BoardSection extends StatelessWidget {
  final String title;
  final String subtitle;
  final Board board;
  final bool revealShips;
  final ValueChanged<Cell>? onTap;

  const _BoardSection({
    required this.title,
    required this.subtitle,
    required this.board,
    required this.revealShips,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: Insets.xs),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(title, style: context.look.text.display(18)),
              Text(
                subtitle,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
        AspectRatio(
          aspectRatio: 1,
          // The ink shows between the squares as the grid lines.
          child: GameBoard(
            innerPadding: const EdgeInsets.all(1.5),
            background: ComicInk.of(context).line,
            child: _Grid(board: board, revealShips: revealShips, onTap: onTap),
          ),
        ),
      ],
    );
  }
}

/// One 10×10 grid.
class _Grid extends StatelessWidget {
  final Board board;
  final bool revealShips;
  final ValueChanged<Cell>? onTap;

  const _Grid({
    required this.board,
    required this.revealShips,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (var row = 0; row < board.size; row++)
          Expanded(
            child: Row(
              children: [
                for (var col = 0; col < board.size; col++)
                  Expanded(
                    child: _GridCell(
                      cell: (row, col),
                      board: board,
                      revealShips: revealShips,
                      onTap: onTap,
                    ),
                  ),
              ],
            ),
          ),
      ],
    );
  }
}

/// A single square.
class _GridCell extends StatelessWidget {
  final Cell cell;
  final Board board;
  final bool revealShips;
  final ValueChanged<Cell>? onTap;

  const _GridCell({
    required this.cell,
    required this.board,
    required this.revealShips,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final sea = dark ? const Color(0xFF1F3A93) : const Color(0xFFCDEBFF);
    final isHit = board.isHitAt(cell);
    final isMiss = board.isMissAt(cell);
    final ship = board.shipAt(cell);
    final showShip = revealShips && ship != null && !isHit;

    // A sunk ship reads darker than a wounded one, so the player can see at
    // a glance which hits still have a ship attached.
    final color = isHit
        ? (ship != null && ship.isSunk
              ? Color.alphaBlend(
                  GameColors.ink.withValues(alpha: 0.4),
                  GameColors.danger,
                )
              : GameColors.danger)
        : showShip
        ? const Color(0xFF8C8FA3)
        : sea;

    return Semantics(
      label: _describe(isHit: isHit, isMiss: isMiss, ship: ship),
      button: onTap != null,
      excludeSemantics: true,
      child: GestureDetector(
        onTap: onTap == null ? null : () => onTap!(cell),
        child: Padding(
          padding: const EdgeInsets.all(0.75),
          child: AnimatedContainer(
            duration: motion(context, Motion.quick),
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(2),
            ),
            // A hit is marked as well as coloured; a miss is a paper splash.
            child: isHit
                ? const Center(
                    child: FractionallySizedBox(
                      widthFactor: 0.8,
                      heightFactor: 0.8,
                      child: FittedBox(
                        child: Icon(Icons.close, color: Color(0xFFFFFBF0)),
                      ),
                    ),
                  )
                : isMiss
                ? Center(
                    child: FractionallySizedBox(
                      widthFactor: 0.34,
                      heightFactor: 0.34,
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          color: const Color(0xFFFFFBF0),
                          shape: BoxShape.circle,
                          border: Border.all(color: GameColors.ink, width: 1.5),
                        ),
                      ),
                    ),
                  )
                : null,
          ),
        ),
      ),
    );
  }

  String _describe({
    required bool isHit,
    required bool isMiss,
    required Ship? ship,
  }) {
    final (row, col) = cell;
    final position = 'Row ${row + 1}, column ${col + 1}';

    if (isHit) {
      final sunk = ship != null && ship.isSunk;
      return '$position, hit${sunk ? ', ${ship.name} sunk' : ''}';
    }
    if (isMiss) return '$position, miss';
    if (revealShips && ship != null) return '$position, ${ship.name}';
    return '$position, unknown';
  }
}
