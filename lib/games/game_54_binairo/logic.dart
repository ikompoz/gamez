/// Pure Binairo logic — no Flutter dependencies.
///
/// Binairo is Takuzu, the same puzzle as game 50: fill a grid with 0s and
/// 1s so no three of a kind sit together, every line balances, and no two
/// rows or columns repeat. The rules, the generator and the solver all
/// live in [BinaryPuzzleGame] and are reused here rather than written
/// twice — a second copy of the rules is exactly the drift this migration
/// exists to remove.
///
/// What makes Binairo its own game is the **daily puzzle**: everyone gets
/// the same board on the same date, and it does not change until tomorrow.
/// The version this replaces had no seed at all, so "daily" was only a
/// line in the spec, and it blanked 55% of cells with no uniqueness check
/// — measured, 73% of its 6×6 boards and 78% of its 8×8 boards had more
/// than one answer.
library;

import 'dart:math';

import '../game_50_binary_puzzle/logic.dart';

export '../game_50_binary_puzzle/logic.dart'
    show BinaryPuzzleGame, Difficulty, kEmpty;

/// Which puzzle to play.
enum PuzzleMode {
  /// The puzzle for a given date. The same for everyone, all day.
  daily,

  /// A fresh random puzzle, as many as you like.
  practice;

  String get label => switch (this) {
        PuzzleMode.daily => 'Daily',
        PuzzleMode.practice => 'Practice',
      };
}

/// A Binairo session: a daily puzzle, or free practice.
class BinairoGame {
  /// The grid size for a daily puzzle.
  ///
  /// Fixed at 6×6 so "today's puzzle" means one board rather than three.
  /// Practice offers every size.
  static const Difficulty dailySize = Difficulty.easy;

  /// Where the daily sequence starts counting from.
  ///
  /// Any fixed date works; this one is arbitrary but must never change,
  /// because moving it would renumber every past puzzle.
  static final DateTime epoch = DateTime.utc(2024, 1, 1);

  PuzzleMode _mode;

  /// The date whose puzzle is loaded, in UTC. Null while practising.
  DateTime? _date;

  late BinaryPuzzleGame _puzzle;

  BinairoGame({
    PuzzleMode mode = PuzzleMode.daily,
    DateTime? today,
    Difficulty practiceSize = Difficulty.easy,
    Random? random,
  })  : _mode = mode,
        _practiceSize = practiceSize,
        _practiceRandom = random {
    if (mode == PuzzleMode.daily) {
      loadDaily(today ?? DateTime.now());
    } else {
      newPractice();
    }
  }

  Difficulty _practiceSize;
  final Random? _practiceRandom;

  // ── The session ────────────────────────────────────────────────────────

  PuzzleMode get mode => _mode;

  /// The puzzle being played. The rules all live here.
  BinaryPuzzleGame get puzzle => _puzzle;

  /// The date of the loaded daily puzzle, or null while practising.
  DateTime? get date => _date;

  Difficulty get practiceSize => _practiceSize;

  /// Which numbered day the loaded puzzle is, counting from [epoch].
  int? get dayNumber => _date == null ? null : dayNumberFor(_date!);

  /// The day number for a date, counting from [epoch].
  ///
  /// Normalised to UTC midnight, so a player's clock zone cannot hand them
  /// a different puzzle from someone a few hours away.
  static int dayNumberFor(DateTime when) {
    final midnight = DateTime.utc(when.year, when.month, when.day);
    return midnight.difference(epoch).inDays;
  }

  /// The seed for a date's puzzle.
  ///
  /// Mixed rather than used directly: `Random(n)` and `Random(n + 1)` can
  /// open with similar sequences, and consecutive days should not produce
  /// near-identical boards.
  static int seedFor(DateTime when) {
    final day = dayNumberFor(when);
    // A small LCG step, which spreads consecutive days apart.
    return (day * 1103515245 + 12345) & 0x3fffffff;
  }

  /// Loads the puzzle for [when], discarding any progress.
  void loadDaily(DateTime when) {
    _mode = PuzzleMode.daily;
    _date = DateTime.utc(when.year, when.month, when.day);
    _puzzle = BinaryPuzzleGame(
      difficulty: dailySize,
      random: Random(seedFor(_date!)),
    );
  }

  /// Whether the loaded daily puzzle is still the current one.
  ///
  /// False once the date has rolled over, which is when the screen should
  /// offer the new day's board rather than silently keeping yesterday's.
  bool isCurrentDaily(DateTime now) =>
      _mode == PuzzleMode.daily &&
      _date != null &&
      dayNumberFor(now) == dayNumberFor(_date!);

  /// Starts a fresh practice puzzle.
  void newPractice({Difficulty? size}) {
    _mode = PuzzleMode.practice;
    _date = null;
    if (size != null) _practiceSize = size;
    _puzzle = BinaryPuzzleGame(
      difficulty: _practiceSize,
      random: _practiceRandom,
    );
  }

  /// Switches mode, loading the right puzzle for it.
  void setMode(PuzzleMode value, {DateTime? today}) {
    if (value == _mode) return;
    if (value == PuzzleMode.daily) {
      loadDaily(today ?? DateTime.now());
    } else {
      newPractice();
    }
  }

  /// A short label for the loaded puzzle, e.g. "Daily #912" or "6×6".
  String get title => switch (_mode) {
        PuzzleMode.daily => 'Daily #${dayNumber ?? 0}',
        PuzzleMode.practice => '${_practiceSize.size}×${_practiceSize.size}',
      };

  /// The key a screen should persist a best score under.
  ///
  /// Daily scores are kept apart from practice, and practice apart by
  /// size: a 6×6 board and a 10×10 are not comparable, so one number
  /// would only ever record the smallest.
  String get bestScoreKey => switch (_mode) {
        PuzzleMode.daily => 'game_54_bestscore_daily',
        PuzzleMode.practice => 'game_54_bestscore_${_practiceSize.name}',
      };

  /// The key under which a finished daily puzzle is remembered.
  String get dailyCompletionKey => 'game_54_daily_done';
}
