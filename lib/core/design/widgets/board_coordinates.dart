import 'package:flutter/material.dart';

import '../tokens.dart';
import '../typography.dart';

/// Light and dark squares of the comic chessboard, shared by every game
/// played on one, the same by day and night.
abstract final class ChessSquares {
  static const Color light = Color(0xFFFCEBC4);
  static const Color dark = Color(0xFFD9915A);
}

/// The file letter and rank number of a square, drawn inside its corners,
/// as chess apps do: the rank at the top left of the a-file, the file at
/// the bottom right of the bottom rank. Put it in the square's [Stack].
///
/// [size] is the board's width in squares; row 0 is the top rank. The
/// lettering takes the other square colour so it reads on either, or ink
/// on a highlighted square ([onHighlight]).
class BoardCoordinates extends StatelessWidget {
  final int row;
  final int col;
  final int size;
  final bool onHighlight;

  const BoardCoordinates({
    super.key,
    required this.row,
    required this.col,
    required this.size,
    this.onHighlight = false,
  });

  /// Algebraic name of a square, e.g. `e2`.
  static String name(int row, int col, int size) =>
      '${String.fromCharCode(0x61 + col)}${size - row}';

  @override
  Widget build(BuildContext context) {
    final showRank = col == 0;
    final showFile = row == size - 1;
    // Always positioned, so it never sizes the square's Stack: an empty
    // non-positioned child would shrink a bare square to nothing.
    if (!showRank && !showFile) return const Positioned.fill(child: SizedBox());

    final isLight = (row + col).isEven;
    final color = onHighlight
        ? GameColors.ink
        : isLight
        ? ChessSquares.dark
        : ChessSquares.light;

    return Positioned.fill(
      child: IgnorePointer(
        child: ExcludeSemantics(
          child: LayoutBuilder(
            builder: (context, box) {
              final style = AppTypography.numeric(
                size: (box.maxWidth * 0.24).clamp(8.0, 14.0),
                weight: FontWeight.w900,
                color: color,
              ).copyWith(height: 1);
              final inset = box.maxWidth * 0.06;
              return Stack(
                children: [
                  if (showRank)
                    Positioned(
                      left: inset,
                      top: inset,
                      child: Text('${size - row}', style: style),
                    ),
                  if (showFile)
                    Positioned(
                      right: inset,
                      bottom: inset,
                      child: Text(
                        String.fromCharCode(0x61 + col),
                        style: style,
                      ),
                    ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
