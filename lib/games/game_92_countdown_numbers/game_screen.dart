import 'dart:async';
import 'dart:isolate';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/design/design.dart';
import 'logic.dart';

/// Makes a round from a seed. The default runs [dealRound] off the main
/// isolate; tests pass one that runs at once.
typedef RoundMaker = Future<Round> Function(int seed);

/// Deals on a background isolate: finding every reachable target takes up
/// to 80ms measured, enough to stutter a frame on a slow phone.
Future<Round> dealInBackground(int seed) => Isolate.run(() => dealRound(seed));

/// Target Numbers — combine six numbers to get as close to a target as
/// you can.
///
/// Presentation only; the rules live in [TargetGame].
class GameScreen extends StatefulWidget {
  final RoundMaker maker;

  /// Fixes the deals. Tests use this.
  final Random? random;

  const GameScreen({super.key, this.maker = dealInBackground, this.random});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

const _rules = GameRules(
  objective:
      'Combine six numbers with + − × ÷ to get as close to the target as '
      'you can.',
  rules: [
    'Tap a number, an operation, then another number: the two become '
        'their result, in the second number\'s place.',
    'Every step must give a whole number above zero. Not every number has '
        'to be used.',
    'Hit the target and the round ends. Otherwise press Done: your closest '
        'number counts.',
    'Exact scores 10, within 5 scores 7, within 10 scores 5. A game is five '
        'rounds; every target can be made exactly.',
  ],
  tips: [
    'Get near the target with the large numbers first, then fix the '
        'difference with the small ones.',
    'Multiplying by a small number and adding or taking away another is '
        'the usual way in.',
  ],
);

class _GameScreenState extends State<GameScreen> {
  static const _bestKey = 'game_92_bestscore';

  late final Random _random = widget.random ?? Random();
  TargetMatch _match = TargetMatch();
  TargetGame? _game;
  int _dealing = 0;
  int? _best;
  int? _lastPoints;
  String? _notice;

  @override
  void initState() {
    super.initState();
    _loadBest();
    _deal();
  }

  Future<void> _loadBest() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() => _best = prefs.getInt(_bestKey));
  }

  Future<void> _saveBest(int value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_bestKey, value);
  }

  /// Deals the next round; a later deal supersedes one still running.
  Future<void> _deal() async {
    final ticket = ++_dealing;
    setState(() {
      _game = null;
      _lastPoints = null;
      _notice = null;
    });
    final round = await widget.maker(_random.nextInt(1 << 30));
    if (!mounted || ticket != _dealing) return;
    setState(() => _game = TargetGame(round));
  }

  void _newMatch() {
    _match = TargetMatch();
    _deal();
  }

  /// Scores the round once it is over, and the game after the fifth.
  void _score() {
    final game = _game!;
    if (!game.finished || _lastPoints != null) return;
    _lastPoints = game.points;
    _match.record(game.points);
    HapticFeedback.mediumImpact();
    if (!_match.isOver) return;
    final best = _best;
    if (best == null || _match.total > best) {
      _best = _match.total;
      _saveBest(_match.total);
    }
  }

  void _tapTile(int i) {
    final game = _game;
    if (game == null || game.finished) return;
    setState(() {
      _notice = null;
      final stepping = game.op != null && game.picked != null;
      final op = game.op;
      if (!game.tapTile(i)) {
        if (stepping && game.tiles[i] != null) {
          _notice = switch (op!) {
            IntOp.sub =>
              'Take the smaller from the larger — results stay '
                  'above zero.',
            IntOp.div => 'That does not divide exactly.',
            _ => null,
          };
          HapticFeedback.lightImpact();
        }
        return;
      }
      HapticFeedback.selectionClick();
      _score();
    });
  }

  void _tapOp(IntOp op) {
    final game = _game;
    if (game == null) return;
    setState(() {
      game.tapOp(op);
      _notice = null;
    });
  }

  void _undo() => setState(() {
    _game?.undo();
    _notice = null;
  });

  void _done() => setState(() {
    _game!.finish();
    _score();
  });

  String _roundResult(TargetGame game) {
    final c = game.closest;
    final pts = _lastPoints ?? 0;
    if (game.isExact) return 'Exact! ${c.expression} = ${game.target}. +10';
    return 'Closest: ${c.value}, ${game.off} away. +$pts\n'
        'One way: ${game.round.answer} = ${game.target}';
  }

  @override
  Widget build(BuildContext context) {
    final game = _game;
    final best = _best;
    final theme = Theme.of(context);
    final over = game != null && game.finished;

    return GameScaffold(
      title: 'Target Numbers',
      rules: _rules,
      onRestart: _newMatch,
      confirmRestart: _match.played > 0 && !_match.isOver,
      actions: [
        IconButton(
          icon: const Icon(Icons.undo),
          tooltip: 'Undo',
          onPressed: game != null && game.canUndo && !over ? _undo : null,
        ),
      ],
      statusBar: ScoreBar(
        pills: [
          ScorePill(
            label: 'Round',
            value:
                '${min(_match.played + (over ? 0 : 1), TargetMatch.rounds)}'
                '/${TargetMatch.rounds}',
          ),
          ScorePill.number(
            label: 'Score',
            value: _match.total,
            highlighted: true,
          ),
          ScorePill(
            label: 'Best',
            value: best == null ? '—' : '$best',
            icon: Icons.emoji_events,
          ),
        ],
      ),
      banner: _match.isOver
          ? WinBanner(
              outcome: GameOutcome.won,
              message: '${_match.total} points',
              detail:
                  'Rounds: ${_match.scores.join(" · ")} '
                  '(out of ${TargetMatch.rounds * 10})',
              isNewRecord: best == _match.total && _match.total > 0,
              onPlayAgain: _newMatch,
            )
          : null,
      body: game == null
          ? const Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  CircularProgressIndicator(),
                  SizedBox(height: Insets.sm),
                  Text('Dealing…'),
                ],
              ),
            )
          : Column(
              children: [
                Semantics(
                  label: 'Target ${game.target}',
                  excludeSemantics: true,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: Insets.xl,
                      vertical: Insets.sm,
                    ),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.primaryContainer,
                      borderRadius: Corners.mdAll,
                    ),
                    child: Text(
                      '${game.target}',
                      style: theme.textTheme.displaySmall?.copyWith(
                        fontWeight: FontWeight.w800,
                        color: theme.colorScheme.onPrimaryContainer,
                        letterSpacing: 4,
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: GameBoard(
                    child: LayoutBuilder(
                      builder: (context, constraints) {
                        const gap = Insets.sm;
                        final w = min(
                          (constraints.maxWidth - 2 * gap) / 3,
                          (constraints.maxHeight - gap) / 2 * 1.2,
                        );
                        final h = w / 1.2;
                        return Center(
                          child: SizedBox(
                            width: 3 * w + 2 * gap,
                            height: 2 * h + gap,
                            child: Stack(
                              children: [
                                for (var i = 0; i < game.tiles.length; i++)
                                  Positioned(
                                    left: (i % 3) * (w + gap),
                                    top: (i ~/ 3) * (h + gap),
                                    width: w,
                                    height: h,
                                    child: _TileView(
                                      index: i,
                                      tile: game.tiles[i],
                                      picked: game.picked == i,
                                      onTap: () => _tapTile(i),
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ],
            ),
      footer: game == null
          ? null
          : Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  over
                      ? _roundResult(game)
                      : _notice ??
                            'Closest so far: ${game.closest.value} '
                                '(${game.off} away).',
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: !over && _notice != null ? GameColors.danger : null,
                  ),
                ),
                const SizedBox(height: Insets.sm),
                if (!over)
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      for (final op in IntOp.values)
                        Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: Insets.xs,
                          ),
                          child: _OpButton(
                            op: op,
                            selected: game.op == op,
                            enabled: game.picked != null,
                            onTap: () => _tapOp(op),
                          ),
                        ),
                    ],
                  ),
                const SizedBox(height: Insets.sm),
                if (!over)
                  FilledButton.icon(
                    onPressed: _done,
                    icon: const Icon(Icons.flag_outlined, size: 18),
                    label: Text('Done — ${game.points} points'),
                  )
                else if (!_match.isOver)
                  FilledButton.icon(
                    onPressed: _deal,
                    icon: const Icon(Icons.arrow_forward, size: 18),
                    label: const Text('Next Round'),
                  ),
              ],
            ),
    );
  }
}

class _TileView extends StatelessWidget {
  final int index;
  final Tile? tile;
  final bool picked;
  final VoidCallback onTap;

  const _TileView({
    required this.index,
    required this.tile,
    required this.picked,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final surface = GameSurface.of(context);
    final t = tile;
    if (t == null) {
      return Semantics(
        label: 'Place ${index + 1}, used',
        child: DecoratedBox(
          decoration: BoxDecoration(
            borderRadius: Corners.mdAll,
            border: Border.all(
              color: surface.gridLine.withValues(alpha: 0.5),
              width: 1.5,
            ),
          ),
        ),
      );
    }
    return Semantics(
      label:
          'Place ${index + 1}, ${t.value}'
          '${t.made ? ", made from ${t.expression}" : ""}'
          '${picked ? ", picked" : ""}',
      button: true,
      selected: picked,
      excludeSemantics: true,
      onTap: onTap,
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: Motion.quick,
          curve: Motion.standard,
          padding: const EdgeInsets.all(Insets.xs),
          decoration: BoxDecoration(
            color: picked
                ? scheme.primary
                : t.made
                ? Color.lerp(surface.cell, scheme.primary, 0.15)
                : surface.cell,
            borderRadius: Corners.mdAll,
            border: Border.all(
              color: picked ? scheme.primary : surface.gridLine,
              width: 2,
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Expanded(
                child: FittedBox(
                  child: Text(
                    '${t.value}',
                    style: TextStyle(
                      fontSize: 40,
                      fontWeight: FontWeight.w800,
                      color: picked ? scheme.onPrimary : scheme.onSurface,
                    ),
                  ),
                ),
              ),
              if (t.made)
                FittedBox(
                  child: Text(
                    t.expression,
                    style: TextStyle(
                      fontSize: 12,
                      color: (picked ? scheme.onPrimary : scheme.onSurface)
                          .withValues(alpha: 0.7),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _OpButton extends StatelessWidget {
  final IntOp op;
  final bool selected;
  final bool enabled;
  final VoidCallback onTap;

  const _OpButton({
    required this.op,
    required this.selected,
    required this.enabled,
    required this.onTap,
  });

  static const _names = {
    IntOp.add: 'Add',
    IntOp.sub: 'Subtract',
    IntOp.mul: 'Multiply',
    IntOp.div: 'Divide',
  };

  @override
  Widget build(BuildContext context) {
    final child = Text(
      op.symbol,
      style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w700),
    );
    const style = ButtonStyle(
      minimumSize: WidgetStatePropertyAll(Size(56, 48)),
      padding: WidgetStatePropertyAll(EdgeInsets.zero),
    );
    return Tooltip(
      message: _names[op],
      child: selected
          ? FilledButton(
              style: style,
              onPressed: enabled ? onTap : null,
              child: child,
            )
          : OutlinedButton(
              style: style,
              onPressed: enabled ? onTap : null,
              child: child,
            ),
    );
  }
}
