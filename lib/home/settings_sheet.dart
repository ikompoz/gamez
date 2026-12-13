import 'package:flutter/material.dart';

import '../core/design/design.dart';
import '../core/feedback/feedback.dart';
import 'feedback_screen.dart';

/// App settings: vibration, and a note on motion.
class SettingsSheet extends StatefulWidget {
  const SettingsSheet({super.key});

  static Future<void> show(BuildContext context) => showModalBottomSheet<void>(
    context: context,
    showDragHandle: true,
    // Taller than a sheet's default height on a phone, so it scrolls.
    isScrollControlled: true,
    builder: (_) => const SettingsSheet(),
  );

  @override
  State<SettingsSheet> createState() => _SettingsSheetState();
}

class _SettingsSheetState extends State<SettingsSheet> {
  bool _haptics = GameFeel.hapticsEnabled;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SafeArea(
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            Insets.lg,
            0,
            Insets.lg,
            Insets.lg,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Settings', style: theme.textTheme.titleLarge),
              const SizedBox(height: Insets.sm),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Vibration'),
                subtitle: const Text(
                  'A light buzz on moves, wins and mistakes.',
                ),
                value: _haptics,
                onChanged: (on) {
                  setState(() => _haptics = on);
                  GameFeel.setHaptics(on);
                  if (on) GameFeel.tick();
                },
              ),
              const Divider(),
              for (final (kind, icon, subtitle) in const [
                (
                  FeedbackKind.problem,
                  Icons.bug_report_outlined,
                  'Something broken, wrong or confusing',
                ),
                (
                  FeedbackKind.idea,
                  Icons.lightbulb_outline,
                  'An idea that would make Gamez more fun',
                ),
                (
                  FeedbackKind.other,
                  Icons.chat_bubble_outline,
                  'Anything else you\'d like us to know',
                ),
              ])
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: Icon(icon),
                  title: Text(kind.title),
                  subtitle: Text(subtitle),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () {
                    final navigator = Navigator.of(context);
                    navigator.pop();
                    navigator.push(
                      MaterialPageRoute<void>(
                        builder: (_) => FeedbackScreen(kind: kind),
                      ),
                    );
                  },
                ),
              const Divider(),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.animation),
                title: const Text('Motion'),
                subtitle: Text(
                  reduceMotion(context)
                      ? 'Animations are off, following your device\'s '
                            'reduce-motion setting.'
                      : 'Games animate. Turn on reduce motion in your device '
                            'settings to switch animations off.',
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
