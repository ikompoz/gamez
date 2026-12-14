// Copyright (c) 2026 Samvel Poghosyan. All rights reserved.
//
// This software and its source code are proprietary and confidential.
// Unauthorized copying, distribution, modification, or use of this software,
// in whole or in part, is strictly prohibited without prior written permission
// from the copyright holder.
import 'package:flutter/material.dart';

/// Builds the content of a [LookPressRegion] with its pressed state.
typedef LookPressBuilder = Widget Function(BuildContext context, bool pressed);

/// The tap area of every control of the default kit.
///
/// It holds the pressed state, scales its content while it is held down and
/// fires [onTap] on a completed tap, never on tap-down. When [enabled] is
/// false, or there is neither [onTap] nor [onLongPress], it gives no feedback
/// and calls nothing.
class LookPressRegion extends StatefulWidget {
  const LookPressRegion({
    super.key,
    required this.builder,
    this.tapKey,
    this.onTap,
    this.onLongPress,
    this.enabled = true,
    this.behavior = HitTestBehavior.opaque,
    this.pressedScale = 1,
    this.duration = const Duration(milliseconds: 100),
    this.curve = Curves.easeOut,
    this.button = false,
    this.selected,
    this.semanticLabel,
  });

  final LookPressBuilder builder;

  /// Key of the element that receives the tap, for tests.
  final Key? tapKey;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;
  final bool enabled;
  final HitTestBehavior behavior;

  /// Scale of the content while it is held down. One means no scaling.
  final double pressedScale;
  final Duration duration;
  final Curve curve;

  /// Announce the region as a button to screen readers.
  final bool button;

  /// Announce the region as the chosen one of a group, or not. Null says
  /// nothing about selection.
  final bool? selected;

  /// Read out in place of the content.
  final String? semanticLabel;

  @override
  State<LookPressRegion> createState() => _LookPressRegionState();
}

class _LookPressRegionState extends State<LookPressRegion> {
  bool _pressed = false;

  bool get _interactive =>
      widget.enabled && (widget.onTap != null || widget.onLongPress != null);

  void _setPressed(bool value) {
    if (_pressed == value) return;
    setState(() => _pressed = value);
  }

  @override
  void didUpdateWidget(LookPressRegion oldWidget) {
    super.didUpdateWidget(oldWidget);
    // A control that is switched off while held would stay drawn as pressed.
    if (!_interactive) _pressed = false;
  }

  @override
  Widget build(BuildContext context) {
    final interactive = _interactive;
    final label = widget.semanticLabel;

    Widget region = GestureDetector(
      key: widget.tapKey,
      behavior: widget.behavior,
      // With a label the Semantics node below stands for the whole region
      // and carries the actions itself.
      excludeFromSemantics: label != null,
      onTapDown: interactive ? (_) => _setPressed(true) : null,
      onTapUp: interactive ? (_) => _setPressed(false) : null,
      onTapCancel: interactive ? () => _setPressed(false) : null,
      onTap: interactive ? widget.onTap : null,
      onLongPress: interactive ? widget.onLongPress : null,
      child: AnimatedScale(
        scale: _pressed ? widget.pressedScale : 1,
        // Reduce motion: the press still shows, it just doesn't animate.
        duration: MediaQuery.disableAnimationsOf(context)
            ? Duration.zero
            : widget.duration,
        curve: widget.curve,
        child: widget.builder(context, _pressed),
      ),
    );

    if (widget.button || widget.selected != null || label != null) {
      final isButton = widget.button || label != null;
      region = Semantics(
        container: true,
        button: isButton,
        enabled: isButton ? interactive : null,
        selected: widget.selected,
        label: label,
        excludeSemantics: label != null,
        onTap: label != null && interactive ? widget.onTap : null,
        onLongPress: label != null && interactive ? widget.onLongPress : null,
        child: region,
      );
    }
    return region;
  }
}
