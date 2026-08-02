import 'package:flutter/material.dart';

import '../tokens.dart';

/// How a finished round ended.
enum GameOutcome {
  /// Puzzle solved / target reached.
  won,

  /// Round ended without success (no moves left, out of guesses).
  lost,

  /// Finished, but framed neutrally — e.g. a draw.
  draw,
}

/// The end-of-round banner.
///
/// Replaces the ad-hoc `Container(color: Colors.green.shade200)` that games
/// previously each wrote themselves, and adds the "new record" state that most
/// games were missing despite persisting a best score.
class WinBanner extends StatelessWidget {
  final GameOutcome outcome;

  /// Headline, e.g. "Solved in 14 moves".
  final String message;

  /// Optional secondary line, e.g. "Previous best: 18".
  final String? detail;

  /// Shows record emphasis and a trophy.
  final bool isNewRecord;

  /// Primary action. When null, no button is shown.
  final VoidCallback? onPlayAgain;

  /// Label for the primary action.
  final String playAgainLabel;

  const WinBanner({
    super.key,
    required this.outcome,
    required this.message,
    this.detail,
    this.isNewRecord = false,
    this.onPlayAgain,
    this.playAgainLabel = 'New Game',
  });

  Color get _accent => switch (outcome) {
        GameOutcome.won => GameColors.success,
        GameOutcome.lost => GameColors.danger,
        GameOutcome.draw => GameColors.info,
      };

  IconData get _icon {
    if (isNewRecord) return Icons.emoji_events;
    return switch (outcome) {
      GameOutcome.won => Icons.check_circle,
      GameOutcome.lost => Icons.cancel,
      GameOutcome.draw => Icons.handshake,
    };
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final accent = isNewRecord ? GameColors.warning : _accent;

    return Semantics(
      liveRegion: true,
      container: true,
      child: Container(
        width: double.infinity,
        margin: const EdgeInsets.all(Insets.lg),
        padding: const EdgeInsets.all(Insets.lg),
        decoration: BoxDecoration(
          color: accent.withValues(alpha: 0.12),
          borderRadius: Corners.lgAll,
          border: Border.all(color: accent.withValues(alpha: 0.5)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(_icon, color: accent, size: 24),
                const SizedBox(width: Insets.sm),
                Flexible(
                  child: Text(
                    message,
                    textAlign: TextAlign.center,
                    style: theme.textTheme.titleMedium?.copyWith(color: accent),
                  ),
                ),
              ],
            ),
            if (isNewRecord) ...[
              const SizedBox(height: Insets.xs),
              Text(
                'New personal best!',
                style: theme.textTheme.labelSmall?.copyWith(
                  color: accent,
                  letterSpacing: 1.2,
                ),
              ),
            ],
            if (detail != null) ...[
              const SizedBox(height: Insets.xs),
              Text(
                detail!,
                textAlign: TextAlign.center,
                style: theme.textTheme.bodySmall,
              ),
            ],
            if (onPlayAgain != null) ...[
              const SizedBox(height: Insets.md),
              FilledButton.icon(
                onPressed: onPlayAgain,
                icon: const Icon(Icons.refresh, size: 18),
                label: Text(playAgainLabel),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
