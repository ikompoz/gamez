/// Parking Jam — clear the lot, over the shared sliding-vehicle engine.
///
/// Every car must drive out forwards, through the end of its lane it
/// faces, once that way is clear; it may back up within its lane to let
/// others pass ([TrafficGoal.clearAll]).
///
/// The shipped screen had nothing to solve: every car lay flat, alone in
/// its row, and could drive straight out — both levels were finished in
/// exactly one move per car. Cars also left only to the right, though its
/// brief asks for exits on every edge.
///
/// Facing matters. Letting a car leave through either end was tried
/// first, and measured: over thousands of searched lots, **not one** ever
/// needed a single back-up — a car with either end clear always leaves,
/// which frees the next — so there was never anything to work out. With
/// a fixed front, lots jam for real.
library;

export '../game_76_rush_hour/logic.dart';

/// The levels: the fewest moves each needs, and its picture. A lower-case
/// letter marks the front of its car.
///
/// Found by hill-climbing random lots towards more back-ups needed and
/// fewer cars free at the start, then checked by [TrafficGame.solve]. They
/// need 1 to 10 back-ups beyond the one drive-out each car makes.
const List<(int, List<String>)> kParkingLevels = [
  (9, ['.....H', 'A.dD.h', 'a.....', 'Gg.e.F', '...E.f', '..cCbB']),
  (9, ['dD....', 'Ee...H', '.Cc.Fh', 'a.Ggf.', 'A...bB', 'A.....']),
  (10, ['..H.cC', '..h.eE', '.G....', '.gDd.b', 'FfAAaB', '......']),
  (12, ['Ii.JjF', 'Ee...f', '.....D', 'CCc..d', 'ghH.aA', 'G...bB']),
  (10, ['......', '.H..F.', '.hDdfC', '...Ggc', '.eEa..', '...AbB']),
  (12, ['..D...', '.Id.gG', '.i...e', '.BFfhE', '.b.cH.', 'Aa.C..']),
  (12, ['GgE...', '..E...', 'h.ebB.', 'HAiIfF', '.a..d.', 'CCc.D.']),
  (11, ['DaA...', 'd.h.eE', 'FfH.c.', 'Gg..C.', '..b.C.', '..B...']),
  (13, ['.AAaD.', '.Bb.d.', '.g.iI.', '.GceE.', '.fC...', '.F.hH.']),
  (13, ['.hHH..', 'E.GaA.', 'e.gbBB', '....d.', 'CCcfD.', 'Ii.F..']),
  (13, ['AI.EcC', 'Ai.e.b', 'aDDd.B', 'Gg...f', '...HhF', '......']),
  (18, ['L...DK', 'l.Ccdk', 'HbB..E', 'hmaJje', '.MAifF', 'GgAI..']),
  (15, ['DdB.J.', 'f.bAJ.', 'FgGaj.', 'F..cC.', 'i.hH..', 'I..eE.']),
  (17, ['.DcCeE', '.d.kK.', 'Hhblgf', 'AaBLGF', '....i.', 'Jj..I.']),
  (17, ['.Hh.FI', 'JAgGfi', 'ja..cC', 'Dd.b..', '...BeE', '...BkK']),
  (16, ['Bb..C.', '.FeEc.', 'iFHjJ.', 'IfhaAA', '.Ddg..', '...G..']),
  (19, ['..LLlH', 'KAa..h', 'KDgGjJ', 'kd.bfF', '.CcBe.', 'Ii.BE.']),
  (15, ['......', 'BBbH.D', '.Ggh.D', '.ecC.d', '.EfaAA', '.EF...']),
  (17, ['......', 'FfE.IH', '..E.ih', 'A.edDD', 'aGgc..', 'BBbC..']),
  (22, ['D.eEE.', 'djJ.kL', '...AKl', 'H.IagG', 'h.i.c.', 'FfBbC.']),
];
