// Copyright (c) 2026 Samvel Poghosyan. All rights reserved.
//
// This software and its source code are proprietary and confidential.
// Unauthorized copying, distribution, modification, or use of this software,
// in whole or in part, is strictly prohibited without prior written permission
// from the copyright holder.
import 'package:flutter/material.dart';
import 'package:gamez/app/looks/kit/look_kit.dart';
import 'package:gamez/app/looks/look_theme.dart';

/// A screen drawn in the look: the page behind, a transparent app bar with
/// a back control, and the body in a safe area.
class LookPage extends StatelessWidget {
  const LookPage({
    super.key,
    required this.body,
    this.title,
    this.actions = const [],
    this.showBack = true,
    this.onBack,
  });

  final Widget body;
  final String? title;
  final List<Widget> actions;
  final bool showBack;

  /// Replaces popping the route.
  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context) {
    final look = context.look;
    final title = this.title;
    return Scaffold(
      backgroundColor: look.colors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        automaticallyImplyLeading: false,
        titleSpacing: showBack ? 0 : 16,
        leading: showBack
            ? Padding(
                padding: const EdgeInsetsDirectional.only(start: 8),
                child: Center(
                  child: LookIconButton(
                    icon: Directionality.of(context) == TextDirection.rtl
                        ? Icons.arrow_forward_rounded
                        : Icons.arrow_back_rounded,
                    tooltip: MaterialLocalizations.of(
                      context,
                    ).backButtonTooltip,
                    onTap: onBack ?? () => Navigator.of(context).maybePop(),
                  ),
                ),
              )
            : null,
        title: title == null ? null : LookHeading(title),
        actions: [...actions, const SizedBox(width: 8)],
      ),
      extendBodyBehindAppBar: false,
      body: LookBackground(child: SafeArea(top: false, child: body)),
    );
  }
}
