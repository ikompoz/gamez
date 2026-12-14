// Copyright (c) 2026 Samvel Poghosyan. All rights reserved.
//
// This software and its source code are proprietary and confidential.
// Unauthorized copying, distribution, modification, or use of this software,
// in whole or in part, is strictly prohibited without prior written permission
// from the copyright holder.
import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui' show PointMode;

import 'package:flutter/widgets.dart';

// The printed patterns of Comic Chaos: halftone dots, sunburst rays, the
// stripes of a struck answer, the bomb of the timer and the question mark
// behind a question. All of them are drawn once and stand still: none paints
// per frame, none blurs, none needs an off-screen layer.

double _radians(double degrees) => degrees * math.pi / 180;

/// The question mark Captain Q is made of, in the 150 by 190 box of the
/// prototype's drawing: the hook, without the dot under it.
Path comicQuestionMarkPath() => Path()
  ..moveTo(46, 72)
  ..cubicTo(40, 28, 110, 22, 108, 66)
  ..cubicTo(106, 94, 74, 92, 74, 120);

/// Centre of the dot under [comicQuestionMarkPath].
const Offset comicQuestionMarkDot = Offset(74, 168);

/// Paints a grid of dots in [color] over [rect], fading out the way a CSS
/// mask `linear-gradient(<angle>deg, #000 0, transparent <reach>)` fades it:
/// full strength where the gradient line starts, gone at [reach] of its
/// length (0 to 1).
///
/// The dots are drawn in a few batches of equal strength, so a whole page of
/// them is a handful of draw calls and no layer.
void paintHalftone(
  Canvas canvas,
  Rect rect, {
  required Color color,
  required double spacing,
  required double radius,
  required double angle,
  required double reach,
}) {
  if (rect.isEmpty || reach <= 0 || spacing <= 0 || color.a == 0) return;
  // A CSS gradient line at 0 degrees points up and turns clockwise.
  final dx = math.sin(_radians(angle));
  final dy = -math.cos(_radians(angle));
  final length = rect.width * dx.abs() + rect.height * dy.abs();
  if (length <= 0) return;
  final center = rect.center;

  const bands = 6;
  final dots = List<List<double>>.generate(bands, (_) => <double>[]);
  for (var y = rect.top + spacing / 2; y < rect.bottom; y += spacing) {
    for (var x = rect.left + spacing / 2; x < rect.right; x += spacing) {
      final along =
          ((x - center.dx) * dx + (y - center.dy) * dy) / length + 0.5;
      if (along >= reach) continue;
      final strength = (1 - along / reach).clamp(0.0, 1.0);
      final band = (strength * bands).ceil() - 1;
      if (band < 0) continue;
      dots[band]
        ..add(x)
        ..add(y);
    }
  }

  final paint = Paint()
    ..strokeCap = StrokeCap.round
    ..strokeWidth = radius * 2;
  for (var band = 0; band < bands; band++) {
    if (dots[band].isEmpty) continue;
    paint.color = color.withValues(alpha: color.a * (band + 1) / bands);
    canvas.drawRawPoints(
      PointMode.points,
      Float32List.fromList(dots[band]),
      paint,
    );
  }
}

/// Halftone dots in one corner of a box, over [ground] when it is given. The
/// page of the look.
class ComicHalftonePainter extends CustomPainter {
  const ComicHalftonePainter({
    required this.color,
    this.ground,
    required this.spacing,
    required this.radius,
    required this.angle,
    required this.reach,
  });

  final Color color;

  /// Painted under the dots. Nothing when null.
  final Color? ground;
  final double spacing;
  final double radius;

  /// See [paintHalftone].
  final double angle;
  final double reach;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final ground = this.ground;
    if (ground != null) canvas.drawRect(rect, Paint()..color = ground);
    paintHalftone(
      canvas,
      rect,
      color: color,
      spacing: spacing,
      radius: radius,
      angle: angle,
      reach: reach,
    );
  }

  @override
  bool shouldRepaint(ComicHalftonePainter oldDelegate) =>
      oldDelegate.color != color ||
      oldDelegate.ground != ground ||
      oldDelegate.spacing != spacing ||
      oldDelegate.radius != radius ||
      oldDelegate.angle != angle ||
      oldDelegate.reach != reach;
}

/// The sunburst behind the play control: sixteen rays in [rays] over a box
/// that is already filled with the other ray colour, and halftone dots in
/// [dots] rising from the lower left corner.
class ComicHeroPainter extends CustomPainter {
  const ComicHeroPainter({
    required this.rays,
    required this.dots,
    required this.inset,
    this.fromRight = false,
  });

  final Color rays;
  final Color dots;

  /// The rays start at half height, this far from the left edge, or from
  /// the right edge when [fromRight].
  final double inset;
  final bool fromRight;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final center = Offset(
      fromRight ? size.width - inset : inset,
      size.height / 2,
    );
    // Longer than the way from the centre to any corner.
    final reach = size.width + size.height;
    const wedge = math.pi / 16;
    final path = Path();
    for (var index = 0; index < 16; index++) {
      final from = -math.pi / 2 + (index * 2 + 1) * wedge;
      path
        ..moveTo(center.dx, center.dy)
        ..lineTo(
          center.dx + math.cos(from) * reach,
          center.dy + math.sin(from) * reach,
        )
        ..lineTo(
          center.dx + math.cos(from + wedge) * reach,
          center.dy + math.sin(from + wedge) * reach,
        )
        ..close();
    }
    canvas
      ..save()
      ..clipRect(rect)
      ..drawPath(path, Paint()..color = rays);
    paintHalftone(
      canvas,
      rect,
      color: dots,
      spacing: 11,
      radius: 2.2,
      angle: 20,
      reach: 0.62,
    );
    canvas.restore();
  }

  @override
  bool shouldRepaint(ComicHeroPainter oldDelegate) =>
      oldDelegate.rays != rays ||
      oldDelegate.dots != dots ||
      oldDelegate.inset != inset ||
      oldDelegate.fromRight != fromRight;
}

/// What is printed on the card of a question: a large question mark in
/// [mark] leaning in the far upper corner, and halftone dots in [dots] in
/// the far lower one.
class ComicPromptPainter extends CustomPainter {
  const ComicPromptPainter({
    required this.dots,
    required this.mark,
    this.mirrored = false,
  });

  final Color dots;
  final Color mark;

  /// Draw it the other way round, for right-to-left text. The mark then
  /// reads as the question mark of Arabic and Persian.
  final bool mirrored;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    canvas
      ..save()
      ..clipRect(rect);
    if (mirrored) {
      canvas
        ..translate(size.width, 0)
        ..scale(-1, 1);
    }

    // The hook with its dot is 162 high in its own box, around (76.5, 102).
    final height = (size.height * 1.2).clamp(96.0, 170.0);
    final hook = Paint()
      ..color = mark
      ..style = PaintingStyle.stroke
      ..strokeWidth = 30
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    canvas
      ..save()
      ..translate(size.width - height * 0.3, size.height * 0.46)
      ..rotate(_radians(14))
      ..scale(height / 162)
      ..translate(-76.5, -102)
      ..drawCircle(comicQuestionMarkDot, 15, Paint()..color = mark)
      ..drawPath(comicQuestionMarkPath(), hook)
      ..restore();

    paintHalftone(
      canvas,
      rect,
      color: dots,
      spacing: 10,
      radius: 1.8,
      angle: 330,
      reach: 0.42,
    );
    canvas.restore();
  }

  @override
  bool shouldRepaint(ComicPromptPainter oldDelegate) =>
      oldDelegate.dots != dots ||
      oldDelegate.mark != mark ||
      oldDelegate.mirrored != mirrored;
}

/// The stripes across an answer that was struck out as wrong. They run from
/// the lower left to the upper right over the whole face of the tile, which
/// is larger than the content this painter is given: [outset] is the padding
/// of the tile around it.
class ComicHatchPainter extends CustomPainter {
  const ComicHatchPainter({
    required this.color,
    required this.outset,
    required this.radius,
    this.period = 12,
    this.weight = 3,
  });

  final Color color;
  final EdgeInsets outset;

  /// Corners of the face, inside the outline of the tile.
  final BorderRadius radius;

  /// Distance from one stripe to the next, and the width of a stripe.
  final double period;
  final double weight;

  @override
  void paint(Canvas canvas, Size size) {
    final face = outset.inflateRect(Offset.zero & size);
    if (face.isEmpty) return;
    // On a stripe the sum of x and y is the same everywhere.
    final step = period * math.sqrt2;
    final stripes = Path();
    for (
      var sum = (period - weight / 2) * math.sqrt2;
      sum < face.width + face.height;
      sum += step
    ) {
      stripes
        ..moveTo(face.left + sum, face.top)
        ..lineTo(face.left, face.top + sum);
    }
    canvas
      ..save()
      ..clipRRect(radius.toRRect(face))
      ..drawPath(
        stripes,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = weight
          ..color = color,
      )
      ..restore();
  }

  @override
  bool shouldRepaint(ComicHatchPainter oldDelegate) =>
      oldDelegate.color != color ||
      oldDelegate.outset != outset ||
      oldDelegate.radius != radius ||
      oldDelegate.period != period ||
      oldDelegate.weight != weight;
}

/// The bomb the timer counts down on: a disc in [body] with an outline in
/// [line] and a short shine. The burning fuse around it is the progress ring
/// of the timer, drawn by the kit.
class ComicBombPainter extends CustomPainter {
  const ComicBombPainter({
    required this.body,
    required this.line,
    required this.lineWidth,
    required this.shine,
    required this.shineRadius,
    required this.shineWidth,
  });

  final Color body;
  final Color line;
  final double lineWidth;
  final Color shine;

  /// Distance of the shine from the centre, and its thickness.
  final double shineRadius;
  final double shineWidth;

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final radius = size.shortestSide / 2 - lineWidth / 2;
    if (radius <= 0) return;
    canvas
      ..drawCircle(center, radius, Paint()..color = body)
      ..drawCircle(
        center,
        radius,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = lineWidth
          ..color = line,
      );
    if (shineRadius > 0 && shineWidth > 0) {
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: shineRadius),
        _radians(205),
        _radians(40),
        false,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = shineWidth
          ..strokeCap = StrokeCap.round
          ..color = shine,
      );
    }
  }

  @override
  bool shouldRepaint(ComicBombPainter oldDelegate) =>
      oldDelegate.body != body ||
      oldDelegate.line != line ||
      oldDelegate.lineWidth != lineWidth ||
      oldDelegate.shine != shine ||
      oldDelegate.shineRadius != shineRadius ||
      oldDelegate.shineWidth != shineWidth;
}
