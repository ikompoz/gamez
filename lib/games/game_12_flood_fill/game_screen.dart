import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/design/design.dart';
import 'logic.dart';

/// Flood Fill — claim the whole board from the top-left corner.
///
/// Presentation only; the rules live in [FloodFillGame].
class GameScreen extends StatefulWidget {
  const GameScreen({super.key});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

const _rules = GameRules(
  objective:
      'Flood the entire board with a single colour before you run '
      'out of moves.',
  rules: [
    'Your region starts at the top-left corner.',
    'Pick a colour to repaint your whole region.',
    'Any touching cells of that colour join your region.',
    'Cells only connect up, down, left and right — never diagonally.',
  ],
  tips: [
    'Each swatch shows how many cells it would win you.',
    'The biggest immediate gain is not always the best long-term move.',
  ],
);

class _GameScreenState extends State<GameScreen> {
  static const _bestScoreKey = 'game_12_bestscore';

  late FloodFillGame _game;
  int _best = 0;

  @override
  void initState() {
    super.initState();
    _game = FloodFillGame();
    _loadBest();
  }

  Future<void> _loadBest() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() => _best = prefs.getInt(_bestScoreKey) ?? 0);
  }

  Future<void> _saveBest(int value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_bestScoreKey, value);
  }

  void _newGame([FloodLevel? level]) {
    setState(() {
      if (level == null || level == _game.level) {
        // Reuse the instance so a plain restart does not discard the level.
        _game.newGame();
      } else {
        _game = FloodFillGame(level: level);
      }
    });
  }

  void _play(int color) {
    if (_game.play(color) == null) return;

    GameFeel.tick();
    setState(() {
      if (!_game.isWon) {
        if (_game.isLost) GameFeel.error();
        return;
      }

      GameFeel.success();
      // Score rewards finishing with moves to spare.
      final score = _game.movesLeft * 10;
      if (score > _best) {
        _best = score;
        _saveBest(_best);
      }
    });
  }

  void _hint() {
    final suggestion = _game.hint();
    if (suggestion == null) return;
    _play(suggestion);
  }

  @override
  Widget build(BuildContext context) {
    return GameScaffold(
      title: 'Flood Fill',
      rules: _rules,
      onRestart: _newGame,
      confirmRestart: _game.moves > 0 && !_game.isOver,
      actions: [
        PopupMenuButton<FloodLevel>(
          icon: const Icon(Icons.tune),
          tooltip: 'Difficulty',
          initialValue: _game.level,
          onSelected: _newGame,
          itemBuilder: (_) => [
            for (final level in FloodLevel.values)
              PopupMenuItem(
                value: level,
                child: Text('${level.label} · ${level.size}×${level.size}'),
              ),
          ],
        ),
        IconButton(
          icon: const Icon(Icons.lightbulb_outline),
          tooltip: 'Play the best move',
          onPressed: _game.isOver ? null : _hint,
        ),
      ],
      statusBar: ScoreBar(
        pills: [
          ScorePill(
            label: 'Moves',
            value: '${_game.moves}/${_game.maxMoves}',
            highlighted: true,
          ),
          ScorePill(
            label: 'Claimed',
            value: '${(_game.progress * 100).round()}%',
          ),
          ScorePill.number(
            label: 'Best',
            value: _best,
            icon: Icons.emoji_events,
          ),
        ],
      ),
      banner: _game.isOver
          ? WinBanner(
              outcome: _game.isWon ? GameOutcome.won : GameOutcome.lost,
              message: _game.isWon
                  ? 'Flooded in ${_game.moves} moves'
                  : 'Out of moves',
              detail: _game.isWon
                  ? '${_game.movesLeft} to spare.'
                  : '${(_game.progress * 100).round()}% claimed.',
              isNewRecord: _game.isWon && _game.movesLeft * 10 >= _best,
              onPlayAgain: _newGame,
            )
          : null,
      // The ink shows between the cells as the grid lines.
      body: GameBoard(
        innerPadding: const EdgeInsets.all(1.5),
        background: ComicInk.of(context).line,
        child: _Grid(game: _game),
      ),
      footer: _ColorBar(game: _game, onPick: _play),
    );
  }
}

/// The coloured grid.
class _Grid extends StatelessWidget {
  final FloodFillGame game;

  const _Grid({required this.game});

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
                    child: _Cell(
                      color: GameColors.paletteAt(game.grid[r][c]),
                      owned: game.isOwned(r, c),
                    ),
                  ),
              ],
            ),
          ),
      ],
    );
  }
}

/// A single cell. Owned cells are marked so the region's shape is readable
/// even when neighbouring cells share its colour.
class _Cell extends StatelessWidget {
  final Color color;
  final bool owned;

  const _Cell({required this.color, required this.owned});

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: motion(context, Motion.quick),
      curve: Motion.standard,
      margin: const EdgeInsets.all(0.5),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(2),
      ),
      child: owned
          ? Center(
              child: FractionallySizedBox(
                widthFactor: 0.3,
                heightFactor: 0.3,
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
    );
  }
}

/// The colour swatches, each showing what it would gain.
class _ColorBar extends StatelessWidget {
  final FloodFillGame game;
  final ValueChanged<int> onPick;

  const _ColorBar({required this.game, required this.onPick});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Wrap(
      alignment: WrapAlignment.center,
      children: [
        for (var color = 0; color < game.colorCount; color++)
          Builder(
            builder: (context) {
              final isCurrent = color == game.currentColor;
              final gain = game.isOver ? 0 : game.gainFor(color);
              final enabled = !game.isOver && !isCurrent;

              return Padding(
                padding: const EdgeInsets.all(Insets.xs),
                child: Semantics(
                  label: isCurrent
                      ? 'Current colour'
                      : 'Gains $gain cell${gain == 1 ? '' : 's'}',
                  button: enabled,
                  excludeSemantics: true,
                  child: GestureDetector(
                    onTap: enabled ? () => onPick(color) : null,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        AnimatedContainer(
                          duration: motion(context, Motion.instant),
                          width: 42,
                          height: 42,
                          // Raised comic swatches. The current colour is
                          // pressed flat and thick-ringed rather than hidden,
                          // so the palette never shifts position.
                          decoration: ComicInk.of(context).tile(
                            fill: GameColors.paletteAt(color).withValues(
                              alpha: enabled || isCurrent ? 1 : 0.35,
                            ),
                            radius: 8,
                            width: isCurrent ? 4.5 : 2.5,
                            depth: enabled ? 3 : 0,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          isCurrent ? '—' : '+$gain',
                          style: theme.textTheme.labelSmall,
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
      ],
    );
  }
}
