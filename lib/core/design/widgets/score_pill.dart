import 'package:flutter/material.dart';

import '../../../l10n/l10n.dart';
import '../../../app/looks/kit/default_kit.dart';
import '../../../app/looks/look_theme.dart';
import '../tokens.dart';
import '../typography.dart';

/// A labelled value readout — "SCORE 1200", "BEST 4820", "TIME 01:24".
///
/// Every game needs this and, before the design system, every game drew its
/// own. Values use tabular figures so the pill does not resize as digits
/// change.
class ScorePill extends StatelessWidget {
  /// Short uppercase label, e.g. `SCORE`.
  final String label;

  /// The value shown beneath the label.
  final String value;

  /// Emphasized styling — use for the metric the player is actively changing.
  final bool highlighted;

  /// Optional leading icon.
  final IconData? icon;

  /// Tightens padding and type so four or more pills fit a phone width.
  ///
  /// Set automatically by [ScoreBar]; rarely passed by hand.
  final bool compact;

  const ScorePill({
    super.key,
    required this.label,
    required this.value,
    this.highlighted = false,
    this.icon,
    this.compact = false,
  });

  /// A copy of this pill with [compact] applied.
  ScorePill asCompact() => ScorePill(
    key: key,
    label: label,
    value: value,
    highlighted: highlighted,
    icon: icon,
    compact: true,
  );

  /// Convenience for integer values.
  factory ScorePill.number({
    Key? key,
    required String label,
    required int value,
    bool highlighted = false,
    IconData? icon,
  }) {
    return ScorePill(
      key: key,
      label: label,
      value: '$value',
      highlighted: highlighted,
      icon: icon,
    );
  }

  /// Convenience for a duration rendered as `m:ss` (or `h:mm:ss` past an hour).
  factory ScorePill.time({
    Key? key,
    required String label,
    required Duration value,
    bool highlighted = false,
    IconData? icon,
  }) {
    return ScorePill(
      key: key,
      label: label,
      value: formatDuration(value),
      highlighted: highlighted,
      icon: icon,
    );
  }

  /// Formats [d] as `m:ss`, extending to `h:mm:ss` at or beyond one hour.
  ///
  /// Negative durations are clamped to zero — a timer should never render
  /// something like `-1:-05`.
  static String formatDuration(Duration d) {
    final total = d.isNegative ? 0 : d.inSeconds;
    final hours = total ~/ 3600;
    final minutes = (total % 3600) ~/ 60;
    final seconds = total % 60;
    final ss = seconds.toString().padLeft(2, '0');
    if (hours > 0) {
      return '$hours:${minutes.toString().padLeft(2, '0')}:$ss';
    }
    return '$minutes:$ss';
  }

  @override
  Widget build(BuildContext context) {
    final look = context.look;
    final colors = look.colors;
    // A small comic box: ink outline and a hard shadow, the live value on
    // the accent (yellow in Pow), the others on the panel colour.
    final fill = highlighted ? colors.accent : colors.surface;
    final foreground = highlighted ? colors.onAccent : colors.ink;
    final labelColor = highlighted ? colors.onAccent : colors.inkSoft;
    final style = (look.kit as DefaultKit)
        .boxStyle(
          look,
          LookBoxRequest(
            radius: look.radiusSmall,
            boxed: true,
            depthScale: 0.6,
          ),
        )
        .copyWith(fill: fill);

    return Semantics(
      // Combined into one label so a screen reader announces "Score, 1200"
      // rather than two disconnected fragments.
      label: '$label, $value',
      excludeSemantics: true,
      child: LookBox(
        style: style,
        padding: EdgeInsets.symmetric(
          horizontal: compact ? Insets.sm : Insets.md,
          vertical: compact ? Insets.xs / 2 : Insets.xs,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (icon != null) ...[
                  Icon(icon, size: 12, color: labelColor),
                  const SizedBox(width: Insets.xs),
                ],
                Text(
                  context.capitals(label),
                  style: look.text.label(
                    compact ? 10 : 11,
                    color: labelColor,
                    letterSpacing: context.letterSpacing(0.6),
                  ),
                ),
              ],
            ),
            Text(
              value,
              style: AppTypography.numeric(
                size: compact ? 16 : 21,
                color: foreground,
                weight: FontWeight.w900,
                // Nunito has no letters for the unit in "45 s" in many
                // scripts: they come from the language's own face.
              ).copyWith(fontFamilyFallback: [?look.text.body(1).fontFamily]),
            ),
          ],
        ),
      ),
    );
  }
}

/// A horizontal run of [ScorePill]s that stays on screen at narrow widths.
///
/// Scrolls horizontally rather than overflowing — the plan's baseline requires
/// no clipping at 320px, and three or more pills will not otherwise fit.
class ScoreBar extends StatelessWidget {
  final List<Widget> pills;
  final EdgeInsetsGeometry padding;

  const ScoreBar({
    super.key,
    required this.pills,
    this.padding = const EdgeInsets.symmetric(
      horizontal: Insets.lg,
      vertical: Insets.md,
    ),
  });

  /// Above this many pills, the row switches to compact styling so it fits a
  /// phone width. Four full-size pills clip on a 390pt screen, and a
  /// half-visible pill reads as broken even though the row can be scrolled.
  static const int _compactThreshold = 3;

  @override
  Widget build(BuildContext context) {
    final compact = pills.length > _compactThreshold;
    final resolved = [
      for (final pill in pills)
        if (compact && pill is ScorePill) pill.asCompact() else pill,
    ];

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: padding,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          for (var i = 0; i < resolved.length; i++) ...[
            if (i > 0) SizedBox(width: compact ? Insets.sm : Insets.md),
            resolved[i],
          ],
        ],
      ),
    );
  }
}
