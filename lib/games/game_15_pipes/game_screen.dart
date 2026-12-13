import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/design/design.dart';
import 'logic.dart';

/// Pipes — rotate every tile until the whole network carries water.
///
/// Presentation only; the rules live in [PipesGame].
class GameScreen extends StatefulWidget {
  const GameScreen({super.key});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

const _rules = GameRules(
  objective: 'Rotate the pipes so every tile is connected to the source.',
  rules: [
    'Tap a tile to turn it a quarter-turn clockwise.',
    'Water flows from the top-left corner.',
    'Filled pipes are highlighted; dry ones stay dim.',
    'The puzzle is solved when every tile is fed and no pipe is left open.',
  ],
  tips: [
    'Work outward from the source — a fed tile is settled.',
    'Corner and edge tiles have fewer valid orientations.',
  ],
);

class _GameScreenState extends State<GameScreen> {
  static const _bestScoreKey = 'game_15_bestscore';

  late PipesGame _game;
  int? _bestRotations;

  @override
  void initState() {
    super.initState();
    _game = PipesGame();
    _loadBest();
  }

  Future<void> _loadBest() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    final stored = prefs.getInt(_bestScoreKey);
    setState(
      () => _bestRotations = (stored == null || stored == 0) ? null : stored,
    );
  }

  Future<void> _saveBest(int value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_bestScoreKey, value);
  }

  void _newGame([PipesLevel? level]) {
    setState(() {
      if (level == null || level == _game.level) {
        _game.newGame();
      } else {
        _game = PipesGame(level: level);
      }
    });
  }

  void _rotate(Cell cell) {
    if (!_game.rotate(cell)) return;

    GameFeel.tick();
    setState(_recordIfSolved);
  }

  void _hint() {
    if (!_game.applyHint()) return;
    GameFeel.tap();
    setState(_recordIfSolved);
  }

  /// Saves a best turn count when the board is finished.
  ///
  /// Shared by both paths: solving via hints previously left the record
  /// unsaved, because the check lived only in the tap handler.
  void _recordIfSolved() {
    if (!_game.isSolved) return;

    GameFeel.success();
    final turns = _game.rotations;
    if (_bestRotations == null || turns < _bestRotations!) {
      _bestRotations = turns;
      _saveBest(turns);
    }
  }

  bool get _isNewRecord => _game.isSolved && _bestRotations == _game.rotations;

  @override
  Widget build(BuildContext context) {
    return GameScaffold(
      title: 'Pipes',
      rules: _rules,
      onRestart: _newGame,
      confirmRestart: _game.rotations > 0 && !_game.isSolved,
      actions: [
        PopupMenuButton<PipesLevel>(
          icon: const Icon(Icons.tune),
          tooltip: 'Difficulty',
          initialValue: _game.level,
          onSelected: _newGame,
          itemBuilder: (_) => [
            for (final level in PipesLevel.values)
              PopupMenuItem(
                value: level,
                child: Text('${level.label} · ${level.size}×${level.size}'),
              ),
          ],
        ),
        IconButton(
          icon: const Icon(Icons.lightbulb_outline),
          tooltip: 'Fix one tile',
          onPressed: _game.isSolved ? null : _hint,
        ),
      ],
      statusBar: ScoreBar(
        pills: [
          ScorePill.number(
            label: 'Turns',
            value: _game.rotations,
            highlighted: true,
          ),
          ScorePill(label: 'Fed', value: '${(_game.progress * 100).round()}%'),
          ScorePill(
            label: 'Best',
            value: _bestRotations == null ? '—' : '$_bestRotations',
            icon: Icons.emoji_events,
          ),
        ],
      ),
      banner: _game.isSolved
          ? WinBanner(
              outcome: GameOutcome.won,
              message: 'Network complete in ${_game.rotations} turns',
              isNewRecord: _isNewRecord,
              onPlayAgain: _newGame,
              playAgainLabel: 'New Puzzle',
            )
          : null,
      body: GameBoard(
        innerPadding: const EdgeInsets.all(Insets.xs),
        child: _PipeGrid(game: _game, onTap: _rotate),
      ),
      footer: Text(
        'Tap a tile to rotate it.',
        textAlign: TextAlign.center,
        style: Theme.of(context).textTheme.bodySmall,
      ),
    );
  }
}

/// The grid of rotatable tiles.
class _PipeGrid extends StatelessWidget {
  final PipesGame game;
  final ValueChanged<Cell> onTap;

  const _PipeGrid({required this.game, required this.onTap});

  @override
  Widget build(BuildContext context) {
    // Computed once per build rather than per tile: flood fill is O(cells).
    final filled = game.filledCells;

    return Column(
      children: [
        for (var r = 0; r < game.size; r++)
          Expanded(
            child: Row(
              children: [
                for (var c = 0; c < game.size; c++)
                  Expanded(
                    child: _PipeTile(
                      mask: game.maskAt((r, c)),
                      cell: (r, c),
                      isFilled: filled.contains((r, c)),
                      isSource: game.source == (r, c),
                      onTap: () => onTap((r, c)),
                    ),
                  ),
              ],
            ),
          ),
      ],
    );
  }
}

/// A single pipe tile.
class _PipeTile extends StatelessWidget {
  final int mask;
  final Cell cell;
  final bool isFilled;
  final bool isSource;
  final VoidCallback onTap;

  const _PipeTile({
    required this.mask,
    required this.cell,
    required this.isFilled,
    required this.isSource,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final surface = GameSurface.of(context);

    return Semantics(
      label: _describe(),
      button: true,
      excludeSemantics: true,
      child: GestureDetector(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(1),
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: surface.cell.withValues(alpha: isFilled ? 0.85 : 0.4),
              borderRadius: BorderRadius.circular(4),
            ),
            child: TurnIn<int>(
              value: mask,
              // A tap turns the tile a quarter clockwise.
              isClockwiseTurn: (a, b) => a != b && Dir.rotate(a) == b,
              child: CustomPaint(
                painter: _PipePainter(
                  mask: mask,
                  // Fed pipes glow; dry ones stay muted, so progress spreading
                  // outward from the source is visible at a glance.
                  color: isFilled
                      ? scheme.primary
                      : scheme.onSurface.withValues(alpha: 0.35),
                  sourceColor: GameColors.warning,
                  isSource: isSource,
                ),
                child: const SizedBox.expand(),
              ),
            ),
          ),
        ),
      ),
    );
  }

  String _describe() {
    final (row, col) = cell;
    final sides = [
      if (mask & Dir.north != 0) 'up',
      if (mask & Dir.east != 0) 'right',
      if (mask & Dir.south != 0) 'down',
      if (mask & Dir.west != 0) 'left',
    ].join(', ');

    return 'Row ${row + 1}, column ${col + 1}, '
        '${isSource ? 'source, ' : ''}'
        'open $sides, ${isFilled ? 'flowing' : 'dry'}';
  }
}

/// Draws the pipe arms of one tile.
class _PipePainter extends CustomPainter {
  final int mask;
  final Color color;
  final Color sourceColor;
  final bool isSource;

  const _PipePainter({
    required this.mask,
    required this.color,
    required this.sourceColor,
    required this.isSource,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = size.shortestSide * 0.22
      ..strokeCap = StrokeCap.round;

    // Each open side is an arm from the centre to that edge.
    for (final dir in Dir.all) {
      if (mask & dir == 0) continue;

      final (dr, dc) = Dir.delta(dir);
      canvas.drawLine(
        center,
        center.translate(dc * size.width / 2, dr * size.height / 2),
        paint,
      );
    }

    // A hub keeps corners and junctions looking solid rather than seamed.
    canvas.drawCircle(center, size.shortestSide * 0.14, Paint()..color = color);

    if (isSource) {
      canvas.drawCircle(
        center,
        size.shortestSide * 0.2,
        Paint()..color = sourceColor,
      );
    }
  }

  @override
  bool shouldRepaint(_PipePainter oldDelegate) =>
      oldDelegate.mask != mask ||
      oldDelegate.color != color ||
      oldDelegate.isSource != isSource;
}
