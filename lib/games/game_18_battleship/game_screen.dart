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

GameRules _rules(AppLocalizations l) => GameRules(
  objective: l.g18Objective,
  rules: [l.g18Rule1, l.g18Rule2, l.g18Rule3, l.g18Rule4],
  tips: [l.g18Tip1, l.g18Tip2],
);

class _GameScreenState extends State<GameScreen> {
  static const _bestScoreKey = 'game_18_bestscore';

  late BattleshipGame _game;
  late AiLevel _level = widget.aiLevel;
  int _wins = 0;

  /// The player's most recent shot (null before the first), and whether the
  /// computer's reply sank one of their ships: shown so the player knows
  /// what just happened.
  ShotResult? _lastShot;
  bool _lostShip = false;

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
      _lastShot = null;
      _lostShip = false;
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
      _lastShot = result;
      // The AI's reply is inferred from what changed on your board, which
      // avoids threading its result back through the game object.
      _lostShip =
          _game.phase != BattleshipPhase.won &&
          _game.playerShipsRemaining < playerShipsBefore;
    });

    if (_game.phase == BattleshipPhase.won) {
      _wins++;
      _saveBest(_wins);
    }
  }

  /// Narrates the player's shot and the computer's reply.
  String _lastEvent(AppLocalizations l) {
    final yours = switch (_lastShot) {
      null => l.g18FirstShot,
      ShotResult.sunk => l.g18YouSank,
      ShotResult.hit => l.g18Hit,
      ShotResult.miss => l.g18Miss,
      ShotResult.invalid => '',
    };
    return _lostShip ? l.g18TheySank(yours) : yours;
  }

  bool get _isNewRecord => _game.phase == BattleshipPhase.won && _wins > 0;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final theme = Theme.of(context);

    return GameScaffold(
      title: l.game18Name,
      rules: _rules(l),
      onRestart: _newGame,
      confirmRestart: _game.shotsFired > 0 && !_game.isOver,
      actions: [
        PopupMenuButton<AiLevel>(
          icon: const Icon(Icons.tune),
          tooltip: l.g18Opponent,
          initialValue: _level,
          onSelected: _newGame,
          itemBuilder: (_) => [
            for (final level in AiLevel.values)
              PopupMenuItem(
                value: level,
                child: Text(switch (level) {
                  AiLevel.easy => l.g18AiEasy,
                  AiLevel.normal => l.g18AiNormal,
                  AiLevel.hard => l.g18AiHard,
                }, textDirection: context.languageDirection),
              ),
          ],
        ),
      ],
      statusBar: ScoreBar(
        pills: [
          ScorePill.number(
            label: l.g18Shots,
            value: _game.shotsFired,
            highlighted: true,
          ),
          ScorePill(
            label: l.g18Enemy,
            value: '${_game.enemyShipsRemaining}/${kFleet.length}',
          ),
          ScorePill(
            label: l.g18Yours,
            value: '${_game.playerShipsRemaining}/${kFleet.length}',
          ),
          ScorePill(
            label: l.commonWins,
            value: '$_wins',
            icon: Icons.emoji_events,
          ),
        ],
      ),
      banner: switch (_game.phase) {
        BattleshipPhase.won => WinBanner(
          outcome: GameOutcome.won,
          message: l.g18Won(_game.shotsFired),
          isNewRecord: _isNewRecord,
          onPlayAgain: _newGame,
          playAgainLabel: l.g18NewBattle,
        ),
        BattleshipPhase.lost => WinBanner(
          outcome: GameOutcome.lost,
          message: l.g18Lost,
          onPlayAgain: _newGame,
          playAgainLabel: l.g18NewBattle,
        ),
        BattleshipPhase.playing => null,
      },
      // Two 10x10 grids will not fit a phone side by side, so they stack and
      // the pair scrolls rather than being squeezed until they are untappable.
      body: SingleChildScrollView(
        child: Column(
          children: [
            _BoardSection(
              title: l.g18EnemyWaters,
              subtitle: l.g18TapToFire,
              board: _game.enemyBoard,
              revealShips: _game.isOver,
              onTap: _game.isOver ? null : _fireAt,
            ),
            const SizedBox(height: Insets.md),
            _BoardSection(
              title: l.g18YourFleet,
              subtitle: l.g18IncomingFire,
              board: _game.playerBoard,
              revealShips: true,
              onTap: null,
            ),
          ],
        ),
      ),
      footer: Text(
        _lastEvent(l),
        textAlign: TextAlign.center,
        style: theme.textTheme.bodySmall,
        textDirection: context.languageDirection,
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
          padding: const EdgeInsets.fromLTRB(
            Insets.sm,
            0,
            Insets.sm,
            Insets.xs,
          ),
          child: Directionality(
            textDirection: context.languageDirection,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  title,
                  style: context.look.text.display(18),
                  textDirection: context.languageDirection,
                ),
                Text(
                  subtitle,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                  textDirection: context.languageDirection,
                ),
              ],
            ),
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
      label: _describe(context.l10n, isHit: isHit, isMiss: isMiss, ship: ship),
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

  String _describe(
    AppLocalizations l, {
    required bool isHit,
    required bool isMiss,
    required Ship? ship,
  }) {
    final (row, col) = cell;
    final state = isHit
        ? (ship != null && ship.isSunk
              ? l.g18HitSunk(shipName(l, ship.type))
              : l.g18HitCell)
        : isMiss
        ? l.g18MissCell
        : revealShips && ship != null
        ? shipName(l, ship.type)
        : l.g18Unknown;
    return l.commonCellState(l.commonCellAt(row + 1, col + 1), state);
  }
}

/// A class of ship in the player's language.
String shipName(AppLocalizations l, ShipType type) => switch (type) {
  ShipType.carrier => l.g18Carrier,
  ShipType.battleship => l.g18Battleship,
  ShipType.cruiser => l.g18Cruiser,
  ShipType.submarine => l.g18Submarine,
  ShipType.destroyer => l.g18Destroyer,
};
