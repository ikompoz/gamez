import 'dart:async';

import 'package:flutter/material.dart';

import '../../../app/looks/kit/comic/comic_burst.dart';
import '../../../app/looks/kit/look_kit.dart';
import '../../../app/looks/look_theme.dart';
import '../../feel/game_feel.dart';
import '../tokens.dart';
import '../../../l10n/l10n.dart';
import '../../../services/ads.dart';
import '../../../services/analytics.dart';
import '../../../services/store_review.dart';

/// How a finished round ended.
enum GameOutcome {
  /// Puzzle solved / target reached.
  won,

  /// Round ended without success (no moves left, out of guesses).
  lost,

  /// Finished, but framed neutrally — e.g. a draw.
  draw,
}

/// The end-of-round banner, as a comic panel: the mascot reacts (cheering,
/// sad or thinking, on a burst for a win), the verdict is lettered, a new
/// record gets its own label, and the action is a comic button. The win or
/// loss sound plays once when the banner appears, and a good round may ask
/// for a store review ([StoreReview]). A full-screen ad may follow when ads
/// are on ([Ads]).
class WinBanner extends StatefulWidget {
  final GameOutcome outcome;

  /// Headline, e.g. "Solved in 14 moves".
  final String message;

  /// Optional secondary line, e.g. "Previous best: 18".
  final String? detail;

  /// Shows record emphasis and a trophy.
  final bool isNewRecord;

  /// Primary action. When null, no button is shown.
  final VoidCallback? onPlayAgain;

  /// Label for the primary action; "New Game" in the player's language when
  /// null.
  final String? playAgainLabel;

  const WinBanner({
    super.key,
    required this.outcome,
    required this.message,
    this.detail,
    this.isNewRecord = false,
    this.onPlayAgain,
    this.playAgainLabel,
  });

  @override
  State<WinBanner> createState() => _WinBannerState();
}

class _WinBannerState extends State<WinBanner> {
  @override
  void initState() {
    super.initState();
    Analytics.instance.gameEnded(
      widget.outcome.name,
      newRecord: widget.isNewRecord,
    );
    unawaited(_afterRound());
    switch (widget.outcome) {
      case GameOutcome.won:
        GameFeel.win();
      case GameOutcome.lost:
        GameFeel.lose();
      case GameOutcome.draw:
        break;
    }
  }

  /// The store's review card or an ad, never both after the same round.
  Future<void> _afterRound() async {
    final asked = await StoreReview.instance.roundEnded(
      good: widget.outcome == GameOutcome.won || widget.isNewRecord,
      stillShowing: () => mounted,
    );
    await Ads.instance.roundEnded(
      reviewAsked: asked,
      // Not over a sheet or dialog the player has opened since.
      stillShowing: () =>
          mounted && (ModalRoute.of(context)?.isCurrent ?? true),
    );
  }

  Color get _accent => switch (widget.outcome) {
    GameOutcome.won => GameColors.success,
    GameOutcome.lost => GameColors.danger,
    GameOutcome.draw => GameColors.info,
  };

  IconData get _icon {
    if (widget.isNewRecord) return Icons.emoji_events;
    return switch (widget.outcome) {
      GameOutcome.won => Icons.check_circle,
      GameOutcome.lost => Icons.cancel,
      GameOutcome.draw => Icons.handshake,
    };
  }

  LookMascotMood get _mood => switch (widget.outcome) {
    GameOutcome.won => LookMascotMood.cheering,
    GameOutcome.lost => LookMascotMood.sad,
    GameOutcome.draw => LookMascotMood.thinking,
  };

  @override
  Widget build(BuildContext context) {
    final look = context.look;
    final colors = look.colors;
    final accent = widget.isNewRecord ? GameColors.warning : _accent;
    final won = widget.outcome == GameOutcome.won;
    const mascotSize = 58.0;
    final detail = widget.detail;
    final onPlayAgain = widget.onPlayAgain;

    final mascot = ExcludeSemantics(
      child: SizedBox(
        width: mascotSize + 14,
        height: mascotSize + 14,
        child: Stack(
          alignment: Alignment.center,
          children: [
            if (won)
              ComicBurst(
                size: mascotSize + 14,
                points: 12,
                inner: (mascotSize + 14) * 0.38,
                wobble: 1.5,
                fill: colors.accent,
                line: colors.outline,
                lineWidth: look.shape.borderWidth * 0.7,
              ),
            LookMascot(mood: _mood, size: mascotSize),
          ],
        ),
      ),
    );

    return Semantics(
      liveRegion: true,
      container: true,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          Insets.lg,
          Insets.sm,
          Insets.lg,
          Insets.md,
        ),
        child: LookSurface(
          role: LookSurfaceRole.raised,
          padding: const EdgeInsets.fromLTRB(
            Insets.sm,
            Insets.sm,
            Insets.md,
            Insets.md,
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              mascot,
              const SizedBox(width: Insets.sm),
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(_icon, color: accent, size: 22),
                        const SizedBox(width: Insets.xs + 2),
                        Flexible(
                          child: Text(
                            widget.message,
                            style: look.text.display(
                              21,
                              color: colors.ink,
                              height: 1.1,
                            ),
                          ),
                        ),
                      ],
                    ),
                    if (widget.isNewRecord) ...[
                      const SizedBox(height: Insets.xs + 2),
                      DecoratedBox(
                        decoration: BoxDecoration(
                          color: colors.accent,
                          borderRadius: look.radiusSmall,
                          border: Border.all(
                            color: colors.outline,
                            width: look.shape.borderWidth * 0.6,
                          ),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: Insets.sm,
                            vertical: 2,
                          ),
                          child: Text(
                            context.l10n.gameNewPersonalBest,
                            style: look.text.label(
                              12,
                              color: colors.onAccent,
                              letterSpacing: context.letterSpacing(0.6),
                            ),
                          ),
                        ),
                      ),
                    ],
                    if (detail != null) ...[
                      const SizedBox(height: Insets.xs),
                      Text(
                        detail,
                        style: look.text.body(13, color: colors.inkSoft),
                      ),
                    ],
                    if (onPlayAgain != null) ...[
                      const SizedBox(height: Insets.sm + 2),
                      LookButton(
                        label:
                            widget.playAgainLabel ?? context.l10n.commonNewGame,
                        icon: Icons.refresh,
                        size: LookButtonSize.small,
                        onTap: () {
                          GameFeel.tap();
                          onPlayAgain();
                        },
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
