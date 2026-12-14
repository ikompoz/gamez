import 'package:flutter/material.dart';

import '../../../app/looks/kit/default_kit.dart';
import '../../../app/looks/look_theme.dart';
import '../tokens.dart';

/// A centered, square play surface.
///
/// Games previously each hand-rolled `Center` + `AspectRatio` + `Padding` +
/// `Container`, with inconsistent insets and radii. This centralizes that and
/// guarantees the board never exceeds the space it is given — the source of
/// most overflow bugs on small screens.
class GameBoard extends StatelessWidget {
  final Widget child;

  /// Width divided by height. 1.0 is square (the common case).
  final double aspectRatio;

  /// Padding between the board background and its contents.
  final EdgeInsetsGeometry innerPadding;

  /// Space around the board itself.
  final EdgeInsetsGeometry margin;

  /// Board background. Defaults to the themed board surface.
  final Color? background;

  /// Set false for a bare board with no background or radius.
  final bool decorated;

  const GameBoard({
    super.key,
    required this.child,
    this.aspectRatio = 1.0,
    this.innerPadding = const EdgeInsets.all(Insets.sm),
    this.margin = const EdgeInsets.all(Insets.md),
    this.background,
    this.decorated = true,
  });

  @override
  Widget build(BuildContext context) {
    final surface = GameSurface.of(context);

    Widget board = Padding(padding: innerPadding, child: child);

    if (decorated) {
      // A comic panel: ink outline and a hard shadow down and to the right.
      final look = context.look;
      final style = (look.kit as DefaultKit)
          .boxStyle(
            look,
            LookBoxRequest(radius: look.radiusMedium, boxed: true),
          )
          .copyWith(fill: background ?? surface.board);
      board = LookBox(style: style, child: board);
    }

    // Align toward the top rather than dead-centre: with a tall Expanded and
    // no banner, true centring leaves a large dead gap under the score bar and
    // pushes the board away from the thumb.
    return Align(
      alignment: const Alignment(0, -0.35),
      child: Padding(
        padding: margin,
        child: AspectRatio(aspectRatio: aspectRatio, child: board),
      ),
    );
  }
}

/// A single board cell with consistent press feedback.
///
/// [onTap] null renders a non-interactive cell, so callers don't need a
/// separate widget for static cells.
class BoardCell extends StatelessWidget {
  final Widget? child;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;
  final Color? color;
  final BorderRadius borderRadius;
  final BoxBorder? border;

  /// Announced by screen readers in place of the visual content.
  final String? semanticLabel;

  /// Marks the cell as currently chosen, for assistive tech.
  final bool selected;

  const BoardCell({
    super.key,
    this.child,
    this.onTap,
    this.onLongPress,
    this.color,
    this.borderRadius = Corners.smAll,
    this.border,
    this.semanticLabel,
    this.selected = false,
  });

  @override
  Widget build(BuildContext context) {
    final surface = GameSurface.of(context);

    return Semantics(
      label: semanticLabel,
      selected: selected,
      button: onTap != null,
      excludeSemantics: semanticLabel != null,
      child: AnimatedContainer(
        duration: Motion.instant,
        curve: Motion.standard,
        decoration: BoxDecoration(
          color: color ?? surface.cell,
          borderRadius: borderRadius,
          border: border,
        ),
        clipBehavior: Clip.antiAlias,
        child: Material(
          type: MaterialType.transparency,
          child: InkWell(
            onTap: onTap,
            onLongPress: onLongPress,
            child: Center(child: child),
          ),
        ),
      ),
    );
  }
}
