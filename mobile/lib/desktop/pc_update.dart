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
import 'desktop_paths.dart' show desktopDataDir, kTestBuild;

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
  final String version;
  const PcFetchState({
    this.state = 'idle',
    this.version = '',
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
    version: '${m['version'] ?? ''}',
  );
}

/// the engine and the system behind a seam for the tests
abstract class PcUpdateHost {
  /// "ok" or "error: ..." (see HaloPcUpdateFetch)
  Future<String> fetch(Map<String, Object?> req);
  Future<PcFetchState> status();

  /// stops a fetch; its part file stays for a later one
  Future<void> cancel();

  /// the signed sums checked again, right before a run: "ok" or "error: ..."
  Future<String> check(Map<String, Object?> req);

  /// linux: the tarball takes the place of the app's folder
  Future<String> swap(Map<String, Object?> req);

  /// windows: the helper that waits for this process, runs the installer
  /// and opens Kryfo again. true when it started
  Future<bool> startInstaller(String setup, String exe);

  /// this process ends: on linux it becomes [exe]'s new run
  Future<void> quit({String? exe});

  /// linux: whether the new copy at [exe] runs on this system at all (it
  /// loads with its libraries and ends at once)
  Future<bool> probe(String exe);

  /// linux: the old folder kept beside {"dest"} back in its place
  Future<String> back(Map<String, Object?> req);

  /// linux: the new version started cleanly, the old folder beside
  /// {"dest"} goes
  Future<String> settle(Map<String, Object?> req);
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

// a version that did not start on this linux: in the update folder, as the
// start that swaps back has no prefs yet. the download page stays its way
const _failedStart = 'failed-start';

// the old folder kept beside the new one, and its mark (pcupdate_swap.go)
String _previousOf(String dest) =>
    p.join(p.dirname(dest), '.${p.basename(dest)}.previous');
const _mark = '.kryfo-update';

bool _didNotStart(String dir, String v) {
  try {
    return File(p.join(dir, _failedStart)).readAsStringSync().trim() == v;
  } catch (_) {
    return false;
  }
}

void _noteNoStart(String dir, String v) {
  try {
    Directory(dir).createSync(recursive: true);
    File(p.join(dir, _failedStart)).writeAsStringSync('$v\n', flush: true);
  } catch (e) {
    dlog('update: no note of the failed start (${e.runtimeType})');
  }
}

/// how often a running fetch is asked how it goes
const kPcPoll = Duration(seconds: 2);

/// a fetch that never reached the release waits this long before the next
const kPcRetry = Duration(hours: 1);

/// an engine step that found the app's folder busy (another swap, back or
/// settle holding its lock, up to 5 s) is tried once more after this
const kPcAgain = Duration(seconds: 10);

class PcUpdater extends ChangeNotifier {
  PcUpdater({
    required this.notice,
    required this.host,
    required this.os,
    required this.dir,
    required this.exe,
    required this.quiet,
    required this.canInstall,
    this.running = kAppVersion,
    DateTime Function()? now,
    this.poll = kPcPoll,
    this.again = kPcAgain,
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

  /// whether Update can work here at all: the installer's copy on windows
  /// (not the zip), a folder kryfo can replace on linux (not a flatpak or
  /// a system package). without it the card keeps the download page
  final bool Function() canInstall;
  final Duration poll;

  /// how long a busy folder is given before the one more try
  final Duration again;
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
  bool _poking = false;
  bool _gone = false;

  /// Later: the card goes for this run, the download stays for the next
  bool get later => _later;

  void _set(PcUpdatePhase ph, String? v) {
    if (_gone) return;
    _phase = ph;
    _version = v;
    notifyListeners();
  }

  void _heard() => unawaited(poke());

  /// the one place a fetch starts: the notice offers a version newer than
  /// this one, the session may ask, and none ran or failed just now
  Future<void> poke() async {
    if (_off || _poking || _gone) return;
    _poking = true;
    try {
      await _poke();
    } finally {
      _poking = false;
    }
  }

  Future<void> _poke() async {
    final v = notice.shown;
    if (v == null) {
      // a release taken back, the switch turned off or the card put away:
      // the download stops and the card goes
      if (_phase == PcUpdatePhase.fetching) await host.cancel();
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
    // it did not start here once: the download page from now on
    if (_didNotStart(dir, v)) {
      _off = true;
      return;
    }
    // the version check's own gates: a quiet session, a wipe, no route
    if (quiet() || !notice.torUp()) return;
    if (!canInstall()) {
      _off = true;
      return;
    }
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
    // a fetch of another version, started before this one was named
    if (s.version.isNotEmpty && s.version != _version) {
      if (s.state == 'running') return;
      _timer?.cancel();
      _set(PcUpdatePhase.none, null);
      unawaited(poke());
      return;
    }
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
      case 'failed' when s.why == 'none':
        // the signed release has no file for this system (yet): the
        // download page for this run, no refusal
        _timer?.cancel();
        _off = true;
        _set(PcUpdatePhase.none, null);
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
    if (_gone) return;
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
    final dest = p.dirname(exe);
    final r = await host.swap({'tarball': s.path, 'dest': dest, 'version': v});
    if (r == 'ok') {
      if (await host.probe(exe)) {
        await host.quit(exe: exe);
        return PcInstallEnd.started;
      }
      // the new copy does not run on this system: the old folder back,
      // and this version goes the download page's way
      var b = await host.back({'dest': dest});
      if (b != 'ok') {
        // the folder's lock held elsewhere: once more, the copy left in
        // place cannot load and nothing would put it back at the start
        await Future<void>.delayed(again);
        b = await host.back({'dest': dest});
      }
      dlog('update: the new copy does not run here, back: $b');
      _noteNoStart(dir, v);
      _off = true;
      _set(PcUpdatePhase.none, null);
      return b == 'ok' ? PcInstallEnd.noFolder : PcInstallEnd.failed;
    }
    _set(PcUpdatePhase.ready, v);
    // swapback: the app's folder could not be put back, its copy waits
    // beside it; the download page is the way on
    if (r == 'error: notwritable' ||
        r == 'error: notkryfo' ||
        r == 'error: swapback') {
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
    _gone = true;
    notice.removeListener(_heard);
    _timer?.cancel();
    super.dispose();
  }
}

/// how a linux start after an update went
enum PcStartEnd {
  /// no update waiting to settle
  none,

  /// the new version's first run: it settles once a frame is drawn
  trying,

  /// the new version never started cleanly: the old folder is back, and
  /// this process should become the old program's run
  back,
}

/// linux, at the start: the old folder an update kept beside [exe]'s says
/// how far the new version got. "new": this is its first run, marked as
/// tried. "tried": it began once and never settled, so the old folder goes
/// back. no mark, or one for another version than this run's (a copy put
/// there by hand since): a leftover, it goes
Future<PcStartEnd> pcUpdateAtStart({
  required String exe,
  required String dir,
  required PcUpdateHost host,
  String running = kAppVersion,
}) async {
  final dest = p.dirname(exe);
  final prev = _previousOf(dest);
  if (!Directory(prev).existsSync()) return PcStartEnd.none;
  final mark = File(p.join(prev, _mark));
  var word = '';
  try {
    word = mark.readAsStringSync().trim();
  } catch (_) {}
  final parts = word.split(' ');
  final v = parts.length == 2 ? parts[1] : '';
  switch (v == running ? parts.first : '') {
    case 'new':
      try {
        mark.writeAsStringSync('tried $v\n', flush: true);
      } catch (e) {
        dlog('update: no mark of the try (${e.runtimeType})');
        return PcStartEnd.none;
      }
      dlog('update: first run of $v');
      return PcStartEnd.trying;
    case 'tried':
      final r = await host.back({'dest': dest});
      dlog('update: $v never started cleanly, back: $r');
      if (r != 'ok') return PcStartEnd.none;
      _noteNoStart(dir, v);
      return PcStartEnd.back;
  }
  if (word.isNotEmpty) dlog('update: a leftover old folder ($word)');
  unawaited(pcUpdateSettle(exe, host));
  return PcStartEnd.none;
}

/// the new version started cleanly: the old folder beside it goes (the
/// engine, under the folder's lock: its mark first, so a delete cut short
/// leaves a leftover, never a half folder the next start would put back)
/// a settle that found the folder busy or its mark unwritable is tried once
/// more later: left "tried", the next start would roll a good version back
Future<void> pcUpdateSettle(
  String exe,
  PcUpdateHost host, {
  Duration again = const Duration(minutes: 1),
}) async {
  final req = {'dest': p.dirname(exe)};
  var r = await host.settle(req);
  if (r == 'ok') return;
  dlog('update: not settled ($r), once more');
  await Future<void>.delayed(again);
  r = await host.settle(req);
  if (r != 'ok') dlog('update: not settled ($r)');
}

/// windows' own powershell, never one found first in the app's folder
@visibleForTesting
String windowsPowerShell(Map<String, String> env) {
  var root = env['SystemRoot'] ?? env['SYSTEMROOT'] ?? '';
  // only a drive's path: anything else is no system folder
  if (!RegExp(r'^[A-Za-z]:\\').hasMatch(root)) root = r'C:\Windows';
  return p.windows.join(
    root,
    'System32',
    'WindowsPowerShell',
    'v1.0',
    'powershell.exe',
  );
}

/// windows: powershell waits for this process to end, runs the checked
/// installer with its progress shown and no questions, then opens Kryfo
/// again, also when the install did not finish
List<String> windowsUpdateArgs(int pid, String setup, String exe) {
  // a single-quoted powershell string holds anything but its quotes, and
  // powershell takes the typographic ones for quotes too
  String q(String s) =>
      "'${s.replaceAllMapped(RegExp("['\u2018\u2019\u201A\u201B]"), (m) => '${m[0]}${m[0]}')}'";
  final tor = p.windows.join(p.windows.dirname(exe), 'tor', 'tor.exe');
  final script = [
    'try { Wait-Process -Id $pid -Timeout 120 -ErrorAction Stop } catch {}',
    // tor.exe ends with kryfo's job: waited for too, its file is replaced
    'try { Get-Process -Name tor -ErrorAction Stop | '
        'Where-Object { \$_.Path -eq ${q(tor)} } | '
        'Wait-Process -Timeout 30 -ErrorAction Stop } catch {}',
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

// hashing a large file and unpacking a tarball stay off the ui thread
Future<String> _onIsolate(String fn, String arg) =>
    Isolate.run(() => _call1(fn, arg));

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
  Future<void> cancel() async {
    try {
      haloLibrary().lookupFunction<Void Function(), void Function()>(
        'HaloPcUpdateCancel',
      )();
    } catch (_) {}
  }

  @override
  Future<String> check(Map<String, Object?> req) =>
      _onIsolate('HaloSumsCheck', jsonEncode(req));

  @override
  Future<String> swap(Map<String, Object?> req) =>
      _onIsolate('HaloPcUpdateSwap', jsonEncode(req));

  @override
  Future<bool> startInstaller(String setup, String exe) async {
    try {
      await Process.start(
        windowsPowerShell(Platform.environment),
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

  @override
  Future<bool> probe(String exe) async {
    try {
      final run = await Process.start(
        exe,
        const [],
        environment: const {'KRYFO_UPDATE_PROBE': '1'},
      );
      unawaited(run.stdout.drain<void>());
      final err = run.stderr.transform(utf8.decoder).join();
      final code = await run.exitCode.timeout(
        const Duration(seconds: 30),
        onTimeout: () {
          run.kill(ProcessSignal.sigkill);
          return -1;
        },
      );
      if (code != 0) dlog('update: probe $code ${(await err).trim()}');
      return code == 0;
    } catch (e) {
      dlog('update: no probe (${e.runtimeType})');
      return false;
    }
  }

  @override
  Future<String> back(Map<String, Object?> req) =>
      _onIsolate('HaloPcUpdateBack', jsonEncode(req));

  @override
  Future<String> settle(Map<String, Object?> req) =>
      _onIsolate('HaloPcUpdateSettle', jsonEncode(req));
}

/// whether Update can work for the copy at [exe]: windows' installed copy
/// (its uninstaller beside it), or on linux a folder kryfo may replace
bool pcCanInstallHere(String os, String exe, {Map<String, String>? env}) {
  final dir = p.dirname(exe);
  if (os == 'windows') return File(p.join(dir, 'unins000.exe')).existsSync();
  final e = env ?? Platform.environment;
  if (e['FLATPAK_ID'] != null || e['APPIMAGE'] != null) return false;
  if (File('/.flatpak-info').existsSync()) return false;
  return _writable(dir) && _writable(p.dirname(dir));
}

bool _writable(String dir) {
  try {
    final f = File(p.join(dir, '.kryfo-w-$pid'));
    f.writeAsStringSync('');
    f.deleteSync();
    return true;
  } catch (_) {
    return false;
  }
}

PcUpdater? _updater;

/// the computer's one updater, null on a phone, a play build or a system
/// with no release file
PcUpdater? get pcUpdater {
  // a test build never updates itself, nor the installed kryfo
  if (kTestBuild) return null;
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
    canInstall: () => pcCanInstallHere(os, Platform.resolvedExecutable),
  );
}

@visibleForTesting
set pcUpdaterForTest(PcUpdater? u) => _updater = u;
