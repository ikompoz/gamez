import 'package:flutter/material.dart';

import '../comic.dart';
import '../../feel/motion_widgets.dart';
import '../tokens.dart';

/// A key of a game's own keypad or keyboard, drawn as a comic piece: a
/// fill with an ink outline standing on a hard shadow, pushed down into
/// the shadow while it is pressed.
///
/// It is only the visual key: the caller keeps its own [Semantics], so a
/// key reads the same to a screen reader as before.
class ComicKey extends StatefulWidget {
  /// The key's text. Ignored when [icon] is given.
  final String? label;

  /// An icon instead of text, e.g. backspace.
  final IconData? icon;

  /// The key's face, without the shadow. The shadow and the gap beside the
  /// key take 3 more across and 2 more down.
  final double? width;
  final double height;

  /// Null shows the key disabled: flat and faded.
  final VoidCallback? onTap;

  /// The key's fill; the look's raised surface when null.
  final Color? fill;

  /// The label colour; ink that reads on [fill] when null.
  final Color? foreground;

  final double fontSize;

  const ComicKey({
    super.key,
    this.label,
    this.icon,
    this.width,
    this.height = 44,
    required this.onTap,
    this.fill,
    this.foreground,
    this.fontSize = 17,
  });

  @override
  State<ComicKey> createState() => _ComicKeyState();
}

class _ComicKeyState extends State<ComicKey> {
  static const _depth = 2.5;
  bool _down = false;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final ink = ComicInk.of(context);
    final enabled = widget.onTap != null;
    final fill = widget.fill ?? scheme.surface;
    final foreground = (widget.foreground ?? ink.on(fill)).withValues(
      alpha: enabled ? 1 : 0.4,
    );
    final raised = enabled && !_down;

    return Padding(
      padding: const EdgeInsets.fromLTRB(1, 0, 2, 2),
      // The size is set outright: only the press animates, never a resize.
      child: SizedBox(
        width: widget.width,
        height: widget.height,
        child: AnimatedContainer(
          duration: motion(context, Motion.instant),
          // Pressed, the key moves into its shadow.
          transform: Matrix4.translationValues(
            raised || !enabled ? 0 : _depth,
            raised || !enabled ? 0 : _depth,
            0,
          ),
          decoration: ink.tile(
            fill: enabled ? fill : scheme.surfaceContainerHighest,
            radius: 6,
            width: 2,
            depth: raised ? _depth : 0,
          ),
          child: Material(
            type: MaterialType.transparency,
            child: InkWell(
              onTap: widget.onTap,
              onHighlightChanged: (down) => setState(() => _down = down),
              borderRadius: BorderRadius.circular(6),
              child: Center(
                child: widget.icon != null
                    ? Icon(
                        widget.icon,
                        size: widget.fontSize + 3,
                        color: foreground,
                      )
                    : FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 2),
                          child: Text(
                            widget.label ?? '',
                            style: TextStyle(
                              fontSize: widget.fontSize,
                              fontWeight: FontWeight.w900,
                              color: foreground,
                            ),
                          ),
                        ),
                      ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
