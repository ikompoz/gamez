import 'dart:math';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/design/design.dart';
import 'logic.dart';

/// Laser Box — fire lasers into a box and work out where its hidden
/// mirrors are.
///
/// Presentation only; the rules live in [LaserBoxGame].
class GameScreen extends StatefulWidget {
  /// Injected by tests so boxes are predictable.
  final Random? random;

  /// Starting difficulty. Tests use this.
  final Difficulty? difficulty;

  const GameScreen({super.key, this.random, this.difficulty});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

const _rules = GameRules(
  objective:
      'Find the mirrors hidden in the box, using as few lasers as '
      'you can.',
  rules: [
    'Tap a port on the edge to fire a laser in. Where it went in and '
        'where it came out are marked with the same number.',
    'Tap a square to mark a mirror there: / then \\ then nothing.',
    'Press Check when you think you have them. You are right when every '
        'laser would come out of your box just as it does from the real '
        'one. A wrong check costs 5.',
  ],
  tips: [
    'A laser that comes out opposite where it went in crossed no mirror.',
    'Score is lasers fired plus wrong checks — lower is better.',
  ],
);

String _sideName(int side) => const ['top', 'right', 'bottom', 'left'][side];

class _GameScreenState extends State<GameScreen> {
  late LaserBoxGame _game;
  int _best = -1;
  bool _recorded = false;
  bool _usedHint = false;
  String? _notice;

  @override
  void initState() {
    super.initState();
    _game = LaserBoxGame(
      difficulty: widget.difficulty ?? Difficulty.easy,
      random: widget.random,
    );
    _loadBest();
  }

  String get _bestKey => 'game_81_bestscore_${_game.difficulty.name}';

  Future<void> _loadBest() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() => _best = prefs.getInt(_bestKey) ?? -1);
  }

  Future<void> _saveBest(int value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_bestKey, value);
  }

  void _clear() {
    _recorded = false;
    _usedHint = false;
    _notice = null;
  }

  void _newGame() => setState(() {
    _game.deal();
    _clear();
  });

  void _restart() => setState(() {
    _game.restart();
    _clear();
  });

  void _setDifficulty(Difficulty value) {
    if (value == _game.difficulty) return;
    setState(() {
      _game.setDifficulty(value);
      _clear();
      _best = -1;
    });
    _loadBest();
  }

  void _fire(Port port) {
    if (_game.isSolved) return;
    setState(() {
      final before = _game.shots.length;
      final shot = _game.fire(port);
      if (shot == null) return;
      GameFeel.tick();
      _notice = _game.shots.length == before
          ? 'Already fired — that laser told you all it can.'
          : null;
    });
  }

  void _mark(int r, int c) {
    if (_game.isSolved) return;
    setState(() {
      _notice = null;
      _game.cycleMark(r, c);
      GameFeel.tick();
    });
  }

  void _check() {
    setState(() {
      if (_game.check()) {
        _notice = null;
        GameFeel.success();
        if (!_recorded) {
          _recorded = true;
          if (!_usedHint && (_best < 0 || _game.score < _best)) {
            _best = _game.score;
            _saveBest(_best);
          }
        }
      } else {
        final off = _game.disagreements.length;
        _notice =
            'Not yet: $off ${off == 1 ? "laser" : "lasers"} would come '
            'out differently. That cost ${LaserBoxGame.wrongCheckCost}.';
        GameFeel.tap();
      }
    });
  }

  void _hint() => setState(() {
    if (_game.hint() == null) return;
    _usedHint = true;
    _notice = null;
  });

  String get _status {
    if (_game.isSolved) return 'You found them.';
    if (_notice != null) return _notice!;
    if (_game.shots.isEmpty) return 'Tap a port on the edge to fire a laser.';
    return '${_game.markCount} of ${_game.mirrorCount} mirrors marked.';
  }

  @override
  Widget build(BuildContext context) {
    final n = _game.size;
    // Each port's label: the number of the shot that went in or out there.
    final labels = <Port, String>{};
    final shots = _game.shots;
    for (var i = 0; i < shots.length; i++) {
      final s = shots[i];
      labels[s.entry] = '${i + 1}';
      labels[s.exit] = '${i + 1}';
    }

    return GameScaffold(
      title: 'Laser Box',
      rules: _rules,
      onRestart: _newGame,
      confirmRestart: shots.isNotEmpty && !_game.isSolved,
      actions: [
        IconButton(
          icon: const Icon(Icons.restart_alt),
          tooltip: 'Start this box again',
          onPressed: shots.isNotEmpty || _game.markCount > 0 ? _restart : null,
        ),
      ],
      statusBar: ScoreBar(
        pills: [
          ScorePill.number(
            label: 'Score',
            value: _game.score,
            highlighted: true,
          ),
          ScorePill.number(label: 'Lasers', value: shots.length),
          ScorePill(
            label: 'Best',
            value: _best < 0 ? '—' : '$_best',
            icon: Icons.emoji_events,
          ),
        ],
      ),
      banner: _game.isSolved
          ? WinBanner(
              outcome: GameOutcome.won,
              message: 'Found with a score of ${_game.score}',
              detail: _usedHint
                  ? 'Not recorded — you used a hint'
                  : '${shots.length} lasers, ${_game.wrongChecks} wrong '
                        '${_game.wrongChecks == 1 ? "check" : "checks"}',
              isNewRecord: !_usedHint && _best == _game.score,
              onPlayAgain: _newGame,
              playAgainLabel: 'New Box',
            )
          : null,
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: Insets.md),
            child: SegmentedButton<Difficulty>(
              segments: [
                for (final d in Difficulty.values)
                  ButtonSegment(value: d, label: Text(d.summary)),
              ],
              selected: {_game.difficulty},
              onSelectionChanged: (v) => _setDifficulty(v.first),
              showSelectedIcon: false,
            ),
          ),
          Expanded(
            child: GameBoard(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final side = min(constraints.maxWidth, constraints.maxHeight);
                  final cell = side / (n + 2);
                  Widget at(int gr, int gc, Widget child) => Positioned(
                    left: gc * cell,
                    top: gr * cell,
                    width: cell,
                    height: cell,
                    child: child,
                  );
                  return Center(
                    child: SizedBox(
                      width: side,
                      height: side,
                      child: Stack(
                        children: [
                          for (var i = 0; i < n; i++) ...[
                            at(0, i + 1, _port((0, i), labels)),
                            at(i + 1, n + 1, _port((1, i), labels)),
                            at(n + 1, i + 1, _port((2, i), labels)),
                            at(i + 1, 0, _port((3, i), labels)),
                          ],
                          for (var r = 0; r < n; r++)
                            for (var c = 0; c < n; c++)
                              at(r + 1, c + 1, _square(r, c)),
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
      footer: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            _status,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: Insets.xs),
          Wrap(
            alignment: WrapAlignment.center,
            spacing: Insets.sm,
            children: [
              FilledButton.icon(
                onPressed: _game.isSolved ? null : _check,
                icon: const Icon(Icons.check, size: 18),
                label: const Text('Check'),
              ),
              OutlinedButton.icon(
                onPressed: _game.isSolved ? null : _hint,
                icon: const Icon(Icons.lightbulb_outline, size: 18),
                label: const Text('Show a mirror'),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _port(Port port, Map<Port, String> labels) {
    final label = labels[port];
    final (side, i) = port;
    return Semantics(
      label:
          'Port ${_sideName(side)} ${i + 1}'
          '${label == null ? ", fire" : ", shot $label"}',
      button: true,
      excludeSemantics: true,
      onTap: () => _fire(port),
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => _fire(port),
        child: Padding(
          padding: const EdgeInsets.all(3),
          child: DecoratedBox(
            // An inked port: paper until fired, then the beam's red.
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: label == null
                  ? GameSurface.of(context).cell
                  : const Color(0xFFFF5252),
              border: Border.all(color: ComicInk.of(context).line, width: 2),
            ),
            child: Center(
              child: FittedBox(
                child: Padding(
                  padding: const EdgeInsets.all(3),
                  child: Text(
                    label ?? '',
                    style: AppTypography.numeric(
                      size: 14,
                      weight: FontWeight.w900,
                      color: GameColors.ink,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _square(int r, int c) {
    final surface = GameSurface.of(context);
    final scheme = Theme.of(context).colorScheme;
    final mark = _game.markAt(r, c);
    final real = _game.isSolved ? _game.hidden[(r, c)] : null;
    final shown = _game.isSolved ? real : mark;
    return Semantics(
      label:
          'Row ${r + 1} column ${c + 1}, '
          '${shown == null
              ? "empty"
              : shown == Mirror.slash
              ? "mirror /"
              : "mirror \\"}'
          '${_game.isSolved
              ? ""
              : mark == null
              ? ""
              : ", marked"}',
      button: true,
      excludeSemantics: true,
      onTap: () => _mark(r, c),
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => _mark(r, c),
        child: Container(
          margin: const EdgeInsets.all(1),
          decoration: BoxDecoration(
            color: surface.cell,
            borderRadius: BorderRadius.circular(3),
          ),
          child: shown == null
              ? null
              : Pop(
                  trigger: shown,
                  child: CustomPaint(
                    painter: _MirrorPainter(
                      shown,
                      _game.isSolved ? const Color(0xFFB0BEC5) : scheme.primary,
                    ),
                  ),
                ),
        ),
      ),
    );
  }
}

class _MirrorPainter extends CustomPainter {
  final Mirror mirror;
  final Color color;

  const _MirrorPainter(this.mirror, this.color);

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final pad = w * 0.18;
    final paint = Paint()
      ..color = color
      ..strokeWidth = max(3.0, w * 0.1)
      ..strokeCap = StrokeCap.round;
    if (mirror == Mirror.slash) {
      canvas.drawLine(Offset(pad, w - pad), Offset(w - pad, pad), paint);
    } else {
      canvas.drawLine(Offset(pad, pad), Offset(w - pad, w - pad), paint);
    }
  }

  @override
  bool shouldRepaint(_MirrorPainter old) =>
      old.mirror != mirror || old.color != color;
}
