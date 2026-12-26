#!/usr/bin/env python3
"""Cuts the Chinese, Japanese and Korean fonts down to the characters in use.

The whole fonts are 10.5, 3.7 and 2.1 MB. Run it again when a string in one of
the three brings in a new character (test/l10n/font_coverage_test.dart says so):

    python3 -m venv /tmp/fonts && /tmp/fonts/bin/pip install fonttools
    /tmp/fonts/bin/python tool/subset_fonts.py

It downloads the whole fonts from github.com/google/fonts (SIL Open Font
License) unless --from names a folder that holds them.
"""
import argparse
import json
import pathlib
import urllib.parse
import urllib.request

from fontTools import subset
from fontTools.ttLib import TTFont
from fontTools.varLib import instancer

ROOT = pathlib.Path(__file__).resolve().parent.parent
# Language: folder in google/fonts, file there, file here, extra characters.
FONTS = {
    'zh': ('notosanssc', 'NotoSansSC[wght].ttf', 'NotoSansSC-Regular.ttf', '\u2010-\u2027\u3000-\u303f\uff01-\uff5e'),
    'ja': ('zenmarugothic', 'ZenMaruGothic-Bold.ttf', 'ZenMaruGothic-Bold.ttf', '\u3040-\u30ff\u3000-\u303f\uff01-\uff5e'),
    'ko': ('jua', 'Jua-Regular.ttf', 'Jua-Regular.ttf', '\u3131-\u318e'),
}
CONTENT = [
    'lib/games/game_94_odd_one_out/words.dart',
    'lib/games/game_21_crossword/puzzles_languages.dart',
    'lib/games/game_94_odd_one_out/words_languages.dart',
    'lib/games/game_21_crossword/clues_languages.dart',
    'lib/l10n/l10n.dart',
]


def block(text, code):
    """The part of a content file between `'code': ` and the next language."""
    start = text.find(f"\n  '{code}': ")
    if start < 0:
        return ''
    end = text.find('\n  ],\n', start) if '\n  ],\n' in text else text.find('\n  },\n', start)
    return text[start:end if end > 0 else start + 200]


def symbols():
    """What the code itself draws: Mahjong tiles, arrows, card suits…"""
    skip = {ROOT / c for c in CONTENT}
    text = ''.join(
        f.read_text('utf-8')
        for f in (ROOT / 'lib').rglob('*.dart')
        if f not in skip and not f.name.startswith('app_localizations')
    )
    return {c for c in text if ord(c) > 0x2000}


def main():
    args = argparse.ArgumentParser()
    args.add_argument('--from', dest='folder', type=pathlib.Path)
    folder = args.parse_args().folder
    drawn = ''.join(symbols())
    for code, (name, file, bundled, ranges) in FONTS.items():
        source = folder / name / file if folder else pathlib.Path('/tmp') / file
        if not folder:
            url = f'https://raw.githubusercontent.com/google/fonts/main/ofl/{name}/{urllib.parse.quote(file)}'
            urllib.request.urlretrieve(url, source)
        arb = json.loads((ROOT / f'lib/l10n/app_{code}.arb').read_text('utf-8'))
        text = ''.join(v for k, v in arb.items() if not k.startswith('@'))
        text += drawn + ''.join(block((ROOT / c).read_text('utf-8'), code) for c in CONTENT)
        wanted = {ord(c) for c in text} | set(range(0x20, 0x7F)) | set(range(0xA0, 0x100))
        for a, _, b in zip(ranges[::3], ranges[1::3], ranges[2::3]):
            wanted |= set(range(ord(a), ord(b) + 1))
        font = TTFont(source)
        if 'fvar' in font:
            font = instancer.instantiateVariableFont(font, {'wght': 400})
        options = subset.Options(layout_features=['*'], hinting=False, name_IDs=['*'])
        cutter = subset.Subsetter(options)
        cutter.populate(unicodes=wanted)
        cutter.subset(font)
        target = ROOT / 'assets/google_fonts' / bundled
        font.save(target)
        print(f'{code}: {len(font.getBestCmap())} characters, {target.stat().st_size // 1024} KB')


if __name__ == '__main__':
    main()
