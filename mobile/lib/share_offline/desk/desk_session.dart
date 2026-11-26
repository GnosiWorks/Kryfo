// SPDX-License-Identifier: GPL-3.0-or-later
// one share from a computer: on this wi-fi or network, or on a small wi-fi
// it makes (wi-fi direct or networkmanager, else windows' own mobile
// hotspot). it lives only while its pane is open: leaving, the lock or
// stop end it, and a download already running gets two minutes to finish
import 'dart:async';

import 'package:flutter/foundation.dart';

import '../share_api.dart';
import '../share_page.dart';
import '../share_session.dart' show StopWhy;
import 'desk_api.dart';

/// what this computer can hand out, read once per share screen
class DeskPack {
  final DeskFile? own;
  // why there is no own file: none, or not matched with the release
  final DeskOwnState ownState;
  final List<DeskFile> android;
  const DeskPack({this.own, this.android = const [], DeskOwnState? ownState})
    : ownState =
          ownState ?? (own == null ? DeskOwnState.none : DeskOwnState.ok);

  bool get any => own != null || android.isNotEmpty;
  DeskFile? get arm64 => _of(DeskKind.arm64);
  DeskFile? get arm32 => _of(DeskKind.arm32);
  DeskFile? _of(DeskKind k) {
    for (final f in android) {
      if (f.kind == k) return f;
    }
    return null;
  }

  /// most phones get the 64-bit file, older phones the 32-bit one, as on
  /// kryfo.app
  DeskFile? get phoneMain => arm64 ?? arm32;
  DeskFile? get phoneOlder => arm64 != null ? arm32 : null;
  List<DeskFile> get all => [?own, ?phoneMain, ?phoneOlder];
}

Future<DeskPack> loadDeskPack(DeskSharePlatform d) async {
  final own = await d.ownInstaller();
  final android = await d.androidFiles();
  return DeskPack(
    own: own.state == DeskOwnState.ok ? own.file : null,
    ownState: own.state,
    android: android,
  );
}

enum DeskMode { lan, small }

enum DeskStep {
  starting,
  join,
  windows,
  page,
  blocked,
  public,
  offline,
  failed,
  done,
  stopped,
}

class DeskShareSession extends ChangeNotifier {
  DeskShareSession({
    required this.desk,
    required this.server,
    required this.pack,
    required this.mode,
    this.poll = const Duration(milliseconds: 300),
    this.grace = const Duration(minutes: 2),
    this.minStarting = const Duration(milliseconds: 1200),
    this.unreached = const Duration(seconds: 30),
  });

  final DeskSharePlatform desk;
  final ShareServer server;
  final DeskPack pack;
  DeskMode mode;
  final Duration poll;
  final Duration grace;
  final Duration minStarting;
  // no visit at all for this long: the other device can't reach us
  final Duration unreached;

  DeskStep step = DeskStep.starting;
  DeskHotspot? hotspot;
  // windows' own mobile hotspot instead of one kryfo made
  bool viaWindows = false;
  String? windowsIp;
  ShareLink? link;
  ShareStatus status = const ShareStatus();
  StopWhy? why;
  int bumps = 0;

  Timer? _poll;
  Timer? _watch;
  Timer? _reach;
  bool _gone = false;
  bool _sharing = false;
  int _run = 0;

  int get served => status.served;
  ShareProgress? get running =>
      status.active.isEmpty ? null : status.active.first;
  bool get small => mode == DeskMode.small;

  void _set(VoidCallback f) {
    if (_gone) return;
    f();
    notifyListeners();
  }

  void _reset() {
    status = const ShareStatus();
    link = null;
    why = null;
    hotspot = null;
    viaWindows = false;
    windowsIp = null;
  }

  /// starts the way picked; a new start makes a new link
  Future<void> begin() async {
    await _settle();
    final run = ++_run;
    _set(() {
      step = DeskStep.starting;
      _reset();
    });
    if (mode == DeskMode.lan) {
      final r = await desk.route();
      if (run != _run || _gone) return;
      if (r.ip == null) return _set(() => step = DeskStep.offline);
      if (r.public) return _set(() => step = DeskStep.public);
      return _open(r.ip!, run);
    }
    final shown = DateTime.now();
    final h = await desk.startHotspot();
    final left = minStarting - DateTime.now().difference(shown);
    if (left > Duration.zero) await Future.delayed(left);
    if (run != _run || _gone) {
      if (h != null) await desk.stopHotspot();
      return;
    }
    if (h != null) {
      return _set(() {
        hotspot = h;
        step = DeskStep.join;
      });
    }
    if (desk.os == DeskOs.windows) return _windows();
    _set(() => step = DeskStep.failed);
  }

  // windows could not make one itself: its own mobile hotspot, one switch
  void _windows() {
    _set(() {
      viaWindows = true;
      step = DeskStep.windows;
    });
    _watch?.cancel();
    _watch = Timer.periodic(const Duration(seconds: 1), (_) => _checkWindows());
    _checkWindows();
  }

  Future<void> _checkWindows() async {
    if (step != DeskStep.windows) return;
    final ip = await desk.windowsHotspot();
    if (ip != windowsIp) _set(() => windowsIp = ip);
  }

  Future<void> openSettings() => desk.openHotspotSettings();

  /// they joined, or the hotspot is on: the page goes up on a fresh link
  Future<void> connected() async {
    final ip = hotspot?.ip ?? windowsIp;
    if (ip == null) return;
    _watch?.cancel();
    await _open(ip, _run);
  }

  /// the android file goes out only on a wi-fi this computer made (its own
  /// or windows' mobile hotspot): on a shared network anyone could swap it,
  /// and the 4 words can't catch a copy built to fool
  bool get phones => mode == DeskMode.small;

  /// what this share hands out
  List<DeskFile> get files => phones ? pack.all : [?pack.own];

  List<ShareFile> get _files => [
    for (final f in files)
      ShareFile(id: f.id, path: f.path, name: f.name, mime: f.mime),
  ];

  Map<String, String> pages() {
    final own = pack.own;
    final main = phones ? pack.phoneMain : null;
    final older = phones ? pack.phoneOlder : null;
    return deskPages(
      own: own == null
          ? null
          : PageDesk(
              id: own.id,
              name: '',
              file: own.name,
              size: own.size,
              hexStart: own.hexStart,
              words: own.words,
              windows: own.kind == DeskKind.windows,
            ),
      main: main == null ? null : PageFile(main.id, main.size),
      older: older == null ? null : PageFile(older.id, older.size),
      words: main?.words ?? kReleaseWords,
      cert: main?.digest ?? kReleaseCert,
      withheld: !phones && pack.phoneMain != null,
    );
  }

  Future<void> _open(String ip, int run) async {
    final l = await server.start(
      ip: ip,
      files: _files,
      pages: pages(),
      csp: pageCsp(),
    );
    if (_gone || run != _run) {
      await server.stop(drop: true);
      return;
    }
    if (l == null) {
      if (small) await desk.stopHotspot();
      return _set(() => step = DeskStep.failed);
    }
    _sharing = true;
    _set(() {
      link = l;
      step = DeskStep.page;
    });
    _poll?.cancel();
    _poll = Timer.periodic(poll, (_) => _tick());
    _reach?.cancel();
    _reach = Timer(unreached, _unreached);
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

  // nobody came at all: a firewall, or two networks. the page goes down
  Future<void> _unreached() async {
    if (!_sharing || status.visits > 0) return;
    final s = await server.status();
    if (!_sharing || s.visits > 0 || s.active.isNotEmpty) return;
    _sharing = false;
    _poll?.cancel();
    await server.stop(drop: true);
    if (small && !viaWindows) await desk.stopHotspot();
    _set(() => step = DeskStep.blocked);
  }

  /// back from the join step: the wi-fi goes, nothing was shared
  Future<void> cancel() async {
    _run++;
    _watch?.cancel();
    if (small && !viaWindows) await desk.stopHotspot();
  }

  /// "stop sharing": done when someone got it, stopped when nobody did
  Future<void> stop() => _end(StopWhy.zero, grace);

  /// the pane closed, or the lock came up
  Future<void> leave(StopWhy w) => _end(w, grace);

  Future<void> _end(StopWhy w, Duration g) async {
    if (!_sharing) {
      if (step == DeskStep.join ||
          step == DeskStep.starting ||
          step == DeskStep.windows) {
        await cancel();
        _set(() {
          why = w;
          step = DeskStep.stopped;
        });
      }
      return;
    }
    _run++;
    _watch?.cancel();
    _reach?.cancel();
    _sharing = false;
    _poll?.cancel();
    final last = await server.status();
    await server.stop(grace: g);
    _set(() {
      if (last.served > status.served) status = last;
      why = w;
      step = w == StopWhy.zero && status.served > 0
          ? DeskStep.done
          : DeskStep.stopped;
    });
    _cut = false;
    _winding = _windDown(g, small && !viaWindows);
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
    if (ownHotspot) await desk.stopHotspot();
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

  /// a wipe, or the decoy: everything goes now
  Future<void> stopNow() async {
    _run++;
    _watch?.cancel();
    _poll?.cancel();
    _reach?.cancel();
    _sharing = false;
    await server.stop(drop: true);
    if (small && !viaWindows) await desk.stopHotspot();
  }

  @override
  void dispose() {
    if (_sharing) unawaited(_end(StopWhy.left, grace));
    if (step == DeskStep.join ||
        step == DeskStep.starting ||
        step == DeskStep.windows) {
      unawaited(cancel());
    }
    _gone = true;
    _poll?.cancel();
    _watch?.cancel();
    _reach?.cancel();
    super.dispose();
  }
}
