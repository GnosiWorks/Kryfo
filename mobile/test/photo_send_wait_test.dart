// SPDX-License-Identifier: GPL-3.0-or-later
// a photo on its way says why it waits: connecting while the connection
// is not up, preparing while its proof is ground or the files service asks
// its work, then its share. and the steps before the upload, timed on real
// phone photos, stay short next to the wait for the connection
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/image_strip.dart' show cleanSavedPhoto;
import 'package:kryfo/l10n/l10n.dart';
import 'package:kryfo/media_progress.dart';
import 'package:kryfo/media_send.dart';
import 'package:kryfo/message_envelope.dart' show grindPow, powBits;
import 'package:path/path.dart' as p;

// real phone files stay outside the repo: KRYFO_CORPUS names their folder
final _root = Platform.environment['KRYFO_CORPUS'];
final _noCorpus = _root == null ? 'needs KRYFO_CORPUS' : null;
final _corpus = p.join(_root ?? '', 'cleaner-corpus', 'samsung');

void main() {
  tearDown(() {
    for (final u in ['w1', 'w2', 'w3']) {
      mediaProgressEnd(u);
    }
    stopMediaSweeper();
  });

  test('connecting while it waits for the connection, then preparing, then '
      'its share', () {
    expect(sendProgressText('w1'), isNull);
    mediaWaitingNetSet('w1', true);
    expect(sendProgressText('w1'), l10n.bridgesConnectingDots);
    mediaWaitingNetSet('w1', false);
    expect(sendProgressText('w1'), isNull);
    mediaProgressStart('w1', bytes: 3000000);
    expect(sendProgressText('w1'), l10n.mediaProgressPreparingNow);
    mediaProgressUpdate('w1', 0.42);
    mediaPreparingSet('w1', true);
    expect(sendProgressText('w1'), l10n.mediaProgressPreparingNow);
    mediaPreparingSet('w1', false);
    expect(sendProgressText('w1'), '42%');
  });

  test('a gif or a voice note says connecting, and no share', () {
    mediaWaitingNetSet('w1', true);
    expect(sendProgressText('w1'), l10n.bridgesConnectingDots);
    mediaWaitingNetSet('w1', false);
    mediaProgressStart('w1', quiet: true);
    mediaProgressUpdate('w1', 0.5);
    expect(sendProgressText('w1'), isNull);
  });

  test('an album says connecting while any of it waits, never a share', () {
    mediaProgressStart('w1');
    mediaProgressUpdate('w1', 0.3);
    expect(sendProgressText('w1', album: ['w1', 'w2']), isNull);
    mediaWaitingNetSet('w2', true);
    expect(
      sendProgressText('w1', album: ['w1', 'w2']),
      l10n.bridgesConnectingDots,
    );
  });

  test('the end of a send lets go of its wait', () {
    mediaWaitingNetSet('w3', true);
    mediaProgressEnd('w3');
    expect(mediaWaitingNet, isNot(contains('w3')));
  });

  test('the send marks the wait for the connection and the proof', () {
    final src = File('lib/media_send.dart').readAsStringSync();
    final wait = src.indexOf('mediaWaitingNetSet(msgUid, true)');
    final loop = src.indexOf('while (!appState.torReady');
    expect(wait, greaterThan(0));
    expect(wait, lessThan(loop));
    expect(src, contains('mediaWaitingNetSet(msgUid, false)'));
    final pow = src.indexOf('pow = await mediaPow(caption)');
    expect(
      src.lastIndexOf('mediaPreparingSet(msgUid, true)', pow),
      greaterThan(loop),
    );
  });

  // the steps before the upload, timed: what a phone does before a byte
  // goes. printed for the lane notes; the bounds are loose, for a pc
  test('the clean and the proof on real phone photos', () async {
    final tmp = await Directory.systemTemp.createTemp('photo-time');
    addTearDown(() => tmp.delete(recursive: true));
    for (final name in ['20261022_135215.jpg', '20261022_135238.jpg']) {
      final f = await File(p.join(_corpus, name)).copy(p.join(tmp.path, name));
      final bytes = await f.length();
      final w = Stopwatch()..start();
      final cleaned = await cleanSavedPhoto(f.path);
      final cleanMs = w.elapsedMilliseconds;
      expect(cleaned, isNotNull);
      // a clean file is not cleaned again: an outbox pass costs a read
      w.reset();
      expect(await cleanSavedPhoto(f.path), isFalse);
      final againMs = w.elapsedMilliseconds;
      final slices = await mediaSliceCount(f.path);
      // ignore: avoid_print
      print(
        'time $name ${bytes ~/ 1024} kB: clean ${cleanMs}ms, '
        'again ${againMs}ms, $slices slices',
      );
      expect(cleanMs, lessThan(20000));
    }
    final seed = 'time-${DateTime.now().microsecondsSinceEpoch}';
    final w = Stopwatch()..start();
    grindPow(seed, powBits);
    final grindMs = w.elapsedMilliseconds;
    w.reset();
    await mediaPow(seed);
    await mediaPow(seed);
    final keptMs = w.elapsedMilliseconds;
    // ignore: avoid_print
    print('time pow $powBits bits: grind ${grindMs}ms, first and kept ${keptMs}ms');
  }, skip: _noCorpus);
}
