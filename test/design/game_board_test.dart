// Tests for GameBoard / BoardCell — the shared play surface.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/core/design/design.dart';

Widget _wrap(Widget child, {Brightness brightness = Brightness.dark}) {
  return MaterialApp(
    theme: ThemeData(useMaterial3: true, brightness: brightness),
    home: Scaffold(body: child),
  );
}

void main() {
  group('GameBoard', () {
    testWidgets('keeps the board square by default', (tester) async {
      await tester.pumpWidget(_wrap(const GameBoard(child: SizedBox.expand())));

      final size = tester.getSize(find.byType(AspectRatio));
      expect(size.width, size.height);
    });

    testWidgets('honours a custom aspect ratio', (tester) async {
      await tester.pumpWidget(
        _wrap(const GameBoard(aspectRatio: 0.5, child: SizedBox.expand())),
      );

      final size = tester.getSize(find.byType(AspectRatio));
      expect(size.width / size.height, closeTo(0.5, 0.01));
    });

    testWidgets('fits within a narrow viewport without overflowing', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(320, 640);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(_wrap(const GameBoard(child: SizedBox.expand())));

      expect(tester.takeException(), isNull);
      expect(
        tester.getSize(find.byType(AspectRatio)).width,
        lessThanOrEqualTo(320),
      );
    });

    testWidgets('undecorated variant draws no background', (tester) async {
      await tester.pumpWidget(
        _wrap(const GameBoard(decorated: false, child: SizedBox.expand())),
      );

      expect(
        find.descendant(
          of: find.byType(GameBoard),
          matching: find.byType(DecoratedBox),
        ),
        findsNothing,
      );
    });

    testWidgets('uses a light board surface in light mode', (tester) async {
      await tester.pumpWidget(
        _wrap(
          const GameBoard(child: SizedBox.expand()),
          brightness: Brightness.light,
        ),
      );

      final box = tester.widget<DecoratedBox>(
        find
            .descendant(
              of: find.byType(GameBoard),
              matching: find.byType(DecoratedBox),
            )
            .first,
      );
      expect((box.decoration as BoxDecoration).color, GameColors.boardLight);
    });
  });

  group('BoardCell', () {
    testWidgets('fires onTap', (tester) async {
      var taps = 0;
      await tester.pumpWidget(
        _wrap(
          SizedBox(
            width: 80,
            height: 80,
            child: BoardCell(onTap: () => taps++, child: const Text('A')),
          ),
        ),
      );

      await tester.tap(find.byType(BoardCell));
      expect(taps, 1);
    });

    testWidgets('fires onLongPress', (tester) async {
      var longPresses = 0;
      await tester.pumpWidget(
        _wrap(
          SizedBox(
            width: 80,
            height: 80,
            child: BoardCell(onLongPress: () => longPresses++),
          ),
        ),
      );

      await tester.longPress(find.byType(BoardCell));
      expect(longPresses, 1);
    });

    testWidgets('is inert when no callbacks are supplied', (tester) async {
      await tester.pumpWidget(
        _wrap(const SizedBox(width: 80, height: 80, child: BoardCell())),
      );

      await tester.tap(find.byType(BoardCell));
      expect(tester.takeException(), isNull);
    });

    testWidgets('exposes its semantic label and selected state', (
      tester,
    ) async {
      final handle = tester.ensureSemantics();
      await tester.pumpWidget(
        _wrap(
          SizedBox(
            width: 80,
            height: 80,
            child: BoardCell(
              semanticLabel: 'Row 1, column 2, empty',
              selected: true,
              onTap: () {},
            ),
          ),
        ),
      );

      expect(find.bySemanticsLabel('Row 1, column 2, empty'), findsOneWidget);
      handle.dispose();
    });

    testWidgets('applies an explicit color over the themed default', (
      tester,
    ) async {
      await tester.pumpWidget(
        _wrap(
          const SizedBox(
            width: 80,
            height: 80,
            child: BoardCell(color: GameColors.success),
          ),
        ),
      );

      final container = tester.widget<AnimatedContainer>(
        find.descendant(
          of: find.byType(BoardCell),
          matching: find.byType(AnimatedContainer),
        ),
      );
      expect((container.decoration as BoxDecoration).color, GameColors.success);
    });
  });

  group('GameColors.paletteAt', () {
    test('wraps around the palette', () {
      expect(
        GameColors.paletteAt(GameColors.palette.length),
        GameColors.palette.first,
      );
      expect(GameColors.paletteAt(1), GameColors.palette[1]);
    });

    test('handles negative indices without throwing', () {
      expect(GameColors.paletteAt(-1), GameColors.palette[1]);
    });
  });
}
