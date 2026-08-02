import 'package:flutter/material.dart';

import '../tokens.dart';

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

/// Bottom sheet describing how to play the current game.
class HowToPlaySheet extends StatelessWidget {
  final String title;
  final GameRules rules;

  const HowToPlaySheet({
    super.key,
    required this.title,
    required this.rules,
  });

  /// Presents the sheet. Returns when it is dismissed.
  static Future<void> show(
    BuildContext context, {
    required String title,
    required GameRules rules,
  }) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => HowToPlaySheet(title: title, rules: rules),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SafeArea(
      child: ConstrainedBox(
        // Never taller than 80% of the screen; content scrolls inside.
        constraints: BoxConstraints(
          maxHeight: MediaQuery.sizeOf(context).height * 0.8,
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(
            Insets.xl,
            0,
            Insets.xl,
            Insets.xl,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(title, style: theme.textTheme.headlineSmall),
              const SizedBox(height: Insets.lg),
              _Section(
                icon: Icons.flag_outlined,
                heading: 'Objective',
                child: Text(
                  rules.objective,
                  style: theme.textTheme.bodyLarge,
                ),
              ),
              if (rules.rules.isNotEmpty) ...[
                const SizedBox(height: Insets.xl),
                _Section(
                  icon: Icons.rule,
                  heading: 'How to play',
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
                const SizedBox(height: Insets.xl),
                _Section(
                  icon: Icons.lightbulb_outline,
                  heading: 'Tips',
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
    );
  }
}

class _Section extends StatelessWidget {
  final IconData icon;
  final String heading;
  final Widget child;

  const _Section({
    required this.icon,
    required this.heading,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, size: 16, color: theme.colorScheme.primary),
            const SizedBox(width: Insets.sm),
            Text(
              heading.toUpperCase(),
              style: theme.textTheme.labelSmall?.copyWith(
                color: theme.colorScheme.primary,
              ),
            ),
          ],
        ),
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
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: Insets.sm),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 20,
            child: Text(
              marker,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.primary,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          Expanded(child: Text(text, style: theme.textTheme.bodyMedium)),
        ],
      ),
    );
  }
}
