import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/design/design.dart';
import 'logic.dart';

/// Nim — take objects from three piles against a computer that plays
/// perfectly.
///
/// Presentation only; the rules live in [NimGame].
class GameScreen extends StatefulWidget {
  /// Seeded deal, injected by tests so a game is reproducible.
  final Random? random;

  const GameScreen({super.key, this.random});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

GameRules _rules(AppLocalizations l) => GameRules(
  objective: l.g34Objective,
  rules: [l.g34Rule1, l.g34Rule2, l.g34Rule3, l.g34Rule4],
  tips: [l.g34Tip1, l.g34Tip2],
);

class _GameScreenState extends State<GameScreen> {
  static const _bestScoreKey = 'game_34_bestscore';

  /// How long the computer appears to think, so its move is noticed.
  static const _thinkingDelay = Duration(milliseconds: 550);

  late NimGame _game;
  NimRule _rule = NimRule.normal;

  int _bestStreak = 0;

  /// Which pile the player has selected, if any.
  int? _selectedPile;

  /// True while the computer's move is pending.
  bool _thinking = false;

  /// Guards the pending move against a restart landing mid-think.
  int _runToken = 0;

  @override
  void initState() {
    super.initState();
    _game = NimGame(rule: _rule, random: widget.random);
    _loadBest();
  }

  @override
  void dispose() {
    // Invalidates any in-flight computer move.
    _runToken++;
    super.dispose();
  }

  Future<void> _loadBest() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() => _bestStreak = prefs.getInt(_bestScoreKey) ?? 0);
  }

  Future<void> _saveBest(int value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_bestScoreKey, value);
  }

  void _newGame([NimRule? rule]) {
    _runToken++;
    setState(() {
      if (rule != null && rule != _rule) {
        _rule = rule;
        _game = NimGame(rule: _rule, random: widget.random);
      } else {
        _game.newGame();
      }
      _selectedPile = null;
      _thinking = false;
    });
  }

  void _onPileTap(int pile) {
    if (_game.isOver || _thinking) return;
    if (_game.piles[pile] == 0) return;

    GameFeel.tick();
    setState(() => _selectedPile = pile);
  }

  void _onTake(int count) {
    final pile = _selectedPile;
    if (pile == null || _thinking) return;
    if (!_game.play(NimMove(pile, count))) return;

    GameFeel.tap();
    setState(() {
      _selectedPile = null;
      if (_game.isOver) {
        _recordIfWon();
      } else {
        _thinking = true;
      }
    });

    if (!_game.isOver) unawaited(_runComputerMove());
  }

  /// Plays the computer's reply after a beat.
  Future<void> _runComputerMove() async {
    final token = ++_runToken;

    await Future<void>.delayed(_thinkingDelay);
    if (!mounted || token != _runToken) return;

    _game.playComputerMove();

    setState(() {
      _thinking = false;
      if (_game.isOver) _recordIfWon();
    });

    GameFeel.tick();
  }

  void _recordIfWon() {
    if (_game.winner == NimPlayer.human) {
      GameFeel.success();
      if (_game.humanWins > _bestStreak) {
        _bestStreak = _game.humanWins;
        _saveBest(_bestStreak);
      }
    } else {
      GameFeel.error();
    }
  }

  /// What the status line says right now.
  String _status(AppLocalizations l) {
    if (_game.isOver) {
      return _game.winner == NimPlayer.human
          ? l.commonYouWin
          : l.commonComputerWins;
    }
    if (_thinking) return l.commonComputerThinking;

    final move = _game.lastComputerMove;
    if (_selectedPile != null) {
      return l.g34TakeFrom(_selectedPile! + 1);
    }
    if (move != null) {
      return l.g34ComputerTook(move.count, move.pile + 1);
    }
    return l.g34TapPile;
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final theme = Theme.of(context);
    final selected = _selectedPile;

    return GameScaffold(
      title: l.game34Name,
      rules: _rules(l),
      onRestart: _newGame,
      confirmRestart: !_game.isOver && _game.total < 15,
      actions: [
        PopupMenuButton<NimRule>(
          icon: const Icon(Icons.rule),
          tooltip: l.g34ScoringRule,
          initialValue: _rule,
          onSelected: _newGame,
          itemBuilder: (_) => [
            for (final rule in NimRule.values)
              PopupMenuItem(
                value: rule,
                child: Text(
                  nimRuleName(l, rule),
                  textDirection: context.languageDirection,
                ),
              ),
          ],
        ),
      ],
      statusBar: ScoreBar(
        pills: [
          ScorePill.number(
            label: l.commonStreak,
            value: _game.humanWins,
            highlighted: true,
          ),
          ScorePill(label: l.g34Left, value: '${_game.total}'),
          ScorePill(
            label: l.commonBest,
            value: '$_bestStreak',
            icon: Icons.emoji_events,
          ),
        ],
      ),
      banner: _game.isOver
          ? WinBanner(
              outcome: _game.winner == NimPlayer.human
                  ? GameOutcome.won
                  : GameOutcome.lost,
              message: _game.winner == NimPlayer.human
                  ? l.g34WonBanner
                  : _rule == NimRule.normal
                  ? l.g34LostNormal
                  : l.g34LostMisere,
              isNewRecord:
                  _game.winner == NimPlayer.human &&
                  _game.humanWins == _bestStreak,
              onPlayAgain: _newGame,
              playAgainLabel: l.commonNewGame,
            )
          : null,
      body: SingleChildScrollView(
        child: Column(
          children: [
            Text(
              _rule == NimRule.normal
                  ? l.g34RuleNormalDesc
                  : l.g34RuleMisereDesc,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodySmall,
              textDirection: context.languageDirection,
            ),
            const SizedBox(height: Insets.md),
            for (var i = 0; i < _game.piles.length; i++)
              _Pile(
                index: i,
                count: _game.piles[i],
                isSelected: selected == i,
                enabled: !_game.isOver && !_thinking,
                onTap: _onPileTap,
              ),
          ],
        ),
      ),
      footer: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            _status(l),
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium,
            textDirection: context.languageDirection,
          ),
          if (selected != null && !_game.isOver && !_thinking) ...[
            const SizedBox(height: Insets.sm),
            _TakeButtons(max: _game.piles[selected], onTake: _onTake),
          ],
        ],
      ),
    );
  }
}

/// One pile, drawn as a row of objects.
class _Pile extends StatelessWidget {
  final int index;
  final int count;
  final bool isSelected;
  final bool enabled;
  final ValueChanged<int> onTap;

  const _Pile({
    required this.index,
    required this.count,
    required this.isSelected,
    required this.enabled,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Semantics(
      label: isSelected
          ? l.commonCellState(l.g34Pile(count, index + 1), l.commonSelected)
          : l.g34Pile(count, index + 1),
      button: true,
      enabled: enabled && count > 0,
      excludeSemantics: true,
      child: GestureDetector(
        onTap: () => onTap(index),
        child: AnimatedContainer(
          duration: motion(context, Motion.instant),
          margin: const EdgeInsets.only(bottom: Insets.sm),
          padding: const EdgeInsets.all(Insets.sm),
          // Each pile is an inked tray; the chosen one is lit.
          decoration: ComicInk.of(context).tile(
            fill: isSelected ? context.look.colors.accent : scheme.surface,
            radius: Corners.md,
            width: isSelected ? 3 : 2.5,
            depth: 3,
          ),
          child: Row(
            children: [
              SizedBox(
                width: 34,
                child: Text(
                  '${index + 1}',
                  style: theme.textTheme.labelLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: scheme.onSurfaceVariant,
                  ),
                  textDirection: context.languageDirection,
                ),
              ),
              Expanded(
                child: count == 0
                    ? Text(
                        l.commonEmpty,
                        style: theme.textTheme.bodySmall,
                        textDirection: context.languageDirection,
                      )
                    : Wrap(
                        spacing: 6,
                        runSpacing: 6,
                        children: [
                          for (var i = 0; i < count; i++)
                            // Inked comic counters.
                            Container(
                              width: 20,
                              height: 20,
                              decoration: BoxDecoration(
                                color: scheme.primary,
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: GameColors.ink,
                                  width: 2,
                                ),
                              ),
                            ),
                        ],
                      ),
              ),
              SizedBox(
                width: 28,
                child: Text(
                  '$count',
                  textAlign: TextAlign.right,
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.bold,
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

/// How many to take from the selected pile.
class _TakeButtons extends StatelessWidget {
  final int max;
  final ValueChanged<int> onTake;

  const _TakeButtons({required this.max, required this.onTake});

  @override
  Widget build(BuildContext context) {
    return Wrap(
      alignment: WrapAlignment.center,
      spacing: Insets.xs,
      runSpacing: Insets.xs,
      children: [
        for (var count = 1; count <= max; count++)
          Semantics(
            label: context.l10n.g34Take(count),
            button: true,
            excludeSemantics: true,
            child: SizedBox(
              width: 44,
              height: 44,
              child: FilledButton(
                onPressed: () => onTake(count),
                style: FilledButton.styleFrom(padding: EdgeInsets.zero),
                child: Text(
                  '$count',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}

/// [rule]'s name in [l]'s language.
String nimRuleName(AppLocalizations l, NimRule rule) => switch (rule) {
  NimRule.normal => l.g34RuleNormal,
  NimRule.misere => l.g34RuleMisere,
};
