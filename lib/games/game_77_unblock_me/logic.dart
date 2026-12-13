/// Unblock Me — thirty levels over the shared sliding-vehicle engine.
///
/// The rules are Rush Hour's ([TrafficGame], escape goal). The shipped
/// screen had two levels on a 5×5 board, and **both began with blocks on
/// top of one another** — in the first, a vertical block sat across the
/// target block itself. Its brief asks for thirty levels.
library;

export '../game_76_rush_hour/logic.dart';

/// The levels: the fewest moves each needs, and its picture.
///
/// Original puzzles made the same way as Rush Hour's and distinct from
/// them, on a gentler ramp: 2 to 25 moves, two levels at most steps.
const List<(int, List<String>)> kUnblockLevels = [
  (2, ['CI....', 'CIF...', 'AAF...', '.B.JJ.', 'DBHH..', 'DEEEGG']),
  (3, ['.DD...', 'JJJCC.', '..AAHF', 'IIGGHF', '.E....', '.EBBB.']),
  (3, ['.FJ...', '.FJ.HI', 'GBAAHI', 'GBC...', 'EEC...', '..CDD.']),
  (4, ['....CC', '.D..EE', '.D.AAH', '.FFGGH', '.KKBBB', 'IIJJJ.']),
  (4, ['GK..CC', 'GK.BFF', 'GAABDH', '.E..DH', '.E....', 'JJIILL']),
  (5, ['...GGI', 'C...KI', 'C.AAKH', 'C..JJH', 'D..FFF', 'DEEBB.']),
  (5, ['..BBCC', 'K..III', 'K..AAG', '...DDG', 'EEEJJJ', 'HH.FF.']),
  (6, ['..HHGG', '..DDFF', '...AAI', 'BBKK.I', '..CC.E', '.JJJ.E']),
  (6, ['.KKKDD', 'H..II.', 'HAA.E.', 'BJJ.E.', 'BGFFF.', '.GCC..']),
  (7, ['.EEE.I', '.....I', '..AAFH', '...GFH', '...GDD', '.CCBB.']),
  (7, ['DD..LH', 'GGG.LH', 'K.AACB', 'KFFICB', 'J..IC.', 'J..IEE']),
  (8, ['.IIGG.', 'FDCCEE', 'FDAAH.', '...JH.', '...JBB', '......']),
  (8, ['D..BEE', 'DLLB.H', '.JAA.H', '.JCCII', '.FFF.K', '...GGK']),
  (9, ['DDHHC.', '..JJC.', 'AAFEC.', '..FE..', 'I.B...', 'I.BGG.']),
  (9, ['.HHEKK', 'CCCEJI', '..AAJI', '..BBDG', '..FFDG', '......']),
  (10, ['DJJKKK', 'DC..EE', 'GCAABL', 'GC..BL', 'FF..BI', '...HHI']),
  (10, ['..CBBI', '..CH.I', '.AAH.D', '...F.D', '...FGG', 'EEJJ..']),
  (11, ['HHHC..', '...CBB', '.D.AAG', '.D..IG', 'JFFFIE', 'J..KKE']),
  (11, ['...CEE', '...C.F', '.AADHF', '..GDH.', '..GBBI', '.....I']),
  (12, ['EBBB..', 'E..HJ.', 'AA.HJ.', '.C.HGG', '.C.DDI', '...FFI']),
  (12, ['GEEB.K', 'G..B.K', 'AADF..', '..DFJJ', '.IC...', '.ICHHH']),
  (13, ['..IIE.', '...HEF', 'CAAHEF', 'C..DKK', 'J..D..', 'JBBGG.']),
  (13, ['...JDD', '...J..', 'HAAJ.F', 'HCCBBF', 'KKEEL.', 'GGIIL.']),
  (14, ['......', 'K..G.C', 'KAAG.C', 'BBDIIC', '.FDHHH', '.FEEJJ']),
  (14, ['IMMBEE', 'I..BFF', 'I.AAGJ', 'DDK.GJ', '..K.C.', 'LLHHC.']),
  (15, ['...IEE', '...IDC', '.AAIDC', '.BBB.C', '..HFF.', '..HGG.']),
  (17, ['.BBCIF', '...CIF', '.DAA.F', 'JD.H..', 'J..HEE', '....GG']),
  (20, ['B.JJ..', 'BKKFI.', 'AADFI.', 'CCD...', 'GGGHH.', 'EE....']),
  (22, ['MMD...', 'EED.CB', '.LAACB', 'JL.I.B', 'JHHIFF', '.KKKGG']),
  (25, ['BB..JL', 'ICCCJL', 'I.DAAH', 'EED..H', '..DFKK', 'GGGF..']),
];
