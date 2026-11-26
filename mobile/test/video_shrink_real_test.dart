// SPDX-License-Identifier: GPL-3.0-or-later
// a video the phone made smaller (VideoShrink.kt) still goes through the
// send lane's cleaner: the platform's muxer writes the android version and
// its maker's own boxes, and those come off. run on a real phone's output:
// KRYFO_SHRUNK=<path to a shrunk mp4>, skipped without it
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/clean_media.dart';
import 'package:kryfo/mp4_strip.dart';
import 'package:kryfo/photo_quality.dart';
import 'package:kryfo/video_shrink.dart';

void main() {
  final real = Platform.environment['KRYFO_SHRUNK'];

  test(
    'a shrunk real clip comes out of the cleaner with nothing on it',
    () async {
      final dir = Directory.systemTemp.createTempSync('shrunk');
      addTearDown(() => dir.deleteSync(recursive: true));
      final copy = File('${dir.path}/v.mp4')
        ..writeAsBytesSync(File(real!).readAsBytesSync());
      final before = copy.readAsBytesSync();
      expect(
        String.fromCharCodes(before).contains('com.android.version'),
        isTrue,
      );
      final done = await cleanMediaFileHere(copy.path, name: 'video_1.mp4');
      expect(done.how, MediaClean.clean);
      expect(mp4MetadataCountSync(copy.path), 0);
      final after = String.fromCharCodes(copy.readAsBytesSync());
      for (final w in ['com.android.version', 'SEQ_PLAY', 'TRUEBLUE', '©xyz']) {
        expect(after.contains(w), isFalse, reason: w);
      }
    },
    skip: real == null ? 'KRYFO_SHRUNK not set' : false,
  );

  test('standard and light shrink, original goes as it is', () {
    expect(videoDrawOf(PhotoQuality.original), isNull);
    expect(videoDrawOf(PhotoQuality.standard)!.edge, 720);
    expect(videoDrawOf(PhotoQuality.light)!.edge, 480);
  });
}
