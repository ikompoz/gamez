import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/design/design.dart';
import 'logic.dart';

/// Lights Out — switch off every light.
///
/// Presentation only; the rules live in [LightsOutGame].
class GameScreen extends StatefulWidget {
  const GameScreen({super.key});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

const _rules = GameRules(
  objective: 'Turn every light off.',
  rules: [
    'Tapping a light toggles it and the four lights next to it.',
    'Diagonal neighbours are not affected.',
    'Pressing the same light twice undoes itself.',
    'Every puzzle dealt can be solved.',
  ],
  tips: [
    'Work down the board: clear the top row, then use the row beneath it.',
    'Order does not matter — only which lights you press, and how often.',
  ],
);

class _GameScreenState extends State<GameScreen> {
  /// Board sizes offered; 5×5 is the classic.
  static const _sizes = [3, 5, 7];

  int _size = 5;

  /// 5×5 keeps the key it always had.
  String get _bestScoreKey =>
      _size == 5 ? 'game_10_bestscore' : 'game_10_bestscore_$_size';

  late LightsOutGame _game;
  int? _bestMoves;

  /// The hinted cell, cleared as soon as the player presses anything.
  (int, int)? _hint;

  @override
  void initState() {
    super.initState();
    _game = LightsOutGame();
    _loadBest();
  }

  Future<void> _loadBest() async {
    final key = _bestScoreKey;
    final prefs = await SharedPreferences.getInstance();
    if (!mounted || key != _bestScoreKey) return;
    final stored = prefs.getInt(key);
    setState(
      () => _bestMoves = (stored == null || stored == 0) ? null : stored,
    );
  }

  Future<void> _saveBest(int value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_bestScoreKey, value);
  }

  void _newGame() {
    setState(() {
      _game.newGame();
      _hint = null;
    });
  }

  void _setSize(int size) {
    if (size == _size) return;
    setState(() {
      _size = size;
      _game = LightsOutGame(size: size);
      _hint = null;
      _bestMoves = null;
    });
    _loadBest();
  }

  void _restart() {
    setState(() {
      _game.restart();
      _hint = null;
    });
  }

  void _press(int row, int col) {
    if (_game.isSolved) return;
    if (_game.press(row, col).isEmpty) return;

    GameFeel.tick();
    setState(() {
      _hint = null;

      if (!_game.isSolved) return;

      GameFeel.success();
      final moves = _game.moves;
      if (_bestMoves == null || moves < _bestMoves!) {
        _bestMoves = moves;
        _saveBest(moves);
      }
    });
  }

  void _showHint() {
    final hint = _game.hint();
    if (hint == null) return;
    GameFeel.tap();
    setState(() => _hint = hint);
  }

  bool get _isNewRecord => _game.isSolved && _bestMoves == _game.moves;

  @override
  Widget build(BuildContext context) {
    return GameScaffold(
      title: 'Lights Out',
      rules: _rules,
      onRestart: _newGame,
      confirmRestart: _game.moves > 0 && !_game.isSolved,
      actions: [
        PopupMenuButton<int>(
          icon: const Icon(Icons.tune),
          tooltip: 'Board size',
          initialValue: _size,
          onSelected: _setSize,
          itemBuilder: (_) => [
            for (final n in _sizes)
              PopupMenuItem(
                value: n,
                child: Text(
                  '$n×$n${n == 3
                      ? " — easier"
                      : n == 7
                      ? " — harder"
                      : ""}',
                ),
              ),
          ],
        ),
        IconButton(
          icon: const Icon(Icons.replay),
          tooltip: 'Retry this puzzle',
          onPressed: _game.moves == 0 ? null : _restart,
        ),
        IconButton(
          icon: const Icon(Icons.lightbulb_outline),
          tooltip: 'Show a hint',
          onPressed: _game.isSolved ? null : _showHint,
        ),
      ],
      statusBar: ScoreBar(
        pills: [
          ScorePill.number(
            label: 'Moves',
            value: _game.moves,
            highlighted: true,
          ),
          ScorePill.number(label: 'Lit', value: _game.litCount),
          ScorePill(
            label: 'Best',
            value: _bestMoves == null ? '—' : '$_bestMoves',
            icon: Icons.emoji_events,
          ),
        ],
      ),
      banner: _game.isSolved
          ? WinBanner(
              outcome: GameOutcome.won,
              message: 'All lights out in ${_game.moves} moves',
              isNewRecord: _isNewRecord,
              onPlayAgain: _newGame,
            )
          : null,
      body: GameBoard(
        innerPadding: const EdgeInsets.all(Insets.md),
        child: _LightGrid(game: _game, hint: _hint, onPress: _press),
      ),
      footer: Text(
        'Tap a light to toggle it and its neighbours.',
        textAlign: TextAlign.center,
        style: Theme.of(context).textTheme.bodySmall,
      ),
    );
  }
}

/// The grid of lights.
class _LightGrid extends StatelessWidget {
  final LightsOutGame game;
  final (int, int)? hint;
  final void Function(int row, int col) onPress;

  const _LightGrid({
    required this.game,
    required this.hint,
    required this.onPress,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (var r = 0; r < game.size; r++)
          Expanded(
            child: Row(
              children: [
                for (var c = 0; c < game.size; c++)
                  Expanded(
                    child: _Light(
                      lit: game.isLit(r, c),
                      hinted: hint != null && hint! == (r, c),
                      row: r,
                      col: c,
                      onTap: () => onPress(r, c),
                    ),
                  ),
              ],
            ),
          ),
      ],
    );
  }
}

/// A single light.
class _Light extends StatelessWidget {
  final bool lit;
  final bool hinted;
  final int row;
  final int col;
  final VoidCallback onTap;

  const _Light({
    required this.lit,
    required this.hinted,
    required this.row,
    required this.col,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final ink = ComicInk.of(context);
    final cell = GameSurface.of(context).cell;

    return Semantics(
      label: 'Row ${row + 1}, column ${col + 1}, ${lit ? 'on' : 'off'}',
      button: true,
      excludeSemantics: true,
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: motion(context, Motion.quick),
          curve: Motion.standard,
          margin: const EdgeInsets.all(Insets.xs),
          // A lit light is a raised yellow comic piece; an unlit one sits
          // flat and shaded. A hint rings its light in the primary colour.
          decoration: BoxDecoration(
            color: lit
                ? const Color(0xFFFFD60A)
                : Color.alphaBlend(ink.line.withValues(alpha: 0.18), cell),
            borderRadius: Corners.mdAll,
            border: Border.all(
              color: hinted ? scheme.primary : ink.line,
              width: hinted ? 5 : 2.5,
            ),
            boxShadow: lit
                ? [BoxShadow(color: ink.shadow, offset: const Offset(4, 4))]
                : null,
          ),
        ),
      ),
    );
  }
}
