import 'package:flutter/material.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:provider/provider.dart';

import '../app/locale_controller.dart';
import '../app/look_page.dart';
import '../app/looks/app_look.dart';
import '../app/looks/kit/look_kit.dart';
import '../app/looks/look_theme.dart';
import '../app/theme/theme_notifier.dart';
import '../core/feedback/feedback.dart';
import '../core/feel/game_feel.dart';
import '../core/feel/motion_widgets.dart';
import '../l10n/l10n.dart';
import '../services/store_review.dart';
import 'feedback_screen.dart';

String _paletteName(AppLocalizations l, String id) => switch (id) {
  'pow' => l.paletteNamePow,
  'jungle' => l.paletteNameJungle,
  'popart' => l.paletteNamePopArt,
  _ => id,
};

/// What each kind of message is for, under its title.
String _feedbackSubtitle(AppLocalizations l, FeedbackKind kind) =>
    switch (kind) {
      FeedbackKind.problem => l.feedbackProblemSubtitle,
      FeedbackKind.idea => l.feedbackIdeaSubtitle,
      FeedbackKind.other => l.feedbackOtherSubtitle,
    };

/// Settings, in Thinkletz's layout: look and feel, sound and vibration,
/// support and info.
class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _sound = GameFeel.soundEnabled;
  bool _haptics = GameFeel.hapticsEnabled;

  @override
  Widget build(BuildContext context) {
    final look = context.look;
    final l = context.l10n;
    final theme = context.watch<ThemeNotifier>();
    final locale = context.watch<LocaleController>();

    Widget section(String title, List<Widget> children) => Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsetsDirectional.only(start: 4, bottom: 8),
            child: LookHeading(title, level: LookHeadingLevel.section),
          ),
          LookSurface(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: children,
            ),
          ),
        ],
      ),
    );

    Widget label(String text) => Padding(
      padding: const EdgeInsets.only(top: 4, bottom: 8),
      child: Text(text, style: look.text.label(14, color: look.colors.inkSoft)),
    );

    Widget toggle(
      String text,
      String subtitle,
      IconData icon,
      bool value,
      ValueChanged<bool> onChanged,
    ) => Material(
      type: MaterialType.transparency,
      child: SwitchListTile.adaptive(
        contentPadding: EdgeInsets.zero,
        secondary: Icon(icon, color: look.colors.ink),
        title: Text(text, style: look.text.body(16)),
        subtitle: Text(
          subtitle,
          style: look.text.body(13, color: look.colors.inkSoft),
        ),
        value: value,
        onChanged: onChanged,
      ),
    );

    Widget row(
      IconData icon,
      String title, {
      String? subtitle,
      VoidCallback? onTap,
    }) => Material(
      type: MaterialType.transparency,
      child: ListTile(
        contentPadding: EdgeInsets.zero,
        leading: Icon(icon, color: look.colors.ink),
        title: Text(title, style: look.text.body(16)),
        subtitle: subtitle == null
            ? null
            : Text(
                subtitle,
                style: look.text.body(13, color: look.colors.inkSoft),
              ),
        trailing: onTap == null
            ? null
            : Icon(Icons.chevron_right_rounded, color: look.colors.inkSoft),
        onTap: onTap,
      ),
    );

    return LookPage(
      title: l.settingsTitle,
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
        children: [
          section(l.settingsSectionLook, [
            label(l.settingsColors),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final palette in theme.spec.palettes)
                  LookChip(
                    label: _paletteName(l, palette.id),
                    selected: theme.palette.id == palette.id,
                    leading: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        for (final c in palette.chips)
                          Container(
                            width: 12,
                            height: 12,
                            margin: const EdgeInsetsDirectional.only(end: 2),
                            decoration: BoxDecoration(
                              color: c,
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: look.colors.outline,
                                width: 1,
                              ),
                            ),
                          ),
                      ],
                    ),
                    onTap: () {
                      GameFeel.tick();
                      theme.setPalette(palette.id);
                    },
                  ),
              ],
            ),
            const SizedBox(height: 12),
            label(l.settingsTheme),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final (mode, name, icon) in [
                  (
                    ThemeMode.light,
                    l.settingsThemeLight,
                    Icons.light_mode_rounded,
                  ),
                  (
                    ThemeMode.dark,
                    l.settingsThemeDark,
                    Icons.dark_mode_rounded,
                  ),
                  (
                    ThemeMode.system,
                    l.settingsThemeSystem,
                    Icons.brightness_auto_rounded,
                  ),
                ])
                  LookChip(
                    label: name,
                    icon: icon,
                    selected: theme.themeMode == mode,
                    onTap: () {
                      GameFeel.tick();
                      theme.setThemeMode(mode);
                    },
                  ),
              ],
            ),
            const SizedBox(height: 12),
            label(l.settingsTextSize),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final (size, name) in [
                  (LookTextSize.standard, l.settingsTextSizeStandard),
                  (LookTextSize.large, l.settingsTextSizeLarge),
                  (LookTextSize.larger, l.settingsTextSizeLarger),
                ])
                  LookChip(
                    label: name,
                    selected: theme.textSize == size,
                    onTap: () {
                      GameFeel.tick();
                      theme.setTextSize(size);
                    },
                  ),
              ],
            ),
            const SizedBox(height: 4),
            row(
              Icons.translate_rounded,
              l.settingsLanguage,
              subtitle: locale.code.isEmpty
                  ? l.settingsLanguageDevice
                  : kLocaleNativeNames[locale.code] ?? locale.code,
              onTap: () => _pickLanguage(context),
            ),
          ]),
          section(l.settingsSectionSound, [
            toggle(
              l.settingsSounds,
              l.settingsSoundsSubtitle,
              Icons.volume_up_rounded,
              _sound,
              (on) {
                setState(() => _sound = on);
                GameFeel.setSound(on);
                if (on) GameFeel.tick();
              },
            ),
            toggle(
              l.settingsVibration,
              l.settingsVibrationSubtitle,
              Icons.vibration_rounded,
              _haptics,
              (on) {
                setState(() => _haptics = on);
                GameFeel.setHaptics(on);
                if (on) GameFeel.tick();
              },
            ),
            row(
              Icons.animation_rounded,
              l.settingsMotion,
              subtitle: reduceMotion(context)
                  ? l.settingsMotionOff
                  : l.settingsMotionOn,
            ),
          ]),
          section(l.settingsSectionSupport, [
            row(
              Icons.star_outline_rounded,
              l.settingsRate,
              subtitle: l.settingsRateSubtitle,
              onTap: () => _rate(context),
            ),
            for (final (kind, icon) in const [
              (FeedbackKind.problem, Icons.bug_report_outlined),
              (FeedbackKind.idea, Icons.lightbulb_outline_rounded),
              (FeedbackKind.other, Icons.chat_bubble_outline_rounded),
            ])
              row(
                icon,
                feedbackTitle(l, kind),
                subtitle: _feedbackSubtitle(l, kind),
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => FeedbackScreen(kind: kind),
                  ),
                ),
              ),
            row(
              Icons.info_outline_rounded,
              l.settingsAbout,
              onTap: () => _about(context),
            ),
            row(
              Icons.description_outlined,
              l.settingsLicenses,
              onTap: () => showLicensePage(
                context: context,
                applicationName: l.appTitle,
              ),
            ),
          ]),
        ],
      ),
    );
  }

  /// Opens the store's review page, or says that it could not.
  Future<void> _rate(BuildContext context) async {
    final opened = await StoreReview.instance.openStorePage();
    if (opened || !context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(context.l10n.settingsRateCouldNotOpen)),
    );
  }

  Future<void> _about(BuildContext context) async {
    var version = '';
    try {
      final info = await PackageInfo.fromPlatform().timeout(
        const Duration(seconds: 2),
      );
      version = info.version;
    } catch (_) {
      // The dialog still opens without a version.
    }
    if (!context.mounted) return;
    final l = context.l10n;
    showAboutDialog(
      context: context,
      applicationName: l.appTitle,
      applicationVersion: version,
      children: [Text(l.settingsAboutBlurb)],
    );
  }

  /// The language sheet: the device's language, then every one the app has,
  /// each in its own language.
  Future<void> _pickLanguage(BuildContext context) {
    GameFeel.tick();
    final controller = context.read<LocaleController>();
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        final look = context.look;
        final options = <(String, String)>[
          ('', context.l10n.settingsLanguageDevice),
          for (final e in kLocaleNativeNames.entries) (e.key, e.value),
        ];
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(12, 60, 12, 12),
            child: LookSurface(
              role: LookSurfaceRole.sheet,
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: ListView(
                shrinkWrap: true,
                children: [
                  for (final (code, name) in options)
                    Material(
                      type: MaterialType.transparency,
                      child: ListTile(
                        title: Text(name, style: look.text.body(17)),
                        trailing: controller.code == code
                            ? LookMark(correct: true, size: 22)
                            : null,
                        onTap: () {
                          GameFeel.tick();
                          controller.set(code);
                          Navigator.of(context).pop();
                        },
                      ),
                    ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
