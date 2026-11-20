// SPDX-License-Identifier: GPL-3.0-or-later
// the second way to pick photos: the phone's own gallery app, for a photo
// the system picker cannot load (one kept only in the cloud). its copies
// land where the gallery picker's do, cache/<uuid>/<name>, so they are read,
// cleaned and shredded the same way. and for both ways: a pick that comes
// back with nothing, unreadable, or not at all says so in one line, and
// never leaves the sheet waiting
import 'dart:async';

import 'package:flutter/foundation.dart' show visibleForTesting;
import 'package:flutter/services.dart' show MethodChannel;
import 'package:flutter/widgets.dart' show AppLifecycleListener;

import 'dlog.dart';

const _platform = MethodChannel('halo/platform');

/// how a pick from the gallery app ended
enum GalleryEnd { picked, cancelled, unreadable }

class GalleryAnswer {
  final GalleryEnd end;
  // the copies, in the order picked
  final List<String> paths;
  // picked but not read
  final int missed;
  const GalleryAnswer(this.end, {this.paths = const [], this.missed = 0});

  /// the line about a photo not on the phone is owed
  bool get saysNotOnPhone =>
      end == GalleryEnd.unreadable ||
      (end == GalleryEnd.picked && (paths.isEmpty || missed > 0));
}

/// the platform's answer read as a GalleryAnswer. anything it does not
/// know is unreadable
GalleryAnswer galleryAnswerOf(Object? raw) {
  if (raw is! Map) return const GalleryAnswer(GalleryEnd.unreadable);
  final paths = [
    for (final p in (raw['paths'] as List?) ?? const [])
      if (p is String && p.isNotEmpty) p,
  ];
  final missed = raw['missed'] is int ? raw['missed'] as int : 0;
  return switch (raw['state']) {
    'picked' => GalleryAnswer(GalleryEnd.picked, paths: paths, missed: missed),
    'cancelled' => const GalleryAnswer(GalleryEnd.cancelled),
    _ => GalleryAnswer(GalleryEnd.unreadable, missed: missed),
  };
}

/// the gallery app, and its picks copied. its copy gives up on a stalled
/// stream itself; [ask] stands in for the platform in tests
Future<GalleryAnswer> openPhoneGallery({
  @visibleForTesting Future<Object?> Function()? ask,
}) async {
  try {
    final raw =
        await (ask ?? () => _platform.invokeMethod<Object?>('openGallery'))();
    return galleryAnswerOf(raw);
  } catch (e) {
    dlog('gallery app: no answer (${e.runtimeType})');
    return const GalleryAnswer(GalleryEnd.unreadable);
  }
}

/// how long a pick may take once the app is in front again: the picker is
/// closed by then, and only its copy is left
const kPickBackWithin = Duration(seconds: 45);

/// the app came back to the front, after a picker covered it
Future<void> nextResume() {
  final done = Completer<void>();
  late final AppLifecycleListener l;
  l = AppLifecycleListener(
    onResume: () {
      l.dispose();
      if (!done.isCompleted) done.complete();
    },
  );
  return done.future;
}

/// what a pick gave, or [stalled] when it is still not back [within] once
/// [back] says the app is in front again. an answer that comes later goes
/// to [late], so its copies can go
Future<T> pickWithin<T>(
  Future<T> pick, {
  required Future<void> back,
  required T stalled,
  required void Function(T late) late,
  Duration within = kPickBackWithin,
}) {
  final out = Completer<T>();
  var gaveUp = false;
  pick.then(
    (v) {
      if (gaveUp) {
        late(v);
      } else if (!out.isCompleted) {
        out.complete(v);
      }
    },
    onError: (Object e, StackTrace s) {
      if (!out.isCompleted && !gaveUp) out.completeError(e, s);
    },
  );
  back.then((_) {
    Timer(within, () {
      if (out.isCompleted) return;
      gaveUp = true;
      dlog('pick: not back in ${within.inSeconds}s, given up');
      out.complete(stalled);
    });
  }, onError: (_) {});
  return out.future;
}
