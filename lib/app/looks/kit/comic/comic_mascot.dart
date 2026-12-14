// Copyright (c) 2026 Samvel Poghosyan. All rights reserved.
//
// This software and its source code are proprietary and confidential.
// Unauthorized copying, distribution, modification, or use of this software,
// in whole or in part, is strictly prohibited without prior written permission
// from the copyright holder.
import 'dart:math' as math;

import 'package:flutter/widgets.dart';
import 'package:gamez/app/looks/kit/comic/comic_colors.dart';
import 'package:gamez/app/looks/kit/comic/comic_painters.dart';
import 'package:gamez/app/looks/kit/look_kit.dart';
import 'package:gamez/app/looks/look_theme.dart';
import 'package:gamez/utilities/constants.dart' show isInTest;

// Captain Q
//
// The character of Comic Chaos: a question mark in a mask, a cape and one
// glove. It is the prototype's inline SVG (docs/poc/comic.html, a box of 150
// by 190) redrawn with a painter, in the colours of the active colour set:
// the body in the secondary colour, cape and dot in the primary, glove and
// belt in the accent, the outline in the look's line colour.
//
// It moves a little all the time (a bob, a hop, a droop, a tilt of the
// head). That loop is off in tests, in a calm look and when the player's
// device asks for less motion; the character then stands in the pose of its
// mood.

/// Captain Q in a [mood], inside a square of [size].
class ComicMascot extends StatefulWidget {
  const ComicMascot({
    super.key,
    required this.mood,
    required this.size,
    this.moving,
  });

  final LookMascotMood mood;
  final double size;

  /// Whether the character moves. Null decides by itself (see above); tests
  /// of the movement pass true.
  final bool? moving;

  @override
  State<ComicMascot> createState() => _ComicMascotState();
}

class _ComicMascotState extends State<ComicMascot>
    with SingleTickerProviderStateMixin {
  late final AnimationController _beat = AnimationController(
    vsync: this,
    duration: _period(widget.mood),
  );
  bool _moving = false;

  /// One round of the movement of a mood.
  static Duration _period(LookMascotMood mood) => switch (mood) {
    LookMascotMood.idle => const Duration(milliseconds: 2600),
    LookMascotMood.happy => const Duration(milliseconds: 640),
    LookMascotMood.cheering => const Duration(milliseconds: 500),
    LookMascotMood.sad => const Duration(milliseconds: 3000),
    LookMascotMood.thinking => const Duration(milliseconds: 3200),
  };

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _sync();
  }

  @override
  void didUpdateWidget(ComicMascot oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.mood != widget.mood) {
      _beat
        ..stop()
        ..value = 0
        ..duration = _period(widget.mood);
    }
    _sync();
  }

  /// Starts or stops the loop to match where the widget is.
  void _sync() {
    _moving =
        widget.moving ??
        (!isInTest &&
            context.look.motion.lively &&
            !(MediaQuery.maybeDisableAnimationsOf(context) ?? false));
    if (!_moving) {
      _beat.stop();
    } else if (!_beat.isAnimating) {
      _beat.repeat();
    }
  }

  @override
  void dispose() {
    _beat.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.look.colors;
    return SizedBox(
      width: widget.size,
      height: widget.size,
      // The character says nothing a screen reader has to read out.
      child: ExcludeSemantics(
        child: RepaintBoundary(
          child: CustomPaint(
            painter: CaptainQPainter(
              mood: widget.mood,
              beat: _moving ? _beat : null,
              body: colors.secondary,
              cape: colors.primary,
              trim: colors.accent,
              line: colors.outline,
            ),
          ),
        ),
      ),
    );
  }
}

enum _Eyes { open, happy, sad, thinking }

enum _Mouth { smile, grin, frown, flat }

/// Where every part of the character is at one moment.
class _Pose {
  const _Pose({
    this.lift = 0,
    this.turn = 0,
    this.capeTurn = 0,
    this.capeSquash = 1,
    this.speed = 0,
    this.eyes = _Eyes.open,
    this.look = Offset.zero,
    this.mouth = _Mouth.smile,
    this.drop,
  });

  /// Pixels of the drawing the body is moved down by; negative is up.
  final double lift;

  /// Degrees the body leans, around its foot.
  final double turn;

  /// Degrees the cape swings, around the shoulder, and how flat it hangs.
  final double capeTurn;
  final double capeSquash;

  /// Strength of the speed lines under a jump, from 0 to 1.
  final double speed;
  final _Eyes eyes;

  /// Where the pupils look, away from straight ahead.
  final Offset look;
  final _Mouth mouth;

  /// How far the drop of sweat has fallen, from 0 to 1. None when null.
  final double? drop;

  /// Up and down again over one round: 0, 1 in the middle, 0.
  static double _wave(double beat) => (1 - math.cos(2 * math.pi * beat)) / 2;

  static double _ease(double from, double to, double share) =>
      from + (to - from) * Curves.easeInOut.transform(share.clamp(0.0, 1.0));

  /// The pose of [mood] at [beat] of its round (0 to 1), or its still pose
  /// when [beat] is null.
  static _Pose of(LookMascotMood mood, double? beat) {
    switch (mood) {
      case LookMascotMood.idle:
        final wave = beat == null ? 0.0 : _wave(beat);
        return _Pose(lift: -5 * wave, capeTurn: -5 + 12 * wave);
      case LookMascotMood.happy:
      case LookMascotMood.cheering:
        // A hop: up fast, down, a small bounce. Cheering jumps the full
        // height, happy seven tenths of it.
        final height = mood == LookMascotMood.cheering ? 1.0 : 0.7;
        final double up;
        final double lean;
        if (beat == null) {
          up = 0.75;
          lean = -5;
        } else if (beat < 0.4) {
          up = _ease(0, 1, beat / 0.4);
          lean = _ease(0, -6, beat / 0.4);
        } else if (beat < 0.72) {
          up = _ease(1, 3 / 22, (beat - 0.4) / 0.32);
          lean = _ease(-6, 2, (beat - 0.4) / 0.32);
        } else {
          up = _ease(3 / 22, 0, (beat - 0.72) / 0.28);
          lean = _ease(2, 0, (beat - 0.72) / 0.28);
        }
        return _Pose(
          lift: -22 * up * height,
          turn: lean * height,
          capeTurn: -7 - 10 * up,
          speed: 0.85 * up * height,
          eyes: _Eyes.happy,
          mouth: _Mouth.grin,
        );
      case LookMascotMood.sad:
        final wave = beat == null ? 0.5 : _wave(beat);
        return _Pose(
          lift: 5 + 3 * wave,
          turn: 4 + 1.5 * wave,
          capeTurn: 18,
          capeSquash: 0.95,
          eyes: _Eyes.sad,
          look: const Offset(0, 1.6),
          mouth: _Mouth.frown,
          drop: beat ?? 0,
        );
      case LookMascotMood.thinking:
        final wave = beat == null ? 0.2 : _wave(beat);
        return _Pose(
          turn: -3 + 5.5 * wave,
          capeTurn: 2,
          eyes: _Eyes.thinking,
          look: Offset(
            beat == null ? 2.2 : 2.2 * math.sin(2 * math.pi * beat),
            0,
          ),
          mouth: _Mouth.flat,
        );
    }
  }
}

/// Paints Captain Q. With a [beat] it repaints on every tick of it; without
/// one it paints the still pose of [mood] once.
class CaptainQPainter extends CustomPainter {
  CaptainQPainter({
    required this.mood,
    this.beat,
    required this.body,
    required this.cape,
    required this.trim,
    required this.line,
  }) : super(repaint: beat);

  final LookMascotMood mood;
  final Animation<double>? beat;
  final Color body;
  final Color cape;
  final Color trim;
  final Color line;

  // The drawing is 150 by 190. With its jump, its cape flying and its droop
  // it stays inside a square of 204 around this point.
  static const double _box = 204;
  static const Offset _middle = Offset(92, 91.5);

  static final Path _hook = comicQuestionMarkPath();

  static const Rect _belt = Rect.fromLTWH(55.5, 99, 37, 9);

  static final RRect _buckle = RRect.fromRectAndRadius(
    const Rect.fromLTWH(69, 97.5, 10, 12),
    const Radius.circular(1.5),
  );

  static final RRect _cuff = RRect.fromRectAndRadius(
    const Rect.fromLTWH(28, 52, 36, 11),
    const Radius.circular(4),
  );

  static final Path _cape = Path()
    ..moveTo(104, 44)
    ..cubicTo(134, 46, 157, 86, 151, 137)
    ..cubicTo(143, 126, 136, 133, 129, 122)
    ..cubicTo(122, 133, 113, 128, 106, 118)
    ..cubicTo(114, 96, 114, 70, 100, 50)
    ..close();

  static final Path _speedLines = Path()
    ..moveTo(44, 150)
    ..relativeLineTo(0, 26)
    ..moveTo(104, 150)
    ..relativeLineTo(0, 26)
    ..moveTo(30, 132)
    ..relativeLineTo(0, 18)
    ..moveTo(118, 132)
    ..relativeLineTo(0, 18);

  static final Path _bodyShine = Path()
    ..moveTo(119, 52)
    ..relativeQuadraticBezierTo(3, 11, -2, 22);

  static final Path _knuckles = Path()
    ..moveTo(34, 74)
    ..relativeQuadraticBezierTo(4, -5, 8, 0)
    ..moveTo(42.5, 71.5)
    ..relativeQuadraticBezierTo(4, -5, 8, 0)
    ..moveTo(51, 73)
    ..relativeQuadraticBezierTo(4, -5, 8, 0);

  /// The mask: the middle of a line that follows the top of the hook.
  static final Path _mask = () {
    final band = Path()
      ..moveTo(46, 68)
      ..cubicTo(40, 24, 110, 18, 108, 62);
    final metric = band.computeMetrics().first;
    return metric.extractPath(metric.length * 0.3, metric.length * 0.7);
  }();

  static final Path _happyEyes = Path()
    ..moveTo(57.5, 36)
    ..relativeQuadraticBezierTo(6.5, -10, 13, 0)
    ..moveTo(80.5, 35.5)
    ..relativeQuadraticBezierTo(6.5, -10, 13, 0);

  static final Path _sadLids = Path()
    ..moveTo(55, 22.5)
    ..relativeLineTo(17.5, 0)
    ..relativeLineTo(-17.5, 11)
    ..close()
    ..moveTo(96, 22)
    ..relativeLineTo(-17.5, 0)
    ..relativeLineTo(17.5, 11)
    ..close();

  static final Path _smile = Path()
    ..moveTo(68, 48.5)
    ..relativeQuadraticBezierTo(7.5, 6, 15, 0);

  static final Path _grin = Path()
    ..moveTo(66.5, 47)
    ..relativeLineTo(18, 0)
    ..relativeQuadraticBezierTo(-9, 10, -18, 0)
    ..close();

  static final Path _frown = Path()
    ..moveTo(68.5, 52)
    ..relativeQuadraticBezierTo(7, -5.5, 14, 0);

  static final Path _flat = Path()
    ..moveTo(70, 50.5)
    ..relativeLineTo(11, 0);

  static final Path _drop = Path()
    ..moveTo(131, 8)
    ..cubicTo(135, 14, 137, 17, 137, 20)
    ..arcToPoint(const Offset(125, 20), radius: const Radius.circular(6))
    ..cubicTo(125, 17, 127, 14, 131, 8)
    ..close();

  static double _radians(double degrees) => degrees * math.pi / 180;

  static Paint _fill(Color color) => Paint()..color = color;

  static Paint _stroke(Color color, double width) => Paint()
    ..color = color
    ..style = PaintingStyle.stroke
    ..strokeWidth = width
    ..strokeCap = StrokeCap.round
    ..strokeJoin = StrokeJoin.round;

  @override
  void paint(Canvas canvas, Size size) {
    final pose = _Pose.of(mood, beat?.value);
    const ink = ComicColors.k;

    canvas
      ..save()
      ..translate(size.width / 2, size.height / 2)
      ..scale(size.shortestSide / _box)
      ..translate(-_middle.dx, -_middle.dy);

    // The lines of a jump stay on the ground.
    if (pose.speed > 0) {
      canvas.drawPath(
        _speedLines,
        _stroke(line.withValues(alpha: line.a * pose.speed), 4),
      );
    }

    // Everything else leans and jumps around the foot.
    canvas
      ..translate(74, 180 + pose.lift)
      ..rotate(_radians(pose.turn))
      ..translate(-74, -180);

    // Cape, hanging from the shoulder
    canvas
      ..save()
      ..translate(102, 50)
      ..rotate(_radians(pose.capeTurn))
      ..scale(1, pose.capeSquash)
      ..translate(-102, -50)
      ..drawPath(_cape, _fill(cape))
      ..drawPath(_cape, _stroke(line, 4))
      ..restore();

    // Body: the hook and its dot, outlined
    canvas
      ..drawPath(_hook, _stroke(line, 46))
      ..drawCircle(comicQuestionMarkDot, 14, _fill(cape))
      ..drawCircle(comicQuestionMarkDot, 14, _stroke(line, 4))
      ..drawPath(_hook, _stroke(body, 38))
      ..drawPath(
        _bodyShine,
        _stroke(ComicColors.shine.withValues(alpha: 0.42), 5),
      )
      ..drawOval(
        Rect.fromCenter(center: const Offset(69, 162), width: 8, height: 5),
        _fill(ComicColors.shine.withValues(alpha: 0.45)),
      );

    // Belt and buckle
    canvas
      ..drawRect(_belt, _fill(trim))
      ..drawRect(_belt, _stroke(ink, 2.5))
      ..drawRRect(_buckle, _fill(ComicColors.cream))
      ..drawRRect(_buckle, _stroke(ink, 2.5));

    // Glove: cuff, fist, knuckles
    canvas
      ..save()
      ..translate(46, 57)
      ..rotate(_radians(-6))
      ..translate(-46, -57)
      ..drawRRect(_cuff, _fill(ComicColors.cream))
      ..drawRRect(_cuff, _stroke(ink, 2.5))
      ..restore()
      ..drawCircle(const Offset(46, 79), 19.5, _fill(trim))
      ..drawCircle(const Offset(46, 79), 19.5, _stroke(line, 4))
      ..drawPath(_knuckles, _stroke(ink, 2.4));

    // Mask and face
    canvas.drawPath(_mask, _stroke(ink, 21));
    _paintEyes(canvas, pose);
    switch (pose.mouth) {
      case _Mouth.smile:
        canvas.drawPath(_smile, _stroke(ink, 3));
      case _Mouth.grin:
        canvas.drawPath(_grin, _fill(ink));
      case _Mouth.frown:
        canvas.drawPath(_frown, _stroke(ink, 3));
      case _Mouth.flat:
        canvas.drawPath(_flat, _stroke(ink, 3));
    }

    // The drop of sweat falls and fades.
    final drop = pose.drop;
    if (drop != null) {
      final fade = (1 - drop).clamp(0.0, 1.0);
      final fallen = _drop.shift(Offset(0, 14 * drop));
      canvas
        ..drawPath(fallen, _fill(ComicColors.drop.withValues(alpha: fade)))
        ..drawPath(fallen, _stroke(ink.withValues(alpha: fade), 2.5));
    }

    canvas.restore();
  }

  void _paintEyes(Canvas canvas, _Pose pose) {
    const ink = ComicColors.k;
    if (pose.eyes == _Eyes.happy) {
      canvas.drawPath(_happyEyes, _stroke(ComicColors.shine, 4));
      return;
    }
    final white = _fill(ComicColors.shine);
    final pupil = _fill(ink);
    canvas.save();
    if (pose.eyes == _Eyes.thinking) {
      // Half closed, around the middle of the two eyes.
      canvas
        ..translate(75, 33)
        ..scale(1, 0.46)
        ..translate(-75, -33);
    }
    canvas
      ..drawOval(
        Rect.fromCenter(
          center: const Offset(64, 32.5),
          width: 13.6,
          height: 16,
        ),
        white,
      )
      ..drawOval(
        Rect.fromCenter(center: const Offset(87, 32), width: 13.6, height: 16),
        white,
      )
      ..drawCircle(const Offset(65.2, 33.6) + pose.look, 3.4, pupil)
      ..drawCircle(const Offset(88.2, 33.1) + pose.look, 3.4, pupil);
    if (pose.eyes == _Eyes.sad) canvas.drawPath(_sadLids, pupil);
    canvas.restore();
  }

  @override
  bool shouldRepaint(CaptainQPainter oldDelegate) =>
      oldDelegate.mood != mood ||
      oldDelegate.beat != beat ||
      oldDelegate.body != body ||
      oldDelegate.cape != cape ||
      oldDelegate.trim != trim ||
      oldDelegate.line != line;
}
