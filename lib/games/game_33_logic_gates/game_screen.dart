import 'dart:math';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/design/design.dart';
import 'logic.dart';

/// Logic Gates — the inputs are dealt; trace the circuit and predict the
/// output bit.
///
/// Presentation only; the rules live in [LogicGatesGame].
class GameScreen extends StatefulWidget {
  /// Which circuit to open on. Injected by tests; defaults to the first.
  final int circuitIndex;

  /// Fixes the dealt inputs and generated circuits. Tests use this.
  final Random? random;

  const GameScreen({super.key, this.circuitIndex = 0, this.random});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

const _rules = GameRules(
  objective: 'Work out what the circuit outputs for the inputs you are dealt.',
  rules: [
    'Each round deals the input bits. Trace them through the gates.',
    'Then predict the output: tap 0 or 1.',
    'Once you answer, the wires light up and show what really happened.',
    'Right answers in a row build a streak. After the 13 hand-made '
        'circuits comes Random circuit: a new one every round.',
  ],
  tips: [
    'Work top to bottom, writing down each wire as you go.',
    'NAND and NOR are just AND and OR with the answer flipped.',
  ],
);

class _GameScreenState extends State<GameScreen> {
  static const _bestScoreKey = 'game_33_bestscore';

  late final Random _random = widget.random ?? Random();
  late LogicGatesGame _game;
  late int _index;

  /// Rounds answered, and answered right, this session.
  int _asked = 0;
  int _right = 0;

  bool get _isRandomLevel => _index >= kCircuits.length;

  /// Best run of correct answers, persisted across sessions.
  int _bestStreak = 0;

  /// Correct answers in a row right now.
  int _streak = 0;

  /// True while the hint is on show.
  ///
  /// The old screen printed it permanently, which gave the answer away
  /// before the player had thought about it.
  bool _hintVisible = false;

  @override
  void initState() {
    super.initState();
    _index = widget.circuitIndex;
    _game = _gameFor(_index);
    _loadBest();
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

  /// A round on circuit [index] — the last index is a generated circuit —
  /// with freshly dealt inputs.
  LogicGatesGame _gameFor(int index) => LogicGatesGame(
    circuit: index < kCircuits.length ? kCircuits[index] : makeCircuit(_random),
    random: _random,
  )..deal();

  void _openCircuit(int index) {
    setState(() {
      _index = index;
      _game = _gameFor(index);
      _hintVisible = false;
    });
  }

  void _nextCircuit() => _openCircuit(min(_index + 1, kCircuits.length));

  void _restart() {
    setState(() {
      _game = _gameFor(_index);
      _streak = 0;
      _asked = 0;
      _right = 0;
      _hintVisible = false;
    });
  }

  void _onAnswer(bool prediction) {
    if (!_game.answer(prediction)) return;

    setState(() {
      _asked++;
      if (_game.wasCorrect) {
        _right++;
        GameFeel.success();
        _streak++;
        if (_streak > _bestStreak) {
          _bestStreak = _streak;
          _saveBest(_bestStreak);
        }
      } else {
        GameFeel.error();
        _streak = 0;
      }
    });
  }

  /// The next round: new inputs on this circuit, or a new circuit on the
  /// random level.
  void _nextRound() {
    setState(() {
      if (_isRandomLevel) {
        _game = _gameFor(_index);
      } else {
        _game.deal();
      }
      _hintVisible = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final circuit = _game.circuit;

    return GameScaffold(
      title: 'Logic Gates',
      rules: _rules,
      onRestart: _restart,
      confirmRestart: _streak > 0,
      actions: [
        PopupMenuButton<int>(
          icon: const Icon(Icons.list),
          tooltip: 'Choose circuit',
          initialValue: _index,
          onSelected: _openCircuit,
          // Twelve circuits with long titles overflow a short screen: the
          // last item landed 40px below the fold on a 320x568 phone and
          // could not be tapped. Constraining the menu makes it scroll.
          constraints: const BoxConstraints(maxHeight: 320),
          itemBuilder: (_) => [
            for (var i = 0; i < kCircuits.length; i++)
              PopupMenuItem(
                value: i,
                child: Text('${i + 1}. ${kCircuits[i].title}'),
              ),
            PopupMenuItem(
              value: kCircuits.length,
              child: const Text('Random circuit (new every round)'),
            ),
          ],
        ),
        IconButton(
          icon: const Icon(Icons.lightbulb_outline),
          tooltip: 'Show a hint',
          onPressed: _hintVisible
              ? null
              : () => setState(() => _hintVisible = true),
        ),
      ],
      statusBar: ScoreBar(
        pills: [
          ScorePill.number(label: 'Streak', value: _streak, highlighted: true),
          ScorePill(label: 'Score', value: '$_right/$_asked'),
          ScorePill(
            label: 'Best',
            value: '$_bestStreak',
            icon: Icons.emoji_events,
          ),
        ],
      ),
      banner: _game.isRevealed
          ? WinBanner(
              outcome: _game.wasCorrect ? GameOutcome.won : GameOutcome.lost,
              message: _game.wasCorrect
                  ? 'Correct — the output is '
                        '${_game.expectedOutput ? 1 : 0}'
                  : 'The output is ${_game.expectedOutput ? 1 : 0}, '
                        'not ${_game.guess! ? 1 : 0}',
              isNewRecord: _game.wasCorrect && _streak == _bestStreak,
              onPlayAgain: _isRandomLevel ? _nextRound : _nextCircuit,
              playAgainLabel: 'Next Circuit',
            )
          : null,
      body: SingleChildScrollView(
        child: Column(
          children: [
            Text(
              circuit.title,
              textAlign: TextAlign.center,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: Insets.xs),
            Text(
              'Depth ${circuit.depth} · ${circuit.steps.length} '
              '${circuit.steps.length == 1 ? 'gate' : 'gates'}',
              style: theme.textTheme.bodySmall,
            ),
            if (_hintVisible) ...[
              const SizedBox(height: Insets.sm),
              Text(
                circuit.hint,
                textAlign: TextAlign.center,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.primary,
                ),
              ),
            ],
            const SizedBox(height: Insets.lg),
            _Switches(game: _game),
            const SizedBox(height: Insets.lg),
            _Wiring(game: _game),
          ],
        ),
      ),
      footer: _game.isRevealed
          ? TextButton.icon(
              onPressed: _nextRound,
              icon: const Icon(Icons.refresh),
              label: Text(
                _isRandomLevel ? 'Another circuit' : 'New inputs, same circuit',
              ),
            )
          : _AnswerButtons(onAnswer: _onAnswer),
    );
  }
}

/// The input switches.
class _Switches extends StatelessWidget {
  final LogicGatesGame game;

  const _Switches({required this.game});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final names = game.circuit.inputNames;

    return Wrap(
      alignment: WrapAlignment.center,
      spacing: Insets.md,
      runSpacing: Insets.sm,
      children: [
        for (var i = 0; i < names.length; i++)
          // Dealt, not set: the bits are part of the question.
          Semantics(
            label: 'Input ${names[i]}, ${game.inputs[i] ? 1 : 0}',
            excludeSemantics: true,
            child: Pop(
              trigger: game.inputs[i],
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(names[i], style: theme.textTheme.labelMedium),
                  const SizedBox(height: 2),
                  AnimatedContainer(
                    duration: motion(context, Motion.instant),
                    width: 54,
                    height: 54,
                    // A live wire reads warm and raised, an off one stays
                    // flat: the same colouring as the wires below, so the
                    // two read as one circuit.
                    decoration: ComicInk.of(context).tile(
                      fill: game.inputs[i]
                          ? const Color(0xFFFF9F43)
                          : theme.colorScheme.surfaceContainerHighest,
                      radius: Corners.md,
                      width: 2.5,
                      depth: game.inputs[i] ? 3 : 0,
                    ),
                    child: Center(
                      child: Text(
                        game.inputs[i] ? '1' : '0',
                        style: theme.textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: game.inputs[i]
                              ? GameColors.ink
                              : theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}

/// The gates, one row each, showing what feeds them.
///
/// Laid out as a list rather than a drawn schematic: a wire diagram that
/// stays readable at 320px for a five-gate circuit needs more room than a
/// phone has, and the list makes the evaluation order explicit.
class _Wiring extends StatelessWidget {
  final LogicGatesGame game;

  const _Wiring({required this.game});

  @override
  Widget build(BuildContext context) {
    final circuit = game.circuit;

    return Column(
      children: [
        for (var i = 0; i < circuit.steps.length; i++)
          Padding(
            padding: const EdgeInsets.only(bottom: Insets.sm),
            child: _GateRow(
              game: game,
              stepIndex: i,
              isOutput: i == circuit.steps.length - 1,
            ),
          ),
      ],
    );
  }
}

/// One gate: its inputs, its type, and its result.
class _GateRow extends StatelessWidget {
  final LogicGatesGame game;
  final int stepIndex;
  final bool isOutput;

  const _GateRow({
    required this.game,
    required this.stepIndex,
    required this.isOutput,
  });

  @override
  Widget build(BuildContext context) {
    final onRow = isOutput ? GameColors.ink : null;
    final theme = Theme.of(context);
    final circuit = game.circuit;
    final step = circuit.steps[stepIndex];

    final value = game.signalForStep(stepIndex);
    // Wire values stay hidden until the player has committed, or the
    // circuit would solve itself.
    final showValue = game.isRevealed;

    return Semantics(
      label: _describe(step, value, showValue),
      excludeSemantics: true,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: Insets.md,
          vertical: Insets.sm,
        ),
        // The output row is lit yellow, so its text is ink in light and dark.
        decoration: ComicInk.of(context).tile(
          fill: isOutput
              ? context.look.colors.accent
              : theme.colorScheme.surface,
          radius: Corners.md,
          width: isOutput ? 3 : 2,
          depth: 2.5,
        ),
        child: Row(
          children: [
            SizedBox(
              width: 46,
              child: Text(
                step.name,
                style: theme.textTheme.labelMedium?.copyWith(
                  fontWeight: FontWeight.w900,
                  color: onRow,
                ),
              ),
            ),
            Expanded(
              child: Text(
                '${_signalName(step.inputA)}'
                '${step.inputB >= 0 ? ' ${step.gate.label} '
                          '${_signalName(step.inputB)}' : ''}',
                style: theme.textTheme.bodyMedium?.copyWith(color: onRow),
              ),
            ),
            if (step.inputB < 0)
              Padding(
                padding: const EdgeInsets.only(right: Insets.sm),
                child: Text(
                  step.gate.label,
                  style: theme.textTheme.labelMedium?.copyWith(
                    fontWeight: FontWeight.w900,
                    color: onRow,
                  ),
                ),
              ),
            _Bit(value: value, visible: showValue),
          ],
        ),
      ),
    );
  }

  /// What to call a signal index: an input letter, or an earlier wire.
  String _signalName(int index) {
    final circuit = game.circuit;
    if (index < circuit.inputCount) return circuit.inputNames[index];
    return circuit.steps[index - circuit.inputCount].name;
  }

  String _describe(GateStep step, bool value, bool showValue) {
    final inputs = step.inputB >= 0
        ? '${_signalName(step.inputA)} and ${_signalName(step.inputB)}'
        : _signalName(step.inputA);

    return '${step.name}: ${step.gate.label} of $inputs'
        '${showValue ? ', ${value ? 1 : 0}' : ''}';
  }
}

/// A wire's value, shown only once the answer is out.
class _Bit extends StatelessWidget {
  final bool value;
  final bool visible;

  const _Bit({required this.value, required this.visible});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      width: 32,
      height: 32,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: !visible
            ? theme.colorScheme.surfaceContainerHighest
            : value
            ? const Color(0xFFFF9F43)
            : theme.colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(Corners.sm),
        border: Border.all(color: ComicInk.of(context).line, width: 2),
      ),
      child: Text(
        visible ? (value ? '1' : '0') : '?',
        style: theme.textTheme.titleSmall?.copyWith(
          fontWeight: FontWeight.bold,
          color: visible && value
              ? GameColors.ink
              : theme.colorScheme.onSurfaceVariant,
        ),
      ),
    );
  }
}

/// The 0 / 1 prediction buttons.
class _AnswerButtons extends StatelessWidget {
  final ValueChanged<bool> onAnswer;

  const _AnswerButtons({required this.onAnswer});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          'What does the circuit output?',
          style: Theme.of(context).textTheme.bodySmall,
        ),
        const SizedBox(height: Insets.sm),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            for (final value in [false, true])
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: Insets.sm),
                child: Semantics(
                  label: 'Answer ${value ? 1 : 0}',
                  button: true,
                  excludeSemantics: true,
                  child: FilledButton(
                    onPressed: () => onAnswer(value),
                    style: FilledButton.styleFrom(
                      minimumSize: const Size(88, 48),
                    ),
                    child: Text(
                      value ? '1' : '0',
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ],
    );
  }
}
