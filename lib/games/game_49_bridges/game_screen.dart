import 'dart:math';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/design/design.dart';
import 'logic.dart';

/// Hashiwokakero — connect the islands with the right number of bridges.
///
/// Presentation only; the rules live in [BridgesGame].
class GameScreen extends StatefulWidget {
  /// Injected by tests so a puzzle is generated predictably.
  final Random? random;

  /// Starting difficulty. Tests use this to skip the picker.
  final Difficulty? difficulty;

  const GameScreen({super.key, this.random, this.difficulty});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

GameRules _rules(AppLocalizations l) => GameRules(
  objective: l.g49Objective,
  rules: [l.g49Rule1, l.g49Rule2, l.g49Rule3, l.g49Rule4, l.g49Rule5],
  tips: [l.g49Tip1, l.g49Tip2, l.g49Tip3],
);

class _GameScreenState extends State<GameScreen> {
  late BridgesGame _game;

  /// Fewest moves used to solve at this difficulty. -1 means none yet.
  int _best = -1;
  bool _recorded = false;
  bool _generating = false;

  @override
  void initState() {
    super.initState();
    _game = BridgesGame(
      difficulty: widget.difficulty ?? Difficulty.easy,
      random: widget.random,
    );
    _loadBest();
  }

  /// Best moves are kept per difficulty — a hard puzzle needs roughly
  /// twice the bridges of an easy one, so one number for all three would
  /// only ever record the easiest.
  String get _bestKey => 'game_49_bestscore_${_game.difficulty.name}';

  Future<void> _loadBest() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() => _best = prefs.getInt(_bestKey) ?? -1);
  }

  Future<void> _saveBest(int value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_bestKey, value);
  }

  void _newGame() {
    setState(() {
      _generating = true;
      _game.newGame();
      _recorded = false;
      _generating = false;
    });
  }

  void _setDifficulty(Difficulty value) {
    if (value == _game.difficulty) return;
    setState(() {
      _generating = true;
      _game.setDifficulty(value);
      _recorded = false;
      _best = -1;
      _generating = false;
    });
    _loadBest();
  }

  void _reset() {
    setState(() {
      _game.reset();
      _recorded = false;
    });
  }

  void _onIslandTap(int index) {
    setState(() {
      final held = _game.selected;
      final changed = _game.tapIsland(index);

      if (changed && held != null && held != index) {
        GameFeel.tap();
      } else if (changed) {
        GameFeel.tick();
      }

      if (_game.isSolved && !_recorded) {
        _recorded = true;
        GameFeel.success();
        if (_best < 0 || _game.moves < _best) {
          _best = _game.moves;
          _saveBest(_best);
        }
      }
    });
  }

  String _status(AppLocalizations l) {
    if (_generating) return l.g49Building;
    if (_game.isSolved) return l.g49Connected;

    final held = _game.selected;
    if (held != null) {
      final island = _game.islands[held];
      final left = island.required - _game.degreeOf(held);
      return left > 0 ? l.g49NeedsMore(left) : l.g49IslandDone;
    }

    final remaining = _game.unsatisfiedCount;
    if (remaining == 0) {
      return l.g49NotConnected;
    }
    return l.g49IslandsLeft(remaining);
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return GameScaffold(
      title: l.game49Name,
      rules: _rules(l),
      onRestart: _newGame,
      confirmRestart: _game.moves > 0 && !_game.isSolved,
      actions: [
        IconButton(
          icon: const Icon(Icons.restart_alt),
          tooltip: l.g49ClearBridges,
          onPressed: _game.moves > 0 ? _reset : null,
        ),
      ],
      statusBar: ScoreBar(
        pills: [
          ScorePill(
            label: l.commonLeft,
            value: '${_game.unsatisfiedCount}',
            highlighted: true,
          ),
          ScorePill.number(label: l.commonMoves, value: _game.moves),
          ScorePill(
            label: l.commonBest,
            value: _best < 0 ? '—' : '$_best',
            icon: Icons.emoji_events,
          ),
        ],
      ),
      banner: _game.isSolved
          ? WinBanner(
              outcome: GameOutcome.won,
              message: l.commonSolvedInMoves(_game.moves),
              detail: l.commonPlayingLevel(levelName(l, _game.difficulty)),
              isNewRecord: _best == _game.moves,
              onPlayAgain: _newGame,
              playAgainLabel: l.commonNewPuzzle,
            )
          : null,
      body: Column(
        children: [
          _DifficultyPicker(
            selected: _game.difficulty,
            onChanged: _setDifficulty,
          ),
          Expanded(
            child: _Board(game: _game, onIslandTap: _onIslandTap),
          ),
        ],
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

class _DifficultyPicker extends StatelessWidget {
  final Difficulty selected;
  final ValueChanged<Difficulty> onChanged;

  const _DifficultyPicker({required this.selected, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: Insets.md),
      child: SegmentedButton<Difficulty>(
        segments: [
          for (final difficulty in Difficulty.values)
            ButtonSegment(
              value: difficulty,
              label: Text(
                levelName(context.l10n, difficulty),
                textDirection: context.languageDirection,
              ),
            ),
        ],
        selected: {selected},
        onSelectionChanged: (values) => onChanged(values.first),
        showSelectedIcon: false,
      ),
    );
  }
}

class _Board extends StatelessWidget {
  final BridgesGame game;
  final ValueChanged<int> onIslandTap;

  const _Board({required this.game, required this.onIslandTap});

  @override
  Widget build(BuildContext context) {
    final surface = GameSurface.of(context);

    return GameBoard(
      innerPadding: const EdgeInsets.all(Insets.md),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final side = min(constraints.maxWidth, constraints.maxHeight);
          final step = side / game.gridSize;
          // Islands are drawn a little smaller than their cell so double
          // bridges have somewhere to land without touching the circle.
          final radius = step * 0.36;

          Offset centreOf(Island island) => Offset(
            island.col * step + step / 2,
            island.row * step + step / 2,
          );

          return Center(
            child: SizedBox(
              width: side,
              height: side,
              child: Stack(
                children: [
                  Positioned.fill(
                    child: CustomPaint(
                      painter: _BridgePainter(
                        game: game,
                        step: step,
                        radius: radius,
                        bridgeCount: game.builtBridges.values.fold(
                          0,
                          (sum, n) => sum + n,
                        ),
                        moves: game.moves,
                        islandCount: game.islands.length,
                        gridSize: game.gridSize,
                        bridgeColor: ComicInk.of(context).line,
                        gridColor: surface.gridLine.withValues(alpha: 0.20),
                      ),
                    ),
                  ),
                  for (var i = 0; i < game.islands.length; i++)
                    _IslandDot(
                      game: game,
                      index: i,
                      centre: centreOf(game.islands[i]),
                      radius: radius,
                      onTap: () => onIslandTap(i),
                    ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _IslandDot extends StatelessWidget {
  final BridgesGame game;
  final int index;
  final Offset centre;
  final double radius;
  final VoidCallback onTap;

  const _IslandDot({
    required this.game,
    required this.index,
    required this.centre,
    required this.radius,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final island = game.islands[index];
    final scheme = Theme.of(context).colorScheme;
    final surface = GameSurface.of(context);

    final satisfied = game.isSatisfied(index);
    final selected = game.selected == index;
    final built = game.degreeOf(index);

    final ink = ComicInk.of(context);
    final background = selected
        ? context.look.colors.accent
        : satisfied
        ? GameColors.success
        : surface.cell;
    final foreground = selected || satisfied
        ? ink.on(background)
        : scheme.onSurface;

    final l = context.l10n;
    var label = l.g49Island(
      island.row + 1,
      island.col + 1,
      island.required,
      built,
    );
    if (satisfied) label = l.commonCellState(label, l.g49Done);
    if (selected) label = l.commonCellState(label, l.commonSelected);

    return Positioned(
      left: centre.dx - radius,
      top: centre.dy - radius,
      width: radius * 2,
      height: radius * 2,
      child: Semantics(
        label: label,
        button: true,
        selected: selected,
        excludeSemantics: true,
        onTap: onTap,
        child: GestureDetector(
          onTap: onTap,
          child: AnimatedContainer(
            duration: motion(context, Motion.quick),
            curve: Motion.standard,
            decoration: BoxDecoration(
              color: background,
              shape: BoxShape.circle,
              border: Border.all(color: ink.line, width: selected ? 3 : 2),
              boxShadow: [
                BoxShadow(
                  color: ink.shadow,
                  offset: Offset.fromDirection(0.785, selected ? 3.5 : 2.5),
                ),
              ],
            ),
            child: Center(
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Padding(
                  padding: const EdgeInsets.all(2),
                  child: Text(
                    '${island.required}',
                    style: AppTypography.numeric(
                      size: radius,
                      weight: FontWeight.w900,
                      color: foreground,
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
}

class _BridgePainter extends CustomPainter {
  final BridgesGame game;
  final double step;
  final double radius;
  final int bridgeCount;
  final int moves;
  final int islandCount;
  final int gridSize;
  final Color bridgeColor;
  final Color gridColor;

  const _BridgePainter({
    required this.game,
    required this.step,
    required this.radius,
    required this.bridgeCount,
    required this.moves,
    required this.islandCount,
    required this.gridSize,
    required this.bridgeColor,
    required this.gridColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final gridPaint = Paint()
      ..color = gridColor
      ..strokeWidth = 0.5;

    for (var i = 1; i < game.gridSize; i++) {
      final at = i * step;
      canvas.drawLine(Offset(0, at), Offset(size.width, at), gridPaint);
      canvas.drawLine(Offset(at, 0), Offset(at, size.height), gridPaint);
    }

    final bridgePaint = Paint()
      ..color = bridgeColor
      ..strokeWidth = (step * 0.06).clamp(2.0, 5.0)
      ..strokeCap = StrokeCap.round;

    // Double bridges are drawn as two lines either side of the centre,
    // which is how the count is read at a glance.
    final offset = step * 0.11;

    for (final entry in game.builtBridges.entries) {
      if (entry.value == 0) continue;
      final a = game.islands[entry.key.a];
      final b = game.islands[entry.key.b];
      final from = Offset(a.col * step + step / 2, a.row * step + step / 2);
      final to = Offset(b.col * step + step / 2, b.row * step + step / 2);
      final horizontal = a.row == b.row;

      final shifts = entry.value == 1 ? const [0.0] : [-offset, offset];

      for (final shift in shifts) {
        final delta = horizontal ? Offset(0, shift) : Offset(shift, 0);
        canvas.drawLine(from + delta, to + delta, bridgePaint);
      }
    }
  }

  @override
  bool shouldRepaint(_BridgePainter old) =>
      // Counts stand in for the bridge map, which is mutated in place.
      // `islands` hands back a fresh unmodifiable view each call, so
      // comparing it by identity would always differ and repaint every
      // frame. The puzzle's shape is what matters.
      old.bridgeCount != bridgeCount ||
      old.moves != moves ||
      old.step != step ||
      old.islandCount != islandCount ||
      old.gridSize != gridSize ||
      old.bridgeColor != bridgeColor;
}
