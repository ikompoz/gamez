// Copyright (c) 2026 Samvel Poghosyan. All rights reserved.
//
// This software and its source code are proprietary and confidential.
// Unauthorized copying, distribution, modification, or use of this software,
// in whole or in part, is strictly prohibited without prior written permission
// from the copyright holder.
import 'package:flutter/widgets.dart';
import 'package:gamez/app/looks/look_theme.dart';

/// A speech bubble around [child], with its tail on the side the text starts
/// on: put whoever is speaking in front of it in a row.
///
/// The bubble takes the panel colour, the outline and the hard shadow of the
/// active look.
class ComicBubble extends StatelessWidget {
  const ComicBubble({super.key, required this.child});

  final Widget child;

  /// The round corners of a bubble (`.bubble` in the prototype). A bubble is
  /// an ornament of this look and has no radius among the tokens.
  static const double cornerRadius = 18;

  /// How far the tail reaches out of the bubble.
  static const double tailLength = 13;

  @override
  Widget build(BuildContext context) {
    final look = context.look;
    final colors = look.colors;
    final line = look.shape.borderWidth;
    // A bubble sits lower than a panel: three fifths of the look's depth.
    final depth = look.shape.edgeDepth * 0.6;
    final tailOnLeft = Directionality.of(context) == TextDirection.ltr;
    return CustomPaint(
      painter: ComicBubblePainter(
        fill: colors.surface,
        line: colors.outline,
        lineWidth: line,
        shadow: colors.shadow,
        depth: depth,
        tailOnLeft: tailOnLeft,
      ),
      child: Padding(
        padding: EdgeInsetsDirectional.only(
          start: tailLength + line + 12,
          end: line + 12 + depth,
          top: line + 8,
          bottom: line + 8 + depth,
        ),
        child: DefaultTextStyle.merge(
          style: TextStyle(color: colors.ink),
          child: child,
        ),
      ),
    );
  }
}

/// Paints the bubble of [ComicBubble].
class ComicBubblePainter extends CustomPainter {
  const ComicBubblePainter({
    required this.fill,
    required this.line,
    required this.lineWidth,
    required this.shadow,
    required this.depth,
    required this.tailOnLeft,
  });

  final Color fill;
  final Color line;
  final double lineWidth;
  final Color shadow;

  /// Offset of the hard shadow, down and to the right.
  final double depth;
  final bool tailOnLeft;

  @override
  void paint(Canvas canvas, Size size) {
    const tail = ComicBubble.tailLength;
    final body = Rect.fromLTRB(
      (tailOnLeft ? tail : 0) + lineWidth / 2,
      lineWidth / 2,
      size.width - (tailOnLeft ? depth : tail) - lineWidth / 2,
      size.height - depth - lineWidth / 2,
    );
    if (body.width <= 0 || body.height <= 0) return;
    final shape = RRect.fromRectAndRadius(
      body,
      const Radius.circular(ComicBubble.cornerRadius),
    );

    // The tail leaves the side of the bubble at half height and points a
    // little down, to the one who speaks.
    final inward = tailOnLeft ? 1.0 : -1.0;
    final edge = tailOnLeft ? body.left : body.right;
    final middle = body.center.dy;
    final half = (body.height / 2 - lineWidth).clamp(0.0, 8.0);
    final tip = Offset(
      edge - inward * (tail - lineWidth / 2),
      middle + half / 2,
    );
    final upper = Offset(edge, middle - half);
    final lower = Offset(edge, middle + half);
    // Wide enough at its root to cover the outline it grows out of.
    final cover = Path()
      ..moveTo(upper.dx + inward * lineWidth, upper.dy)
      ..lineTo(tip.dx, tip.dy)
      ..lineTo(lower.dx + inward * lineWidth, lower.dy)
      ..close();
    final sides = Path()
      ..moveTo(upper.dx, upper.dy)
      ..lineTo(tip.dx, tip.dy)
      ..lineTo(lower.dx, lower.dy);

    final stroke = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = lineWidth
      ..strokeJoin = StrokeJoin.round
      ..strokeCap = StrokeCap.round;

    if (depth > 0) {
      final cast = Offset(depth, depth);
      stroke.color = shadow;
      canvas
        ..drawRRect(shape.shift(cast), Paint()..color = shadow)
        ..drawRRect(shape.shift(cast), stroke)
        ..drawPath(sides.shift(cast), Paint()..color = shadow)
        ..drawPath(sides.shift(cast), stroke);
    }

    stroke.color = line;
    canvas
      ..drawRRect(shape, Paint()..color = fill)
      ..drawRRect(shape, stroke)
      ..drawPath(cover, Paint()..color = fill)
      ..drawPath(sides, stroke);
  }

  @override
  bool shouldRepaint(ComicBubblePainter oldDelegate) =>
      oldDelegate.fill != fill ||
      oldDelegate.line != line ||
      oldDelegate.lineWidth != lineWidth ||
      oldDelegate.shadow != shadow ||
      oldDelegate.depth != depth ||
      oldDelegate.tailOnLeft != tailOnLeft;
}
