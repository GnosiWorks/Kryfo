// SPDX-License-Identifier: GPL-3.0-or-later
// what a computer may hand the developer's phone to send: words with a
// reply, a link's title or a timer, or one word on a message. anything
// else, or two words at once, is no answer
import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/devices/own_answer.dart';

String _f(Map<String, Object?> j) => 'halo/1:${jsonEncode(j)}';

void main() {
  test('words, with a reply, a link\'s title and a timer', () {
    expect(
      ownAnswerOf(_f({'m': 'a day', 'u': 'u-2', 'b': 86400}))!.burn,
      86400,
    );
    final a = ownAnswerOf(
      _f({
        'm': 'see the site',
        'u': 'u-1',
        'q': 'u-0',
        'b': 3600,
        'pv': {'url': 'https://kryfo.app', 'title': 'Kryfo', 'by': 'sender'},
        'w': 1,
        'h': 'me',
        'pw': 3,
      }),
    )!;
    expect(a.kind, AnswerKind.text);
    expect(a.uid, 'u-1');
    expect(a.reply, 'u-0');
    expect(a.burn, 3600);
    expect(a.preview!['title'], 'Kryfo');
  });

  test('one word on a message: a reaction, an edit, a take-back', () {
    expect(
      ownAnswerOf(
        _f({
          'm': '',
          'r': {'u': 'u-1', 'e': '👍'},
        }),
      )!.kind,
      AnswerKind.reaction,
    );
    expect(
      ownAnswerOf(
        _f({
          'm': '',
          'ed': {'u': 'u-1', 'm': 'new'},
        }),
      )!.text,
      'new',
    );
    expect(ownAnswerOf(_f({'m': '', 'un': 'u-1'}))!.kind, AnswerKind.takeBack);
  });

  test('never two words at once, nor words beside one', () {
    for (final j in <Map<String, Object?>>[
      {
        'm': '',
        'r': {'u': 'u-1', 'e': '1'},
        'un': 'u-1',
      },
      {
        'm': '',
        'ed': {'u': 'u-1', 'm': 'x'},
        'r': {'u': 'u-1', 'e': '1'},
      },
      {'m': 'hi', 'u': 'u-2', 'un': 'u-1'},
      {
        'm': '',
        'u': 'u-2',
        'r': {'u': 'u-1', 'e': '1'},
      },
    ]) {
      expect(ownAnswerOf(_f(j)), isNull, reason: '$j');
    }
  });

  test('nothing else: files, stickers, polls, cards, groups, odd shapes', () {
    for (final j in <Map<String, Object?>>[
      {'m': 'f', 'u': 'u-1', 'f': 'AAAA'},
      {'m': 'f', 'u': 'u-1', 'st': 'fokia:1'},
      {'m': 'f', 'u': 'u-1', 'pi': 1},
      {'m': 'f', 'u': 'u-1', 'g': 'g1'},
      {
        'm': 'f',
        'u': 'u-1',
        'pv': {'url': 'x', 'img': 'AAAA'},
      },
      {'m': 'f', 'u': 'u-1', 'pv': 'x'},
      {'m': 'f', 'u': 'u:1'},
      {'m': 'f'},
      {'m': '  ', 'u': 'u-1'},
      {'m': 'f', 'u': 'u-1', 'q': 'a b'},
      {'m': 'f', 'u': 'u-1', 'b': 0},
      // a computer's clock is an hour at least, one of the composer's
      {'m': 'f', 'u': 'u-1', 'b': 30},
      {'m': 'f', 'u': 'u-1', 'b': 300},
      {'m': 'f', 'u': 'u-1', 'b': 7200},
      {
        'm': '',
        'r': {'u': 'u-1', 'e': 'x' * 33},
      },
      {
        'm': '',
        'ed': {'u': 'u-1', 'm': ' '},
      },
    ]) {
      expect(ownAnswerOf(_f(j)), isNull, reason: '$j');
    }
    expect(ownAnswerOf('not a frame'), isNull);
    expect(ownAnswerOf('halo/1:[1]'), isNull);
  });

  group('a picture, a sticker or a file (ownMediaOf)', () {
    test('a picture whole, and a file in slices, with what rides along', () {
      final p = ownMediaOf(
        _f({
          'm': 'look',
          'u': 'u-p',
          'i': 'AAAA',
          'q': 'u-0',
          'b': 3600,
          'sv': 1,
          'gf': 1,
          'sc': 1,
          'w': 1,
          'h': 'me',
          'pw': 3,
        }),
      )!;
      expect(p.kind, MediaKind.picture);
      expect((p.index, p.total), (0, 1));
      expect(
        (p.reply, p.burn, p.spoiler, p.gif, p.secure),
        ('u-0', 3600, true, true, true),
      );
      final f = ownMediaOf(
        _f({
          'm': '',
          'u': 'u-f',
          'f': 'AAAA',
          'fn': 'notes.pdf',
          'mid': 'u-f',
          'ci': 2,
          'ct': 3,
          'cr': 1,
          'fa': {'id': '0123456789abcdef', 'n': 2, 'i': 0},
        }),
      )!;
      expect(f.kind, MediaKind.file);
      expect(f.fileName, 'notes.pdf');
      expect((f.index, f.total), (2, 3));
      expect(f.album?.files, isTrue);
    });

    test('a sticker is a word: no bytes, no slices', () {
      final s = ownMediaOf(_f({'m': '', 'u': 'u-s', 'st': 'fokia:3:1'}))!;
      expect(s.kind, MediaKind.sticker);
      expect(s.sticker, 'fokia:3:1');
      for (final j in <Map<String, Object?>>[
        {'u': 'u-s', 'st': 'fokia:3:1', 'i': 'AAAA'},
        {'u': 'u-s', 'st': 'fokia:3:1', 'mid': 'u-s', 'ci': 0, 'ct': 1},
        {'u': 'u-s', 'st': 'not a sticker'},
      ]) {
        expect(ownMediaOf(_f(j)), isNull, reason: '$j');
      }
    });

    test('never a voice note, a file on the files service, a poll, an '
        'introduction, a group word, a preview picture or two kinds', () {
      for (final j in <Map<String, Object?>>[
        {'u': 'u-1', 'f': 'AAAA', 'fn': 'v.opus', 'vo': 1},
        {'u': 'u-2', 'f': 'AAAA', 'fn': 'v.opus', 'vd': 1},
        {
          'u': 'u-3',
          'fn': 'a.zip',
          'bl': {'h': 'f1'},
        },
        {'u': 'u-4', 'i': 'AAAA', 'pl': {}},
        {
          'u': 'u-5',
          'i': 'AAAA',
          'in': {'h': 'x'},
        },
        {'u': 'u-6', 'i': 'AAAA', 'g': 'g1'},
        {'u': 'u-7', 'i': 'AAAA', 'pi': 1},
        {'u': 'u-8', 'i': 'AAAA', 'f': 'AAAA', 'fn': 'a'},
        {'u': 'u-9', 'm': 'words alone'},
        {
          'u': 'u-10',
          'i': 'AAAA',
          'r': {'u': 'x', 'e': '1'},
        },
        {'u': 'u-11', 'i': 'AAAA', 'b': 5},
        {'u': 'u-12', 'f': 'AAAA'},
        {'u': 'u-13', 'i': 'AAAA', 'fn': 'a.jpg'},
        {'u': 'u-14', 'f': 'AAAA', 'fn': '../x'},
        {'u': 'u-15', 'f': 'AAAA', 'fn': 'a\u0000b'},
        {'u': 'u 16', 'i': 'AAAA'},
        {'u': 'u-17', 'i': ''},
        {'u': 'u-18', 'i': 'A' * 16388},
      ]) {
        expect(ownMediaOf(_f(j)), isNull, reason: '${j['u']}');
      }
    });

    test('slices: their own uid, in place, a picture at most 8 MiB, a file '
        'at most 15 MiB', () {
      Map<String, Object?> s(int ci, int ct, {String mid = 'u-1'}) => {
        'u': 'u-1',
        'i': 'AAAA',
        'mid': mid,
        'ci': ci,
        'ct': ct,
      };
      expect(ownMediaOf(_f(s(0, 2))), isNotNull);
      expect(ownMediaOf(_f(s(2, 2))), isNull);
      expect(ownMediaOf(_f(s(-1, 2))), isNull);
      expect(ownMediaOf(_f(s(0, 2, mid: 'u-2'))), isNull);
      expect(ownMediaOf(_f(s(0, kAnswerPictureSlices))), isNotNull);
      expect(ownMediaOf(_f(s(0, kAnswerPictureSlices + 1))), isNull);
      Map<String, Object?> f(int ct) => {
        'u': 'u-1',
        'f': 'AAAA',
        'fn': 'a.mp4',
        'mid': 'u-1',
        'ci': 0,
        'ct': ct,
      };
      expect(ownMediaOf(_f(f(kAnswerFileSlices))), isNotNull);
      expect(ownMediaOf(_f(f(kAnswerFileSlices + 1))), isNull);
    });

    test('words alone are no media, and media no words', () {
      expect(ownMediaOf(_f({'u': 'u-1', 'm': 'hi'})), isNull);
      expect(ownAnswerOf(_f({'u': 'u-1', 'm': '', 'i': 'AAAA'})), isNull);
    });
  });
}
