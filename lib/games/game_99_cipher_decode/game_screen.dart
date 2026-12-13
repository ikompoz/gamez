import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/design/design.dart';
import 'logic.dart';

/// Cipher Decoder — crack a substitution cipher hiding a proverb.
///
/// Presentation only; the rules live in [CipherGame].
class GameScreen extends StatefulWidget {
  final CipherLevel level;

  /// Fixes the puzzles. Tests use this.
  final Random? random;

  const GameScreen({super.key, this.level = CipherLevel.easy, this.random});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

const _rules = GameRules(
  objective:
      'Each letter of a proverb has been swapped for another. '
      'Work out which is which.',
  rules: [
    'Every letter stands for one other letter, the same all through, and '
        'never for itself.',
    'Tap a letter in the puzzle, then the letter you think it stands for. '
        'Every copy changes together.',
    'Green letters are clues and cannot change. A letter you have used '
        'twice turns red.',
    'Solve it with no hints to set a best time.',
  ],
  tips: [
    'One-letter words are A or I. THE is the most common three-letter '
        'word.',
    'The letter that turns up most is often E, T or A.',
  ],
);

const _keyRows = ['QWERTYUIOP', 'ASDFGHJKL', 'ZXCVBNM'];

String _clock(int s) => '${s ~/ 60}:${(s % 60).toString().padLeft(2, '0')}';

class _GameScreenState extends State<GameScreen> {
  late final Random _random = widget.random ?? Random();
  late CipherLevel _level = widget.level;
  late CipherGame _game = _deal();
  final Map<CipherLevel, int> _bests = {};
  String? _selected;
  int _seconds = 0;
  bool _usedHint = false;
  bool _recorded = false;
  int? _lastPhrase;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _loadBests();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (_game.isSolved || _game.moves == 0) return;
      setState(() => _seconds++);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  String _bestKey(CipherLevel l) => 'game_99_besttime_${l.name}';

  Future<void> _loadBests() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() {
      for (final l in CipherLevel.values) {
        final v = prefs.getInt(_bestKey(l));
        if (v != null) _bests[l] = v;
      }
    });
  }

  Future<void> _saveBest(CipherLevel l, int v) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_bestKey(l), v);
  }

  CipherGame _deal() {
    // A different proverb from the last one.
    var index = _random.nextInt(kPhrases.length);
    if (index == _lastPhrase) index = (index + 1) % kPhrases.length;
    _lastPhrase = index;
    return CipherGame(
      makeCryptogram(_random, _level, index: index),
      random: _random,
    );
  }

  void _newPuzzle() => setState(() {
    _game = _deal();
    _selected = null;
    _seconds = 0;
    _usedHint = false;
    _recorded = false;
  });

  void _setLevel(CipherLevel l) {
    if (l == _level) return;
    _level = l;
    _newPuzzle();
  }

  void _restart() => setState(() {
    _game.restart();
    _selected = null;
    _seconds = 0;
    _usedHint = false;
    _recorded = false;
  });

  void _after() {
    if (!_game.isSolved || _recorded) return;
    _recorded = true;
    _selected = null;
    GameFeel.success();
    if (_usedHint) return;
    final best = _bests[_level];
    if (best == null || _seconds < best) {
      _bests[_level] = _seconds;
      _saveBest(_level, _seconds);
    }
  }

  void _select(String cipher) {
    if (_game.isSolved || _game.isClue(cipher)) return;
    setState(() => _selected = _selected == cipher ? null : cipher);
  }

  void _type(String plain) {
    final c = _selected;
    if (c == null) return;
    setState(() {
      if (_game.assign(c, plain)) {
        GameFeel.tick();
        // Move on to the next letter still to find.
        if (plain.isNotEmpty) {
          final open = _game.puzzle.letters
              .where((l) => _game.guessFor(l) == null && !_game.isClue(l))
              .toList();
          _selected = open.isEmpty ? c : open.first;
        }
        _after();
      }
    });
  }

  void _hint() => setState(() {
    if (_game.hint() == null) return;
    _usedHint = true;
    _after();
  });

  @override
  Widget build(BuildContext context) {
    final game = _game;
    final best = _bests[_level];
    final conflicts = game.conflicts;
    final theme = Theme.of(context);
    final filledWrong = game.isFilled && !game.isSolved;

    return GameScaffold(
      title: 'Cipher Decoder',
      rules: _rules,
      onRestart: _newPuzzle,
      confirmRestart: game.moves > 0 && !game.isSolved,
      actions: [
        IconButton(
          icon: const Icon(Icons.restart_alt),
          tooltip: 'Clear my letters',
          onPressed: game.moves > 0 && !game.isSolved ? _restart : null,
        ),
      ],
      statusBar: ScoreBar(
        pills: [
          ScorePill(label: 'Time', value: _clock(_seconds), highlighted: true),
          ScorePill.number(label: 'Left', value: game.unsolved),
          ScorePill(
            label: 'Best',
            value: best == null ? '—' : _clock(best),
            icon: Icons.emoji_events,
          ),
        ],
      ),
      banner: game.isSolved
          ? WinBanner(
              outcome: GameOutcome.won,
              message: 'Cracked in ${_clock(_seconds)}',
              detail: _usedHint
                  ? 'Not recorded — you used a hint'
                  : game.puzzle.phrase,
              isNewRecord: !_usedHint && best == _seconds,
              onPlayAgain: _newPuzzle,
              playAgainLabel: 'New Cipher',
            )
          : null,
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: Insets.md),
              child: SegmentedButton<CipherLevel>(
                segments: [
                  for (final l in CipherLevel.values)
                    ButtonSegment(value: l, label: Text(l.label)),
                ],
                selected: {_level},
                onSelectionChanged: (v) => _setLevel(v.first),
                showSelectedIcon: false,
              ),
            ),
            const SizedBox(height: Insets.md),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: Insets.sm),
              child: Wrap(
                alignment: WrapAlignment.center,
                spacing: Insets.md,
                runSpacing: Insets.sm,
                children: [
                  for (final word in game.puzzle.cipherText.split(' '))
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        for (final c in word.split(''))
                          _LetterCell(
                            cipher: c,
                            plain: game.guessFor(c),
                            clue: game.isClue(c),
                            selected: _selected == c,
                            clash: conflicts.contains(c),
                            onTap: () => _select(c),
                          ),
                      ],
                    ),
                ],
              ),
            ),
            const SizedBox(height: Insets.sm),
            Text(
              filledWrong
                  ? 'Every letter is placed, but some are wrong.'
                  : conflicts.isNotEmpty
                  ? 'A red letter is used for two different ones.'
                  : _selected == null
                  ? 'Tap a letter in the puzzle.'
                  : 'Now pick what ${_selected!} stands for.',
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: filledWrong || conflicts.isNotEmpty
                    ? GameColors.danger
                    : null,
              ),
            ),
          ],
        ),
      ),
      footer: game.isSolved
          ? null
          : LayoutBuilder(
              builder: (context, constraints) {
                // Ten keys across the widest row, at most 32 wide.
                final keyWidth = min(32.0, constraints.maxWidth / 10 - 3);
                return Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    for (final row in _keyRows)
                      Padding(
                        padding: const EdgeInsets.only(bottom: Insets.xs),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            for (final k in row.split(''))
                              _Key(
                                label: k,
                                width: keyWidth,
                                inUse: game.used.containsValue(k),
                                onTap: _selected == null
                                    ? null
                                    : () => _type(k),
                              ),
                          ],
                        ),
                      ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        OutlinedButton.icon(
                          onPressed: _selected == null ? null : () => _type(''),
                          icon: const Icon(Icons.backspace_outlined, size: 18),
                          label: const Text('Erase'),
                        ),
                        const SizedBox(width: Insets.sm),
                        OutlinedButton.icon(
                          onPressed: _hint,
                          icon: const Icon(Icons.lightbulb_outline, size: 18),
                          label: const Text('Hint'),
                        ),
                      ],
                    ),
                  ],
                );
              },
            ),
    );
  }
}

class _LetterCell extends StatelessWidget {
  final String cipher;
  final String? plain;
  final bool clue;
  final bool selected;
  final bool clash;
  final VoidCallback onTap;

  const _LetterCell({
    required this.cipher,
    required this.plain,
    required this.clue,
    required this.selected,
    required this.clash,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final surface = GameSurface.of(context);
    final colour = clash
        ? GameColors.danger
        : clue
        ? GameColors.success
        : scheme.onSurface;
    return Semantics(
      label:
          'Cipher $cipher, '
          '${plain == null ? "unknown" : "reads $plain"}'
          '${clue ? ", clue" : ""}'
          '${clash ? ", used twice" : ""}'
          '${selected ? ", selected" : ""}',
      button: !clue,
      excludeSemantics: true,
      onTap: onTap,
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: motion(context, Motion.instant),
          width: 24,
          margin: const EdgeInsets.symmetric(horizontal: 1),
          padding: const EdgeInsets.symmetric(vertical: 2),
          decoration: BoxDecoration(
            color: selected
                ? scheme.primary.withValues(alpha: 0.3)
                : surface.cell,
            borderRadius: Corners.smAll,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Pop(
                trigger: plain,
                child: Text(
                  plain ?? ' ',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: colour,
                  ),
                ),
              ),
              Container(
                height: 1.5,
                width: 16,
                color: colour.withValues(alpha: 0.5),
              ),
              Text(
                cipher,
                style: TextStyle(
                  fontSize: 11,
                  color: scheme.onSurface.withValues(alpha: 0.6),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Key extends StatelessWidget {
  final String label;
  final double width;
  final bool inUse;
  final VoidCallback? onTap;

  const _Key({
    required this.label,
    required this.width,
    required this.inUse,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 1.5),
      child: SizedBox(
        width: width,
        height: 40,
        child: OutlinedButton(
          style: OutlinedButton.styleFrom(
            padding: EdgeInsets.zero,
            backgroundColor: inUse
                ? Theme.of(context).colorScheme.surfaceContainerHighest
                : null,
          ),
          onPressed: onTap,
          child: Text(label, style: const TextStyle(fontSize: 15)),
        ),
      ),
    );
  }
}
