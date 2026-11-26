// SPDX-License-Identifier: GPL-3.0-or-later
// a language pack's download, shared by the settings page and the chat's
// sheet. the engine fetches over tor, or on fast straight from our relay,
// and checks the pins; this side starts and polls it, and only from a tap
import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:path/path.dart' as p;

import '../transfers.dart' show unmeteredNow;
import 'catalog.dart';
import 'engine_bridge.dart';

enum DlPhase {
  // not looked at yet
  unknown,
  // not on the phone
  absent,
  // wi-fi only is on and the phone is not on wi-fi
  wifiNeeded,
  // asked, the engine not answered yet
  starting,
  running,
  // stopped or cut part way: the next start picks up from there
  paused,
  failed,
  installed,
}

enum DlFail {
  // tor is not up, and on fast the direct way did not answer either
  noTor,
  // the host or the circuit: a retry may do
  network,
  // a file did not match its pin and was thrown away
  badFile,
  // this build's engine cannot download
  noEngine,
  // the phone had no room for it: a retry fails the same way until there is
  noSpace,
}

// what a running download says beyond its count
enum DlNote {
  // on tor, and tor is not connected yet
  waitingTor,
  // no byte came for a minute; it keeps trying
  stalled,
}

@immutable
class DlState {
  final DlPhase phase;
  final int done;
  final int total;
  final DlFail? fail;
  // what its files take now, whole or in part
  final int onDisk;
  // only while it runs
  final DlNote? note;
  const DlState(
    this.phase, {
    this.done = 0,
    this.total = 0,
    this.fail,
    this.onDisk = 0,
    this.note,
  });

  bool get busy => phase == DlPhase.starting || phase == DlPhase.running;
  double? get share => total > 0 ? (done / total).clamp(0.0, 1.0) : null;

  DlState copyWith({
    DlPhase? phase,
    int? done,
    int? total,
    DlFail? fail,
    int? onDisk,
    DlNote? note,
  }) => DlState(
    phase ?? this.phase,
    done: done ?? this.done,
    total: total ?? this.total,
    fail: fail,
    onDisk: onDisk ?? this.onDisk,
    note: note,
  );

  @override
  bool operator ==(Object other) =>
      other is DlState &&
      other.phase == phase &&
      other.done == done &&
      other.total == total &&
      other.fail == fail &&
      other.onDisk == onDisk &&
      other.note == note;
  @override
  int get hashCode => Object.hash(phase, done, total, fail, onDisk, note);
  @override
  String toString() =>
      'DlState($phase $done/$total $fail disk $onDisk${note == null ? '' : ' $note'})';
}

// where packs are kept and how they are fetched; the engine on a phone, a
// stand-in in tests
abstract class ModelBackend {
  // "ok", or "error: ..."
  // always from the pinned mirror: there is no other host to name
  Future<String> start(String lang);
  FetchStatus progress(String lang);
  void cancel(String lang);
  Future<bool> installed(String lang);
  Future<int> onDisk(String lang);
  Future<String> remove(String lang);
}

class EngineModelBackend implements ModelBackend {
  final TranslateEngine engine;
  final Future<String> Function() dir;
  final TranslateCatalog Function() catalog;
  EngineModelBackend(this.engine, this.dir, this.catalog);

  // the storage folder may not be there to ask (a test, a broken plugin):
  // that reads as nothing on the phone and a download that cannot start
  @override
  Future<String> start(String lang) async {
    try {
      return await engine.fetch(lang, await dir());
    } catch (e) {
      return 'error: storage: ${e.runtimeType}';
    }
  }

  @override
  FetchStatus progress(String lang) => engine.progress(lang);
  @override
  void cancel(String lang) => engine.cancel(lang);

  @override
  Future<bool> installed(String lang) async {
    try {
      return await engine.installed(lang, await dir());
    } catch (_) {
      return false;
    }
  }

  @override
  Future<String> remove(String lang) async {
    try {
      return await engine.remove(lang, await dir());
    } catch (e) {
      return 'error: storage: ${e.runtimeType}';
    }
  }

  @override
  Future<int> onDisk(String lang) async {
    final b = catalog().bundle(lang);
    if (b == null) return 0;
    var n = 0;
    try {
      final root = await dir();
      for (final d in b.dirs) {
        final at = Directory(p.join(root, d));
        if (!await at.exists()) continue;
        await for (final f in at.list()) {
          if (f is File) n += await f.length();
        }
      }
    } catch (_) {}
    return n;
  }
}

class ModelDownloads extends ChangeNotifier {
  final ModelBackend backend;
  // whether the phone is on a network wi-fi only may use now: the files'
  // unmeteredNow unless a test says otherwise
  final Future<bool> Function() onWifi;
  final bool Function() wifiOnly;
  // a quiet session (the decoy): the phone's packs do not show in it, and a
  // download there fetches nothing and stops as a cut one would
  final bool Function() quiet;
  final Duration poll;
  // how often one waiting for wi-fi looks again, null for never: it then
  // waits for a tap
  final Duration? wifiWait;
  // how often a download under wi-fi only looks at the network itself, for
  // a change no event brought
  final Duration netEvery;
  ModelDownloads({
    required this.backend,
    Future<bool> Function()? onWifi,
    required this.wifiOnly,
    this.quiet = _loud,
    this.poll = const Duration(milliseconds: 500),
    this.wifiWait,
    this.netEvery = const Duration(seconds: 5),
  }) : onWifi = onWifi ?? _unmetered {
    _all.add(this);
  }

  static bool _loud() => false;
  static Future<bool> _unmetered() => unmeteredNow();

  // every live one, for the app's network events
  static final Set<ModelDownloads> _all = {};

  /// the network changed: each pack under wi-fi only stops on a metered
  /// one or none, and one stopped so goes on once it is unmetered again
  static Future<void> netChangedAll() async {
    for (final d in _all.toList()) {
      await d.netChanged();
    }
  }

  final Map<String, DlState> _st = {};
  final Map<String, DlState> _quiet = {};
  final Map<String, Timer> _timers = {};
  final Map<String, Timer> _waits = {};
  // running under wi-fi only (not sent on any network by the person)
  final Set<String> _wifiRule = {};
  // stopped here for the network, not by the person: goes on by itself
  final Set<String> _netCut = {};
  Timer? _netTimer;
  bool _netLooking = false;
  bool _gone = false;

  DlState of(String lang) =>
      (quiet() ? _quiet[lang] : _st[lang]) ?? const DlState(DlPhase.unknown);
  bool installed(String lang) => of(lang).phase == DlPhase.installed;

  DlState _real(String lang) => _st[lang] ?? const DlState(DlPhase.unknown);

  void _set(String lang, DlState s) {
    if (_gone || _st[lang] == s) return;
    _st[lang] = s;
    notifyListeners();
  }

  void _setQuiet(String lang, DlState s) {
    if (_gone || _quiet[lang] == s) return;
    _quiet[lang] = s;
    notifyListeners();
  }

  // looks at what is on the phone, unless a download is going
  Future<DlState> refresh(String lang) async {
    if (quiet()) {
      if (_quiet[lang] == null) _setQuiet(lang, const DlState(DlPhase.absent));
      return of(lang);
    }
    if (_real(lang).busy) return _real(lang);
    final ok = await backend.installed(lang);
    final disk = await backend.onDisk(lang);
    if (_real(lang).busy) return _real(lang);
    final was = _real(lang);
    _set(
      lang,
      ok
          ? DlState(DlPhase.installed, onDisk: disk)
          : was.phase == DlPhase.failed || was.phase == DlPhase.wifiNeeded
          ? was.copyWith(onDisk: disk, fail: was.fail)
          : disk > 0
          ? DlState(
              DlPhase.paused,
              done: was.done,
              total: was.total,
              onDisk: disk,
            )
          : const DlState(DlPhase.absent),
    );
    return _real(lang);
  }

  // [anyNetwork]: the person said to go now, wi-fi or not
  Future<void> start(String lang, {bool anyNetwork = false}) async {
    if (quiet()) return _startQuiet(lang, anyNetwork);
    if (_real(lang).busy || _real(lang).phase == DlPhase.installed) return;
    final was = _real(lang);
    if (wifiOnly() && !anyNetwork && !await onWifi()) {
      _set(lang, was.copyWith(phase: DlPhase.wifiNeeded));
      _waitWifi(lang);
      return;
    }
    _unwait(lang);
    _netCut.remove(lang);
    _set(lang, was.copyWith(phase: DlPhase.starting));
    final out = await backend.start(lang);
    if (out != 'ok') {
      _set(
        lang,
        _real(lang).copyWith(phase: DlPhase.failed, fail: _startFail(out)),
      );
      return;
    }
    if (wifiOnly() && !anyNetwork) {
      _wifiRule.add(lang);
      _netTimer ??= Timer.periodic(netEvery, (_) => netChanged());
      // the network may have turned while it started
      unawaited(netChanged());
    } else {
      _wifiRule.remove(lang);
    }
    _timers[lang]?.cancel();
    _timers[lang] = Timer.periodic(poll, (_) => _tick(lang));
    _tick(lang);
  }

  /// the network changed (or the download's own look): see netChangedAll
  Future<void> netChanged() async {
    if (_gone || _netLooking || quiet()) return;
    if (_wifiRule.isEmpty && _netCut.isEmpty) return _netIdle();
    _netLooking = true;
    try {
      final ok = !wifiOnly() || await onWifi();
      if (_gone) return;
      if (!ok) {
        for (final lang in _wifiRule.toList()) {
          // one still starting is weighed on the next look
          if (_real(lang).phase != DlPhase.running) continue;
          _netCut.add(lang);
          _wifiRule.remove(lang);
          backend.cancel(lang);
        }
        return;
      }
      for (final lang in _netCut.toList()) {
        if (_real(lang).phase != DlPhase.wifiNeeded) {
          _netCut.remove(lang);
          continue;
        }
        // start takes it off the list once it goes
        await start(lang);
      }
    } finally {
      _netLooking = false;
    }
    if (_wifiRule.isEmpty && _netCut.isEmpty) _netIdle();
  }

  void _netIdle() {
    _netTimer?.cancel();
    _netTimer = null;
  }

  Future<void> _startQuiet(String lang, bool anyNetwork) async {
    final was = _quiet[lang] ?? const DlState(DlPhase.absent);
    if (was.busy) return;
    if (wifiOnly() && !anyNetwork && !await onWifi()) {
      _setQuiet(lang, was.copyWith(phase: DlPhase.wifiNeeded));
      _waitWifi(lang);
      return;
    }
    _unwait(lang);
    _setQuiet(lang, was.copyWith(phase: DlPhase.starting));
    await Future<void>.delayed(poll * 4);
    if (_quiet[lang]?.phase != DlPhase.starting) return;
    _setQuiet(lang, was.copyWith(phase: DlPhase.failed, fail: DlFail.network));
  }

  // asked for while off wi-fi: it goes on by itself once the phone is on
  // wi-fi, or wi-fi only is turned off. a cancel or a remove ends the wait
  void _waitWifi(String lang) {
    final every = wifiWait;
    if (every == null || _waits[lang] != null) return;
    var looking = false;
    _waits[lang] = Timer.periodic(every, (_) async {
      if (looking || _gone) return;
      if (of(lang).phase != DlPhase.wifiNeeded) return _unwait(lang);
      looking = true;
      try {
        if (!wifiOnly() || await onWifi()) {
          _unwait(lang);
          if (of(lang).phase == DlPhase.wifiNeeded) await start(lang);
        }
      } finally {
        looking = false;
      }
    });
  }

  void _unwait(String lang) => _waits.remove(lang)?.cancel();

  bool waiting(String lang) => _waits[lang] != null;

  static DlFail _startFail(String out) {
    if (out.startsWith('error: tor')) return DlFail.noTor;
    if (out.startsWith('error: engine')) return DlFail.noEngine;
    return DlFail.network;
  }

  void _tick(String lang) {
    final s = backend.progress(lang);
    final now = _real(lang);
    switch (s.state) {
      case 'running':
        _set(
          lang,
          now.copyWith(
            phase: DlPhase.running,
            done: s.done,
            total: s.total,
            note: s.wait == 'tor'
                ? DlNote.waitingTor
                : s.stalled
                ? DlNote.stalled
                : null,
          ),
        );
      case 'done':
        _stop(lang);
        _wifiRule.remove(lang);
        _set(lang, now.copyWith(phase: DlPhase.running, done: s.total));
        unawaited(_finished(lang));
      case 'cancelled':
        _stop(lang);
        _wifiRule.remove(lang);
        if (_netCut.contains(lang)) {
          // the network's stop, not the person's: it waits for wi-fi
          _set(lang, now.copyWith(phase: DlPhase.wifiNeeded));
          _waitWifi(lang);
        } else {
          _set(lang, now.copyWith(phase: DlPhase.paused));
        }
        unawaited(_measure(lang));
      case 'failed':
        _stop(lang);
        _wifiRule.remove(lang);
        _netCut.remove(lang);
        _set(
          lang,
          now.copyWith(
            phase: DlPhase.failed,
            fail: switch (s.kind) {
              'hash' => DlFail.badFile,
              'tor' => DlFail.noTor,
              'disk' => DlFail.noSpace,
              _ => DlFail.network,
            },
          ),
        );
        unawaited(_measure(lang));
      // idle: the engine has not taken it up yet
    }
  }

  void _stop(String lang) {
    _timers.remove(lang)?.cancel();
    // the network look ends with the last download it watched
    if (_wifiRule.length <= 1 && _netCut.isEmpty) {
      scheduleMicrotask(() {
        if (_wifiRule.isEmpty && _netCut.isEmpty) _netIdle();
      });
    }
  }

  Future<void> _finished(String lang) async {
    final disk = await backend.onDisk(lang);
    _set(lang, DlState(DlPhase.installed, onDisk: disk));
  }

  Future<void> _measure(String lang) async {
    final disk = await backend.onDisk(lang);
    _set(lang, _real(lang).copyWith(onDisk: disk, fail: _real(lang).fail));
  }

  void cancel(String lang) {
    // one waiting for wi-fi stops waiting
    if (of(lang).phase == DlPhase.wifiNeeded) {
      _unwait(lang);
      _netCut.remove(lang);
      final now = of(lang);
      final back = now.onDisk > 0
          ? now.copyWith(phase: DlPhase.paused)
          : DlState(DlPhase.absent, onDisk: now.onDisk);
      quiet() ? _setQuiet(lang, back) : _set(lang, back);
      return;
    }
    if (quiet()) {
      final q = _quiet[lang];
      if (q != null && q.busy) {
        _setQuiet(lang, q.copyWith(phase: DlPhase.absent));
      }
      return;
    }
    if (!_real(lang).busy) return;
    backend.cancel(lang);
    // the poll sees it stop; a start not answered yet is let run out
  }

  Future<bool> remove(String lang) async {
    _unwait(lang);
    _netCut.remove(lang);
    if (quiet()) {
      _setQuiet(lang, const DlState(DlPhase.absent));
      return true;
    }
    if (_real(lang).busy) return false;
    final out = await backend.remove(lang);
    if (out != 'ok') return false;
    _set(lang, const DlState(DlPhase.absent));
    return true;
  }

  // several packs as one download, a language's or a route's: what
  // [sizes] gives for one not looked at yet
  DlState ofMany(List<String> ids, List<int> sizes) {
    final all = [for (final id in ids) of(id)];
    var done = 0, total = 0, disk = 0;
    for (final (i, s) in all.indexed) {
      final t = s.total > 0 ? s.total : sizes[i];
      total += t;
      done += s.phase == DlPhase.installed ? t : s.done.clamp(0, t);
      disk += s.onDisk;
    }
    DlPhase? first(bool Function(DlState s) f) {
      for (final s in all) {
        if (f(s)) return s.phase;
      }
      return null;
    }

    DlFail? fail;
    for (final s in all) {
      if (s.phase == DlPhase.failed) {
        fail = s.fail;
        break;
      }
    }
    // waiting for tor says the most, then a stall
    final notes = {
      for (final s in all)
        if (s.busy && s.note != null) s.note!,
    };
    final note = notes.contains(DlNote.waitingTor)
        ? DlNote.waitingTor
        : notes.isEmpty
        ? null
        : DlNote.stalled;
    final phase = all.isEmpty
        ? DlPhase.absent
        : all.every((s) => s.phase == DlPhase.installed)
        ? DlPhase.installed
        : first((s) => s.phase == DlPhase.running) ??
              first((s) => s.phase == DlPhase.starting) ??
              first((s) => s.phase == DlPhase.wifiNeeded) ??
              first((s) => s.phase == DlPhase.failed) ??
              first((s) => s.phase == DlPhase.paused) ??
              first((s) => s.phase == DlPhase.unknown) ??
              DlPhase.absent;
    return DlState(
      phase,
      done: done,
      total: total,
      fail: fail,
      onDisk: disk,
      note: phase == DlPhase.running || phase == DlPhase.starting ? note : null,
    );
  }

  // each one not on the phone yet, side by side
  Future<void> startMany(List<String> ids, {bool anyNetwork = false}) =>
      Future.wait([
        for (final id in ids)
          if (!installed(id)) start(id, anyNetwork: anyNetwork),
      ]);

  void cancelMany(List<String> ids) {
    for (final id in ids) {
      cancel(id);
    }
  }

  // true once every one is gone
  Future<bool> removeMany(List<String> ids) async {
    var ok = true;
    for (final id in ids) {
      if (!await remove(id)) ok = false;
    }
    return ok;
  }

  @override
  void dispose() {
    _gone = true;
    _all.remove(this);
    _netIdle();
    for (final t in [..._timers.values, ..._waits.values]) {
      t.cancel();
    }
    _timers.clear();
    _waits.clear();
    super.dispose();
  }
}
