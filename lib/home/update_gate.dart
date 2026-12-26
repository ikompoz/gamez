// Copyright (c) 2026 Samvel Poghosyan. All rights reserved.
//
// This software and its source code are proprietary and confidential.
// Unauthorized copying, distribution, modification, or use of this software,
// in whole or in part, is strictly prohibited without prior written permission
// from the copyright holder.
import 'dart:async';

import 'package:flutter/material.dart';

import '../app/looks/kit/look_kit.dart';
import '../app/looks/look_theme.dart';
import '../l10n/l10n.dart';
import '../services/ads.dart';
import '../services/app_update.dart';
import '../services/store_review.dart';

/// Around Home: tells the player about a newer version ([AppUpdate]) when
/// Home comes to the front, at launch and after each game. Never over a game.
/// Then it lets the ads start, which are off unless Remote Config turns them
/// on ([Ads]).
class UpdateGate extends StatefulWidget {
  const UpdateGate({super.key, required this.child});

  final Widget child;

  @override
  State<UpdateGate> createState() => _UpdateGateState();
}

class _UpdateGateState extends State<UpdateGate> {
  bool _inFront = false;

  bool get _isCurrent => ModalRoute.of(context)?.isCurrent ?? true;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Called again whenever a route covers Home or uncovers it.
    final inFront = _isCurrent;
    if (inFront && !_inFront) unawaited(_check());
    _inFront = inFront;
  }

  Future<void> _check() async {
    final action = await AppUpdate.instance.pending();
    if (!mounted || !_isCurrent) return;
    switch (action) {
      case UpdateAction.none:
        break;
      case UpdateAction.prompt:
        AppUpdate.instance.prompted();
        await showDialog<void>(
          context: context,
          builder: (_) => _UpdateDialog(onUpdate: () => _openStore(context)),
        );
      case UpdateAction.force:
        // Replaces every screen: the only way on is the store.
        await Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute<void>(builder: (_) => const UpdateRequiredScreen()),
          (_) => false,
        );
        return;
    }
    await Ads.instance.homeShown();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}

/// Opens the store page, or says that it could not.
Future<void> _openStore(BuildContext context) async {
  final opened = await StoreReview.instance.openStorePage();
  if (opened || !context.mounted) return;
  ScaffoldMessenger.of(
    context,
  ).showSnackBar(SnackBar(content: Text(context.l10n.storeCouldNotOpen)));
}

class _UpdateDialog extends StatelessWidget {
  const _UpdateDialog({required this.onUpdate});

  final VoidCallback onUpdate;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return AlertDialog(
      scrollable: true,
      title: Text(l.updateTitle),
      content: Text(l.updateBody),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l.updateLater),
        ),
        FilledButton(
          onPressed: () {
            Navigator.of(context).pop();
            onUpdate();
          },
          child: Text(l.updateNow),
        ),
      ],
    );
  }
}

/// This version is no longer supported: the store is the only way on.
class UpdateRequiredScreen extends StatelessWidget {
  const UpdateRequiredScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final look = context.look;
    final l = context.l10n;
    return Scaffold(
      backgroundColor: look.colors.background,
      body: LookBackground(
        child: SafeArea(
          // Scrolls on a small screen with large text, so the button can
          // always be reached.
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: LookSurface(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const LookMascot(size: 96),
                    const SizedBox(height: 16),
                    Text(
                      l.updateRequiredTitle,
                      textAlign: TextAlign.center,
                      style: look.text.display(24),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      l.updateRequiredBody,
                      textAlign: TextAlign.center,
                      style: look.text.body(16, color: look.colors.inkSoft),
                    ),
                    const SizedBox(height: 24),
                    LookButton(
                      label: l.updateNow,
                      icon: Icons.storefront_rounded,
                      onTap: () => _openStore(context),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
