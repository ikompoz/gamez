import 'dart:async';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/design/design.dart';
import 'logic.dart';

/// Minesweeper — clear every cell that isn't a mine.
///
/// Presentation only; the rules live in [MinesweeperGame].
class GameScreen extends StatefulWidget {
  const GameScreen({super.key});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

const _rules = GameRules(
  objective: 'Reveal every square that does not hide a mine.',
  rules: [
    'Tap a square to reveal it. The first tap is always safe.',
    'A number tells you how many mines touch that square.',
    'Long-press a square to flag a suspected mine.',
    'Tap a revealed number with all its mines flagged to clear the rest.',
    'Reveal a mine and the round ends.',
  ],
  tips: [
    'Start in the middle — the opening tap always clears a whole region.',
    'A "1" touching exactly one hidden square means that square is a mine.',
  ],
);

class _GameScreenState extends State<GameScreen> {
  static const _bestTimeKey = 'game_03_besttime';

  late MinesweeperGame _game;

  /// Flag mode lets players tag mines with a tap on touch devices.
  bool _flagMode = false;

  int? _bestSeconds;
  final Stopwatch _stopwatch = Stopwatch();
  Timer? _ticker;

  @override
  void initState() {
    super.initState();
    _game = MinesweeperGame();
    _loadBest();
  }

  @override
  void dispose() {
    _ticker?.cancel();
    super.dispose();
  }

  Future<void> _loadBest() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    final stored = prefs.getInt(_bestTimeKey);
    setState(
      () => _bestSeconds = (stored == null || stored == 0) ? null : stored,
    );
  }

  Future<void> _saveBest(int seconds) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_bestTimeKey, seconds);
  }

  /// Drives the on-screen clock once the first cell is revealed.
  void _startTicker() {
    _ticker?.cancel();
    _ticker = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted || !_game.isPlaying) return;
      setState(() {});
    });
  }

  void _newGame([MinesweeperLevel? level]) {
    setState(() {
      if (level != null && level != _game.level) {
        _game = MinesweeperGame(level: level);
      } else {
        _game.reset();
      }
      _flagMode = false;
      _ticker?.cancel();
      _stopwatch
        ..reset()
        ..stop();
    });
  }

  void _handleTap(int index) {
    if (!_game.isPlaying) return;

    if (_flagMode && !_game.isRevealed(index)) {
      _toggleFlag(index);
      return;
    }

    // Tapping a satisfied number clears its remaining neighbours.
    if (_game.isRevealed(index)) {
      final opened = _game.chord(index);
      if (opened.isNotEmpty || _game.isLost) {
        GameFeel.tick();
        setState(_afterMove);
      }
      return;
    }

    final wasStarted = _game.hasStarted;
    final opened = _game.reveal(index);
    if (opened.isEmpty) return;

    if (!wasStarted) {
      _stopwatch
        ..reset()
        ..start();
      _startTicker();
    }
    if (_game.isLost) {
      GameFeel.error();
    } else {
      GameFeel.tick();
    }
    setState(_afterMove);
  }

  void _toggleFlag(int index) {
    if (!_game.toggleFlag(index)) return;
    GameFeel.tap();
    setState(() {});
  }

  /// Stops the clock and records a best time when the round ends.
  void _afterMove() {
    if (_game.isPlaying) return;

    _stopwatch.stop();
    _ticker?.cancel();

    if (_game.isWon) {
      final seconds = _stopwatch.elapsed.inSeconds;
      if (_bestSeconds == null || seconds < _bestSeconds!) {
        _bestSeconds = seconds;
        _saveBest(seconds);
      }
    }
  }

  bool get _isNewRecord =>
      _game.isWon && _bestSeconds == _stopwatch.elapsed.inSeconds;

  Widget? _buildBanner() {
    if (_game.isWon) {
      return WinBanner(
        outcome: GameOutcome.won,
        message:
            'Cleared in '
            '${ScorePill.formatDuration(_stopwatch.elapsed)}',
        isNewRecord: _isNewRecord,
        onPlayAgain: _newGame,
      );
    }
    if (_game.isLost) {
      return WinBanner(
        outcome: GameOutcome.lost,
        message: 'You hit a mine',
        detail: 'The remaining mines are shown in red.',
        onPlayAgain: _newGame,
      );
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return GameScaffold(
      title: 'Minesweeper',
      rules: _rules,
      onRestart: _newGame,
      confirmRestart: _game.hasStarted && _game.isPlaying,
      actions: [
        PopupMenuButton<MinesweeperLevel>(
          icon: const Icon(Icons.tune),
          tooltip: 'Difficulty',
          initialValue: _game.level,
          onSelected: _newGame,
          itemBuilder: (_) => [
            for (final level in MinesweeperLevel.values)
              PopupMenuItem(
                value: level,
                child: Text('${level.label} · ${level.rows}×${level.cols}'),
              ),
          ],
        ),
      ],
      statusBar: ScoreBar(
        pills: [
          ScorePill.number(
            label: 'Mines',
            value: _game.minesRemaining,
            icon: Icons.flag,
            highlighted: true,
          ),
          ScorePill.time(label: 'Time', value: _stopwatch.elapsed),
          ScorePill.time(
            label: 'Best',
            value: Duration(seconds: _bestSeconds ?? 0),
            icon: Icons.emoji_events,
          ),
        ],
      ),
      banner: _buildBanner(),
      body: _MineField(
        game: _game,
        onTap: _handleTap,
        onLongPress: _toggleFlag,
      ),
      footer: _FlagModeToggle(
        enabled: _game.isPlaying,
        value: _flagMode,
        onChanged: (value) => setState(() => _flagMode = value),
      ),
    );
  }
}

/// The grid of cells.
///
/// Hard is 30 columns wide, so the board is sized from its aspect ratio and
/// allowed to scroll on narrow screens rather than squeezing cells until they
/// are untappable.
class _MineField extends StatelessWidget {
  final MinesweeperGame game;
  final ValueChanged<int> onTap;
  final ValueChanged<int> onLongPress;

  /// Below this, cells become too small to hit reliably.
  static const double _minCellSize = 22;

  const _MineField({
    required this.game,
    required this.onTap,
    required this.onLongPress,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        // Subtract the surrounding padding before dividing, otherwise the
        // board is always a little wider than the space it is given and the
        // last column falls off the screen.
        // The inked frame takes 6 and its shadow 4 more.
        final available = constraints.maxWidth - Insets.md * 2 - 10;
        final fitted = available / game.cols;
        final cellSize = fitted < _minCellSize ? _minCellSize : fitted;
        final boardWidth = cellSize * game.cols;
        final boardHeight = cellSize * game.rows;

        final ink = ComicInk.of(context);
        // An inked panel: the ink shows through the gaps as the grid lines.
        final board = Container(
          width: boardWidth + 6,
          height: boardHeight + 6,
          padding: const EdgeInsets.all(3),
          decoration: ink.tile(fill: ink.line, radius: 4, width: 0, depth: 4),
          child: GridView.builder(
            physics: const NeverScrollableScrollPhysics(),
            padding: EdgeInsets.zero,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: game.cols,
              crossAxisSpacing: 1,
              mainAxisSpacing: 1,
            ),
            itemCount: game.cellCount,
            itemBuilder: (context, index) => _MineCell(
              game: game,
              index: index,
              onTap: () => onTap(index),
              onLongPress: () => onLongPress(index),
            ),
          ),
        );

        // Centre the board when it fits, and let it scroll when it does not.
        // ConstrainedBox + Center keeps a narrow board centred without
        // preventing the scroll view from panning a wide one.
        return SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: ConstrainedBox(
            constraints: BoxConstraints(minWidth: constraints.maxWidth),
            child: Center(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.all(Insets.md),
                  child: board,
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

/// A single cell.
class _MineCell extends StatelessWidget {
  final MinesweeperGame game;
  final int index;
  final VoidCallback onTap;
  final VoidCallback onLongPress;

  const _MineCell({
    required this.game,
    required this.index,
    required this.onTap,
    required this.onLongPress,
  });

  /// The traditional order of Minesweeper number colours, which players
  /// read at a glance, in comic hues deep enough to read on paper.
  static const _numberColors = <Color>[
    Colors.transparent,
    Color(0xFF2D7FF9), // 1 blue
    Color(0xFF1BA14D), // 2 green
    Color(0xFFE5202E), // 3 red
    Color(0xFF7B2FF7), // 4 purple
    Color(0xFFEB6300), // 5 orange
    Color(0xFF008FA8), // 6 cyan
    Color(0xFF16161D), // 7 ink
    Color(0xFF6B6B7B), // 8 grey
  ];

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final ink = ComicInk.of(context);
    final state = game.stateOf(index);
    final isMine = game.isMine(index);
    final detonated = game.detonatedIndex == index;

    final background = switch (state) {
      CellState.revealed when detonated => GameColors.danger,
      CellState.revealed when isMine => GameColors.danger.withValues(
        alpha: 0.35,
      ),
      // Revealed cells are open paper (always light, so the numbers read).
      CellState.revealed => const Color(0xFFFFFBF0),
      _ => scheme.surfaceContainerHighest,
    };
    final hidden = state != CellState.revealed;

    return Semantics(
      label: _semanticLabel(state, isMine),
      button: true,
      excludeSemantics: true,
      child: GestureDetector(
        onTap: onTap,
        onLongPress: onLongPress,
        child: AnimatedContainer(
          duration: motion(context, Motion.instant),
          // A hidden cell is a raised comic key, shaded on its lower edges.
          decoration: BoxDecoration(
            color: background,
            border: hidden
                ? Border(
                    right: BorderSide(
                      color: ink.shadow.withValues(alpha: 0.35),
                      width: 2,
                    ),
                    bottom: BorderSide(
                      color: ink.shadow.withValues(alpha: 0.35),
                      width: 2,
                    ),
                  )
                : null,
          ),
          child: Center(child: _content(state, isMine)),
        ),
      ),
    );
  }

  Widget? _content(CellState state, bool isMine) {
    if (state == CellState.flagged) {
      return const FittedBox(
        child: Padding(
          padding: EdgeInsets.all(2),
          child: Icon(Icons.flag, color: GameColors.danger, size: 16),
        ),
      );
    }
    if (state != CellState.revealed) return null;

    if (isMine) {
      return const FittedBox(
        child: Padding(
          padding: EdgeInsets.all(2),
          child: Icon(Icons.brightness_high, color: GameColors.ink, size: 16),
        ),
      );
    }

    final count = game.adjacentMines(index);
    if (count == 0) return null;

    return FittedBox(
      child: Padding(
        padding: const EdgeInsets.all(2),
        child: Text(
          '$count',
          style: AppTypography.numeric(
            size: 14,
            color: _numberColors[count],
            weight: FontWeight.w900,
          ),
        ),
      ),
    );
  }

  String _semanticLabel(CellState state, bool isMine) {
    final row = game.rowOf(index) + 1;
    final col = game.colOf(index) + 1;
    final where = 'Row $row, column $col';

    return switch (state) {
      CellState.flagged => '$where, flagged',
      CellState.hidden => '$where, hidden',
      CellState.revealed when isMine => '$where, mine',
      CellState.revealed => switch (game.adjacentMines(index)) {
        0 => '$where, empty',
        final n => '$where, $n',
      },
    };
  }
}

/// Switches taps between revealing and flagging.
class _FlagModeToggle extends StatelessWidget {
  final bool enabled;
  final bool value;
  final ValueChanged<bool> onChanged;

  const _FlagModeToggle({
    required this.enabled,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return SegmentedButton<bool>(
      segments: const [
        ButtonSegment(
          value: false,
          icon: Icon(Icons.touch_app_outlined, size: 18),
          label: Text('Reveal'),
        ),
        ButtonSegment(
          value: true,
          icon: Icon(Icons.flag_outlined, size: 18),
          label: Text('Flag'),
        ),
      ],
      selected: {value},
      onSelectionChanged: enabled
          ? (selection) => onChanged(selection.first)
          : null,
      showSelectedIcon: false,
    );
  }
}
