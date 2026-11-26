// SPDX-License-Identifier: GPL-3.0-or-later
// one phone-to-phone share, from making the wi-fi to the last download. it
// lives only while its screens are open: leaving, the lock or stop end it,
// and a download already running gets two minutes to finish
import 'dart:async';

import 'package:flutter/foundation.dart';

import '../dlog.dart';
import 'share_api.dart';
import 'share_page.dart';

/// a package kept by this app besides its own file, fetched once over the
/// normal route and checked against the release's sums and key
class ExtraPackage {
  final PackageKind kind;
  final String path;
  final int size;
  const ExtraPackage(this.kind, this.path, this.size);
}

/// the packages kept besides the app's own, for this version
Future<List<ExtraPackage>> Function(String version)? shareExtraPackages;

/// the id a package goes by on the page and in the engine's fetch
String packageId(PackageKind k) => switch (k) {
  PackageKind.arm64 => 'arm64',
  PackageKind.universal => 'universal',
  PackageKind.arm32 => 'arm32',
  PackageKind.x86 => 'x86',
};

// how the 32-bit file's size stands to the 64-bit one's (0.6.3: 86.8 MB
// to 92.8 MB), and to the universal one's (174.0 MB)
const _k32of64 = 0.935;
const _k32ofAll = 0.499;

/// what this phone can hand out, read once per share screen. "Kryfo" is
/// the 64-bit file (or this phone's own), "Kryfo for older phones" the
/// 32-bit one, as on kryfo.app
class SharePack {
  final OwnPackage own;
  final String version;
  final String cert;
  final List<String> words;
  final List<ShareFile> files;
  final PageFile main;
  final PageFile? older;
  // the file still to get, and about how big it is
  final PackageKind? missing;
  final int missingSize;
  const SharePack({
    required this.own,
    required this.version,
    required this.cert,
    required this.words,
    required this.files,
    required this.main,
    this.older,
    this.missing,
    this.missingSize = 0,
  });

  /// the size of this phone's own file
  int get size => own.size;

  /// the file behind a button
  ShareFile fileOf(PageFile f) => files.firstWhere((x) => x.id == f.id);
  String get fileName => 'Kryfo-$version.apk';
}

/// the app's own file, if it may be handed out, plus the other one when it
/// was got. most phones get the 64-bit file, older phones the 32-bit one
Future<SharePack?> loadPack(
  SharePlatform platform,
  ShareServer server, {
  bool strict = kReleaseMode,
}) async {
  final own = await platform.ownPackage();
  if (own == null || !own.shareable(strict: strict)) {
    dlog('share: own file not offered (${own == null ? 'unread' : 'checks'})');
    return null;
  }
  final version = own.version ?? '';
  final words = server.words(own.cert!);
  if (words.length != 4) {
    dlog('share: no words for the file');
    return null;
  }
  final extra =
      await (shareExtraPackages?.call(version) ??
          Future.value(const <ExtraPackage>[]));
  final ownId = packageId(own.kind);
  final files = [
    ShareFile(id: ownId, path: own.path, name: 'Kryfo-$version.apk'),
  ];
  PageFile? first;
  PageFile? second;
  if (own.kind == PackageKind.arm32) {
    second = PageFile(ownId, own.size);
  } else {
    first = PageFile(ownId, own.size);
  }
  for (final e in extra) {
    if (e.kind == PackageKind.arm32 && second == null) {
      files.add(
        ShareFile(id: 'arm32', path: e.path, name: 'Kryfo-$version-older.apk'),
      );
      second = PageFile('arm32', e.size);
    } else if (e.kind == PackageKind.arm64 && first == null) {
      files.add(
        ShareFile(id: 'arm64', path: e.path, name: 'Kryfo-$version.apk'),
      );
      first = PageFile('arm64', e.size);
    }
  }
  final missing = first == null
      ? PackageKind.arm64
      : second == null
      ? PackageKind.arm32
      : null;
  final missingSize = switch (missing) {
    PackageKind.arm64 => (own.size / _k32of64).round(),
    PackageKind.arm32 =>
      (own.size * (own.kind == PackageKind.universal ? _k32ofAll : _k32of64))
          .round(),
    _ => 0,
  };
  return SharePack(
    own: own,
    version: version,
    cert: own.cert!,
    words: words,
    files: files,
    main: first ?? second!,
    older: first == null ? null : second,
    missing: missing,
    missingSize: missingSize,
  );
}

enum ShareStep { starting, join, ownHotspot, page, done, stopped, failed }

enum StopWhy { zero, left, lock, guess }

class ShareSession extends ChangeNotifier {
  ShareSession({
    required this.platform,
    required this.server,
    required this.pack,
    this.poll = const Duration(milliseconds: 300),
    this.grace = const Duration(minutes: 2),
    this.minStarting = const Duration(milliseconds: 1200),
  });

  final SharePlatform platform;
  final ShareServer server;
  final SharePack pack;
  final Duration poll;
  final Duration grace;
  // the arcs stay up long enough to be read, even when android is quick
  final Duration minStarting;

  ShareStep step = ShareStep.starting;
  // the person's own hotspot instead of the small wi-fi
  bool own = false;
  Hotspot? hotspot;
  String? ownIp;
  ShareLink? link;
  ShareStatus status = const ShareStatus();
  StopWhy? why;
  HotspotError? error;
  // goes up each time a download finishes, for the counter's bump
  int bumps = 0;

  Timer? _poll;
  Timer? _watch;
  bool _gone = false;
  bool _sharing = false;
  int _run = 0;

  int get served => status.served;
  ShareProgress? get running =>
      status.active.isEmpty ? null : status.active.first;

  void _set(VoidCallback f) {
    if (_gone) return;
    f();
    notifyListeners();
  }

  /// makes the wi-fi, or asks for the person's own hotspot where the phone
  /// can't. a new start makes a new link
  Future<void> begin() async {
    await _settle();
    final run = ++_run;
    _set(() {
      step = ShareStep.starting;
      status = const ShareStatus();
      link = null;
      why = null;
      error = null;
      hotspot = null;
      own = false;
      ownIp = null;
    });
    platform.onHotspotStopped = _hotspotGone;
    if (!await platform.canMakeWifi()) return _ownHotspot();
    final shown = DateTime.now();
    if (!await platform.askNearby()) return _ownHotspot();
    final (h, e) = await platform.startHotspot();
    final left = minStarting - DateTime.now().difference(shown);
    if (left > Duration.zero) await Future.delayed(left);
    if (run != _run || _gone) {
      if (h != null) await platform.stopHotspot();
      return;
    }
    if (h == null) {
      if (e == HotspotError.old || e == HotspotError.permission) {
        return _ownHotspot();
      }
      _set(() {
        step = ShareStep.failed;
        error = e;
      });
      return;
    }
    await platform.keepScreenOn(true);
    _set(() {
      hotspot = h;
      step = ShareStep.join;
    });
  }

  void _ownHotspot() {
    _set(() {
      own = true;
      step = ShareStep.ownHotspot;
    });
    platform.onSettingsBack = _checkOwn;
    _watch?.cancel();
    _watch = Timer.periodic(const Duration(seconds: 1), (_) => _checkOwn());
    _checkOwn();
  }

  Future<void> _checkOwn() async {
    if (step != ShareStep.ownHotspot) return;
    final ip = await platform.userHotspot();
    if (ip != ownIp) _set(() => ownIp = ip);
  }

  Future<void> openSettings() => platform.openHotspotSettings();

  /// they joined: the page and the files go up on a fresh link
  Future<void> connected() async {
    final ip = hotspot?.ip ?? ownIp;
    if (ip == null) return;
    _watch?.cancel();
    final l = await server.start(
      ip: ip,
      files: pack.files,
      pages: allPages(
        main: pack.main,
        older: pack.older,
        words: pack.words,
        cert: pack.cert,
      ),
      csp: pageCsp(),
    );
    if (_gone) {
      await server.stop(drop: true);
      return;
    }
    if (l == null) {
      await platform.stopHotspot();
      _set(() {
        step = ShareStep.failed;
        error = HotspotError.noIp;
      });
      return;
    }
    _sharing = true;
    await platform.keepScreenOn(true);
    _set(() {
      link = l;
      step = ShareStep.page;
    });
    _poll?.cancel();
    _poll = Timer.periodic(poll, (_) => _tick());
  }

  Future<void> _tick() async {
    if (!_sharing) return;
    final s = await server.status();
    if (!_sharing || _gone) return;
    final more = s.served > status.served;
    _set(() {
      status = s;
      if (more) bumps++;
    });
    if (s.stopped == 'guess') {
      await _end(StopWhy.guess, Duration.zero);
    } else if (s.stopped == 'idle' || s.down) {
      await _end(StopWhy.zero, Duration.zero);
    }
  }

  void _hotspotGone() {
    if (step == ShareStep.join || step == ShareStep.page) {
      unawaited(_end(StopWhy.zero, Duration.zero));
    }
  }

  /// back from their join step: the wi-fi goes, nothing was shared
  Future<void> cancel() async {
    _run++;
    _watch?.cancel();
    if (!own) await platform.stopHotspot();
    await platform.keepScreenOn(false);
  }

  /// "stop sharing": done when someone got it, stopped when nobody did
  Future<void> stop() => _end(StopWhy.zero, grace);

  /// the screen went away, or the lock came up
  Future<void> leave(StopWhy w) => _end(w, grace);

  Future<void> _end(StopWhy w, Duration g) async {
    if (!_sharing) {
      // their own hotspot's step shares nothing yet: it keeps waiting
      if (step == ShareStep.join || step == ShareStep.starting) {
        await cancel();
        // the wi-fi went (the lock, or android): its qr goes with it
        _set(() {
          why = w;
          step = ShareStep.stopped;
        });
      }
      return;
    }
    _run++;
    _watch?.cancel();
    _sharing = false;
    _poll?.cancel();
    final last = await server.status();
    await server.stop(grace: g);
    _set(() {
      if (last.served > status.served) status = last;
      why = w;
      step = w == StopWhy.zero && status.served > 0
          ? ShareStep.done
          : ShareStep.stopped;
    });
    await platform.keepScreenOn(false);
    // a running download keeps the wi-fi until it ends or the grace does
    _cut = false;
    _winding = _windDown(g, own);
  }

  Future<void>? _winding;
  // a new start cuts a grace still running short
  bool _cut = false;

  Future<void> _windDown(Duration g, bool ownHotspot) async {
    final until = DateTime.now().add(g + const Duration(seconds: 2));
    while (!_cut && DateTime.now().isBefore(until)) {
      final s = await server.status();
      if (s.down) break;
      await Future.delayed(const Duration(milliseconds: 500));
    }
    await server.stop(drop: true);
    if (!ownHotspot) await platform.stopHotspot();
    _winding = null;
  }

  // the last share's grace ends before a new one starts, so its wind-down
  // never stops the new server or the new wi-fi
  Future<void> _settle() async {
    final w = _winding;
    if (w == null) return;
    _cut = true;
    await w;
  }

  /// the decoy came up or the app is wiped: everything goes now
  Future<void> stopNow() async {
    _run++;
    _watch?.cancel();
    _poll?.cancel();
    _sharing = false;
    await server.stop(drop: true);
    if (!own) await platform.stopHotspot();
    await platform.keepScreenOn(false);
  }

  @override
  void dispose() {
    // the screen closed under a running share: it ends as when left
    if (_sharing) unawaited(_end(StopWhy.left, grace));
    if (step == ShareStep.join || step == ShareStep.starting) {
      unawaited(cancel());
    }
    _gone = true;
    _poll?.cancel();
    _watch?.cancel();
    platform.onHotspotStopped = null;
    platform.onSettingsBack = null;
    super.dispose();
  }
}
