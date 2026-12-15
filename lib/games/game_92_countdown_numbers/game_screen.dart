import 'dart:async';
import 'dart:isolate';
import 'dart:math';

import 'package:flutter/material.dart';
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

GameRules _rules(AppLocalizations l) => GameRules(
  objective: l.g92Objective,
  rules: [l.g91Rule1, l.g92Rule2, l.g92Rule3, l.g92Rule4],
  tips: [l.g92Tip1, l.g92Tip2],
);

class _GameScreenState extends State<GameScreen> {
  static const _bestKey = 'game_92_bestscore';

  late final Random _random = widget.random ?? Random();
  TargetMatch _match = TargetMatch();
  TargetGame? _game;
  int _dealing = 0;
  int? _best;
  int? _lastPoints;
  String Function(AppLocalizations l)? _notice;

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
    GameFeel.success();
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
            IntOp.sub => (l) => l.g92SubOrder,
            IntOp.div => (l) => l.g92NotExact,
            _ => null,
          };
          GameFeel.tap();
        }
        return;
      }
      GameFeel.tick();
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

  String _roundResult(AppLocalizations l, TargetGame game) {
    final c = game.closest;
    final pts = _lastPoints ?? 0;
    if (game.isExact) return l.g92Exact(c.expression, game.target);
    return [
      l.g92ClosestPts(c.value, game.off, pts),
      l.g92OneWay(game.round.answer, game.target),
    ].join('\n');
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final game = _game;
    final best = _best;
    final theme = Theme.of(context);
    final over = game != null && game.finished;

    return GameScaffold(
      title: l.game92Name,
      rules: _rules(l),
      onRestart: _newMatch,
      confirmRestart: _match.played > 0 && !_match.isOver,
      actions: [
        IconButton(
          icon: const Icon(Icons.undo),
          tooltip: l.commonUndo,
          onPressed: game != null && game.canUndo && !over ? _undo : null,
        ),
      ],
      statusBar: ScoreBar(
        pills: [
          ScorePill(
            label: l.commonRound,
            value:
                '${min(_match.played + (over ? 0 : 1), TargetMatch.rounds)}'
                '/${TargetMatch.rounds}',
          ),
          ScorePill.number(
            label: l.commonScore,
            value: _match.total,
            highlighted: true,
          ),
          ScorePill(
            label: l.commonBest,
            value: best == null ? '—' : '$best',
            icon: Icons.emoji_events,
          ),
        ],
      ),
      banner: _match.isOver
          ? WinBanner(
              outcome: GameOutcome.won,
              message: l.commonPoints(_match.total),
              detail: l.g92RoundsDetail(
                _match.scores.join(' · '),
                TargetMatch.rounds * 10,
              ),
              isNewRecord: best == _match.total && _match.total > 0,
              onPlayAgain: _newMatch,
            )
          : null,
      body: game == null
          ? Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const CircularProgressIndicator(),
                  const SizedBox(height: Insets.sm),
                  Text(l.g92Dealing, textDirection: context.languageDirection),
                ],
              ),
            )
          : Column(
              children: [
                Semantics(
                  label: l.g92TargetLabel(game.target),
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
                      ? _roundResult(l, game)
                      : _notice?.call(l) ??
                            l.g92ClosestSoFar(game.closest.value, game.off),
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: !over && _notice != null ? GameColors.danger : null,
                  ),
                  textDirection: context.languageDirection,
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
                    label: Text(
                      l.g92DonePoints(game.points),
                      textDirection: context.languageDirection,
                    ),
                  )
                else if (!_match.isOver)
                  FilledButton.icon(
                    onPressed: _deal,
                    icon: const Icon(Icons.arrow_forward, size: 18),
                    label: Text(
                      l.commonNextRound,
                      textDirection: context.languageDirection,
                    ),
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
        label: joinStates(context.l10n, [
          context.l10n.commonPlace(index + 1),
          context.l10n.commonUsed,
        ]),
        child: DecoratedBox(
          decoration: BoxDecoration(
            borderRadius: Corners.mdAll,
            border: Border.all(
              color: ComicInk.of(context).line.withValues(alpha: 0.3),
              width: 2,
            ),
          ),
        ),
      );
    }
    final fill = picked
        ? context.look.colors.accent
        : t.made
        ? Color.alphaBlend(GameColors.info.withValues(alpha: 0.2), surface.cell)
        : surface.cell;
    final l = context.l10n;
    return Semantics(
      label: joinStates(l, [
        l.commonPlace(index + 1),
        '${t.value}',
        if (t.made) l.commonMadeFrom(t.expression),
        if (picked) l.commonPicked,
      ]),
      button: true,
      selected: picked,
      excludeSemantics: true,
      onTap: onTap,
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: motion(context, Motion.quick),
          curve: Motion.standard,
          padding: const EdgeInsets.all(Insets.xs),
          // An inked number card: picked turns the accent and lifts; one
          // made from others is tinted comic blue.
          decoration: ComicInk.of(context).tile(
            fill: fill,
            radius: Corners.md,
            width: picked ? 3 : 2.5,
            depth: picked ? 5 : 3,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Expanded(
                child: FittedBox(
                  child: Text(
                    '${t.value}',
                    style: AppTypography.numeric(
                      size: 40,
                      weight: FontWeight.w900,
                      color: picked ? GameColors.ink : scheme.onSurface,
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
                      color: (picked ? GameColors.ink : scheme.onSurface)
                          .withValues(alpha: 0.7),
                    ),
                    textDirection: context.languageDirection,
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

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: switch (op) {
        IntOp.add => context.l10n.commonOpAdd,
        IntOp.sub => context.l10n.commonOpSubtract,
        IntOp.mul => context.l10n.commonOpMultiply,
        IntOp.div => context.l10n.commonOpDivide,
      },
      child: ComicKey(
        label: op.symbol,
        width: 56,
        height: 48,
        fontSize: 24,
        fill: selected ? context.look.colors.accent : null,
        onTap: enabled ? onTap : null,
      ),
    );
  }
}
