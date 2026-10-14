/// Pure Numbrix logic — no Flutter dependencies.
///
/// Numbrix is Hidato with one rule changed: consecutive numbers must be
/// orthogonally adjacent, so diagonals do not count. Everything else —
/// the chain, the generator, the solver, the mistake checks — is the same
/// puzzle, so [HidatoGame] is reused with [Movement.rook] rather than
/// carrying a second copy of the rules.
///
/// The version this replaces had the same broken path generator as game
/// 57, and orthogonal movement made it worse: a greedy walk covered a 5×5
/// grid **once in 200 attempts**, with a median of 16 of 25 cells and nine
/// dead holes. Its uniqueness was better than Hidato's (38 of 40, since
/// four directions constrain a chain far more than eight), but its win
/// check still compared the board to the stored path and refused the
/// other two.
library;

import 'dart:math';

import '../game_57_hidato/logic.dart';

export '../game_57_hidato/logic.dart'
    show Cell, Difficulty, HidatoGame, Movement, kBlocked, kEmpty;

/// A Numbrix puzzle: a Hidato chain that may not move diagonally.
///
/// A function rather than a subclass — there is nothing to add, only a
/// movement rule to fix, and a wrapper class would just forward every
/// member.
HidatoGame newNumbrixGame({
  Difficulty difficulty = Difficulty.easy,
  Random? random,
}) =>
    HidatoGame(
      difficulty: difficulty,
      movement: Movement.rook,
      random: random,
    );

/// The movement rule every Numbrix puzzle uses.
const Movement kNumbrixMovement = Movement.rook;
