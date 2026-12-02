// SPDX-License-Identifier: GPL-3.0-or-later
// a gif picked from the gallery goes as a gif: never drawn again (that
// would leave one still frame), its comment and xmp off, its frames and
// loop kept, named .gif so it plays with the gif tag. run on a real gif
// from disk (KRYFO_CORPUS/telegram-study), skipped without it
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/image_strip.dart';
import 'package:kryfo/picked.dart';
import 'package:kryfo/picture_convert.dart';

// the image blocks of a gif: one per frame
int _frames(Uint8List b) {
  var n = 0;
  for (var i = 0; i + 1 < b.length; i++) {
    // an image descriptor follows a graphic control block's end
    if (b[i] == 0x00 && b[i + 1] == 0x2C) n++;
  }
  return n;
}

bool _has(Uint8List b, List<int> needle) {
  outer:
  for (var i = 0; i + needle.length <= b.length; i++) {
    for (var j = 0; j < needle.length; j++) {
      if (b[i + j] != needle[j]) continue outer;
    }
    return true;
  }
  return false;
}

void main() {
  final corpus = Platform.environment['KRYFO_CORPUS'];
  final path = '$corpus/telegram-study/telegram/chat-folders-2020.gif';
  final real = corpus != null && File(path).existsSync();

  test(
    'a real gif through the gallery lane stays a moving gif',
    () async {
      final raw = File(path).readAsBytesSync();
      // a comment, as an editor leaves one, put in after the header
      final withComment = Uint8List.fromList([
        ...raw.sublist(0, 13 + _palette(raw)),
        0x21,
        0xFE,
        5,
        ...'hello'.codeUnits,
        0,
        ...raw.sublist(13 + _palette(raw)),
      ]);
      // the gallery's read keeps it as it is
      final read = await readPickedPhotos(
        [],
        shrink: (b) async => throw StateError('a gif is never drawn'),
        drop: (_) async {},
      );
      expect(read, isEmpty);
      expect(pictureKind(withComment), PictureKind.gif);
      final sent = await photoLaneBytes(withComment);
      expect(sent, isNotNull);
      expect(pictureKind(sent!), PictureKind.gif);
      expect(pictureExt(sent), 'gif');
      expect(_has(sent, 'hello'.codeUnits), isFalse);
      expect(_frames(sent), _frames(raw));
      expect(_frames(sent), greaterThan(1));
      expect(sent.length, lessThanOrEqualTo(kGifMostBytes));
    },
    skip: real ? false : 'no real gif here',
  );
}

// the global colour table's length, from the header's packed byte
int _palette(Uint8List b) =>
    (b[10] & 0x80) == 0 ? 0 : 3 * (1 << ((b[10] & 7) + 1));
