import 'package:flutter/material.dart';

import '../../app/looks/look_theme.dart';

/// Comic drawing for game boards: pieces are filled, outlined in ink and
/// cast a hard shadow down and to the right, as the kit's boxes do. The
/// line and shadow colours come from the look, so the pieces follow light
/// and dark.
class ComicInk {
  /// Outline colour: dark ink on paper, cream ink at night.
  final Color line;

  /// The hard shadow under raised pieces.
  final Color shadow;

  /// Text and symbols drawn on a light fill.
  final Color onLight;

  /// Text and symbols drawn on a dark fill.
  final Color onDark;

  const ComicInk({
    required this.line,
    required this.shadow,
    required this.onLight,
    required this.onDark,
  });

  static ComicInk of(BuildContext context) {
    final c = context.look.colors;
    return ComicInk(
      line: c.outline,
      shadow: c.shadow,
      onLight: const Color(0xFF16161D),
      onDark: const Color(0xFFFFFBF0),
    );
  }

  // Painters compare their ink to know when light and dark have switched.
  @override
  bool operator ==(Object other) =>
      other is ComicInk &&
      other.line == line &&
      other.shadow == shadow &&
      other.onLight == onLight &&
      other.onDark == onDark;

  @override
  int get hashCode => Object.hash(line, shadow, onLight, onDark);

  /// Ink that reads on [fill]: dark ink on every comic hue (4.5:1 or more
  /// above luminance 0.2), cream on navy and night.
  Color on(Color fill) => fill.computeLuminance() > 0.2 ? onLight : onDark;

  /// A piece: [fill], an ink outline of [width] and, when [depth] is above
  /// zero, a hard shadow that far down and right. A raised piece needs an
  /// opaque [fill], or the shadow shows through it.
  BoxDecoration tile({
    required Color fill,
    double radius = 6,
    double width = 2,
    double depth = 3,
  }) => BoxDecoration(
    color: fill,
    borderRadius: BorderRadius.circular(radius),
    border: Border.all(color: line, width: width),
    boxShadow: depth > 0
        ? [BoxShadow(color: shadow, offset: Offset(depth, depth))]
        : null,
  );

  /// The same piece drawn on a canvas, for boards painted by hand.
  void paintTile(
    Canvas canvas,
    Rect rect, {
    required Color fill,
    double radius = 4,
    double width = 2,
    double depth = 3,
  }) {
    final r = RRect.fromRectAndRadius(rect, Radius.circular(radius));
    if (depth > 0) {
      canvas.drawRRect(r.shift(Offset(depth, depth)), Paint()..color = shadow);
    }
    canvas.drawRRect(r, Paint()..color = fill);
    canvas.drawRRect(
      r.deflate(width / 2),
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = width
        ..color = line,
    );
  }

  /// A round piece (disc, ball, peg) drawn on a canvas.
  void paintDisc(
    Canvas canvas,
    Offset center,
    double radius, {
    required Color fill,
    double width = 2,
    double depth = 2,
  }) {
    if (depth > 0) {
      canvas.drawCircle(
        center + Offset(depth, depth),
        radius,
        Paint()..color = shadow,
      );
    }
    canvas.drawCircle(center, radius, Paint()..color = fill);
    canvas.drawCircle(
      center,
      radius - width / 2,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = width
        ..color = line,
    );
  }
}
