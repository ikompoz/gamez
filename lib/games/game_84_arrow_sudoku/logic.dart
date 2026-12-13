/// Arrow Sudoku — Sudoku where the digits along each arrow add up to the
/// digit in its circle, over the shared Sudoku-variant engine.
///
/// The shipped screen's two puzzles stored "solutions" that broke 17 and
/// 18 rules — digits repeated within rows, one carrying the comment
/// "intentionally simplified" — and its arrows were not read from them.
/// Here arrows are read off a real answer, and every puzzle has exactly
/// one answer.
library;

export '../game_83_chain_sudoku/logic.dart';
