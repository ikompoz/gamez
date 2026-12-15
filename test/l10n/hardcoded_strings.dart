// Finds English written straight into the UI code, for the guard in
// hardcoded_strings_test.dart.
import 'dart:io';

/// A user-facing string literal left in code.
class Finding {
  final String file;
  final int line;
  final String text;

  const Finding(this.file, this.line, this.text);

  @override
  String toString() => '$file:$line  $text';
}

/// A string literal in single or double quotes; group 1 or 2 is its text.
const _lit = r"""(?:'((?:[^'\\]|\\.)*)'|"((?:[^"\\]|\\.)*)")""";

/// Named arguments whose value the player reads.
final _uiArgument = RegExp(
  [
    r'\b(?:tooltip|label|labelText|hintText|helperText|message|detail|title|'
        r'subtitle|objective|semanticLabel|semanticsLabel|playAgainLabel|'
        r'heading|text|caption|hint|name)\s*:\s*(?:const\s+)?(?:Text\(\s*)?',
    _lit,
  ].join(),
);

/// `Text('…')` and the like, positional.
final _textWidget = RegExp(
  [
    r'\b(?:Text|SelectableText|AutoSizeText|LookHeading|Tooltip)\(\s*',
    _lit,
  ].join(),
);

/// Both branches of `cond ? 'Pause' : 'Play'`.
final _ternary = RegExp([r'\?\s*', _lit, r'\s*:\s*', _lit].join());

/// A switch arm or arrow body that yields a word: `CellMark.filled => 'filled'`.
final _arrow = RegExp([r'=>\s*', _lit].join());

/// Any literal: prose (two words in a row) is copy wherever it sits — rules
/// lists, sentences built in logic, parts of an interpolation.
final _anyLiteral = RegExp(_lit);
final _twoWords = RegExp(r'[A-Za-z]{2,}[,.!?]? [A-Za-z]{2,}');

/// Letters a player would read; a literal of only symbols, digits,
/// interpolation or single letters is not English.
final _word = RegExp(r'[A-Za-z]{2,}');

/// Literals that are code, not copy.
bool _isCode(String text) {
  final bare = text.replaceAll(RegExp(r'\$\{[^}]*\}|\$\w+'), '');
  if (!_word.hasMatch(bare)) return true;
  return RegExp(
        r'^(package:|dart:|assets/|game_\d|https?://)',
      ).hasMatch(text) ||
      RegExp(r'^[a-z][a-z0-9]*([._][a-z0-9]+)+$').hasMatch(text) || // keys
      RegExp(r'^[a-z]+[A-Z]\w*$').hasMatch(text); // identifiers
}

/// Lines that hold no copy: imports, comments, asserts, debug output.
bool _skipLine(String line) {
  final t = line.trimLeft();
  return t.startsWith('import ') ||
      t.startsWith('export ') ||
      t.startsWith('part ') ||
      t.startsWith('//') ||
      t.startsWith('*') ||
      t.startsWith('/*') ||
      t.contains('assert(') ||
      t.contains('debugPrint(') ||
      t.contains('throw ') ||
      t.contains('Error(') ||
      RegExp(r'(?<![\w])(Value|Global|Object|Unique)?Key\(').hasMatch(t) ||
      t.contains('// l10n-ignore');
}

/// Every user-facing English literal in [file].
List<Finding> scanFile(File file, {required String root}) {
  final rel = file.path.substring(root.length + 1);
  final findings = <Finding>[];
  final lines = file.readAsLinesSync();
  for (var i = 0; i < lines.length; i++) {
    final line = lines[i];
    if (_skipLine(line)) continue;
    final seen = <String>{};
    void add(String text) {
      if (_isCode(text) || !seen.add(text)) return;
      findings.add(Finding(rel, i + 1, text));
    }

    for (final m in _uiArgument.allMatches(line)) {
      add(m.group(1) ?? m.group(2)!);
    }
    for (final m in _textWidget.allMatches(line)) {
      add(m.group(1) ?? m.group(2)!);
    }
    for (final m in _ternary.allMatches(line)) {
      add(m.group(1) ?? m.group(2)!);
      add(m.group(3) ?? m.group(4)!);
    }
    for (final m in _arrow.allMatches(line)) {
      add(m.group(1) ?? m.group(2)!);
    }
    for (final m in _anyLiteral.allMatches(line)) {
      final text = m.group(1) ?? m.group(2)!;
      if (_twoWords.hasMatch(text)) add(text);
    }
  }
  return findings;
}

/// Dart files under `lib/` that the player sees: everything but generated
/// localizations and the look engine's internal names.
Iterable<File> uiFiles(String root) => Directory('$root/lib')
    .listSync(recursive: true)
    .whereType<File>()
    .where((f) => f.path.endsWith('.dart'))
    .where((f) => !f.path.contains('/l10n/app_localizations'));
