import 'package:flutter/material.dart';

import '../core/game_registry.dart';

/// A game's comic icon in the frame the app draws.
///
/// The icon art is a full-bleed, opaque square with no border of its own
/// (tool/icons/cut_icons.py), so the corners and the outline are set here.
class GameIcon extends StatelessWidget {
  const GameIcon({
    super.key,
    required this.game,
    this.size = 56,
    this.radius,
    this.borderWidth = 2,
  });

  final GameMeta game;
  final double size;

  /// Corner radius; a fifth of the size when null.
  final double? radius;
  final double borderWidth;

  static const ink = Color(0xFF16161D);

  @override
  Widget build(BuildContext context) {
    final r = BorderRadius.circular(radius ?? size / 5);
    return SizedBox.square(
      dimension: size,
      child: DecoratedBox(
        position: DecorationPosition.foreground,
        decoration: BoxDecoration(
          borderRadius: r,
          border: borderWidth > 0
              ? Border.all(color: ink, width: borderWidth)
              : null,
        ),
        child: ClipRRect(
          borderRadius: r,
          child: Image.asset(
            game.iconAsset,
            width: size,
            height: size,
            fit: BoxFit.cover,
            cacheWidth: (size * MediaQuery.devicePixelRatioOf(context)).round(),
            excludeFromSemantics: true,
            errorBuilder: (_, _, _) => ColoredBox(
              color: game.color,
              child: Center(
                child: Icon(game.icon, size: size / 2, color: Colors.white),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
