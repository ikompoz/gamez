import 'package:flutter/material.dart';

import '../../../app/looks/kit/look_kit.dart';
import '../../../app/looks/look_theme.dart';
import '../../feel/celebration.dart';
import '../../feel/game_feel.dart';
import '../../feel/motion_widgets.dart';
import '../../../l10n/l10n.dart';
import '../tokens.dart';
import 'how_to_play.dart';
import 'win_banner.dart';

/// The standard shell for every game screen.
///
/// Provides the app bar, the how-to-play affordance, the restart action, and
/// correct safe-area handling in one place, so a game file contains only its
/// own board and controls.
class GameScaffold extends StatelessWidget {
  /// Game name, shown as the title.
  final String title;

  /// Rules for the how-to-play sheet. When null, no help button is shown.
  final GameRules? rules;

  /// Invoked by the restart action. When null, no restart button is shown.
  final VoidCallback? onRestart;

  /// Confirm before restarting. Use when a restart would discard real progress.
  final bool confirmRestart;

  /// Extra app bar actions, placed before help and restart.
  final List<Widget> actions;

  /// Status row (score pills) pinned directly beneath the app bar.
  final Widget? statusBar;

  /// Main content — typically a [GameBoard].
  final Widget body;

  /// Controls pinned below the body, outside the scrolling area.
  final Widget? footer;

  /// Shown above the footer when a round ends — typically a `WinBanner`.
  final Widget? banner;

  const GameScaffold({
    super.key,
    required this.title,
    required this.body,
    this.rules,
    this.onRestart,
    this.confirmRestart = false,
    this.actions = const [],
    this.statusBar,
    this.footer,
    this.banner,
  });

  bool get _won =>
      banner is WinBanner && (banner! as WinBanner).outcome == GameOutcome.won;

  Future<void> _handleRestart(BuildContext context) async {
    if (!confirmRestart) {
      onRestart!();
      return;
    }
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(ctx.l10n.gameRestartTitle),
        content: Text(ctx.l10n.gameRestartBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(ctx.l10n.commonCancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: Text(ctx.l10n.commonNewGame),
          ),
        ],
      ),
    );
    if (confirmed ?? false) {
      onRestart!();
    }
  }

  @override
  Widget build(BuildContext context) {
    final look = context.look;
    final canPop = ModalRoute.of(context)?.impliesAppBarDismissal ?? false;
    return Scaffold(
      backgroundColor: look.colors.background,
      appBar: AppBar(
        // The comic page shows through: the bar is lettering and ink buttons.
        backgroundColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        automaticallyImplyLeading: false,
        leadingWidth: canPop ? 52 : 0,
        titleSpacing: canPop ? 0 : Insets.lg,
        leading: canPop
            ? Padding(
                padding: const EdgeInsetsDirectional.only(start: 8),
                child: Center(
                  child: LookIconButton(
                    icon: Directionality.of(context) == TextDirection.rtl
                        ? Icons.arrow_forward_rounded
                        : Icons.arrow_back_rounded,
                    size: 40,
                    tooltip: MaterialLocalizations.of(
                      context,
                    ).backButtonTooltip,
                    onTap: () => Navigator.of(context).maybePop(),
                  ),
                ),
              )
            : null,
        title: LookHeading(title),
        actionsIconTheme: IconThemeData(color: look.colors.ink),
        actions: [
          ...actions,
          if (rules != null)
            LookIconButton(
              icon: Icons.help_outline,
              size: 40,
              tooltip: context.l10n.gameHowToPlay,
              onTap: () =>
                  HowToPlaySheet.show(context, title: title, rules: rules!),
            ),
          if (onRestart != null)
            LookIconButton(
              icon: Icons.refresh,
              size: 40,
              tooltip: context.l10n.gameNewGameTooltip,
              onTap: () => _handleRestart(context),
            ),
          const SizedBox(width: 6),
        ],
      ),
      body: LookBackground(
        child: SafeArea(
          top: false,
          child: Stack(
            children: [
              Column(
                children: [
                  ?statusBar,
                  // The board takes the remaining height; status and footer stay
                  // visible, which is what keeps content from being clipped. It
                  // shakes when the game reports a mistake. A board is a map,
                  // not a line of text: it is laid out left to right in every
                  // language, so a right-to-left one does not mirror it
                  // against its swipes, coordinates and rules. The footer holds
                  // the board's controls (arrows, keyboards), so it is laid
                  // out the same way.
                  Expanded(
                    child: Shake(
                      listenable: GameFeel.errors,
                      child: Directionality(
                        textDirection: TextDirection.ltr,
                        child: body,
                      ),
                    ),
                  ),
                  ?banner,
                  if (footer != null)
                    Padding(
                      padding: const EdgeInsets.fromLTRB(
                        Insets.lg,
                        0,
                        Insets.lg,
                        Insets.lg,
                      ),
                      child: Directionality(
                        textDirection: TextDirection.ltr,
                        child: footer!,
                      ),
                    ),
                ],
              ),
              // A win sets off confetti over the whole screen, once.
              if (_won) const Positioned.fill(child: Celebration()),
            ],
          ),
        ),
      ),
    );
  }
}
