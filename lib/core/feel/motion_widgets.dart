import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../design/tokens.dart';

/// Whether the player has asked the system to reduce motion.
bool reduceMotion(BuildContext context) =>
    MediaQuery.maybeDisableAnimationsOf(context) ?? false;

/// [d], or no time at all when the player has asked to reduce motion.
/// Use for every duration a game animates with.
Duration motion(BuildContext context, Duration d) =>
    reduceMotion(context) ? Duration.zero : d;

/// Shakes its child sideways each time [listenable] notifies — the "no"
/// gesture for a refused move or a mistake.
class Shake extends StatefulWidget {
  final Listenable listenable;
  final Widget child;

  /// How far it moves at most, in logical pixels.
  final double distance;

  const Shake({
    super.key,
    required this.listenable,
    required this.child,
    this.distance = 8,
  });

  @override
  State<Shake> createState() => _ShakeState();
}

class _ShakeState extends State<Shake> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 380),
  );

  @override
  void initState() {
    super.initState();
    widget.listenable.addListener(_go);
  }

  @override
  void didUpdateWidget(Shake old) {
    super.didUpdateWidget(old);
    if (old.listenable != widget.listenable) {
      old.listenable.removeListener(_go);
      widget.listenable.addListener(_go);
    }
  }

  @override
  void dispose() {
    widget.listenable.removeListener(_go);
    _c.dispose();
    super.dispose();
  }

  void _go() {
    if (!mounted || reduceMotion(context)) return;
    _c.forward(from: 0);
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _c,
      child: widget.child,
      builder: (context, child) {
        // Three swings that die away.
        final t = _c.value;
        final dx = sin(t * pi * 6) * (1 - t) * widget.distance;
        return Transform.translate(offset: Offset(dx, 0), child: child);
      },
    );
  }
}

/// Grows its child in from small when it first appears, and again
/// whenever [trigger] changes — for a tile spawning or merging.
class Pop extends StatefulWidget {
  final Object? trigger;
  final Widget child;

  const Pop({super.key, this.trigger, required this.child});

  @override
  State<Pop> createState() => _PopState();
}

class _PopState extends State<Pop> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: Motion.normal,
    value: 0,
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_c.value == 0) _start();
  }

  @override
  void didUpdateWidget(Pop old) {
    super.didUpdateWidget(old);
    if (old.trigger != widget.trigger) _start();
  }

  void _start() {
    if (reduceMotion(context)) {
      _c.value = 1;
    } else {
      _c.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: Tween(
        begin: 0.6,
        end: 1.0,
      ).animate(CurvedAnimation(parent: _c, curve: Motion.emphasized)),
      child: widget.child,
    );
  }
}

/// A card that turns over between [back] and [front] when [faceUp]
/// changes.
class FlipCard extends StatelessWidget {
  final bool faceUp;
  final Widget front;
  final Widget back;
  final Duration duration;

  const FlipCard({
    super.key,
    required this.faceUp,
    required this.front,
    required this.back,
    this.duration = Motion.normal,
  });

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(end: faceUp ? 1 : 0),
      duration: motion(context, duration),
      curve: Motion.standard,
      builder: (context, t, _) {
        // 0 shows the back, 1 the front; the side facing away is hidden.
        final angle = t * pi;
        final showFront = t >= 0.5;
        return Transform(
          alignment: Alignment.center,
          transform: Matrix4.identity()
            ..setEntry(3, 2, 0.001)
            ..rotateY(showFront ? angle - pi : angle),
          child: showFront ? front : back,
        );
      },
    );
  }
}

/// Turns its child the last quarter into place whenever [value] changes
/// to a value that [isClockwiseTurn] says is the old one turned a quarter
/// clockwise — so a tap that rotates a tile is seen to rotate it.
class TurnIn<T> extends StatefulWidget {
  final T value;
  final bool Function(T before, T after) isClockwiseTurn;
  final Widget child;

  const TurnIn({
    super.key,
    required this.value,
    required this.isClockwiseTurn,
    required this.child,
  });

  @override
  State<TurnIn<T>> createState() => _TurnInState<T>();
}

class _TurnInState<T> extends State<TurnIn<T>>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: Motion.quick,
    value: 1,
  );

  @override
  void didUpdateWidget(TurnIn<T> old) {
    super.didUpdateWidget(old);
    if (widget.isClockwiseTurn(old.value, widget.value) &&
        !reduceMotion(context)) {
      _c.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => RotationTransition(
    turns: Tween(
      begin: -0.25,
      end: 0.0,
    ).animate(CurvedAnimation(parent: _c, curve: Motion.standard)),
    child: widget.child,
  );
}

/// Builds with the items of [items] that are new since it last changed,
/// and how far (0 to 1) they have come in — for painters that draw a set
/// of lines or pieces and want the newest to grow in.
class FreshBuilder<T> extends StatefulWidget {
  final Set<T> items;
  final Duration duration;
  final Widget Function(
    BuildContext context,
    Set<T> fresh,
    double t,
    Widget? child,
  )
  builder;
  final Widget? child;

  const FreshBuilder({
    super.key,
    required this.items,
    required this.builder,
    this.duration = Motion.normal,
    this.child,
  });

  @override
  State<FreshBuilder<T>> createState() => _FreshBuilderState<T>();
}

class _FreshBuilderState<T> extends State<FreshBuilder<T>> {
  // Set in initState: a lazy initialiser would first run inside
  // didUpdateWidget, after the widget had already changed, and so would
  // never see anything as new.
  late Set<T> _before;
  Set<T> _fresh = {};
  int _generation = 0;

  @override
  void initState() {
    super.initState();
    _before = {...widget.items};
  }

  @override
  void didUpdateWidget(FreshBuilder<T> old) {
    super.didUpdateWidget(old);
    if (!setEquals(widget.items, _before)) {
      _fresh = widget.items.difference(_before);
      _before = {...widget.items};
      _generation++;
    }
  }

  @override
  Widget build(BuildContext context) => TweenAnimationBuilder<double>(
    key: ValueKey(_generation),
    tween: Tween(begin: _generation == 0 ? 1 : 0, end: 1),
    duration: motion(context, widget.duration),
    curve: Motion.standard,
    builder: (context, t, child) => widget.builder(context, _fresh, t, child),
    child: widget.child,
  );
}
