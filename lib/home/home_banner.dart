// Copyright (c) 2026 Samvel Poghosyan. All rights reserved.
//
// This software and its source code are proprietary and confidential.
// Unauthorized copying, distribution, modification, or use of this software,
// in whole or in part, is strictly prohibited without prior written permission
// from the copyright holder.
import 'dart:async';

import 'package:flutter/material.dart';

import '../app/looks/look_theme.dart';
import '../services/ads.dart';

/// The ad at the bottom of Home. Takes no room until an ad has loaded, which
/// is never while ads are off.
class HomeBanner extends StatefulWidget {
  const HomeBanner({super.key});

  @override
  State<HomeBanner> createState() => _HomeBannerState();
}

class _HomeBannerState extends State<HomeBanner> {
  final Ads _ads = Ads.instance;
  AdsBanner? _banner;
  bool _loading = false;

  @override
  void initState() {
    super.initState();
    _ads.ready.addListener(_load);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Called again when the player comes back to Home: a banner that could
    // not load (offline, no ad to show) gets another try.
    if (ModalRoute.of(context)?.isCurrent ?? true) unawaited(_load());
  }

  @override
  void dispose() {
    _ads.ready.removeListener(_load);
    _banner?.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    if (_banner != null || _loading) return;
    _loading = true;
    final banner = await _ads.loadHomeBanner();
    _loading = false;
    if (banner == null) return;
    if (!mounted) return banner.dispose();
    setState(() => _banner = banner);
  }

  @override
  Widget build(BuildContext context) {
    final banner = _banner;
    if (banner == null) return const SizedBox.shrink();
    final look = context.look;
    // The line and the space keep the ad apart from the games, so that
    // nobody taps it by mistake.
    return DecoratedBox(
      decoration: BoxDecoration(
        color: look.colors.background,
        border: Border(
          top: BorderSide(
            color: look.colors.outline,
            width: look.shape.borderWidth,
          ),
        ),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Center(
            heightFactor: 1,
            child: SizedBox.fromSize(size: banner.size, child: banner.view),
          ),
        ),
      ),
    );
  }
}
