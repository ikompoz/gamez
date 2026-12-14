import 'dart:math';

import 'package:flutter/material.dart';

import '../design/tokens.dart';
import 'motion_widgets.dart';

/// A burst of confetti, played once when it appears. Draws over whatever
/// is beneath it and never takes a touch. Shows nothing when the player
/// has asked to reduce motion.
class Celebration extends StatefulWidget {
  /// Fixes the pieces. Tests use this.
  final int seed;

  const Celebration({super.key, this.seed = 7});

  static const Duration duration = Duration(milliseconds: 1600);

  @override
  State<Celebration> createState() => _CelebrationState();
}

class _Piece {
  final double x;
  final double vx;
  final double vy;
  final double spin;
  final double size;
  final Color colour;

  const _Piece(this.x, this.vx, this.vy, this.spin, this.size, this.colour);
}

class _CelebrationState extends State<Celebration>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: Celebration.duration,
  );
  late final List<_Piece> _pieces = () {
    final r = Random(widget.seed);
    return [
      for (var i = 0; i < 70; i++)
        _Piece(
          0.2 + r.nextDouble() * 0.6,
          (r.nextDouble() - 0.5) * 0.9,
          -0.9 - r.nextDouble() * 0.7,
          (r.nextDouble() - 0.5) * 12,
          5 + r.nextDouble() * 5,
          GameColors.palette[i % GameColors.palette.length],
        ),
    ];
  }();
  bool _skip = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _skip = reduceMotion(context);
    if (!_skip && !_c.isAnimating && _c.value == 0) _c.forward();
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_skip) return const SizedBox.shrink();
    return IgnorePointer(
      child: ExcludeSemantics(
        child: AnimatedBuilder(
          animation: _c,
          builder: (context, _) => _c.isCompleted
              ? const SizedBox.shrink()
              : CustomPaint(
                  size: Size.infinite,
                  painter: _ConfettiPainter(_pieces, _c.value),
                ),
        ),
      ),
    );
  }
}

class _ConfettiPainter extends CustomPainter {
  final List<_Piece> pieces;
  final double t;

  const _ConfettiPainter(this.pieces, this.t);

  @override
  void paint(Canvas canvas, Size size) {
    final fade = t < 0.75 ? 1.0 : (1 - t) / 0.25;
    for (final p in pieces) {
      // Thrown up from the middle, then falling under gravity.
      final x = (p.x + p.vx * t) * size.width;
      final y = size.height * (0.55 + p.vy * t + 1.6 * t * t);
      canvas.save();
      canvas.translate(x, y);
      canvas.rotate(p.spin * t);
      final rect = Rect.fromCenter(
        center: Offset.zero,
        width: p.size * 1.3,
        height: p.size * 0.7,
      );
      final alpha = fade.clamp(0.0, 1.0);
      canvas.drawRect(rect, Paint()..color = p.colour.withValues(alpha: alpha));
      // Comic confetti: every piece is inked.
      canvas.drawRect(
        rect,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.4
          ..color = GameColors.ink.withValues(alpha: alpha),
      );
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(_ConfettiPainter old) => old.t != t;
}
