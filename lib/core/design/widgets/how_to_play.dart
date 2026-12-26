import 'package:flutter/material.dart';

import '../../../app/looks/kit/look_kit.dart';
import '../../../app/looks/look_theme.dart';
import '../tokens.dart';
import '../../../l10n/l10n.dart';

/// Rules content for a game, shown in the how-to-play sheet.
///
/// Only 20 of 100 games explained themselves before this existed; puzzles like
/// Mochikoro or Shakashaka are unlearnable without it.
class GameRules {
  /// One-sentence statement of the win condition.
  final String objective;

  /// Ordered rule statements.
  final List<String> rules;

  /// Optional strategy hints shown under a separate heading.
  final List<String> tips;

  const GameRules({
    required this.objective,
    this.rules = const [],
    this.tips = const [],
  });
}

/// How to play the current game: a comic panel sliding up from the bottom,
/// the mascot thinking beside the title, the rules in numbered steps.
class HowToPlaySheet extends StatelessWidget {
  final String title;
  final GameRules rules;

  const HowToPlaySheet({super.key, required this.title, required this.rules});

  /// Presents the sheet. Returns when it is dismissed.
  static Future<void> show(
    BuildContext context, {
    required String title,
    required GameRules rules,
  }) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      // The panel draws its own edges.
      backgroundColor: Colors.transparent,
      elevation: 0,
      builder: (_) => HowToPlaySheet(title: title, rules: rules),
    );
  }

  @override
  Widget build(BuildContext context) {
    final look = context.look;

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(Insets.md, 0, Insets.md, Insets.md),
        child: LookSurface(
          role: LookSurfaceRole.sheet,
          padding: EdgeInsets.zero,
          child: ConstrainedBox(
            // Never taller than 80% of the screen; content scrolls inside.
            constraints: BoxConstraints(
              maxHeight: MediaQuery.sizeOf(context).height * 0.8,
            ),
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(
                Insets.lg,
                Insets.md,
                Insets.lg,
                Insets.xl,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    children: [
                      const ExcludeSemantics(
                        child: LookMascot(
                          mood: LookMascotMood.thinking,
                          size: 56,
                        ),
                      ),
                      const SizedBox(width: Insets.sm),
                      Expanded(child: LookHeading(title, maxLines: 2)),
                    ],
                  ),
                  const SizedBox(height: Insets.md),
                  _Section(
                    heading: context.l10n.howToPlayObjective,
                    child: Text(rules.objective, style: look.text.body(16)),
                  ),
                  if (rules.rules.isNotEmpty) ...[
                    const SizedBox(height: Insets.lg),
                    _Section(
                      heading: context.l10n.gameHowToPlay,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          for (var i = 0; i < rules.rules.length; i++)
                            _Bullet(marker: '${i + 1}', text: rules.rules[i]),
                        ],
                      ),
                    ),
                  ],
                  if (rules.tips.isNotEmpty) ...[
                    const SizedBox(height: Insets.lg),
                    _Section(
                      heading: context.l10n.howToPlayTips,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          for (final tip in rules.tips)
                            _Bullet(marker: '•', text: tip),
                        ],
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Section extends StatelessWidget {
  final String heading;
  final Widget child;

  const _Section({required this.heading, required this.child});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        LookHeading(context.capitals(heading), level: LookHeadingLevel.section),
        const SizedBox(height: Insets.sm),
        child,
      ],
    );
  }
}

class _Bullet extends StatelessWidget {
  final String marker;
  final String text;

  const _Bullet({required this.marker, required this.text});

  @override
  Widget build(BuildContext context) {
    final look = context.look;
    final colors = look.colors;
    return Padding(
      padding: const EdgeInsets.only(bottom: Insets.sm),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 22,
            height: 22,
            margin: const EdgeInsetsDirectional.only(end: Insets.sm, top: 1),
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: colors.accent,
              shape: BoxShape.circle,
              border: Border.all(
                color: colors.outline,
                width: look.shape.borderWidth * 0.6,
              ),
            ),
            child: Text(
              marker,
              style: look.text.label(12, color: colors.onAccent),
            ),
          ),
          Expanded(child: Text(text, style: look.text.body(15))),
        ],
      ),
    );
  }
}
