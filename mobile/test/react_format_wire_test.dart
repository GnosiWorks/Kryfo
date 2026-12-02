// SPDX-License-Identifier: GPL-3.0-or-later
// the reaction frame's fokia key and replay flag, and a message's
// formatting beside its plain words: both readable by a 0.6.1 kryfo, which
// only knows 'u' and 'e' on a reaction and only 'm' for the words
import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/format/format_spans.dart';
import 'package:kryfo/message_envelope.dart';

Map<String, dynamic> _body(String wrapped) =>
    jsonDecode(wrapped.substring(kEnvelopePrefix.length))
        as Map<String, dynamic>;

void main() {
  tearDown(() => formatForWire = null);

  group('reactions', () {
    test('a held heart goes with x, the emoji as it is', () async {
      final w = await wrapMessage(
        '',
        reaction: ReactionFrame(
          targetUid: 'u1',
          emoji: reactBody('❤️', big: true),
        ),
      );
      expect(_body(w)['r'], {'u': 'u1', 'e': '❤️', 'x': 1});
      final r = unwrapMessage(w).reaction!;
      expect((r.emoji, r.big, r.targetUid), ('❤️', true, 'u1'));
    });

    test('fokia goes as the seal with a k: an older app shows 🦭', () async {
      final w = await wrapMessage(
        '',
        reaction: const ReactionFrame(targetUid: 'u1', emoji: kFokia),
      );
      final r = _body(w)['r'] as Map;
      expect(r['e'], '🦭');
      expect(r['k'], 'fokia');
      expect(r.containsKey('x'), isFalse);
      expect(unwrapMessage(w).reaction!.emoji, kFokia);
    });

    test('a 0.6.1 frame (u and e only) reads as a tap, no replay', () {
      final w =
          '$kEnvelopePrefix${jsonEncode({
            'm': '',
            'r': {'u': 'u9', 'e': '🔥'},
          })}';
      final r = unwrapMessage(w).reaction!;
      expect((r.emoji, r.big), ('🔥', false));
    });

    test('a plain 🦭 from an older app is fokia here', () {
      final w =
          '$kEnvelopePrefix${jsonEncode({
            'm': '',
            'r': {'u': 'u9', 'e': '🦭'},
          })}';
      expect(unwrapMessage(w).reaction!.emoji, kFokia);
    });

    test('a take-back never carries the flag', () async {
      final w = await wrapMessage(
        '',
        reaction: ReactionFrame(
          targetUid: 'u1',
          emoji: reactBody('', big: true),
        ),
      );
      expect(_body(w)['r'], {'u': 'u1', 'e': ''});
    });

    test('the queued body keeps the mark on this phone only', () {
      expect(reactBodyParts(reactBody('😂', big: true)), ('😂', true));
      expect(reactBodyParts('😂'), ('😂', false));
      expect(reactBody('😂', big: true), isNot('😂'));
    });
  });

  group('formatting', () {
    test('the words go plain, the ranges beside them', () async {
      formatForWire = (uid, _) async =>
          uid == 'm1' ? const [FormatSpan(Fmt.bold, 0, 5)] : null;
      final w = await wrapMessage('hello world', msgUid: 'm1');
      final b = _body(w);
      expect(b['m'], 'hello world');
      expect(b[kFormatWire], [
        ['b', 0, 5],
      ]);
      final u = unwrapMessage(w);
      expect(u.message, 'hello world');
      expect(u.format, const [FormatSpan(Fmt.bold, 0, 5)]);
    });

    test('nothing rides a reaction or an edit', () async {
      formatForWire = (_, _) async => const [FormatSpan(Fmt.bold, 0, 1)];
      final r = await wrapMessage(
        'x',
        msgUid: 'm1',
        reaction: const ReactionFrame(targetUid: 'm0', emoji: '❤️'),
      );
      expect(_body(r).containsKey(kFormatWire), isFalse);
      final e = await wrapMessage(
        'x',
        msgUid: 'm1',
        edit: const EditFrame(targetUid: 'm0', newText: 'y'),
      );
      expect(_body(e).containsKey(kFormatWire), isFalse);
    });

    test('ranges out of bounds, unknown or bad links are left out', () {
      final w =
          '$kEnvelopePrefix${jsonEncode({
            'm': 'abc def',
            'fm': [
              ['b', 0, 3],
              ['zz', 0, 3],
              ['i', 5, 9],
              ['a', 4, 3, 'javascript:alert(1)'],
              ['a', 4, 3, 'https://example.org/x'],
            ],
          })}';
      expect(unwrapMessage(w).format, const [
        FormatSpan(Fmt.bold, 0, 3),
        FormatSpan(Fmt.link, 4, 7, url: 'https://example.org/x'),
      ]);
    });

    test('direction controls taken out of the words move the ranges', () {
      final w =
          '$kEnvelopePrefix${jsonEncode({
            'm': 'a\u202Ebc def',
            'fm': [
              ['b', 5, 3],
            ],
          })}';
      final u = unwrapMessage(w);
      expect(u.message, 'abc def');
      expect(u.format, const [FormatSpan(Fmt.bold, 4, 7)]);
    });

    test('an older app sees clean words: no marks in m', () async {
      formatForWire = (_, _) async => const [
        FormatSpan(Fmt.spoiler, 0, 6),
        FormatSpan(Fmt.code, 7, 11),
      ];
      final w = await wrapMessage('secret code', msgUid: 'm2');
      expect(_body(w)['m'], 'secret code');
    });
  });

  group('ranges', () {
    test('typing inside a range grows it, at its end does not', () {
      const s = [FormatSpan(Fmt.bold, 0, 5)];
      expect(spansAfterEdit(s, 'hello', 'helXlo'), const [
        FormatSpan(Fmt.bold, 0, 6),
      ]);
      expect(spansAfterEdit(s, 'hello', 'hello!'), s);
      expect(spansAfterEdit(s, 'hello', '>hello'), const [
        FormatSpan(Fmt.bold, 1, 6),
      ]);
      expect(spansAfterEdit(s, 'hello', ''), isEmpty);
    });

    test('a deletion across an edge cuts the range', () {
      const s = [FormatSpan(Fmt.italic, 2, 6)];
      expect(spansAfterEdit(s, 'abcdefgh', 'abefgh'), const [
        FormatSpan(Fmt.italic, 2, 4),
      ]);
    });

    test('the send trims and keeps what is inside', () {
      final f = spansForSend('  hi there  ', const [
        FormatSpan(Fmt.bold, 0, 4),
        FormatSpan(Fmt.strike, 5, 12),
      ]);
      expect(f.text, 'hi there');
      expect(f.spans, const [
        FormatSpan(Fmt.bold, 0, 2),
        FormatSpan(Fmt.strike, 3, 8),
      ]);
    });

    test('blocks cover whole lines', () {
      expect(
        widenBlocks(const [FormatSpan(Fmt.quote, 1, 2)], 'abc\ndef'),
        const [FormatSpan(Fmt.quote, 0, 3)],
      );
    });

    test('a typed address gets https; anything else is no link', () {
      expect(linkUrlTyped('example.org'), 'https://example.org');
      expect(linkUrlTyped('ftp://example.org'), isNull);
      expect(linkUrlTyped('nohost'), isNull);
    });
  });
}
