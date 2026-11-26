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
import 'package:kryfo/l10n/l10n.dart';
import 'package:kryfo/l10n/numbers.dart' show percent;
import 'package:kryfo/media_progress.dart' show sendProgressText;
import 'package:kryfo/media_send.dart' show mediaCancelled;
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

  group('the shrink, on the platform seam', () {
    late Directory dir;
    late File src;
    final calls = <Map<String, Object>>[];
    var running = 0, most = 0;
    setUp(() {
      dir = Directory.systemTemp.createTempSync('shrink');
      src = File('${dir.path}/in.mov')..writeAsBytesSync(List.filled(4000, 1));
      calls.clear();
      running = most = 0;
      videoShrinkHereForTest = true;
      shrinkCall = (a) async {
        calls.add(a);
        running++;
        most = running > most ? running : most;
        await Future<void>.delayed(const Duration(milliseconds: 30));
        running--;
        File(a['out']! as String).writeAsBytesSync(List.filled(1000, 2));
        return 'ok';
      };
    });
    tearDown(() {
      videoShrinkHereForTest = null;
      mediaCancelled.clear();
      dir.deleteSync(recursive: true);
    });

    test('original never calls the codec', () async {
      final r = await shrinkVideo(src.path, PhotoQuality.original);
      expect(r.path, isNull);
      expect(calls, isEmpty);
    });

    test('standard asks for 720 and gets the smaller file', () async {
      final r = await shrinkVideo(src.path, PhotoQuality.standard, uid: 'u1');
      expect(calls.single['edge'], 720);
      expect(File(r.path!).lengthSync(), 1000);
      expect(r.stopped, isFalse);
    });

    test('two at once wait their turn: the codec takes one', () async {
      await Future.wait([
        shrinkVideo(src.path, PhotoQuality.standard),
        shrinkVideo(src.path, PhotoQuality.light),
      ]);
      expect(calls, hasLength(2));
      expect(most, 1);
    });

    test('its place shows as preparing with a percent, gone after', () async {
      shrinkProgressCall = () async => 0.42;
      addTearDown(() => shrinkProgressCall = videoShrinkProgress);
      shrinkCall = (a) async {
        await Future<void>.delayed(const Duration(milliseconds: 900));
        expect(
          sendProgressText('u9'),
          '${l10n.mediaProgressPreparingNow} · ${percent(0.42)}',
        );
        File(a['out']! as String).writeAsBytesSync(List.filled(1000, 2));
        return 'ok';
      };
      await shrinkVideo(src.path, PhotoQuality.standard, uid: 'u9');
      expect(sendProgressText('u9'), isNull);
    });

    test('a stop on the bubble: nothing goes', () async {
      mediaCancelled.add('u2');
      final r = await shrinkVideo(src.path, PhotoQuality.standard, uid: 'u2');
      expect(r.stopped, isTrue);
      expect(r.path, isNull);
    });

    test('a codec that will not: it goes as it is', () async {
      shrinkCall = (_) async => 'error: sound';
      final r = await shrinkVideo(src.path, PhotoQuality.standard);
      expect(r.path, isNull);
      expect(r.stopped, isFalse);
      expect(dir.listSync().length, 1);
    });
  });

  test('standard and light shrink, original goes as it is', () {
    expect(videoDrawOf(PhotoQuality.original), isNull);
    expect(videoDrawOf(PhotoQuality.standard)!.edge, 720);
    expect(videoDrawOf(PhotoQuality.light)!.edge, 480);
  });
}
