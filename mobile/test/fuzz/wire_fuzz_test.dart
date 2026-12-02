// SPDX-License-Identifier: GPL-3.0-or-later
// what a peer or a stranger sends, and what is pasted or scanned: the
// envelope, each frame inside it, links, invites and previews. every
// reader takes anything without a throw, in bounded time, and the ones
// that answer null for a bad shape never throw instead
import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/album.dart';
import 'package:kryfo/chat_shots.dart';
import 'package:kryfo/file_drop.dart';
import 'package:kryfo/format/format_spans.dart';
import 'package:kryfo/group_photo.dart';
import 'package:kryfo/group_shots.dart';
import 'package:kryfo/invites.dart';
import 'package:kryfo/link_preview.dart';
import 'package:kryfo/main.dart' show parseHaloUri, linkPartsOf;
import 'package:kryfo/media_resend.dart';
import 'package:kryfo/message_envelope.dart';
import 'package:kryfo/place_link.dart';
import 'package:kryfo/polls.dart';
import 'package:kryfo/profile_photo.dart';
import 'package:kryfo/stickers/sticker_pack.dart';
import 'package:kryfo/stickers/sticker_wire.dart';
import 'package:kryfo/typing.dart';
import 'package:kryfo/wire_pad.dart';
import 'package:kryfo/zip_glance.dart';

import 'fuzz_kit.dart';

// the envelopes a real sender makes, to start from
final _honest = <Map<String, Object?>>[
  {'m': 'hi', 'u': 'u1', 'h': 'apple-bread-cloud'},
  {'m': '', 'u': 'u2', 'r': {'u': 'u1', 'e': '👍'}},
  {'m': 'poll', 'u': 'u3', 'pl': {'o': ['a', 'b'], 'mu': 1}},
  {'m': '', 'u': 'u4', 'vt': {'u': 'u3', 'c': [0], 's': 2}},
  {'m': 'x', 'u': 'u5', 'g': 'g1', 'gc': {'t': 'add', 'm': ['a'], 'p': []}},
  {'m': '', 'u': 'u6', 'fn': 'a.zip', 'zg': {'n': 2, 't': []}},
  {'m': 'bold', 'u': 'u7', 'fm': [[0, 4, 'b']]},
  {'m': '', 'u': 'u8', 'mid': 'm1', 'ci': 0, 'ct': 3, 'i': 'AAAA'},
  {'m': '', 'u': 'u9', 'in': {'h': 'a-b-c', 'o': 'x.onion', 'x': 'ab'}},
  {'m': '', 'u': 'u10', 'nd': {'u': 'u8', 'i': [1]}},
];

// the frame readers that answer null for a shape they do not take
final _readers = <String, Object? Function(Object?)>{
  'group control': GroupControl.fromWire,
  'poll': PollSpec.parse,
  'album': (v) => AlbumTag.fromWire(v),
  'file set': (v) => AlbumTag.fromWire(v, files: true),
  'shots': ShotsWord.fromWire,
  'group shots': GroupShotsWord.fromWire,
  'photo': PhotoFrame.fromWire,
  'group photo': GroupPhotoFrame.fromWire,
  'zip glance': ZipGlance.fromWire,
  'sticker': StickerWire.parse,
  'sticker ref': StickerRef.parse,
  'need': NeedFrame.fromJson,
  'drop': DropFrame.fromWire,
  'caps': capsFromWire,
  'spans': (v) => spansFromWire(v, 'some words here'),
};

void main() {
  test('every honest envelope reads back its words', () {
    for (final e in _honest) {
      final env = unwrapMessage('$kEnvelopePrefix${jsonEncode(e)}');
      expect(env.message, e['m'], reason: jsonEncode(e));
    }
  });

  test('an envelope of anything reads, never throws', () {
    fuzzRounds('envelope', 400, (r) {
      final String wire;
      switch (r.nextInt(3)) {
        case 0:
          // an honest one with fields swapped for anything
          final e = Map<String, Object?>.of(_honest[r.nextInt(_honest.length)]);
          for (var i = 0; i < 1 + r.nextInt(4); i++) {
            e[anyKey(r)] = anyJson(r);
          }
          wire = '$kEnvelopePrefix${jsonEncode(e)}';
        case 1:
          wire = hurtString(
            '$kEnvelopePrefix${jsonEncode(_honest[r.nextInt(_honest.length)])}',
            r,
          );
        default:
          wire = '$kEnvelopePrefix${jsonEncode(anyJson(r))}';
      }
      final env = unwrapMessage(wire);
      expect(env.message, isA<String>());
      unpad(wire);
    });
  }, timeout: fuzzTimeout);

  test('a frame reader given a bad shape answers null, never a throw', () {
    final names = _readers.keys.toList();
    fuzzRounds('frames', 600, (r) {
      final name = names[r.nextInt(names.length)];
      final v = anyJson(r);
      try {
        _readers[name]!(v);
      } catch (e) {
        throw TestFailure('$name threw $e on ${_short(jsonEncode(v))}');
      }
    });
  }, timeout: fuzzTimeout);

  test('links, invites and previews take anything', () {
    const starts = [
      'kryfo://share?v=4&i=AAAA',
      'kryfo://share?id=apple-bread-cloud&onion=abc.onion&v=3&bundle=QUJD&fc=',
      'kryfo://share?id=a-b-c&onion=x&xpub=00',
      'https://kryfo.app/i#v=4&i=AAAA',
      'geo:52.5,13.4?z=12',
      'https://maps.example/?q=52.5,13.4',
      'see https://a.example/x?y=1 and www.b.example',
      '<html><head><meta property="og:title" content="&amp;&#x41;&#9999999;"><title>t</title>',
    ];
    fuzzRounds('links', 1500, (r) {
      final s = r.nextInt(4) == 0
          ? anyString(r)
          : hurtString(starts[r.nextInt(starts.length)], r);
      final inv = inviteOfLink(s);
      if (inv != null) {
        // one spelling per invite: the link made of it is the one read
        expect(inviteLink(inv), s.trim(), reason: s);
      }
      isV4Link(s);
      parseHaloUri(s);
      linkPartsOf(s);
      firstPlace(s);
      final u = firstUrl(s);
      if (u != null) {
        expect(s.contains(u) || s.toLowerCase().contains(u.toLowerCase()),
            isTrue, reason: 'a url not in the text: $u');
        domainOf(u);
      }
      titleFromHtml(s);
      unescapeHtml(s);
    });
  }, timeout: fuzzTimeout);
}

String _short(String s) => s.length > 200 ? '${s.substring(0, 200)}...' : s;
