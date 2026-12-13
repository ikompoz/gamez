/// Killer Sudoku — Sudoku with cages whose digits add up to their sums,
/// over the shared Sudoku-variant engine.
///
/// The shipped screen's two puzzles could not be solved: their cages had
/// no answer between them (one two-square cage added up to 1), and their
/// stored "solutions" broke 17 and 22 rules. Here cages are read off a
/// real answer, and every puzzle has exactly one answer — usually with no
/// givens, as Killer Sudoku normally has none.
library;

export '../game_83_chain_sudoku/logic.dart';
