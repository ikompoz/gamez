import 'package:flutter/material.dart';

import '../../../app/looks/look_theme.dart';
import '../comic.dart';
import '../tokens.dart';

/// Playing cards drawn in ink, shared by the card games.
///
/// A card is a physical thing: its paper, ink and suit colours stay the same
/// by day and by night. Only the empty pile outlines follow the look.
abstract final class ComicCards {
  /// The card's paper.
  static const Color paper = Color(0xFFFFFBF0);

  /// Ink of a card's rank and suit.
  static Color suit({required bool red}) =>
      red ? GameColors.danger : GameColors.ink;

  /// A face-up card: paper, a dark ink outline and a hard shadow. A selected
  /// card turns the look's accent and its outline thickens.
  static BoxDecoration face(
    BuildContext context, {
    bool selected = false,
    double radius = 5,
    double depth = 2,
  }) {
    final ink = ComicInk.of(context);
    return BoxDecoration(
      color: selected ? context.look.colors.accent : paper,
      borderRadius: BorderRadius.circular(radius),
      border: Border.all(color: GameColors.ink, width: selected ? 2.5 : 1.6),
      boxShadow: depth > 0
          ? [BoxShadow(color: ink.shadow, offset: Offset(depth, depth))]
          : null,
    );
  }

  /// An empty pile: a faint ink outline, or a green one where a card can go.
  static BoxDecoration slot(
    BuildContext context, {
    bool highlighted = false,
    double radius = 5,
  }) {
    final ink = ComicInk.of(context);
    return BoxDecoration(
      color: highlighted
          ? GameColors.success.withValues(alpha: 0.22)
          : ink.line.withValues(alpha: 0.06),
      borderRadius: BorderRadius.circular(radius),
      border: Border.all(
        color: highlighted
            ? GameColors.success
            : ink.line.withValues(alpha: 0.35),
        width: highlighted ? 2.5 : 1.6,
      ),
    );
  }
}

/// The back of a card: comic blue with a yellow star, inked like a face.
class ComicCardBack extends StatelessWidget {
  final double radius;
  final double depth;

  const ComicCardBack({super.key, this.radius = 5, this.depth = 2});

  @override
  Widget build(BuildContext context) {
    final ink = ComicInk.of(context);
    return DecoratedBox(
      decoration: BoxDecoration(
        color: GameColors.info,
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(color: GameColors.ink, width: 1.6),
        boxShadow: depth > 0
            ? [BoxShadow(color: ink.shadow, offset: Offset(depth, depth))]
            : null,
      ),
      child: Padding(
        padding: const EdgeInsets.all(2.5),
        child: DecoratedBox(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(radius - 2),
            border: Border.all(
              color: ComicCards.paper.withValues(alpha: 0.55),
              width: 1,
            ),
          ),
          child: Center(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Padding(
                padding: const EdgeInsets.all(2),
                child: Icon(
                  Icons.star_rounded,
                  size: 16,
                  color: context.look.colors.accent,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
