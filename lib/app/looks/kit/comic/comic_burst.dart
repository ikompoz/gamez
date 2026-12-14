// Copyright (c) 2026 Samvel Poghosyan. All rights reserved.
//
// This software and its source code are proprietary and confidential.
// Unauthorized copying, distribution, modification, or use of this software,
// in whole or in part, is strictly prohibited without prior written permission
// from the copyright holder.
import 'dart:math' as math;

import 'package:flutter/widgets.dart';

// The burst: the jagged star a comic prints behind a sound effect. Comic
// Chaos uses it for the play control, the streak, the right and wrong marks
// and, with five points, for the stars of a result.

/// The outline of a burst with [points] points around [center].
///
/// The numbers are the prototype's (`burstPts` in docs/poc/comic.html), in a
/// box of 100 by 100: the tips are 48 from the centre, the notches [inner];
/// [wobble] pulls some tips in a little, so the burst looks cut by hand. One
/// unit of that box is [unit] pixels.
Path comicBurstPath({
  required int points,
  required double inner,
  required double wobble,
  required Offset center,
  required double unit,
}) {
  final path = Path();
  for (var index = 0; index < points * 2; index++) {
    final angle = math.pi * index / points - math.pi / 2;
    final radius = index.isOdd ? inner : 48 - ((index * 7) % 5) * wobble;
    final x = center.dx + math.cos(angle) * radius * unit;
    final y = center.dy + math.sin(angle) * radius * unit;
    if (index == 0) {
      path.moveTo(x, y);
    } else {
      path.lineTo(x, y);
    }
  }
  return path..close();
}

/// Paints one burst: its hard shadow, its fill and its outline.
class ComicBurstPainter extends CustomPainter {
  const ComicBurstPainter({
    required this.points,
    required this.inner,
    this.wobble = 0,
    required this.fill,
    required this.line,
    required this.lineWidth,
    this.shadow,
    this.shadowOffset = Offset.zero,
    this.dashed = false,
    this.shine,
  });

  final int points;
  final double inner;
  final double wobble;
  final Color fill;
  final Color line;
  final double lineWidth;

  /// Colour of the hard shadow. None when null.
  final Color? shadow;

  /// How far the shadow lies down and to the right. The burst is drawn that
  /// much smaller, so the shadow stays inside the box.
  final Offset shadowOffset;

  /// Draw the outline in dashes: the place of a star that was not earned.
  final bool dashed;

  /// Colour of a short shine near the upper left. None when null.
  final Color? shine;

  @override
  void paint(Canvas canvas, Size size) {
    final shadow = this.shadow;
    final cast = shadow == null ? Offset.zero : shadowOffset;
    final side = math.min(size.width - cast.dx, size.height - cast.dy);
    // The tips are 48 from the centre and carry half of the outline.
    final unit = (side - lineWidth) / 96;
    if (unit <= 0) return;
    final center = Offset(side / 2, side / 2);
    final shape = comicBurstPath(
      points: points,
      inner: inner,
      wobble: wobble,
      center: center,
      unit: unit,
    );
    final stroke = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = lineWidth
      ..strokeJoin = StrokeJoin.round
      ..strokeCap = StrokeCap.round;

    if (shadow != null && cast != Offset.zero) {
      final shifted = shape.shift(cast);
      stroke.color = shadow;
      canvas
        ..drawPath(shifted, Paint()..color = shadow)
        ..drawPath(shifted, stroke);
    }

    canvas.drawPath(shape, Paint()..color = fill);
    stroke.color = line;
    if (dashed) {
      // Seven on, six off, as the prototype dashes an empty star.
      final dash = 7 * unit;
      final gap = 6 * unit;
      for (final metric in shape.computeMetrics()) {
        for (var at = 0.0; at < metric.length; at += dash + gap) {
          canvas.drawPath(
            metric.extractPath(at, math.min(at + dash, metric.length)),
            stroke,
          );
        }
      }
    } else {
      canvas.drawPath(shape, stroke);
    }

    final shine = this.shine;
    if (shine != null) {
      canvas.drawLine(
        center + Offset(-10 * unit, -13 * unit),
        center + Offset(-5 * unit, -23 * unit),
        Paint()
          ..strokeWidth = 4 * unit
          ..strokeCap = StrokeCap.round
          ..color = shine,
      );
    }
  }

  @override
  bool shouldRepaint(ComicBurstPainter oldDelegate) =>
      oldDelegate.points != points ||
      oldDelegate.inner != inner ||
      oldDelegate.wobble != wobble ||
      oldDelegate.fill != fill ||
      oldDelegate.line != line ||
      oldDelegate.lineWidth != lineWidth ||
      oldDelegate.shadow != shadow ||
      oldDelegate.shadowOffset != shadowOffset ||
      oldDelegate.dashed != dashed ||
      oldDelegate.shine != shine;
}

/// A burst of [size] by [size] with [child] in its middle.
class ComicBurst extends StatelessWidget {
  const ComicBurst({
    super.key,
    required this.size,
    required this.points,
    required this.inner,
    this.wobble = 0,
    required this.fill,
    required this.line,
    required this.lineWidth,
    this.shadow,
    this.shadowOffset = Offset.zero,
    this.dashed = false,
    this.shine,
    this.child,
  });

  final double size;
  final int points;
  final double inner;
  final double wobble;
  final Color fill;
  final Color line;
  final double lineWidth;
  final Color? shadow;
  final Offset shadowOffset;
  final bool dashed;
  final Color? shine;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    final child = this.child;
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: ComicBurstPainter(
          points: points,
          inner: inner,
          wobble: wobble,
          fill: fill,
          line: line,
          lineWidth: lineWidth,
          shadow: shadow,
          shadowOffset: shadowOffset,
          dashed: dashed,
          shine: shine,
        ),
        child: child == null
            ? null
            : Padding(
                // The burst is drawn beside its shadow, not in the middle of
                // the box.
                padding: EdgeInsets.only(
                  right: shadow == null ? 0 : shadowOffset.dx,
                  bottom: shadow == null ? 0 : shadowOffset.dy,
                ),
                child: Center(child: child),
              ),
      ),
    );
  }
}
