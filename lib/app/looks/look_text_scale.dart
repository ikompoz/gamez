// Copyright (c) 2026 Samvel Poghosyan. All rights reserved.
//
// This software and its source code are proprietary and confidential.
// Unauthorized copying, distribution, modification, or use of this software,
// in whole or in part, is strictly prohibited without prior written permission
// from the copyright holder.
import 'package:flutter/widgets.dart';
import 'package:gamez/app/looks/app_look.dart';

/// Applies the text size the player picked on top of the system text scale.
///
/// At [LookTextSize.standard] it adds nothing to the tree, so an app that
/// never touches the setting behaves exactly as before.
class LookTextScale extends StatelessWidget {
  const LookTextScale({super.key, required this.size, required this.child});

  final LookTextSize size;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    if (size == LookTextSize.standard) return child;
    final media = MediaQuery.of(context);
    return MediaQuery(
      data: media.copyWith(
        textScaler: _FactorTextScaler(media.textScaler, size.factor),
      ),
      child: child,
    );
  }
}

/// The system's scaler with every result multiplied by [factor]. Keeps a
/// non-linear system scale non-linear.
class _FactorTextScaler extends TextScaler {
  const _FactorTextScaler(this.inner, this.factor);

  final TextScaler inner;
  final double factor;

  @override
  double scale(double fontSize) => inner.scale(fontSize) * factor;

  @override
  // The base class still declares this getter; it has to be answered.
  // ignore: deprecated_member_use
  double get textScaleFactor => inner.textScaleFactor * factor;

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is _FactorTextScaler &&
        other.inner == inner &&
        other.factor == factor;
  }

  @override
  int get hashCode => Object.hash(inner, factor);
}
