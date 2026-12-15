/// Alphametic puzzles (game 31).
///
/// Every puzzle here was checked by exhaustive search to have exactly one
/// solution. That matters: the two extra puzzles the game shipped with were
/// not unique — `TWO + TWO = FOUR` has at least five answers and
/// `ODD + ODD = EVEN` has two — and the game accepted only the one stored
/// beneath them, so a player could deduce a valid answer and be told they
/// were wrong.
///
/// `test/logic/game_31_logic_test.dart` re-runs that search over every
/// puzzle, so a puzzle added later cannot slip in ambiguous.
library;

/// A letter-sum puzzle: [addends] sum to [sum].
class Alphametic {
  /// The words being added, in order.
  final List<String> addends;

  /// The total.
  final String sum;

  const Alphametic({required this.addends, required this.sum});

  /// The puzzle as it reads on screen.
  String get display => '${addends.join(' + ')} = $sum'; // l10n-ignore

  /// Every distinct letter, sorted so the display order is stable.
  List<String> get letters {
    final seen = <String>{};
    for (final word in [...addends, sum]) {
      seen.addAll(word.split(''));
    }
    return seen.toList()..sort();
  }

  /// Letters that begin a word, which may not be zero.
  Set<String> get leadingLetters => {
    for (final word in [...addends, sum]) word[0],
  };
}

/// The puzzle set, easiest first — measured by how few letters each has.
const List<Alphametic> kAlphametics = [
  Alphametic(addends: ['COCA', 'COLA'], sum: 'OASIS'),
  Alphametic(addends: ['MEMO', 'FROM'], sum: 'HOMER'),
  Alphametic(addends: ['EAT', 'THAT'], sum: 'APPLE'),
  Alphametic(addends: ['USA', 'USSR'], sum: 'PEACE'),
  Alphametic(addends: ['BASE', 'BALL'], sum: 'GAMES'),
  Alphametic(addends: ['HERE', 'SHE'], sum: 'COMES'),
  Alphametic(addends: ['SEND', 'MORE'], sum: 'MONEY'),
  Alphametic(addends: ['CROSS', 'ROADS'], sum: 'DANGER'),
];
