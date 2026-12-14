// Copyright (c) 2026 Samvel Poghosyan. All rights reserved.
//
// This software and its source code are proprietary and confidential.
// Unauthorized copying, distribution, modification, or use of this software,
// in whole or in part, is strictly prohibited without prior written permission
// from the copyright holder.
import 'dart:math' as math;

import 'package:flutter/material.dart';

/// One burst of paper confetti over [child].
///
/// It plays once when it appears and takes no room of its own: the pieces
/// are painted over and around [child] and never take a tap. It does not
/// loop. The kit leaves it out in tests.
class LookConfetti extends StatefulWidget {
  const LookConfetti({
    super.key,
    required this.colors,
    this.child,
    this.intensity = 1,
    this.duration = const Duration(milliseconds: 1500),
  });

  /// Colours of the pieces, used in turn.
  final List<Color> colors;
  final Widget? child;

  /// From 0 (a few pieces) to 1 (a full burst).
  final double intensity;
  final Duration duration;

  @override
  State<LookConfetti> createState() => _LookConfettiState();
}

class _LookConfettiState extends State<LookConfetti>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: widget.duration)
      ..forward();
  }

  @override
  void didUpdateWidget(LookConfetti oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.duration != widget.duration) {
      _controller.duration = widget.duration;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final intensity = widget.intensity.clamp(0.0, 1.0);
    return Stack(
      clipBehavior: Clip.none,
      fit: StackFit.passthrough,
      children: [
        widget.child ?? const SizedBox.shrink(),
        if (widget.colors.isNotEmpty)
          Positioned.fill(
            child: IgnorePointer(
              child: CustomPaint(
                painter: _ConfettiPainter(
                  progress: _controller,
                  colors: widget.colors,
                  pieces: (14 + 30 * intensity).round(),
                ),
              ),
            ),
          ),
      ],
    );
  }
}

class _ConfettiPainter extends CustomPainter {
  _ConfettiPainter({
    required this.progress,
    required this.colors,
    required this.pieces,
  }) : super(repaint: progress);

  final Animation<double> progress;
  final List<Color> colors;
  final int pieces;

  /// A repeatable number from 0 to 1 for piece [index]: every burst looks
  /// the same, and nothing depends on a random source.
  static double _spread(int index, int salt) {
    final value = math.sin(index * 12.9898 + salt * 78.233) * 43758.5453;
    return value - value.floorToDouble();
  }

  @override
  void paint(Canvas canvas, Size size) {
    final time = progress.value;
    if (time <= 0 || time >= 1) return;

    // The burst leaves from the upper middle of the child and reaches about
    // as far as the child is wide, with a floor for small or absent children.
    final reach = math.max(size.width, 220.0);
    final origin = Offset(size.width / 2, size.height * 0.3);
    final fade = time < 0.7 ? 1.0 : (1 - time) / 0.3;
    final paint = Paint();

    for (var index = 0; index < pieces; index++) {
      final angle = -math.pi / 2 + (_spread(index, 1) - 0.5) * math.pi * 1.3;
      final speed = reach * (0.45 + 0.75 * _spread(index, 2));
      final position =
          origin +
          Offset(
            math.cos(angle) * speed * time,
            math.sin(angle) * speed * time + reach * 1.3 * time * time,
          );
      final length = 6 + 5 * _spread(index, 3);
      final color = colors[index % colors.length];
      paint.color = color.withValues(alpha: color.a * fade);

      canvas
        ..save()
        ..translate(position.dx, position.dy)
        ..rotate(time * (4 + 8 * _spread(index, 4)))
        ..drawRect(
          Rect.fromCenter(
            center: Offset.zero,
            width: length,
            height: length * 0.55,
          ),
          paint,
        )
        ..restore();
    }
  }

  @override
  bool shouldRepaint(_ConfettiPainter oldDelegate) =>
      oldDelegate.pieces != pieces || oldDelegate.colors != colors;
}
