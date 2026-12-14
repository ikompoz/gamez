import 'package:flutter/material.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:provider/provider.dart';

import '../app/look_page.dart';
import '../app/looks/app_look.dart';
import '../app/looks/kit/look_kit.dart';
import '../app/looks/look_theme.dart';
import '../app/theme/theme_notifier.dart';
import '../core/feedback/feedback.dart';
import '../core/feel/game_feel.dart';
import '../core/feel/motion_widgets.dart';
import 'feedback_screen.dart';

String _paletteName(String id) => switch (id) {
  'pow' => 'Pow',
  'jungle' => 'Jungle',
  'popart' => 'Pop art',
  _ => id,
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
    final theme = context.watch<ThemeNotifier>();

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
      title: 'Settings',
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
        children: [
          section('Look & feel', [
            label('Colors'),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final palette in theme.spec.palettes)
                  LookChip(
                    label: _paletteName(palette.id),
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
            label('Theme'),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final (mode, name, icon) in const [
                  (ThemeMode.light, 'Light', Icons.light_mode_rounded),
                  (ThemeMode.dark, 'Dark', Icons.dark_mode_rounded),
                  (ThemeMode.system, 'System', Icons.brightness_auto_rounded),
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
            label('Text size'),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final (size, name) in const [
                  (LookTextSize.standard, 'Standard'),
                  (LookTextSize.large, 'Large'),
                  (LookTextSize.larger, 'Larger'),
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
          ]),
          section('Sound & vibration', [
            toggle(
              'Sounds',
              'Comic sound effects on moves, wins and mistakes.',
              Icons.volume_up_rounded,
              _sound,
              (on) {
                setState(() => _sound = on);
                GameFeel.setSound(on);
                if (on) GameFeel.tick();
              },
            ),
            toggle(
              'Vibration',
              'A light buzz on moves, wins and mistakes.',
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
              'Motion',
              subtitle: reduceMotion(context)
                  ? 'Animations are off, following your device\'s '
                        'reduce-motion setting.'
                  : 'Games animate. Turn on reduce motion in your device '
                        'settings to switch animations off.',
            ),
          ]),
          section('Support & info', [
            for (final (kind, icon, subtitle) in const [
              (
                FeedbackKind.problem,
                Icons.bug_report_outlined,
                'Something broken, wrong or confusing',
              ),
              (
                FeedbackKind.idea,
                Icons.lightbulb_outline_rounded,
                'An idea that would make Gamez more fun',
              ),
              (
                FeedbackKind.other,
                Icons.chat_bubble_outline_rounded,
                'Anything else you\'d like us to know',
              ),
            ])
              row(
                icon,
                kind.title,
                subtitle: subtitle,
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => FeedbackScreen(kind: kind),
                  ),
                ),
              ),
            row(
              Icons.info_outline_rounded,
              'About',
              onTap: () => _about(context),
            ),
            row(
              Icons.description_outlined,
              'Licenses',
              onTap: () =>
                  showLicensePage(context: context, applicationName: 'Gamez'),
            ),
          ]),
        ],
      ),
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
    showAboutDialog(
      context: context,
      applicationName: 'Gamez',
      applicationVersion: version,
      children: const [Text('100 logic games, drawn as a comic book.')],
    );
  }
}
