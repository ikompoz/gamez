import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/design/design.dart';
import 'logic.dart';

/// Sokoban — push every box onto a goal.
///
/// Presentation only; the rules live in [SokobanGame].
class GameScreen extends StatefulWidget {
  const GameScreen({super.key});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

const _rules = GameRules(
  objective: 'Push every box onto a marked goal square.',
  rules: [
    'Swipe, or use the arrow keys, to walk.',
    'Walking into a box pushes it one square.',
    'You can only push — never pull — and only one box at a time.',
    'A box with walls on two adjacent sides can never move again.',
  ],
  tips: [
    'Boxes pushed into a corner are stuck; the game will warn you.',
    'Undo freely — planning ahead beats guessing.',
  ],
);

class _GameScreenState extends State<GameScreen> {
  static const _bestScoreKey = 'game_14_bestscore';

  late SokobanGame _game;
  final FocusNode _focusNode = FocusNode();

  int _levelIndex = 0;
  int _levelsCompleted = 0;

  @override
  void initState() {
    super.initState();
    _game = SokobanGame(levelIndex: _levelIndex);
    _loadProgress();
  }

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  Future<void> _loadProgress() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() => _levelsCompleted = prefs.getInt(_bestScoreKey) ?? 0);
  }

  Future<void> _saveProgress() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_bestScoreKey, _levelsCompleted);
  }

  void _restartLevel() => setState(_game.reset);

  void _goToLevel(int index) {
    setState(() {
      _levelIndex = index % _game.levelCount;
      _game = SokobanGame(levelIndex: _levelIndex);
    });
  }

  void _nextLevel() => _goToLevel(_levelIndex + 1);

  void _move(Move direction) {
    if (_game.move(direction) == MoveOutcome.blocked) return;

    GameFeel.tick();
    setState(() {
      if (!_game.isSolved) return;

      GameFeel.success();
      // Progress counts distinct levels finished, not replays.
      if (_levelIndex + 1 > _levelsCompleted) {
        _levelsCompleted = _levelIndex + 1;
        _saveProgress();
      }
    });
  }

  void _undo() {
    if (!_game.undo()) return;
    GameFeel.tap();
    setState(() {});
  }

  void _handleKey(KeyEvent event) {
    if (event is! KeyDownEvent) return;

    if (event.logicalKey == LogicalKeyboardKey.keyU ||
        event.logicalKey == LogicalKeyboardKey.backspace) {
      _undo();
      return;
    }

    final direction = switch (event.logicalKey) {
      LogicalKeyboardKey.arrowUp => Move.up,
      LogicalKeyboardKey.arrowDown => Move.down,
      LogicalKeyboardKey.arrowLeft => Move.left,
      LogicalKeyboardKey.arrowRight => Move.right,
      _ => null,
    };
    if (direction != null) _move(direction);
  }

  void _handleSwipe(DragEndDetails details) {
    final velocity = details.velocity.pixelsPerSecond;
    if (velocity.distance < 80) return;

    if (velocity.dx.abs() > velocity.dy.abs()) {
      _move(velocity.dx > 0 ? Move.right : Move.left);
    } else {
      _move(velocity.dy > 0 ? Move.down : Move.up);
    }
  }

  Widget? _buildBanner() {
    if (_game.isSolved) {
      return WinBanner(
        outcome: GameOutcome.won,
        message: 'Level complete in ${_game.moves} moves',
        detail: '${_game.pushes} pushes.',
        onPlayAgain: _nextLevel,
        playAgainLabel: 'Next Level',
      );
    }

    // A deadlock is unrecoverable, so say so rather than letting the player
    // wonder why the level will not finish.
    if (_game.isDeadlocked) {
      return WinBanner(
        outcome: GameOutcome.lost,
        message: 'A box is stuck in a corner',
        detail: 'Undo, or restart the level.',
        onPlayAgain: _restartLevel,
        playAgainLabel: 'Restart',
      );
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return KeyboardListener(
      focusNode: _focusNode,
      autofocus: true,
      onKeyEvent: _handleKey,
      child: GameScaffold(
        title: 'Sokoban',
        rules: _rules,
        onRestart: _restartLevel,
        confirmRestart: _game.moves > 0 && !_game.isSolved,
        actions: [
          PopupMenuButton<int>(
            icon: const Icon(Icons.list),
            tooltip: 'Choose level',
            initialValue: _levelIndex,
            onSelected: _goToLevel,
            itemBuilder: (_) => [
              for (var i = 0; i < kSokobanLevels.length; i++)
                PopupMenuItem(
                  value: i,
                  child: Text('${i + 1}. ${kSokobanLevels[i].name}'),
                ),
            ],
          ),
          IconButton(
            icon: const Icon(Icons.undo),
            tooltip: 'Undo',
            onPressed: _game.canUndo ? _undo : null,
          ),
        ],
        statusBar: ScoreBar(
          pills: [
            ScorePill(
              label: 'Level',
              value: '${_levelIndex + 1}/${_game.levelCount}',
              highlighted: true,
            ),
            ScorePill(
              label: 'Boxes',
              value: '${_game.boxesOnGoals}/${_game.goalCount}',
            ),
            ScorePill.number(label: 'Moves', value: _game.moves),
            ScorePill.number(
              label: 'Done',
              value: _levelsCompleted,
              icon: Icons.emoji_events,
            ),
          ],
        ),
        banner: _buildBanner(),
        body: GestureDetector(
          onHorizontalDragEnd: _handleSwipe,
          onVerticalDragEnd: _handleSwipe,
          child: _Warehouse(game: _game),
        ),
        footer: Text(
          _game.levelName,
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.bodySmall,
        ),
      ),
    );
  }
}

/// The level grid.
class _Warehouse extends StatelessWidget {
  final SokobanGame game;

  const _Warehouse({required this.game});

  @override
  Widget build(BuildContext context) {
    return GameBoard(
      aspectRatio: game.cols / game.rows,
      innerPadding: const EdgeInsets.all(Insets.xs),
      child: Column(
        children: [
          for (var r = 0; r < game.rows; r++)
            Expanded(
              child: Row(
                children: [
                  for (var c = 0; c < game.cols; c++)
                    Expanded(
                      child: _Tile(game: game, cell: (r, c)),
                    ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

/// A single square: wall, floor, goal, box or player.
class _Tile extends StatelessWidget {
  final SokobanGame game;
  final Cell cell;

  const _Tile({required this.game, required this.cell});

  @override
  Widget build(BuildContext context) {
    final surface = GameSurface.of(context);
    final ink = ComicInk.of(context);

    final isWall = game.isWall(cell);
    final isGoal = game.isGoal(cell);
    final hasBox = game.hasBox(cell);
    final isPlayer = game.player == cell;
    final stuck = hasBox && game.isBoxStuck(cell);

    return Semantics(
      label: _describe(isWall, isGoal, hasBox, isPlayer),
      excludeSemantics: true,
      child: Padding(
        padding: const EdgeInsets.all(1),
        child: DecoratedBox(
          // Walls are solid ink on paper, grey stone at night; the floor
          // is the page.
          decoration: BoxDecoration(
            color: isWall
                ? (Theme.of(context).brightness == Brightness.dark
                      ? context.look.colors.inkFaint
                      : ink.line)
                : surface.cell,
            borderRadius: BorderRadius.circular(3),
          ),
          child: Stack(
            alignment: Alignment.center,
            children: [
              // Goals read as a target beneath whatever sits on them.
              if (isGoal && !isWall)
                FractionallySizedBox(
                  widthFactor: 0.34,
                  heightFactor: 0.34,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: GameColors.successLight,
                      shape: BoxShape.circle,
                      border: Border.all(color: ink.line, width: 2),
                    ),
                  ),
                ),
              if (hasBox)
                Padding(
                  padding: const EdgeInsets.fromLTRB(2, 2, 4, 4),
                  child: AnimatedContainer(
                    duration: motion(context, Motion.instant),
                    // Settled boxes go green; stuck ones go red so the
                    // problem is visible before the banner explains it.
                    decoration: ink.tile(
                      fill: stuck
                          ? GameColors.danger
                          : isGoal
                          ? GameColors.successLight
                          : const Color(0xFFFF9F43),
                      radius: 3,
                      width: 2.5,
                      depth: 2,
                    ),
                  ),
                ),
              if (isPlayer)
                FractionallySizedBox(
                  widthFactor: 0.62,
                  heightFactor: 0.62,
                  child: DecoratedBox(
                    // The player is blue in every colour set, apart from
                    // the red of a stuck box.
                    decoration: BoxDecoration(
                      color: GameColors.info,
                      shape: BoxShape.circle,
                      border: Border.all(color: ink.line, width: 2.5),
                      boxShadow: [
                        BoxShadow(
                          color: ink.shadow,
                          offset: const Offset(2, 2),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  String _describe(bool isWall, bool isGoal, bool hasBox, bool isPlayer) {
    final (row, col) = cell;
    final where = 'Row ${row + 1}, column ${col + 1}';

    if (isWall) return '$where, wall';
    if (isPlayer) return '$where, you${isGoal ? ' on a goal' : ''}';
    if (hasBox) return '$where, box${isGoal ? ' on a goal' : ''}';
    if (isGoal) return '$where, goal';
    return '$where, floor';
  }
}
