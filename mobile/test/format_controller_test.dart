// SPDX-License-Identifier: GPL-3.0-or-later
// the composer's formatting: markdown typed into it turns into ranges and
// the marks go; the bar's buttons put a style on and take it off; a list is
// its bullets in the words
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/format/format_controller.dart';
import 'package:kryfo/format/format_spans.dart';

// types [s] one character at a time at the end, as a keyboard does
void _type(FormatController c, String s) {
  for (final ch in s.split('')) {
    final t = c.text + ch;
    c.value = TextEditingValue(
      text: t,
      selection: TextSelection.collapsed(offset: t.length),
    );
  }
}

void main() {
  final cases = <String, (String, String)>{
    '**bold**': ('bold', Fmt.bold),
    '__it__': ('it', Fmt.italic),
    '_it_': ('it', Fmt.italic),
    '~~gone~~': ('gone', Fmt.strike),
    '`x = 1`': ('x = 1', Fmt.code),
    '||secret||': ('secret', Fmt.spoiler),
  };
  for (final e in cases.entries) {
    test('${e.key} turns into ${e.value.$2}', () {
      final c = FormatController();
      _type(c, 'a ${e.key}');
      expect(c.text, 'a ${e.value.$1}');
      expect(c.spans, [FormatSpan(e.value.$2, 2, 2 + e.value.$1.length)]);
      expect(c.selection.baseOffset, c.text.length);
    });
  }

  test('a markdown link keeps its words and takes the address', () {
    final c = FormatController();
    _type(c, 'see [the spot](https://osm.org/x)');
    expect(c.text, 'see the spot');
    expect(c.spans, const [
      FormatSpan(Fmt.link, 4, 12, url: 'https://osm.org/x'),
    ]);
  });

  test('a link to something not on the web stays as typed', () {
    final c = FormatController();
    _type(c, '[x](javascript:1)');
    expect(c.text, '[x](javascript:1)');
    expect(c.spans, isEmpty);
  });

  test('a code block from fences covers its lines', () {
    final c = FormatController();
    c.value = const TextEditingValue(
      text: '```a\nb``',
      selection: TextSelection.collapsed(offset: 8),
    );
    _type(c, '`');
    expect(c.text, 'a\nb');
    expect(c.spans, const [FormatSpan(Fmt.codeBlock, 0, 3)]);
  });

  test('typing after a style does not carry it on', () {
    final c = FormatController();
    _type(c, '**hi** there');
    expect(c.text, 'hi there');
    expect(c.spans, const [FormatSpan(Fmt.bold, 0, 2)]);
  });

  test(
    '"- " starts a list, a new line goes on with it, an empty one ends it',
    () {
      final c = FormatController();
      _type(c, '- tripod\n');
      expect(c.text, '${kListMark}tripod\n$kListMark');
      _type(c, 'batteries\n\n');
      expect(c.text, '${kListMark}tripod\n${kListMark}batteries\n');
      expect(c.spans.where((s) => s.type == Fmt.list).length, 2);
    },
  );

  test('"> " makes the line a quote', () {
    final c = FormatController();
    _type(c, '> at the bridge');
    expect(c.text, 'at the bridge');
    expect(c.spans, const [FormatSpan(Fmt.quote, 0, 13)]);
  });

  test('with shortcuts off markdown stays as typed', () {
    final c = FormatController()..shortcuts = false;
    _type(c, '**x**');
    expect(c.text, '**x**');
    expect(c.spans, isEmpty);
  });

  test('the bar toggles a style over the selection', () {
    final c = FormatController(text: 'bring a wide lens');
    c.selection = const TextSelection(baseOffset: 8, extentOffset: 12);
    expect(c.isOn(Fmt.bold), isFalse);
    c.toggle(Fmt.bold);
    expect(c.spans, const [FormatSpan(Fmt.bold, 8, 12)]);
    expect(c.isOn(Fmt.bold), isTrue);
    c.toggle(Fmt.bold);
    expect(c.spans, isEmpty);
  });

  test('taking a style off the middle keeps both ends', () {
    final c = FormatController(text: 'abcdef');
    c.selection = const TextSelection(baseOffset: 0, extentOffset: 6);
    c.toggle(Fmt.underline);
    c.selection = const TextSelection(baseOffset: 2, extentOffset: 4);
    c.toggle(Fmt.underline);
    expect(c.spans, const [
      FormatSpan(Fmt.underline, 0, 2),
      FormatSpan(Fmt.underline, 4, 6),
    ]);
  });

  test('code over two lines is a block', () {
    final c = FormatController(text: 'a\nb');
    c.selection = const TextSelection(baseOffset: 0, extentOffset: 3);
    c.toggle(Fmt.code);
    expect(c.spans, const [FormatSpan(Fmt.codeBlock, 0, 3)]);
  });

  test('a link from the bar, and off again', () {
    final c = FormatController(text: 'the spot');
    c.selection = const TextSelection(baseOffset: 4, extentOffset: 8);
    c.toggle(Fmt.link, url: 'https://osm.org');
    expect(c.linkAt(), 'https://osm.org');
    c.toggle(Fmt.link);
    expect(c.spans, isEmpty);
  });

  test('the list button puts bullets on each line and takes them off', () {
    final c = FormatController(text: 'one\ntwo');
    c.selection = const TextSelection(baseOffset: 0, extentOffset: 7);
    c.toggle(Fmt.list);
    expect(c.text, '${kListMark}one\n${kListMark}two');
    expect(c.isOn(Fmt.list), isTrue);
    c.selection = TextSelection(baseOffset: 0, extentOffset: c.text.length);
    c.toggle(Fmt.list);
    expect(c.text, 'one\ntwo');
  });

  test('a clear takes the ranges with the words', () {
    final c = FormatController();
    _type(c, '**x**');
    c.clear();
    expect(c.spans, isEmpty);
  });

  test('the send trims the words and moves the ranges', () {
    final c = FormatController();
    _type(c, '  **hey**  ');
    final f = c.forSend();
    expect(f.text, 'hey');
    expect(f.spans, const [FormatSpan(Fmt.bold, 0, 3)]);
  });

  test('a word still being composed is left alone', () {
    final c = FormatController(text: '**x*');
    c.value = const TextEditingValue(
      text: '**x**',
      selection: TextSelection.collapsed(offset: 5),
      composing: TextRange(start: 0, end: 5),
    );
    expect(c.text, '**x**');
  });

  // a paste of 8000 units, then one more key: the time that key costs
  int keyCost(String pasted, String key) {
    var best = 1 << 30;
    // the best of a few runs: other work on the machine only adds
    for (var run = 0; run < 5; run++) {
      final c = FormatController();
      c.value = TextEditingValue(
        text: pasted,
        selection: TextSelection.collapsed(offset: pasted.length),
      );
      final w = Stopwatch()..start();
      _type(c, key);
      w.stop();
      if (w.elapsedMicroseconds < best) best = w.elapsedMicroseconds;
    }
    return best;
  }

  test('a keystroke on 8000 units of fences and marks stays quick', () {
    final heads = {
      'fences': ('```a b c ' * 900).substring(0, 8000),
      'brackets': ('[' * 8000),
      'brackets and a link start': '${'[a' * 3998}](',
      'stars': ('*a ' * 2700).substring(0, 8000),
      'underscores': (' _a' * 2700).substring(0, 8000),
      'bars': ('|a ' * 2700).substring(0, 8000),
    };
    for (final e in heads.entries) {
      for (final key in ['`', ')', '*', '_', '|', ' ', 'x']) {
        final us = keyCost(e.value, key);
        expect(us, lessThan(20000), reason: '${e.key} + $key: $us us');
      }
    }
  });

  test('a fence closes on the nearest opening, past a long text', () {
    final c = FormatController();
    final long = 'x' * 9000;
    c.value = TextEditingValue(
      text: '$long ```code``',
      selection: TextSelection.collapsed(offset: long.length + 11),
    );
    _type(c, '`');
    expect(c.text, '$long code');
    expect(c.spans.single.type, Fmt.codeBlock);
  });

  test('a range never holds half of an emoji', () {
    // bold over the second, the first taken back: the second stays whole
    final c = FormatController()
      ..setFormatted('\u{1F600}\u{1F601}', const [FormatSpan(Fmt.bold, 2, 4)]);
    c.value = const TextEditingValue(
      text: '\u{1F601}',
      selection: TextSelection.collapsed(offset: 0),
    );
    expect(c.spans, const [FormatSpan(Fmt.bold, 0, 2)]);
    // from the wire: a range on one half takes all of it
    expect(
      spansFromWire([
        ['b', 1, 1],
      ], 'a\u{1F600}b'),
      const [FormatSpan(Fmt.bold, 1, 3)],
    );
    expect(
      spansFromWire([
        ['sp', 0, 2],
      ], 'a\u{1F600}b'),
      const [FormatSpan(Fmt.spoiler, 0, 3)],
    );
  });

  test('first keys in an empty composer never throw', () {
    for (final keys in ['```', ')', '\n', 'a```', '](', '[', '`']) {
      final c = FormatController();
      _type(c, keys);
      expect(c.text, keys, reason: keys);
    }
  });
}
