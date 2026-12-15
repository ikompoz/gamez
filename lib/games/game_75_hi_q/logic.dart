/// Hi-Q — pattern puzzles on a diamond board, over the shared peg engine.
///
/// The shipped Hi-Q could not be won. It used the 37-hole French board,
/// emptied the centre, and asked for the last peg in the centre: the
/// parity invariant in [PegGame] rules that combination out, so no
/// sequence of jumps reaches it. Its brief also asked for a diamond-shaped
/// board, which it did not use.
///
/// Here the board is the 41-hole diamond, and each level starts from a
/// pattern of pegs rather than a full board — the "different start" its
/// brief asks for — finishing with one peg in the centre. The full
/// diamond itself was tried first and set aside: single-vacancy puzzles on
/// it passed the parity check but outlasted a five-minute search, too slow
/// to check or to hint from; and on the 25-hole diamond, **no** start hole
/// can be finished at all (all 72 parity-passing pairs searched to the
/// end).
///
/// Each pattern below was checked by the solver to finish in the centre;
/// the tests check it again.
library;

import '../game_74_peg_solitaire/logic.dart';

export '../game_74_peg_solitaire/logic.dart';

/// The 41-hole diamond's centre, where every pattern must finish.
const (int, int) kDiamondCentre = (4, 4);

PegBoard _pattern(String id, List<String> rows) =>
    PegBoard.picture(id, rows, finish: kDiamondCentre);

/// The patterns, fewest pegs first.
final List<PegBoard> kHiQPatterns = [
  _pattern('cross', [
    '...._....', '...___...', '..__o__..', '.__ooo__.', '____o____', //
    '.___o___.', '.._____..', '...___...', '...._....',
  ]),
  _pattern('lowCross', [
    '...._....', '...___...', '.._____..', '._______.', '_________', //
    '.___o___.', '.._ooo_..', '..._o_...', '....o....',
  ]),
  _pattern('longCross', [
    '...._....', '...___...', '.._____..', '.___o___.', '___ooo___', //
    '.___o___.', '..__o__..', '..._o_...', '....o....',
  ]),
  _pattern('plus', [
    '...._....', '...___...', '..__o__..', '.___o___.', '__ooooo__', //
    '.___o___.', '..__o__..', '...___...', '...._....',
  ]),
  _pattern('tee', [
    '...._....', '...___...', '..ooooo..', '.___o___.', '____o____', //
    '.___o___.', '..__o__..', '...___...', '...._....',
  ]),
  _pattern('arrow', [
    '...._....', '..._o_...', '.._ooo_..', '._ooooo_.', '____o____', //
    '.___o___.', '.._____..', '...___...', '...._....',
  ]),
  _pattern('fountain', [
    '...._....', '...___...', '.._____..', '._______.', '____o____', //
    '.__ooo__.', '..ooooo..', '..._o_...', '....o....',
  ]),
  _pattern('ring', [
    '...._....', '...___...', '..__o__..', '.__ooo__.', '__oo_oo__', //
    '.__ooo__.', '..__o__..', '...___...', '...._....',
  ]),
  _pattern('pyramid', [
    '...._....', '...___...', '..__o__..', '.__ooo__.', '__ooooo__', //
    '.ooooooo.', '.._____..', '...___...', '...._....',
  ]),
  _pattern('hourglass', [
    '...._....', '...___...', '..ooooo..', '.__ooo__.', '_________', //
    '.__ooo__.', '..ooooo..', '...___...', '...._....',
  ]),
  _pattern('window', [
    '...._....', '...___...', '..ooooo..', '._o_o_o_.', '__oo_oo__', //
    '._o_o_o_.', '..ooooo..', '...___...', '...._....',
  ]),
  _pattern('diamond', [
    '...._....', '..._o_...', '.._ooo_..', '._ooooo_.', '_ooo_ooo_', //
    '._ooooo_.', '.._ooo_..', '..._o_...', '...._....',
  ]),
  _pattern('square', [
    '...._....', '...___...', '..ooooo..', '._ooooo_.', '__ooooo__', //
    '._ooooo_.', '..ooooo..', '...___...', '...._....',
  ]),
];
