/// Pure Calcudoku logic — no Flutter dependencies.
///
/// Calcudoku is KenKen: an N×N Latin square carved into cages, each with
/// a target and an operator. The rules, generator and solver all live in
/// [KenKenGame] (game 30) and are reused here rather than written twice.
///
/// The version this replaces called itself "KenKen lite" in its own
/// comment and reimplemented the whole thing. Two things it got wrong,
/// both of which game 30's engine already handles: it never checked that
/// a puzzle had one answer — measured, **~25% were ambiguous**, some with
/// three — and nearly half its cages were single cells, handing the player
/// a quarter to a third of the grid outright.
library;

import 'dart:math';

import '../game_30_kenken/logic.dart';

export '../game_30_kenken/logic.dart'
    show Cage, CageOp, Cell, KenKenGame, KenKenLevel;

/// A Calcudoku puzzle.
///
/// A function rather than a subclass — there is nothing to add, only a
/// label to change, and a wrapper class would forward every member.
KenKenGame newCalcudokuGame({
  KenKenLevel level = KenKenLevel.easy,
  Random? random,
}) =>
    KenKenGame(level: level, random: random);

/// How Calcudoku writes a cage's requirement.
///
/// KenKen puts the operator after the target (`12+`); Calcudoku
/// conventionally puts it before (`+12`). The same puzzle, read the other
/// way round — which is the "slight visual differentiation" the two games
/// are meant to have.
String calcudokuCageLabel(Cage cage) {
  if (cage.op == CageOp.given) return '${cage.target}';
  return '${cage.op.symbol}${cage.target}';
}

/// Where a Calcudoku screen stores its best scores.
const String kCalcudokuBestScorePrefix = 'game_59_bestscore';
