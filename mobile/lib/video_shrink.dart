// SPDX-License-Identifier: GPL-3.0-or-later
// a video made smaller before it goes, as a photo is: standard is about
// 720p, light about 480p, original (hd) goes as it was taken. all on the
// phone (VideoShrink.kt): android's own codecs, no network. the new file
// is written from the frames and the sound alone, so the place, the time
// taken and the phone never reach it; the send lane cleans it after all
// the same. a computer has no codec to call without bundling one, so it
// sends videos as they are, and the sheet says so
import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart' show visibleForTesting;
import 'package:flutter/services.dart';
import 'package:path/path.dart' as p;

import 'desktop/desktop_mode.dart' show onDesktop;
import 'dlog.dart';
import 'media_progress.dart' show mediaPreparingSet, mediaShrinkSet;
import 'media_send.dart' show mediaCancelled;
import 'photo_quality.dart';
import 'shred.dart' show shredFile;

/// the short side and the video bitrate a quality shrinks to. null: as it is
typedef VideoDraw = ({int edge, int bitrate});

const kStandardVideo = (edge: 720, bitrate: 1100000);
const kLightVideo = (edge: 480, bitrate: 600000);

VideoDraw? videoDrawOf(PhotoQuality q) => switch (q) {
  PhotoQuality.original => null,
  PhotoQuality.standard => kStandardVideo,
  PhotoQuality.light => kLightVideo,
};

/// this device can make a video smaller
bool get videoShrinkHere =>
    videoShrinkHereForTest ?? (Platform.isAndroid && !onDesktop);

@visibleForTesting
bool? videoShrinkHereForTest;

/// what a video of [seconds] about weighs at [q], sound included; null
/// when it goes as it is
int? videoSizeAbout(double seconds, PhotoQuality q) {
  final d = videoDrawOf(q);
  if (d == null || !videoShrinkHere || seconds <= 0) return null;
  // android 12 and later hold a rate floor of their own, about 2.5 mbit
  // at 720p and 1.5 at 480p; the sound is a phone's 256 kbit aac
  final rate = d.edge >= 720 ? 2500000 : 1500000;
  return ((rate + 256000) / 8 * seconds * 1.02).round();
}

const _channel = MethodChannel('kryfo/shrink');

/// the platform's call, behind a seam for the tests
@visibleForTesting
Future<String> Function(Map<String, Object> args) shrinkCall = (a) async =>
    await _channel.invokeMethod<String>('shrink', a) ?? 'error: none';

/// how far the shrink under way is, behind a seam for the tests
@visibleForTesting
Future<double> Function() shrinkProgressCall = videoShrinkProgress;

/// how far the shrink under way is, 0 to 1
Future<double> videoShrinkProgress() async {
  try {
    return await _channel.invokeMethod<double>('progress') ?? 0;
  } catch (_) {
    return 0;
  }
}

/// stops the shrink under way
Future<void> cancelVideoShrink() async {
  try {
    await _channel.invokeMethod<void>('cancel');
  } catch (_) {}
}

/// what a shrink came to: the smaller file, or none (it goes as it is),
/// or stopped by the person, when nothing goes
typedef Shrunk = ({String? path, bool stopped});

// the codec takes one video at a time: the rest wait their turn
Future<void> _turn = Future.value();

/// [path] made smaller at [q], into a new file beside it. null path: it
/// goes as it is (original, a computer, a codec that will not, or a result
/// no smaller). [uid]'s bubble shows it being prepared, and a stop on it
/// ends the shrink and the send. never throws
Future<Shrunk> shrinkVideo(String path, PhotoQuality q, {String? uid}) {
  final d = videoDrawOf(q);
  if (d == null || !videoShrinkHere) {
    return Future.value((path: null, stopped: false));
  }
  final done = _turn.then((_) => _shrinkNow(path, d, uid));
  _turn = done.then((_) {}, onError: (_) {});
  return done;
}

Future<Shrunk> _shrinkNow(String path, VideoDraw d, String? uid) async {
  if (uid != null && mediaCancelled.contains(uid)) {
    return (path: null, stopped: true);
  }
  final out = p.join(
    p.dirname(path),
    'shrunk_${DateTime.now().microsecondsSinceEpoch}.mp4',
  );
  var done = false;
  if (uid != null) {
    mediaPreparingSet(uid, true);
    mediaShrinkSet(uid, 0);
  }
  // a stop on the bubble stops the codec
  final watch = uid == null
      ? null
      : Timer.periodic(const Duration(milliseconds: 400), (_) async {
          if (mediaCancelled.contains(uid)) unawaited(cancelVideoShrink());
          // the codec's place in the clip, as "Preparing · 42%"
          final v = await shrinkProgressCall();
          if (!done) mediaShrinkSet(uid, v.clamp(0.0, 0.99));
        });
  try {
    final r = await shrinkCall({
      'in': path,
      'out': out,
      'edge': d.edge,
      'bitrate': d.bitrate,
    });
    final f = File(out);
    if (r == 'error: cancelled' ||
        (uid != null && mediaCancelled.contains(uid))) {
      await _drop(out);
      return (path: null, stopped: true);
    }
    if (r != 'ok' || !await f.exists()) {
      dlog('video shrink: $r');
      await _drop(out);
      return (path: null, stopped: false);
    }
    // a clip already small keeps its own bytes
    if (await f.length() >= await File(path).length()) {
      await _drop(out);
      return (path: null, stopped: false);
    }
    return (path: out, stopped: false);
  } catch (e) {
    dlog('video shrink: ${e.runtimeType}');
    await _drop(out);
    return (path: null, stopped: false);
  } finally {
    done = true;
    watch?.cancel();
    if (uid != null) {
      mediaPreparingSet(uid, false);
      mediaShrinkSet(uid, null);
    }
  }
}

Future<void> _drop(String path) async {
  try {
    if (await File(path).exists()) await shredFile(path);
  } catch (_) {}
}
