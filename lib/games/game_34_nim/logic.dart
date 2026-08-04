/// Pure Nim logic — no Flutter dependencies, deterministic when given a
/// seeded [Random].
library;

import 'dart:math';

/// Which player is to move.
enum NimPlayer { human, computer }

/// How the last object is scored.
enum NimRule {
  /// Take the last object to win. The standard game.
  normal(
    label: 'Last one wins',
    description: 'Take the final object to win.',
  ),

  /// Take the last object and you lose. Also called misère Nim.
  misere(
    label: 'Last one loses',
    description: 'Whoever is forced to take the final object loses.',
  );

  final String label;
  final String description;

  const NimRule({required this.label, required this.description});
}

/// One move: take [count] objects from pile [pile].
class NimMove {
  final int pile;
  final int count;

  const NimMove(this.pile, this.count);

  @override
  bool operator ==(Object other) =>
      other is NimMove && other.pile == pile && other.count == count;

  @override
  int get hashCode => Object.hash(pile, count);

  @override
  String toString() => 'take $count from pile ${pile + 1}';
}

/// A game of Nim against the computer.
///
/// Three piles; a turn removes any number of objects from a single pile.
/// The spec asks for both scoring rules, so [rule] selects which.
class NimGame {
  /// How many piles a fresh game deals.
  static const int pileCount = 3;

  final NimRule rule;
  final Random _random;

  late List<int> _piles;
  NimPlayer _turn = NimPlayer.human;
  NimPlayer? _winner;

  /// The computer's last move, so the screen can narrate it.
  NimMove? _lastComputerMove;

  int _humanWins = 0;

  NimGame({
    this.rule = NimRule.normal,
    Random? random,
  }) : _random = random ?? Random() {
    newGame();
  }

  /// Builds a game from explicit piles, for tests.
  NimGame.fromPiles(
    List<int> piles, {
    this.rule = NimRule.normal,
    NimPlayer turn = NimPlayer.human,
    Random? random,
  }) : _random = random ?? Random() {
    _piles = List<int>.from(piles);
    _turn = turn;
  }

  List<int> get piles => List.unmodifiable(_piles);

  NimPlayer get turn => _turn;

  NimPlayer? get winner => _winner;

  bool get isOver => _winner != null;

  NimMove? get lastComputerMove => _lastComputerMove;

  /// Games the player has won in a row.
  int get humanWins => _humanWins;

  /// Objects left on the table.
  int get total => _piles.fold(0, (a, b) => a + b);

  /// True when nothing is left to take.
  bool get isEmpty => total == 0;

  /// The XOR of the pile sizes.
  ///
  /// This is the whole theory of Nim: under the normal rule, a position is
  /// lost for the player to move exactly when the nim-sum is zero. A move
  /// that leaves nim-sum zero hands the loss to the opponent.
  int get nimSum => _piles.fold(0, (a, b) => a ^ b);

  /// Piles holding more than one object.
  int get largePiles => _piles.where((p) => p > 1).length;

  /// Every legal move from the current position.
  List<NimMove> get legalMoves => [
        for (var pile = 0; pile < _piles.length; pile++)
          for (var count = 1; count <= _piles[pile]; count++)
            NimMove(pile, count),
      ];

  /// True when [move] can be played now.
  bool isLegal(NimMove move) {
    if (isOver) return false;
    if (move.pile < 0 || move.pile >= _piles.length) return false;
    return move.count >= 1 && move.count <= _piles[move.pile];
  }

  /// Plays [move] for whoever is to move.
  ///
  /// Returns false when the move is illegal or the game is already over.
  bool play(NimMove move) {
    if (!isLegal(move)) return false;

    _piles[move.pile] -= move.count;

    if (isEmpty) {
      // Whoever just took the last object wins under the normal rule and
      // loses under misère.
      final mover = _turn;
      final other =
          mover == NimPlayer.human ? NimPlayer.computer : NimPlayer.human;

      _winner = rule == NimRule.normal ? mover : other;

      if (_winner == NimPlayer.human) {
        _humanWins++;
      } else {
        _humanWins = 0;
      }
      return true;
    }

    _turn =
        _turn == NimPlayer.human ? NimPlayer.computer : NimPlayer.human;
    return true;
  }

  /// Plays the computer's move, which is optimal whenever one exists.
  ///
  /// Returns the move played, or null when it is not the computer's turn.
  NimMove? playComputerMove() {
    if (isOver || _turn != NimPlayer.computer) return null;

    final move = bestMove();
    if (move == null) return null;

    _lastComputerMove = move;
    play(move);
    return move;
  }

  /// The best move from the current position, or null when none exists.
  ///
  /// Perfect play. Under the normal rule the winning move leaves nim-sum
  /// zero. Misère differs only in the endgame: once at most one pile has
  /// more than one object, the goal flips to leaving an *odd* number of
  /// single-object piles.
  NimMove? bestMove() {
    if (isEmpty) return null;

    final winning = rule == NimRule.normal
        ? _normalWinningMove()
        : _misereWinningMove();

    // No winning move means the position is already lost against perfect
    // play; take one object and hope for a mistake.
    return winning ?? _fallbackMove();
  }

  /// A move leaving nim-sum zero, or null when the position is lost.
  NimMove? _normalWinningMove() {
    final sum = nimSum;
    if (sum == 0) return null;

    for (var pile = 0; pile < _piles.length; pile++) {
      final target = _piles[pile] ^ sum;
      if (target < _piles[pile]) {
        return NimMove(pile, _piles[pile] - target);
      }
    }
    return null;
  }

  /// The misère winning move, or null when the position is lost.
  ///
  /// Away from the endgame misère plays exactly like the normal game. The
  /// difference only bites once no pile holds more than one object, where
  /// the winner is decided by the parity of how many piles are left.
  NimMove? _misereWinningMove() {
    final singles = _piles.where((p) => p == 1).length;

    if (largePiles == 0) {
      // Only single-object piles remain, so the rest of the game is forced:
      // each turn takes exactly one. With an even count the opponent takes
      // the last object and loses, so an even count is the winning position
      // and any move from it is right.
      if (singles.isOdd) return null;

      final pile = _piles.indexWhere((p) => p == 1);
      return pile >= 0 ? NimMove(pile, 1) : null;
    }

    if (largePiles == 1) {
      // Take from the big pile so the opponent is left with an odd number
      // of single piles — the losing parity above. Either strip the big
      // pile entirely or leave one object in it, whichever gets there.
      final pile = _piles.indexWhere((p) => p > 1);
      final leave = singles.isEven ? 1 : 0;
      return NimMove(pile, _piles[pile] - leave);
    }

    // Two or more big piles: the endgame is far enough off that normal
    // play is still right.
    return _normalWinningMove();
  }

  /// Something legal to play when the position is lost anyway.
  NimMove? _fallbackMove() {
    final options = legalMoves;
    if (options.isEmpty) return null;

    return options[_random.nextInt(options.length)];
  }

  /// True when the player to move can force a win with perfect play.
  bool get isWinningPosition {
    if (isEmpty) return false;

    if (rule == NimRule.normal) return nimSum != 0;

    // Misère: with no big pile every turn is forced to take one, so the
    // parity decides it — an even count leaves the last object to the
    // opponent. Elsewhere misère follows the normal rule.
    if (largePiles == 0) return _piles.where((p) => p == 1).length.isEven;
    return nimSum != 0;
  }

  /// Deals a fresh game.
  void newGame() {
    // Piles of 3 to 7 give a game long enough to think about without
    // dragging, and a starting position that is usually winnable.
    _piles = [
      for (var i = 0; i < pileCount; i++) 3 + _random.nextInt(5),
    ];

    _turn = NimPlayer.human;
    _winner = null;
    _lastComputerMove = null;
  }

  /// Clears the win streak as well.
  void resetScore() {
    newGame();
    _humanWins = 0;
  }
}
