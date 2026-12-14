// Digits on boards and in score pills: bundled Nunito with tabular figures.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/app/looks/look_type.dart';
import 'package:gamez/core/design/typography.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('numbers use the bundled family, with tabular figures', () {
    final style = AppTypography.numeric(size: 20, color: Colors.black);
    expect(style.fontFamily, startsWith(AppTypography.numericFamily));
    expect(style.fontFeatures, contains(const FontFeature.tabularFigures()));
    expect(
      kBundledFontWeights[AppTypography.numericFamily],
      contains(style.fontWeight!.value),
    );
  });
}
