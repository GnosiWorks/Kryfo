// SPDX-License-Identifier: GPL-3.0-or-later
// the cleaners read whatever a person picks to send or save, and a received
// file gets forwarded: so they meet pictures and clips cut short, damaged,
// or with sizes that lie. each must end as cleaned bytes or a refusal, in
// bounded time, never as a throw out of the cleaner
import 'dart:io';
import 'dart:math' as math;
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;
import 'package:kryfo/image_strip.dart';
import 'package:kryfo/mp4_strip.dart';

// real phone and library files stay outside the repo: KRYFO_CORPUS names them
final _root = Platform.environment['KRYFO_CORPUS'];

const _corpus = [
  'cleaner-corpus/public/libavif/paris_exif_xmp_icc.jpg',
  'cleaner-corpus/public/libavif/paris_icc_exif_xmp.png',
  'cleaner-corpus/public/libwebp/test.webp',
  'cleaner-corpus/public/libheif/rainbow-451x461.heic',
];

Map<String, Uint8List> _pictures() {
  final out = <String, Uint8List>{
    for (final n in [
      'photo_512.jpg',
      'gallery_gps.jpg',
      'heic_exif_at_end.heic',
      'motion_photo.heic',
      'motion_photo.avif',
    ])
      n: File('test/fixtures/$n').readAsBytesSync(),
  };
  // no gif in either set: a two frame one with a comment and a loop
  final a = img.Image(width: 24, height: 16);
  img.fill(a, color: img.ColorRgb8(200, 30, 30));
  final b = img.Image(width: 24, height: 16);
  img.fill(b, color: img.ColorRgb8(30, 30, 200));
  a.frameDuration = 100;
  b.frameDuration = 100;
  a.addFrame(b);
  out['made.gif'] = img.encodeGif(a);
  if (_root != null) {
    for (final p in _corpus) {
      final f = File('$_root/$p');
      if (f.existsSync()) out[p.split('/').last] = f.readAsBytesSync();
    }
  }
  return out;
}

// damage where the boxes, chunks and markers are, not only in the pixels:
// the head, the tail, and now and then a size of 0xffffffff or 0
Uint8List _hurt(Uint8List src, math.Random r) {
  final m = Uint8List.fromList(src);
  int at() {
    final w = r.nextInt(4);
    if (w == 0) return r.nextInt(math.min(m.length, 4096));
    if (w == 1) return m.length - 1 - r.nextInt(math.min(m.length, 1024));
    return r.nextInt(m.length);
  }

  for (var k = 0; k < 1 + r.nextInt(6); k++) {
    final i = at();
    if (r.nextInt(5) == 0 && i + 4 <= m.length) {
      final v = r.nextBool() ? 0xff : 0;
      m.fillRange(i, i + 4, v);
    } else {
      m[i] = r.nextInt(256);
    }
  }
  return m;
}

// one read of [src]: no throw, bounded time, nothing bigger than it came in
void _strip(String what, Uint8List src) {
  final w = Stopwatch()..start();
  Uint8List? out;
  try {
    out = stripPictureBytes(src);
    photoToSend(src);
  } catch (e) {
    fail('$what: threw $e');
  }
  expect(w.elapsedMilliseconds, lessThan(5000), reason: what);
  if (out != null) {
    expect(out.length, lessThanOrEqualTo(src.length + 1024), reason: what);
  }
}

void main() {
  final pictures = _pictures();

  test('the pictures these are made from clean', () {
    expect(pictures.length, greaterThanOrEqualTo(6));
    for (final e in pictures.entries) {
      expect(
        pictureKind(e.value),
        isNot(PictureKind.other),
        reason: e.key,
      );
      expect(stripPictureBytes(e.value), isNotNull, reason: e.key);
    }
  });

  test(
    'a picture cut anywhere is cleaned or refused, never a throw',
    () {
      for (final e in pictures.entries) {
        final b = e.value;
        final step = math.max(1, b.length ~/ 300);
        for (var n = 0; n < b.length; n += step) {
          _strip('${e.key} cut at $n', Uint8List.sublistView(b, 0, n));
        }
      }
    },
    timeout: const Timeout(Duration(minutes: 5)),
  );

  test(
    'a damaged picture is cleaned or refused, never a throw',
    () {
      final r = math.Random(62);
      for (final e in pictures.entries) {
        for (var i = 0; i < 400; i++) {
          _strip('${e.key} damage $i', _hurt(e.value, r));
        }
      }
    },
    timeout: const Timeout(Duration(minutes: 5)),
  );

  test(
    'a damaged clip is cleaned in place or refused, and never grows',
    () {
      final clip = File('test/fixtures/gopro_hero5_cut.mp4').readAsBytesSync();
      final dir = Directory.systemTemp.createTempSync('strip_hostile');
      addTearDown(() => dir.deleteSync(recursive: true));
      final f = File('${dir.path}/c.mp4');
      final r = math.Random(63);
      void one(String what, Uint8List b) {
        f.writeAsBytesSync(b, flush: true);
        final w = Stopwatch()..start();
        try {
          final done = stripMp4Sync(f.path);
          if (done == true) mp4MetadataCountSync(f.path);
        } catch (e) {
          fail('$what: threw $e');
        }
        expect(w.elapsedMilliseconds, lessThan(5000), reason: what);
        expect(f.lengthSync(), lessThanOrEqualTo(b.length), reason: what);
      }

      one('whole', clip);
      for (var i = 0; i < 300; i++) {
        one('damage $i', _hurt(clip, r));
      }
      final step = clip.length ~/ 150;
      for (var n = 0; n < clip.length; n += step) {
        one('cut at $n', Uint8List.sublistView(clip, 0, n));
      }
    },
    timeout: const Timeout(Duration(minutes: 5)),
  );
}
