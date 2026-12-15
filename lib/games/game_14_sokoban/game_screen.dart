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

GameRules _rules(AppLocalizations l) => GameRules(
  objective: l.g14Objective,
  rules: [l.g14Rule1, l.g14Rule2, l.g14Rule3, l.g14Rule4],
  tips: [l.g14Tip1, l.g14Tip2],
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

  Widget? _buildBanner(AppLocalizations l) {
    if (_game.isSolved) {
      return WinBanner(
        outcome: GameOutcome.won,
        message: l.g14Complete(_game.moves),
        detail: l.g14Pushes(_game.pushes),
        onPlayAgain: _nextLevel,
        playAgainLabel: l.commonNextLevel,
      );
    }

    // A deadlock is unrecoverable, so say so rather than letting the player
    // wonder why the level will not finish.
    if (_game.isDeadlocked) {
      return WinBanner(
        outcome: GameOutcome.lost,
        message: l.g14Stuck,
        detail: l.g14StuckDetail,
        onPlayAgain: _restartLevel,
        playAgainLabel: l.commonRestart,
      );
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return KeyboardListener(
      focusNode: _focusNode,
      autofocus: true,
      onKeyEvent: _handleKey,
      child: GameScaffold(
        title: l.game14Name,
        rules: _rules(l),
        onRestart: _restartLevel,
        confirmRestart: _game.moves > 0 && !_game.isSolved,
        actions: [
          PopupMenuButton<int>(
            icon: const Icon(Icons.list),
            tooltip: l.commonChooseLevel,
            initialValue: _levelIndex,
            onSelected: _goToLevel,
            itemBuilder: (_) => [
              for (var i = 0; i < kSokobanLevels.length; i++)
                PopupMenuItem(
                  value: i,
                  child: Text(
                    '${i + 1}. ${sokobanLevelName(l, kSokobanLevels[i].id)}',
                    textDirection: context.languageDirection,
                  ),
                ),
            ],
          ),
          IconButton(
            icon: const Icon(Icons.undo),
            tooltip: l.commonUndo,
            onPressed: _game.canUndo ? _undo : null,
          ),
        ],
        statusBar: ScoreBar(
          pills: [
            ScorePill(
              label: l.commonLevel,
              value: '${_levelIndex + 1}/${_game.levelCount}',
              highlighted: true,
            ),
            ScorePill(
              label: l.g14Boxes,
              value: '${_game.boxesOnGoals}/${_game.goalCount}',
            ),
            ScorePill.number(label: l.commonMoves, value: _game.moves),
            ScorePill.number(
              label: l.g14Done,
              value: _levelsCompleted,
              icon: Icons.emoji_events,
            ),
          ],
        ),
        banner: _buildBanner(l),
        body: GestureDetector(
          onHorizontalDragEnd: _handleSwipe,
          onVerticalDragEnd: _handleSwipe,
          child: _Warehouse(game: _game),
        ),
        footer: Text(
          sokobanLevelName(l, _game.levelId),
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.bodySmall,
          textDirection: context.languageDirection,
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
      label: _describe(context.l10n, isWall, isGoal, hasBox, isPlayer),
      excludeSemantics: true,
      child: Padding(
        padding: const EdgeInsets.all(1),
        child: DecoratedBox(
          // Walls are solid ink on paper, grey stone at night; the floor
          // is the page.
          decoration: BoxDecoration(
            color: isWall ? surface.block : surface.cell,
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

  String _describe(
    AppLocalizations l,
    bool isWall,
    bool isGoal,
    bool hasBox,
    bool isPlayer,
  ) {
    final (row, col) = cell;
    final state = isWall
        ? l.g14Wall
        : isPlayer
        ? (isGoal ? l.g14YouOnGoal : l.g14You)
        : hasBox
        ? (isGoal ? l.g14BoxOnGoal : l.g14Box)
        : isGoal
        ? l.g14Goal
        : l.g14Floor;
    return l.commonCellState(l.commonCellAt(row + 1, col + 1), state);
  }
}

/// A level's name in the player's language, from its id in `levels.dart`.
String sokobanLevelName(AppLocalizations l, String id) => switch (id) {
  'first-steps' => l.g14LevelFirstSteps,
  'two-boxes' => l.g14LevelTwoBoxes,
  'corner-store' => l.g14LevelCornerStore,
  'side-by-side' => l.g14LevelSideBySide,
  'corridor' => l.g14LevelCorridor,
  'crossing' => l.g14LevelCrossing,
  'three-in-a-row' => l.g14LevelThreeInARow,
  'around-the-block' => l.g14LevelAroundTheBlock,
  'pantry' => l.g14LevelPantry,
  'zig-zag' => l.g14LevelZigZag,
  'four-corners' => l.g14LevelFourCorners,
  'warehouse' => l.g14LevelWarehouse,
  _ => id,
};
