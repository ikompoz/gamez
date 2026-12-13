import 'package:flutter/material.dart';

import '../core/design/design.dart';

/// App settings: vibration, and a note on motion.
class SettingsSheet extends StatefulWidget {
  const SettingsSheet({super.key});

  static Future<void> show(BuildContext context) => showModalBottomSheet<void>(
    context: context,
    showDragHandle: true,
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
      child: Padding(
        padding: const EdgeInsets.fromLTRB(Insets.lg, 0, Insets.lg, Insets.lg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Settings', style: theme.textTheme.titleLarge),
            const SizedBox(height: Insets.sm),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Vibration'),
              subtitle: const Text('A light buzz on moves, wins and mistakes.'),
              value: _haptics,
              onChanged: (on) {
                setState(() => _haptics = on);
                GameFeel.setHaptics(on);
                if (on) GameFeel.tick();
              },
            ),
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
    );
  }
}
