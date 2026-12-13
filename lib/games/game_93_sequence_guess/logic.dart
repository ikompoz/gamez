/// Pure Sequence Guess logic — no Flutter dependencies.
///
/// Five terms of a number sequence are shown; the player gives the sixth.
/// Sequences come from 50 families (add a number, square numbers, add the
/// two before, primes, …), each with a range of starting values.
///
/// Every instance of every family is listed up front, and a sequence is
/// only dealt when no other instance shows the same five terms with a
/// different sixth — so each question has one answer under the rules the
/// game knows, and that rule is shown afterwards.
///
/// The version this replaces had six families, not the fifty its brief
/// asks for, and kept its best under a key outside the naming scheme.
library;

import 'dart:math';

enum SeqLevel {
  easy('Easy'),
  medium('Medium'),
  hard('Hard');

  final String label;
  const SeqLevel(this.label);
}

/// One sequence: six terms (five shown, the sixth to find) and its rule.
class SequenceCase {
  final String family;
  final String rule;
  final SeqLevel level;
  final List<int> terms;

  const SequenceCase(this.family, this.rule, this.level, this.terms);

  List<int> get shown => terms.sublist(0, 5);
  int get answer => terms[5];
  String get key => shown.join(',');
}

const int _cap = 999999;

class _Family {
  final String name;
  final SeqLevel level;
  final Iterable<(List<int>, String)> Function() make;

  const _Family(this.name, this.level, this.make);
}

/// Six terms from [x0], each next one from the last and its position.
List<int> _iterate(int x0, int Function(int x, int i) next) {
  final out = [x0];
  while (out.length < 6) {
    out.add(next(out.last, out.length));
  }
  return out;
}

/// Six terms f(start), f(start + 1), …
List<int> _from(int start, int Function(int n) f) => [
  for (var n = start; n < start + 6; n++) f(n),
];

Iterable<int> _range(int lo, int hi) sync* {
  for (var i = lo; i <= hi; i++) {
    yield i;
  }
}

int _pow(int b, int e) {
  var r = 1;
  for (var i = 0; i < e; i++) {
    r *= b;
  }
  return r;
}

const List<int> _primes = [
  2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37, 41, 43, 47, 53, 59, 61, 67, //
  71, 73, 79, 83, 89, 97,
];

int _digitSum(int n) {
  var s = 0;
  for (var x = n.abs(); x > 0; x ~/= 10) {
    s += x % 10;
  }
  return s;
}

final List<_Family> _families = [
  // ── Easy ────────────────────────────────────────────────────────────────
  _Family('Add', SeqLevel.easy, () sync* {
    for (final a in _range(1, 20)) {
      for (final d in _range(1, 12)) {
        yield (_iterate(a, (x, _) => x + d), 'Add $d each time.');
      }
    }
  }),
  _Family('Take away', SeqLevel.easy, () sync* {
    for (final a in _range(40, 99)) {
      for (final d in _range(2, 9)) {
        if (a - 5 * d >= 0) {
          yield (_iterate(a, (x, _) => x - d), 'Take away $d each time.');
        }
      }
    }
  }),
  _Family('Double', SeqLevel.easy, () sync* {
    for (final a in _range(1, 12)) {
      yield (_iterate(a, (x, _) => x * 2), 'Double each time.');
    }
  }),
  _Family('Triple', SeqLevel.easy, () sync* {
    for (final a in _range(1, 6)) {
      yield (_iterate(a, (x, _) => x * 3), 'Multiply by 3 each time.');
    }
  }),
  _Family('Times ten', SeqLevel.easy, () sync* {
    for (final a in _range(1, 9)) {
      yield (_iterate(a, (x, _) => x * 10), 'Multiply by 10 each time.');
    }
  }),
  _Family('Halve', SeqLevel.easy, () sync* {
    for (final c in _range(1, 5)) {
      yield (_iterate(c * 32, (x, _) => x ~/ 2), 'Halve each time.');
    }
  }),
  _Family('Square numbers', SeqLevel.easy, () sync* {
    for (final s in _range(1, 10)) {
      yield (_from(s, (n) => n * n), 'Square numbers: n × n.');
    }
  }),
  _Family('Two steps in turn', SeqLevel.easy, () sync* {
    for (final x0 in _range(1, 10)) {
      for (final a in _range(1, 6)) {
        for (final b in _range(1, 6)) {
          if (a == b) continue;
          yield (
            _iterate(x0, (x, i) => x + (i.isOdd ? a : b)),
            'Add $a, then $b, in turn.',
          );
        }
      }
    }
  }),
  _Family('Each twice', SeqLevel.easy, () sync* {
    for (final s in _range(1, 20)) {
      yield (
        [s, s, s + 1, s + 1, s + 2, s + 2],
        'Each number twice, counting up.',
      );
    }
  }),
  _Family('Triangle numbers', SeqLevel.easy, () sync* {
    for (final s in _range(1, 8)) {
      yield (
        _from(s, (n) => n * (n + 1) ~/ 2),
        'Triangle numbers: add one more each time.',
      );
    }
  }),

  // ── Medium ──────────────────────────────────────────────────────────────
  _Family('Cube numbers', SeqLevel.medium, () sync* {
    for (final s in _range(1, 6)) {
      yield (_from(s, (n) => n * n * n), 'Cube numbers: n × n × n.');
    }
  }),
  _Family('Add the two before', SeqLevel.medium, () sync* {
    for (final a in _range(1, 9)) {
      for (final b in _range(1, 9)) {
        final t = [a, b];
        while (t.length < 6) {
          t.add(t[t.length - 1] + t[t.length - 2]);
        }
        yield (t, 'Add the two numbers before.');
      }
    }
  }),
  _Family('Times four', SeqLevel.medium, () sync* {
    for (final a in _range(1, 3)) {
      yield (_iterate(a, (x, _) => x * 4), 'Multiply by 4 each time.');
    }
  }),
  _Family('Times five', SeqLevel.medium, () sync* {
    for (final a in _range(1, 3)) {
      yield (_iterate(a, (x, _) => x * 5), 'Multiply by 5 each time.');
    }
  }),
  _Family('Step grows by one', SeqLevel.medium, () sync* {
    for (final x0 in _range(1, 20)) {
      for (final d0 in _range(1, 5)) {
        yield (
          _iterate(x0, (x, i) => x + d0 + i - 1),
          'Add $d0, then ${d0 + 1}, then ${d0 + 2}: the step grows by 1.',
        );
      }
    }
  }),
  _Family('Step grows by more', SeqLevel.medium, () sync* {
    for (final k in _range(2, 4)) {
      for (final x0 in _range(1, 10)) {
        for (final d0 in _range(1, 5)) {
          yield (
            _iterate(x0, (x, i) => x + d0 + k * (i - 1)),
            'Add $d0, then ${d0 + k}, then ${d0 + 2 * k}: the step grows '
                'by $k.',
          );
        }
      }
    }
  }),
  _Family('Squares plus', SeqLevel.medium, () sync* {
    for (final c in _range(1, 5)) {
      for (final s in _range(1, 6)) {
        yield (_from(s, (n) => n * n + c), 'Square numbers plus $c.');
      }
    }
  }),
  _Family('Squares minus one', SeqLevel.medium, () sync* {
    for (final s in _range(2, 7)) {
      yield (_from(s, (n) => n * n - 1), 'Square numbers minus 1.');
    }
  }),
  _Family('Double and add', SeqLevel.medium, () sync* {
    for (final x0 in _range(1, 6)) {
      for (final c in _range(1, 3)) {
        yield (_iterate(x0, (x, _) => 2 * x + c), 'Double, then add $c.');
      }
    }
  }),
  _Family('Double and take away', SeqLevel.medium, () sync* {
    for (final x0 in _range(3, 8)) {
      for (final c in _range(1, x0 - 2)) {
        yield (_iterate(x0, (x, _) => 2 * x - c), 'Double, then take away $c.');
      }
    }
  }),
  _Family('Triple and take away', SeqLevel.medium, () sync* {
    for (final x0 in _range(1, 4)) {
      for (final c in _range(1, 2)) {
        if (3 * x0 - c <= x0) continue;
        yield (
          _iterate(x0, (x, _) => 3 * x - c),
          'Multiply by 3, then take away $c.',
        );
      }
    }
  }),
  _Family('Prime numbers', SeqLevel.medium, () sync* {
    for (final s in _range(0, 12)) {
      yield (_primes.sublist(s, s + 6), 'Prime numbers.');
    }
  }),
  _Family('n × (n + 1)', SeqLevel.medium, () sync* {
    for (final s in _range(1, 8)) {
      yield (
        _from(s, (n) => n * (n + 1)),
        'n × (n + 1): 1 × 2, 2 × 3, 3 × 4, and so on.',
      );
    }
  }),
  _Family('Step doubles', SeqLevel.medium, () sync* {
    for (final x0 in _range(1, 10)) {
      for (final d0 in _range(1, 4)) {
        yield (
          _iterate(x0, (x, i) => x + d0 * _pow(2, i - 1)),
          'Add $d0, then ${d0 * 2}, then ${d0 * 4}: the step doubles.',
        );
      }
    }
  }),
  _Family('Odd squares', SeqLevel.medium, () sync* {
    for (final s in _range(0, 3)) {
      yield (
        _from(s, (n) => (2 * n + 1) * (2 * n + 1)),
        'Squares of odd numbers.',
      );
    }
  }),
  _Family('Squares counting down', SeqLevel.medium, () sync* {
    for (final k in _range(7, 12)) {
      yield (
        _from(0, (n) => (k - n) * (k - n)),
        'Square numbers, counting '
            'down.',
      );
    }
  }),
  _Family('Up and down', SeqLevel.medium, () sync* {
    for (final x0 in _range(1, 20)) {
      for (final a in _range(3, 9)) {
        for (final b in _range(1, a - 1)) {
          yield (
            _iterate(x0, (x, i) => i.isOdd ? x + a : x - b),
            'Add $a, then take away $b, in turn.',
          );
        }
      }
    }
  }),
  _Family('Two sequences', SeqLevel.medium, () sync* {
    for (final a0 in _range(1, 9)) {
      for (final b0 in _range(10, 30)) {
        for (final d in _range(1, 5)) {
          for (final e in _range(1, 5)) {
            if (d == e) continue;
            yield (
              [a0, b0, a0 + d, b0 + e, a0 + 2 * d, b0 + 2 * e],
              'Two sequences take turns: one adds $d, the other adds $e.',
            );
          }
        }
      }
    }
  }),
  _Family('Powers of two minus one', SeqLevel.medium, () sync* {
    for (final s in _range(1, 4)) {
      yield (
        _from(s, (n) => _pow(2, n) - 1),
        'One less than 2, 4, 8, 16, and so on.',
      );
    }
  }),
  _Family('Double and add, in turn', SeqLevel.medium, () sync* {
    for (final x0 in _range(1, 5)) {
      for (final k in _range(1, 4)) {
        yield (
          _iterate(x0, (x, i) => i.isOdd ? x * 2 : x + k),
          'Double, then add $k, in turn.',
        );
      }
    }
  }),

  // ── Hard ────────────────────────────────────────────────────────────────
  _Family('Times one more', SeqLevel.hard, () sync* {
    for (final x0 in _range(1, 5)) {
      yield (
        _iterate(x0, (x, i) => x * (i + 1)),
        'Multiply by 2, then 3, then 4, and so on.',
      );
    }
  }),
  _Family('Add the three before', SeqLevel.hard, () sync* {
    for (final a in _range(1, 4)) {
      for (final b in _range(1, 4)) {
        for (final c in _range(1, 4)) {
          final t = [a, b, c];
          while (t.length < 6) {
            t.add(t[t.length - 1] + t[t.length - 2] + t[t.length - 3]);
          }
          yield (t, 'Add the three numbers before.');
        }
      }
    }
  }),
  _Family('Double and add the one before', SeqLevel.hard, () sync* {
    for (final a in _range(1, 3)) {
      for (final b in _range(2, 5)) {
        final t = [a, b];
        while (t.length < 6) {
          t.add(2 * t[t.length - 1] + t[t.length - 2]);
        }
        yield (t, 'Double the last number and add the one before it.');
      }
    }
  }),
  _Family('Steps are squares', SeqLevel.hard, () sync* {
    for (final x0 in _range(1, 20)) {
      yield (
        _iterate(x0, (x, i) => x + i * i),
        'Add 1, then 4, then 9, then 16: square numbers.',
      );
    }
  }),
  _Family('Steps are primes', SeqLevel.hard, () sync* {
    for (final x0 in _range(1, 20)) {
      yield (
        _iterate(x0, (x, i) => x + _primes[i - 1]),
        'Add 2, then 3, then 5, then 7: prime numbers.',
      );
    }
  }),
  _Family('Tetrahedral numbers', SeqLevel.hard, () sync* {
    for (final s in _range(1, 6)) {
      yield (
        _from(s, (n) => n * (n + 1) * (n + 2) ~/ 6),
        'Add the triangle numbers 1, 3, 6, 10 … in turn.',
      );
    }
  }),
  _Family('Cubes plus one', SeqLevel.hard, () sync* {
    for (final s in _range(1, 5)) {
      yield (_from(s, (n) => n * n * n + 1), 'Cube numbers plus 1.');
    }
  }),
  _Family('Centred squares', SeqLevel.hard, () sync* {
    for (final s in _range(1, 6)) {
      yield (
        _from(s, (n) => n * n + (n - 1) * (n - 1)),
        'Add 4, then 8, then 12: the step grows by 4.',
      );
    }
  }),
  _Family('Powers of two plus n', SeqLevel.hard, () sync* {
    for (final s in _range(0, 4)) {
      yield (
        _from(s, (n) => _pow(2, n) + n),
        '2ⁿ + n: a power of two plus '
            'its position.',
      );
    }
  }),
  _Family('Halve or triple and add one', SeqLevel.hard, () sync* {
    for (final x0 in _range(6, 40)) {
      final t = _iterate(x0, (x, _) => x.isEven ? x ~/ 2 : 3 * x + 1);
      if (t.contains(1)) continue;
      yield (t, 'Halve an even number; for an odd one, times 3 plus 1.');
    }
  }),
  _Family('Add its digits', SeqLevel.hard, () sync* {
    for (final x0 in _range(10, 40)) {
      yield (
        _iterate(x0, (x, _) => x + _digitSum(x)),
        'Add the number\'s own digits to it.',
      );
    }
  }),
  _Family('One more digit', SeqLevel.hard, () sync* {
    for (final d in _range(1, 9)) {
      yield (
        _iterate(d, (x, _) => x * 10 + d),
        'Write one more $d on the '
            'end.',
      );
    }
  }),
  _Family('Next digit on the end', SeqLevel.hard, () sync* {
    for (final s in _range(1, 4)) {
      yield (
        _iterate(s, (x, i) => x * 10 + s + i),
        'Write the next digit on the end.',
      );
    }
  }),
  _Family('Times minus two', SeqLevel.hard, () sync* {
    for (final x0 in _range(1, 5)) {
      yield (_iterate(x0, (x, _) => x * -2), 'Multiply by −2 each time.');
    }
  }),
  _Family('Take away one more', SeqLevel.hard, () sync* {
    for (final x0 in _range(60, 99)) {
      for (final d0 in _range(1, 3)) {
        yield (
          _iterate(x0, (x, i) => x - d0 - (i - 1)),
          'Take away $d0, then ${d0 + 1}, then ${d0 + 2}: one more each '
              'time.',
        );
      }
    }
  }),
  _Family('Divide by three', SeqLevel.hard, () sync* {
    for (final c in _range(1, 3)) {
      yield (_iterate(c * 243, (x, _) => x ~/ 3), 'Divide by 3 each time.');
    }
  }),
  _Family('Times two, times three', SeqLevel.hard, () sync* {
    for (final x0 in _range(1, 4)) {
      yield (
        _iterate(x0, (x, i) => x * (i.isOdd ? 2 : 3)),
        'Multiply by 2, then by 3, in turn.',
      );
    }
  }),
  _Family('Squares of primes', SeqLevel.hard, () sync* {
    for (final s in _range(0, 3)) {
      yield (
        [for (final p in _primes.sublist(s, s + 6)) p * p],
        'Squares of prime numbers.',
      );
    }
  }),
  _Family('Sum of all before', SeqLevel.hard, () sync* {
    for (final a in _range(1, 5)) {
      for (final b in _range(1, 5)) {
        final t = [a, b];
        while (t.length < 6) {
          t.add(t.reduce((x, y) => x + y));
        }
        yield (t, 'Each number is the sum of all the numbers before it.');
      }
    }
  }),
  _Family('Add, then double, in turn', SeqLevel.hard, () sync* {
    for (final x0 in _range(1, 5)) {
      for (final k in _range(1, 3)) {
        yield (
          _iterate(x0, (x, i) => i.isOdd ? x + k : x * 2),
          'Add $k, then double, in turn.',
        );
      }
    }
  }),
];

/// How many families there are.
int get familyCount => _families.length;

/// Every instance of every family, within the size limit.
final List<SequenceCase> allCases = [
  for (final f in _families)
    for (final (terms, rule) in f.make())
      if (terms.every((t) => t.abs() <= _cap) && terms.toSet().length > 1)
        SequenceCase(f.name, rule, f.level, terms),
];

/// For each five shown terms, every sixth term some instance gives.
final Map<String, Set<int>> _answers = () {
  final out = <String, Set<int>>{};
  for (final c in allCases) {
    (out[c.key] ??= {}).add(c.answer);
  }
  return out;
}();

/// Whether another rule fits the same five terms with a different sixth.
bool isAmbiguous(SequenceCase c) => _answers[c.key]!.length > 1;

/// Sequences dealt at [level]: one answer, each shown once (a sequence
/// that an easier family also makes stays at the easier level).
final Map<SeqLevel, List<SequenceCase>> playable = () {
  final out = {for (final l in SeqLevel.values) l: <SequenceCase>[]};
  final seen = <String>{};
  for (final level in SeqLevel.values) {
    for (final c in allCases) {
      if (c.level != level || isAmbiguous(c)) continue;
      if (!seen.add(c.key)) continue;
      out[level]!.add(c);
    }
  }
  return out;
}();

/// A random playable sequence at [level], avoiding [recent] where it can.
SequenceCase pickCase(
  Random random,
  SeqLevel level, {
  Set<String> recent = const {},
}) {
  final pool = playable[level]!;
  // Pick a family first, so families with many starting values do not
  // crowd out the rest.
  final families = pool.map((c) => c.family).toSet().toList();
  for (var tries = 0; tries < 20; tries++) {
    final family = families[random.nextInt(families.length)];
    final options = pool.where((c) => c.family == family).toList();
    final c = options[random.nextInt(options.length)];
    if (!recent.contains(c.key)) return c;
  }
  return pool[random.nextInt(pool.length)];
}

/// The gaps between neighbouring terms.
List<int> differences(List<int> terms) => [
  for (var i = 1; i < terms.length; i++) terms[i] - terms[i - 1],
];

enum GuessResult { correct, tryAgain, wrong, ignored }

/// One question: two tries to give the sixth term.
class SequenceQuestion {
  static const int tries = 2;

  final SequenceCase sequence;
  int _left = tries;
  bool solved = false;
  bool revealed = false;
  bool hinted = false;

  SequenceQuestion(this.sequence);

  int get triesLeft => _left;
  bool get isOver => solved || revealed || _left == 0;

  GuessResult guess(int value) {
    if (isOver) return GuessResult.ignored;
    if (value == sequence.answer) {
      solved = true;
      return GuessResult.correct;
    }
    _left--;
    return _left == 0 ? GuessResult.wrong : GuessResult.tryAgain;
  }

  /// The gaps between the shown terms.
  List<int> hint() {
    hinted = true;
    return differences(sequence.shown);
  }

  void reveal() => revealed = true;
}
