import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';

import '../app/looks/kit/default_kit.dart';
import '../app/looks/look_theme.dart';
import '../core/feel/game_feel.dart';
import '../core/game_registry.dart';
import '../l10n/game_texts.dart';
import '../l10n/l10n.dart';
import '../services/analytics.dart';

/// A game on Home: its comic icon fills the card, its name sits in a caption
/// strip under it. The card is a box of the look (in Comic Chaos an ink
/// outline and a hard shadow) and sinks in when pressed.
class GameCard extends StatelessWidget {
  final GameMeta game;

  const GameCard({super.key, required this.game});

  /// Height of the caption strip for the given text scaler.
  static double captionHeight(TextScaler scaler) => scaler.scale(18) * 1.2 + 14;

  void _open(BuildContext context) {
    GameFeel.tap();
    Analytics.instance.gameOpened(game.slug);
    Navigator.of(
      context,
    ).push(MaterialPageRoute<void>(builder: (_) => game.builder()));
  }

  @override
  Widget build(BuildContext context) {
    final look = context.look;
    final colors = look.colors;
    final name = game.localName(context.l10n);
    final kit = look.kit as DefaultKit;
    final style = kit.boxStyle(
      look,
      LookBoxRequest(radius: look.radiusLarge, boxed: true),
    );
    final line = look.shape.borderWidth;
    final inner = BorderRadius.circular(
      (look.shape.radiusLarge - line).clamp(0, double.infinity).toDouble(),
    );

    return LookPressRegion(
      onTap: () => _open(context),
      button: true,
      semanticLabel: name,
      pressedScale: look.motion.pressScale,
      duration: look.motion.fast,
      curve: look.motion.enter,
      builder: (context, pressed) => LookBox(
        style: style,
        pressed: pressed,
        duration: look.motion.fast,
        curve: look.motion.enter,
        child: ClipRRect(
          borderRadius: inner,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: LayoutBuilder(
                  builder: (context, box) => Image.asset(
                    game.iconAsset,
                    fit: BoxFit.cover,
                    cacheWidth:
                        (box.maxWidth * MediaQuery.devicePixelRatioOf(context))
                            .round(),
                    excludeFromSemantics: true,
                    errorBuilder: (_, _, _) => ColoredBox(
                      color: game.color,
                      child: Center(
                        child: Icon(game.icon, size: 40, color: colors.ink),
                      ),
                    ),
                  ),
                ),
              ),
              DecoratedBox(
                decoration: BoxDecoration(
                  color: colors.surfaceVariant,
                  border: Border(
                    top: BorderSide(color: colors.outline, width: line),
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 6,
                  ),
                  // A long name in some languages shrinks before it is cut.
                  child: AutoSizeText(
                    name,
                    // Measured as it is drawn: Malayalam joins its letters differently
                    // when the language is known.
                    locale: Localizations.maybeLocaleOf(context),
                    maxLines: 1,
                    minFontSize: 11,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.center,
                    style: look.text.display(
                      18,
                      color: colors.ink,
                      height: 1.2,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
