// SPDX-License-Identifier: GPL-3.0-or-later
// the computer's update: once the signed version file names a newer Kryfo,
// the engine fetches that release's installer or tarball in the background
// and keeps it only when it matches the release's signed sums. then the
// card says it is ready, and nothing installs until Update is tapped. a
// copy with no sums key pinned, a play build or a phone never gets here:
// the card keeps the download page
import 'dart:async';
import 'dart:convert';
import 'dart:ffi';
import 'dart:io';
import 'dart:isolate';

import 'package:ffi/ffi.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:path/path.dart' as p;
import 'package:shared_preferences/shared_preferences.dart';

import '../app_version.dart' show kAppVersion;
import '../dlog.dart';
import '../engine_strings.dart' show engineTake;
import '../native_libs.dart' show haloLibrary;
import '../store.dart' show kPlayBuild;
import '../update_check.dart';
import 'desktop_mode.dart' show onDesktop;
import 'desktop_paths.dart' show desktopDataDir;

/// where the update stands on this computer
enum PcUpdatePhase {
  /// nothing to do: no newer version, no key, or not a computer
  none,

  /// fetching and checking in the background
  fetching,

  /// fetched and checked: the card offers Update / Later
  ready,

  /// the download did not match the signed release: never installed
  refused,

  /// Update was tapped and the install is starting
  installing,
}

/// what Update ends in when it cannot go on
enum PcInstallEnd { started, refused, noFolder, failed }

/// one fetch's state as the engine says it
class PcFetchState {
  final String state;
  final String why;
  final String path;
  final String asset;
  final String sums;
  final String sig;
  const PcFetchState({
    this.state = 'idle',
    this.why = '',
    this.path = '',
    this.asset = '',
    this.sums = '',
    this.sig = '',
  });

  factory PcFetchState.fromJson(Map<String, Object?> m) => PcFetchState(
    state: '${m['state'] ?? 'idle'}',
    why: '${m['why'] ?? ''}',
    path: '${m['path'] ?? ''}',
    asset: '${m['asset'] ?? ''}',
    sums: '${m['sums'] ?? ''}',
    sig: '${m['sig'] ?? ''}',
  );
}

/// the engine and the system behind a seam for the tests
abstract class PcUpdateHost {
  /// "ok" or "error: ..." (see HaloPcUpdateFetch)
  Future<String> fetch(Map<String, Object?> req);
  Future<PcFetchState> status();

  /// the signed sums checked again, right before a run: "ok" or "error: ..."
  Future<String> check(Map<String, Object?> req);

  /// linux: the tarball takes the place of the app's folder
  Future<String> swap(Map<String, Object?> req);

  /// windows: the helper that waits for this process, runs the installer
  /// and opens Kryfo again. true when it started
  Future<bool> startInstaller(String setup, String exe);

  /// this process ends: on linux it becomes [exe]'s new run
  Future<void> quit({String? exe});
}

/// "windows" or "linux" on a computer, null elsewhere
String? pcUpdateOs() {
  if (!onDesktop || kPlayBuild) return null;
  if (Platform.isWindows) return 'windows';
  if (Platform.isLinux) return 'linux';
  return null;
}

// a version whose download did not match: never fetched again
const _refusedKey = 'kryfo.update.refusedFile';

/// how often a running fetch is asked how it goes
const kPcPoll = Duration(seconds: 2);

/// a fetch that never reached the release waits this long before the next
const kPcRetry = Duration(hours: 1);

class PcUpdater extends ChangeNotifier {
  PcUpdater({
    required this.notice,
    required this.host,
    required this.os,
    required this.dir,
    required this.exe,
    required this.quiet,
    this.running = kAppVersion,
    DateTime Function()? now,
    this.poll = kPcPoll,
  }) : _now = now ?? DateTime.now {
    notice.addListener(_heard);
  }

  final UpdateNotice notice;
  final PcUpdateHost host;

  /// "windows" or "linux"
  final String os;

  /// where downloads are kept
  final String dir;

  /// the running program
  final String exe;
  final String running;
  final bool Function() quiet;
  final Duration poll;
  final DateTime Function() _now;

  PcUpdatePhase _phase = PcUpdatePhase.none;
  PcUpdatePhase get phase => _phase;
  String? _version;

  /// the version the phase is about
  String? get version => _version;
  PcFetchState? _done;
  Timer? _timer;
  DateTime? _lastFail;
  bool _later = false;
  bool _off = false;

  /// Later: the card goes for this run, the download stays for the next
  bool get later => _later;

  void _set(PcUpdatePhase ph, String? v) {
    _phase = ph;
    _version = v;
    notifyListeners();
  }

  void _heard() => unawaited(poke());

  /// the one place a fetch starts: the notice offers a version newer than
  /// this one, the session may ask, and none ran or failed just now
  Future<void> poke() async {
    if (_off) return;
    final v = notice.shown;
    if (v == null) {
      // a release taken back, or the switch turned off: the card goes
      if (_phase == PcUpdatePhase.fetching ||
          _phase == PcUpdatePhase.ready ||
          _phase == PcUpdatePhase.refused) {
        _timer?.cancel();
        _set(PcUpdatePhase.none, null);
      }
      return;
    }
    if (!isNewer(v, running)) return;
    if (v == _version && _phase != PcUpdatePhase.none) return;
    final prefs = await SharedPreferences.getInstance();
    if (prefs.getString(_refusedKey) == v) {
      _set(PcUpdatePhase.refused, v);
      return;
    }
    if (quiet()) return;
    final lf = _lastFail;
    final now = _now();
    if (lf != null && now.isAfter(lf) && now.difference(lf) < kPcRetry) {
      return;
    }
    final r = await host.fetch({
      'version': v,
      'running': running,
      'os': os,
      'dir': dir,
    });
    if (r == 'ok' || r == 'error: running') {
      _set(PcUpdatePhase.fetching, v);
      _watch();
      return;
    }
    // no key pinned, an older version, another system: the download page
    // stays the way, for this run
    dlog('update: no fetch (${r.replaceFirst('error: ', '')})');
    if (r != 'error: dir') _off = true;
  }

  void _watch() {
    _timer?.cancel();
    _timer = Timer.periodic(poll, (_) => unawaited(_tick()));
  }

  @visibleForTesting
  Future<void> tick() => _tick();

  Future<void> _tick() async {
    final s = await host.status();
    switch (s.state) {
      case 'running':
        return;
      case 'done':
        _timer?.cancel();
        _done = s;
        _set(PcUpdatePhase.ready, _version);
      case 'failed' when s.why == 'hash' || s.why == 'sig':
        _timer?.cancel();
        await _refuse();
      default:
        // tor, the net, a full disk: tried again later
        _timer?.cancel();
        _lastFail = _now();
        _set(PcUpdatePhase.none, null);
    }
  }

  Future<void> _refuse() async {
    final v = _version;
    if (v != null) {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_refusedKey, v);
    }
    dlog('update: refused the download');
    _set(PcUpdatePhase.refused, v);
  }

  /// the card goes for this run
  void putOff() {
    _later = true;
    notifyListeners();
  }

  /// Update: checked again, then the installer or the swap. on success
  /// this process ends and never returns
  Future<PcInstallEnd> install() async {
    final s = _done;
    final v = _version;
    if (_phase != PcUpdatePhase.ready || s == null || v == null) {
      return PcInstallEnd.failed;
    }
    _set(PcUpdatePhase.installing, v);
    final ok = await host.check({
      'name': 'SHA256SUMS-$os',
      'version': v,
      'sums': s.sums,
      'sig': s.sig,
      'file': s.asset,
      'path': s.path,
    });
    if (ok != 'ok') {
      if (ok == 'error: hash' || ok == 'error: sig') {
        await _refuse();
        return PcInstallEnd.refused;
      }
      _set(PcUpdatePhase.ready, v);
      return PcInstallEnd.failed;
    }
    if (os == 'windows') {
      if (!await host.startInstaller(s.path, exe)) {
        _set(PcUpdatePhase.ready, v);
        return PcInstallEnd.failed;
      }
      await host.quit();
      return PcInstallEnd.started;
    }
    final r = await host.swap({
      'tarball': s.path,
      'dest': p.dirname(exe),
      'version': v,
    });
    if (r == 'ok') {
      await host.quit(exe: exe);
      return PcInstallEnd.started;
    }
    _set(PcUpdatePhase.ready, v);
    if (r == 'error: notwritable' || r == 'error: notkryfo') {
      return PcInstallEnd.noFolder;
    }
    if (r == 'error: tarball') {
      await _refuse();
      return PcInstallEnd.refused;
    }
    return PcInstallEnd.failed;
  }

  @override
  void dispose() {
    notice.removeListener(_heard);
    _timer?.cancel();
    super.dispose();
  }
}

/// windows: powershell waits for this process to end, runs the checked
/// installer with its progress shown and no questions, then opens Kryfo
/// again, also when the install did not finish
List<String> windowsUpdateArgs(int pid, String setup, String exe) {
  // a single-quoted powershell string holds anything but its own quote
  String q(String s) => "'${s.replaceAll("'", "''")}'";
  final script = [
    'try { Wait-Process -Id $pid -Timeout 120 -ErrorAction Stop } catch {}',
    'try { Start-Process -FilePath ${q(setup)} '
        "-ArgumentList '/SILENT','/SUPPRESSMSGBOXES','/NORESTART','/CLOSEAPPLICATIONS' "
        '-Wait } catch {}',
    'Start-Process -FilePath ${q(exe)}',
  ].join('; ');
  return [
    '-NoProfile',
    '-NonInteractive',
    '-ExecutionPolicy',
    'Bypass',
    '-WindowStyle',
    'Hidden',
    '-Command',
    script,
  ];
}

typedef _StrC = Pointer<Utf8> Function(Pointer<Utf8>);
typedef _NoArgC = Pointer<Utf8> Function();

String _call1(String fn, String arg) {
  final f = haloLibrary().lookupFunction<_StrC, _StrC>(fn);
  final c = arg.toNativeUtf8();
  try {
    return engineTake(f(c));
  } finally {
    malloc.free(c);
  }
}

const _desktop = MethodChannel('halo/platform');

/// the real one: the engine, powershell, the app's own exit
class SystemPcUpdateHost implements PcUpdateHost {
  @override
  Future<String> fetch(Map<String, Object?> req) async {
    try {
      return _call1('HaloPcUpdateFetch', jsonEncode(req));
    } catch (e) {
      return 'error: ${e.runtimeType}';
    }
  }

  @override
  Future<PcFetchState> status() async {
    try {
      final f = haloLibrary().lookupFunction<_NoArgC, _NoArgC>(
        'HaloPcUpdateStatus',
      );
      final m = jsonDecode(engineTake(f()));
      return m is Map
          ? PcFetchState.fromJson(m.cast<String, Object?>())
          : const PcFetchState(state: 'failed', why: 'net');
    } catch (_) {
      return const PcFetchState(state: 'failed', why: 'net');
    }
  }

  @override
  Future<String> check(Map<String, Object?> req) {
    final r = jsonEncode(req);
    return Isolate.run(() => _call1('HaloSumsCheck', r));
  }

  @override
  Future<String> swap(Map<String, Object?> req) {
    final r = jsonEncode(req);
    return Isolate.run(() => _call1('HaloPcUpdateSwap', r));
  }

  @override
  Future<bool> startInstaller(String setup, String exe) async {
    try {
      await Process.start(
        'powershell.exe',
        windowsUpdateArgs(pid, setup, exe),
        mode: ProcessStartMode.detached,
      );
      return true;
    } catch (e) {
      dlog('update: no installer run (${e.runtimeType})');
      return false;
    }
  }

  @override
  Future<void> quit({String? exe}) async {
    await _desktop.invokeMethod<void>('updateQuit', {'exe': ?exe});
  }
}

PcUpdater? _updater;

/// the computer's one updater, null on a phone, a play build or a system
/// with no release file
PcUpdater? get pcUpdater {
  final had = _updater;
  if (had != null) return had;
  final os = pcUpdateOs();
  if (os == null) return null;
  return _updater ??= PcUpdater(
    notice: updateNotice,
    host: SystemPcUpdateHost(),
    os: os,
    dir: p.join(desktopDataDir(), 'update'),
    exe: Platform.resolvedExecutable,
    quiet: () => updateNotice.quiet(),
  );
}

@visibleForTesting
set pcUpdaterForTest(PcUpdater? u) => _updater = u;
