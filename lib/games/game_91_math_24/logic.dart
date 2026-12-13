/// Pure 24 Game logic — no Flutter dependencies.
///
/// Four numbers from 1 to 13; combine them with + − × ÷ until one number
/// is left. Make it 24. Every number is used once.
///
/// Here two numbers are combined at a time into a new one, so any order
/// of operations — any placing of brackets — can be built, and division
/// is exact (fractions are kept, not rounded).
///
/// The version this replaces read the expression strictly left to right
/// with no brackets, so the deals that need them could not be made, and
/// it dealt any four numbers, solvable or not, with no way to see an
/// answer. It counted wins, not a best.
library;

import 'dart:math';

/// An exact fraction in lowest terms, with a positive denominator.
class Fraction {
  final int num;
  final int den;

  factory Fraction(int num, [int den = 1]) {
    if (den == 0) throw ArgumentError('zero denominator');
    if (den < 0) {
      num = -num;
      den = -den;
    }
    final g = _gcd(num.abs(), den);
    return Fraction._(num ~/ g, den ~/ g);
  }

  const Fraction._(this.num, this.den);

  static int _gcd(int a, int b) => b == 0 ? (a == 0 ? 1 : a) : _gcd(b, a % b);

  bool get isInteger => den == 1;
  bool get isZero => num == 0;

  Fraction operator +(Fraction o) =>
      Fraction(num * o.den + o.num * den, den * o.den);
  Fraction operator -(Fraction o) =>
      Fraction(num * o.den - o.num * den, den * o.den);
  Fraction operator *(Fraction o) => Fraction(num * o.num, den * o.den);
  Fraction operator /(Fraction o) => Fraction(num * o.den, den * o.num);

  @override
  bool operator ==(Object other) =>
      other is Fraction && other.num == num && other.den == den;

  @override
  int get hashCode => Object.hash(num, den);

  @override
  String toString() => isInteger ? '$num' : '$num/$den';
}

enum Op {
  add('+', 1),
  sub('−', 1),
  mul('×', 2),
  div('÷', 2);

  final String symbol;
  final int precedence;

  const Op(this.symbol, this.precedence);

  /// [a] op [b], or null for a division by zero.
  Fraction? apply(Fraction a, Fraction b) => switch (this) {
    Op.add => a + b,
    Op.sub => a - b,
    Op.mul => a * b,
    Op.div => b.isZero ? null : a / b,
  };
}

/// A number on the table: its value and how it was made.
class Term {
  final Fraction value;
  final String expression;

  /// Precedence of the outermost operation; 3 for a plain number.
  final int precedence;

  /// Whether any step on the way was negative or a fraction.
  final bool rough;

  const Term(
    this.value,
    this.expression,
    this.precedence, {
    this.rough = false,
  });

  factory Term.number(int n) => Term(Fraction(n), '$n', 3);

  /// [a] op [b] with brackets only where they are needed.
  static Term? combine(Term a, Op op, Term b) {
    final v = op.apply(a.value, b.value);
    if (v == null) return null;
    final left = a.precedence < op.precedence
        ? '(${a.expression})'
        : a.expression;
    final tight =
        b.precedence < op.precedence ||
        (b.precedence == op.precedence && (op == Op.sub || op == Op.div));
    final right = tight ? '(${b.expression})' : b.expression;
    return Term(
      v,
      '$left ${op.symbol} $right',
      op.precedence,
      rough: a.rough || b.rough || !v.isInteger || v.num < 0,
    );
  }
}

final Fraction _target = Fraction(24);

/// Every way to reach 24 from [terms], each as an expression; stops after
/// [limit]. Pairs are taken in every order, so mirror images count twice.
List<String> solutions(List<Term> terms, {int limit = 1 << 30}) {
  final out = <String>[];
  void search(List<Term> ts) {
    if (out.length >= limit) return;
    if (ts.length == 1) {
      if (ts.first.value == _target) out.add(ts.first.expression);
      return;
    }
    for (var i = 0; i < ts.length; i++) {
      for (var j = 0; j < ts.length; j++) {
        if (i == j) continue;
        final rest = [
          for (var k = 0; k < ts.length; k++)
            if (k != i && k != j) ts[k],
        ];
        for (final op in Op.values) {
          // + and × do not care about order: try one.
          if ((op == Op.add || op == Op.mul) && j < i) continue;
          final t = Term.combine(ts[i], op, ts[j]);
          if (t == null) continue;
          search([...rest, t]);
          if (out.length >= limit) return;
        }
      }
    }
  }

  search(terms);
  return out;
}

/// One way to make 24 from [terms] — one that stays with whole numbers
/// of zero or more when there is one — or null if there is none.
String? bestSolution(List<Term> terms) {
  String? first;
  String? clean;
  void search(List<Term> ts) {
    if (clean != null) return;
    if (ts.length == 1) {
      if (ts.first.value == _target) {
        first ??= ts.first.expression;
        if (!ts.first.rough) clean = ts.first.expression;
      }
      return;
    }
    for (var i = 0; i < ts.length; i++) {
      for (var j = 0; j < ts.length; j++) {
        if (i == j) continue;
        final rest = [
          for (var k = 0; k < ts.length; k++)
            if (k != i && k != j) ts[k],
        ];
        for (final op in Op.values) {
          if ((op == Op.add || op == Op.mul) && j < i) continue;
          final t = Term.combine(ts[i], op, ts[j]);
          if (t == null) continue;
          search([...rest, t]);
        }
      }
    }
  }

  search(terms);
  return clean ?? first;
}

/// One way to make 24 from [numbers], or null if there is none.
String? solve(List<int> numbers) =>
    bestSolution([for (final n in numbers) Term.number(n)]);

/// Whether every way to 24 passes through a fraction.
bool needsFraction(List<int> numbers) {
  var any = false;
  var whole = false;
  void search(List<Term> ts, bool clean) {
    if (whole) return;
    if (ts.length == 1) {
      if (ts.first.value == _target) {
        any = true;
        if (clean) whole = true;
      }
      return;
    }
    for (var i = 0; i < ts.length; i++) {
      for (var j = 0; j < ts.length; j++) {
        if (i == j) continue;
        final rest = [
          for (var k = 0; k < ts.length; k++)
            if (k != i && k != j) ts[k],
        ];
        for (final op in Op.values) {
          final t = Term.combine(ts[i], op, ts[j]);
          if (t == null) continue;
          search([...rest, t], clean && t.value.isInteger);
        }
      }
    }
  }

  search([for (final n in numbers) Term.number(n)], true);
  return any && !whole;
}

enum Difficulty24 {
  easy('Easy'),
  medium('Medium'),
  hard('Hard');

  final String label;
  const Difficulty24(this.label);
}

/// How hard a solvable deal is: hard if every answer passes through a
/// fraction, or there are few answers; easy if there are many.
Difficulty24 rate(List<int> numbers) {
  if (needsFraction(numbers)) return Difficulty24.hard;
  final n = solutions([for (final x in numbers) Term.number(x)]).length;
  if (n <= _fewAnswers) return Difficulty24.hard;
  if (n >= _manyAnswers) return Difficulty24.easy;
  return Difficulty24.medium;
}

/// Answer counts (mirror images counted) that set the difficulty bands.
const int _fewAnswers = 4;
const int _manyAnswers = 24;

/// Four numbers from 1 to 13 that can make 24, rated [difficulty].
List<int> deal(Random random, Difficulty24 difficulty) {
  while (true) {
    final numbers = List.generate(4, (_) => random.nextInt(13) + 1);
    if (solve(numbers) == null) continue;
    if (rate(numbers) != difficulty) continue;
    return numbers;
  }
}

/// One deal being played.
class Game24 {
  final List<int> numbers;
  final List<List<Term?>> _history = [];
  late List<Term?> _cards;
  int? _picked;
  Op? _op;

  Game24(this.numbers) {
    reset();
  }

  /// The cards, by place; null where a card was used up.
  List<Term?> get cards => List.unmodifiable(_cards);
  int? get picked => _picked;
  Op? get op => _op;
  int get left => _cards.whereType<Term>().length;
  bool get canUndo => _history.isNotEmpty;

  bool get isSolved =>
      left == 1 && _cards.whereType<Term>().first.value == _target;

  /// Whether 24 can still be made from the cards left.
  bool get canFinish =>
      solutions(_cards.whereType<Term>().toList(), limit: 1).isNotEmpty;

  /// Picks a card; with a card and an operation picked, a second card
  /// combines them: the result takes the second card's place. Returns
  /// whether anything changed.
  bool tapCard(int index) {
    final card = _cards[index];
    if (card == null || isSolved) return false;
    final first = _picked;
    if (first == null) {
      _picked = index;
      return true;
    }
    if (first == index) {
      _picked = null;
      _op = null;
      return true;
    }
    final op = _op;
    if (op == null) {
      _picked = index;
      return true;
    }
    return _combine(first, op, index);
  }

  bool _combine(int a, Op op, int b) {
    final t = Term.combine(_cards[a]!, op, _cards[b]!);
    if (t == null) return false;
    _history.add(List.of(_cards));
    _cards[a] = null;
    _cards[b] = t;
    _picked = null;
    _op = null;
    return true;
  }

  /// Chooses the operation; again to clear it. Needs a picked card.
  bool tapOp(Op op) {
    if (_picked == null || isSolved) return false;
    _op = _op == op ? null : op;
    return true;
  }

  /// Takes back the last combination.
  bool undo() {
    if (_history.isEmpty) return false;
    _cards = _history.removeLast();
    _picked = null;
    _op = null;
    return true;
  }

  void reset() {
    _cards = [for (final n in numbers) Term.number(n)];
    _history.clear();
    _picked = null;
    _op = null;
  }

  /// Does the next step of a way to 24 from here and returns its
  /// expression, or null when solved or when 24 can no longer be made.
  /// Prefers steps that keep to whole numbers of zero or more.
  String? hint() {
    if (isSolved) return null;
    final live = [
      for (var i = 0; i < _cards.length; i++)
        if (_cards[i] != null) i,
    ];
    for (final clean in [true, false]) {
      for (final a in live) {
        for (final b in live) {
          if (a == b) continue;
          for (final op in Op.values) {
            final t = Term.combine(_cards[a]!, op, _cards[b]!);
            if (t == null || (clean && t.rough)) continue;
            final rest = [
              for (final k in live)
                if (k != a && k != b) _cards[k]!,
              t,
            ];
            final ok = clean
                ? _isClean(rest)
                : solutions(rest, limit: 1).isNotEmpty;
            if (!ok) continue;
            _combine(a, op, b);
            return t.expression;
          }
        }
      }
    }
    return null;
  }
}

/// Whether 24 can be made from [terms] by whole numbers of zero or more.
bool _isClean(List<Term> terms) {
  var found = false;
  void search(List<Term> ts) {
    if (found) return;
    if (ts.length == 1) {
      if (ts.first.value == _target && !ts.first.rough) found = true;
      return;
    }
    for (var i = 0; i < ts.length; i++) {
      for (var j = 0; j < ts.length; j++) {
        if (i == j) continue;
        final rest = [
          for (var k = 0; k < ts.length; k++)
            if (k != i && k != j) ts[k],
        ];
        for (final op in Op.values) {
          final t = Term.combine(ts[i], op, ts[j]);
          if (t == null || t.rough) continue;
          search([...rest, t]);
        }
      }
    }
  }

  search(terms);
  return found;
}
