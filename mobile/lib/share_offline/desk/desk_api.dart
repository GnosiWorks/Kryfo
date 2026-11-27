// SPDX-License-Identifier: GPL-3.0-or-later
// share kryfo offline from a computer: what windows, linux and the engine
// do for the screens. the screens talk to [DeskSharePlatform] only, so a
// test hands in a fake
import 'dart:async';
import 'dart:convert';
import 'dart:ffi';
import 'dart:io';
import 'dart:math';

import 'package:ffi/ffi.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:path/path.dart' as p;
import 'package:url_launcher/url_launcher.dart';

import '../../app_version.dart' show kAppVersion;
import '../../desktop/desktop_paths.dart' show desktopDataDir;
import '../../lock_state.dart' show lockState;
import '../../engine_strings.dart' show engineTake;
import '../../native_libs.dart' show haloLibrary;
import '../share_api.dart' show shareServer, stopDeskSharing;
import '../share_fetch.dart' show sweepOtherVersions;

enum DeskOs { windows, linux }

/// what a file on the page is
enum DeskKind { windows, linux, arm64, arm32 }

/// one file a computer hands out, checked and with its 4 words
class DeskFile {
  final DeskKind kind;
  final String path;
  final int size;
  // the file's sha-256 (computers) or its signer's (android), hex
  final String digest;
  final List<String> words;
  const DeskFile({
    required this.kind,
    required this.path,
    required this.size,
    required this.digest,
    required this.words,
  });

  bool get android => kind == DeskKind.arm64 || kind == DeskKind.arm32;
  String get id => kind.name;
  // either separator: a windows path reads the same anywhere
  String get name => path.split(RegExp(r'[\\/]')).last;
  String get mime => switch (kind) {
    DeskKind.windows => 'application/octet-stream',
    DeskKind.linux => 'application/gzip',
    _ => 'application/vnd.android.package-archive',
  };

  /// what a hash command's output starts with: 20 hex characters, 80
  /// bits. the release's sums are public, so a forged file that matches a
  /// shorter start is only minutes of gpu work away
  String get hexStart => kind == DeskKind.windows
      ? digest.substring(0, kHexStart).toUpperCase()
      : digest.substring(0, kHexStart);
}

/// how many hex characters of a computer file's hash are compared
const kHexStart = 20;

/// whether this computer's own installer may be handed out: it matched the
/// release's sums ([ok]), there is none ([none]), the sums could not be
/// read yet ([unchecked]), or it differs from them ([other])
enum DeskOwnState { none, ok, unchecked, other }

class DeskOwn {
  final DeskFile? file;
  final DeskOwnState state;
  const DeskOwn(this.file, this.state);
  const DeskOwn.none() : file = null, state = DeskOwnState.none;
}

/// where "this wi-fi or network" opens: an address, a public one (refused),
/// or none at all
class DeskRoute {
  final String? ip;
  final bool public;
  const DeskRoute({this.ip, this.public = false});
}

/// how this computer makes a small wi-fi: itself (windows wi-fi direct,
/// linux networkmanager), through windows' own mobile hotspot, or not
enum DeskHotspotWay { none, own, windows }

/// the small wi-fi this computer made
class DeskHotspot {
  final String ssid;
  final String pass;
  final String ip;
  // the computer still has a way out, so they could use its internet
  final bool online;
  // the computer left its own wi-fi for this one
  final bool leftWifi;
  const DeskHotspot({
    required this.ssid,
    required this.pass,
    required this.ip,
    this.online = false,
    this.leftWifi = false,
  });

  String get qr {
    String esc(String v) =>
        v.replaceAllMapped(RegExp(r'([\\;,:"])'), (m) => '\\${m[1]}');
    return 'WIFI:T:WPA;S:${esc(ssid)};P:${esc(pass)};;';
  }
}

/// one file of "get the other versions"
class FetchFile {
  // waiting, running, done, failed, cancelled, idle
  final String state;
  final int done;
  final int total;
  // tor, net, hash, sig, space
  final String why;
  const FetchFile({
    this.state = 'idle',
    this.done = 0,
    this.total = 0,
    this.why = '',
  });
  factory FetchFile.fromJson(Map<String, Object?> m) => FetchFile(
    state: m['state'] as String? ?? 'idle',
    done: (m['done'] as num?)?.toInt() ?? 0,
    total: (m['total'] as num?)?.toInt() ?? 0,
    why: m['why'] as String? ?? '',
  );
}

class FetchStatus {
  final bool running;
  final Map<String, FetchFile> files;
  const FetchStatus({this.running = false, this.files = const {}});
}

/// what saving to a folder came to
class DeskSave {
  final bool ok;
  final bool space;
  final int free;
  final int need;
  const DeskSave({
    this.ok = false,
    this.space = false,
    this.free = 0,
    this.need = 0,
  });
}

abstract class DeskSharePlatform {
  DeskOs get os;
  String get version;

  /// this computer's own installer copy, hashed and checked against the
  /// release's sums; its file only when they match
  Future<DeskOwn> ownInstaller();

  /// the android files fetched earlier, checked again now
  Future<List<DeskFile>> androidFiles();
  Future<DeskRoute> route();
  Future<DeskHotspotWay> hotspotWay();

  /// the small wi-fi, or null when this computer could not make it
  Future<DeskHotspot?> startHotspot();
  Future<void> stopHotspot();

  /// windows' own mobile hotspot's address, once it is on
  Future<String?> windowsHotspot();
  Future<bool> openHotspotSettings();
  Future<String?> pickFolder();

  /// what the folder is called on screen: "USB Drive (E:)"
  Future<String> folderLabel(String dir);

  /// the names in [names] already in [dir]: saving there asks first
  Future<List<String>> existing(String dir, List<String> names);
  Future<DeskSave> save(
    String dir,
    List<DeskFile> files,
    String note,
    void Function(double share) progress,
  );
  Future<void> openFolder(String dir);
  Future<bool> fetch(List<DeskKind> kinds);
  Future<FetchStatus> fetchStatus();
  Future<void> fetchCancel();
}

/// the networkmanager small wi-fi: off until it has run on a real laptop.
/// linux shares on its network or to a folder meanwhile
const kLinuxHotspot = false;

/// the small wi-fi's password: 17 of 31 characters, 84 bits, so a
/// handshake caught during the share can't be cracked later
String randomHotspotPass() {
  const a = 'abcdefghjkmnpqrstuvwxyz23456789';
  final r = Random.secure();
  return List.generate(17, (_) => a[r.nextInt(a.length)]).join();
}

/// "Share-4821": never kryfo, everyone nearby sees it
String hotspotName() => 'Share-${1000 + Random.secure().nextInt(9000)}';

typedef _StrC = Pointer<Utf8> Function(Pointer<Utf8>);
typedef _NoArgC = Pointer<Utf8> Function();
typedef _VoidC = Void Function();
typedef _VoidD = void Function();

String _call1(String fn, String arg) {
  final f = haloLibrary().lookupFunction<_StrC, _StrC>(fn);
  final c = arg.toNativeUtf8();
  try {
    return engineTake(f(c));
  } finally {
    malloc.free(c);
  }
}

String _call0(String fn) =>
    engineTake(haloLibrary().lookupFunction<_NoArgC, _NoArgC>(fn)());

String _sumOf(String path) => _call1('HaloShareFileSum', path);

String _checkApk(String req) => _call1('HaloShareCheckApk', req);

String _ownSum(String req) => _call1('HaloShareOwnSum', req);

/// the real one: the engine for the server, the fetch and the checks;
/// nmcli on linux; powershell and windows' settings on windows
class SystemDeskShare implements DeskSharePlatform {
  SystemDeskShare({
    String? shareDir,
    String? keepDir,
    DeskOs? os,
    this.fileSum = _isoSum,
    this.releaseSum = _isoOwnSum,
    this.wordsOf = _words,
    this.nmcli = 'nmcli',
    this.linuxHotspot = kLinuxHotspot,
  }) : _shareDir = shareDir,
       _keepDir = keepDir,
       _os = os;

  final String? _shareDir;
  final String? _keepDir;
  final DeskOs? _os;

  /// the sha-256 of a file in hex, "" when it can't be read
  final Future<String> Function(String path) fileSum;

  /// the release's answer for {"version","name"}: {"ok","sum"} or
  /// {"ok":false,"why"}
  final Future<String> Function(String req) releaseSum;
  final List<String> Function(String hex) wordsOf;

  /// the networkmanager tool; tests stand a fake in
  final String nmcli;

  /// linux makes no small wi-fi unless this is on
  final bool linuxHotspot;

  @override
  DeskOs get os => _os ?? (Platform.isWindows ? DeskOs.windows : DeskOs.linux);
  @override
  String get version => kAppVersion;

  String get _exeDir => p.dirname(Platform.resolvedExecutable);

  /// where the fetched android files are kept, for this version only
  String get keepDir =>
      _keepDir ?? p.join(desktopDataDir(), 'share-pkgs', version);

  @override
  Future<DeskOwn> ownInstaller() async {
    final dir = Directory(_shareDir ?? p.join(_exeDir, 'share'));
    if (!await dir.exists()) return const DeskOwn.none();
    final want = os == DeskOs.windows
        ? RegExp('^kryfo-${RegExp.escape(version)}-windows-x64-setup\\.exe\$')
        : RegExp(
            '^kryfo-${RegExp.escape(version)}(-beta)?-linux-x64\\.tar\\.gz\$',
          );
    await for (final e in dir.list()) {
      final name = p.basename(e.path);
      if (e is! File || !want.hasMatch(name)) continue;
      final size = await e.length();
      final path = e.path;
      final sum = await fileSum(path);
      if (sum.length != 64) return const DeskOwn.none();
      final words = wordsOf(sum);
      if (words.length != 4) return const DeskOwn.none();
      final state = await _againstRelease(name, sum);
      if (state != DeskOwnState.ok) return DeskOwn(null, state);
      return DeskOwn(
        DeskFile(
          kind: os == DeskOs.windows ? DeskKind.windows : DeskKind.linux,
          path: path,
          size: size,
          digest: sum,
          words: words,
        ),
        DeskOwnState.ok,
      );
    }
    return const DeskOwn.none();
  }

  // the installer next to the app could have been swapped by anything
  // running as this person: only a copy that matches the release's own
  // sums is handed out. the release's digest is fetched over tor once and
  // kept with this version's files
  Future<DeskOwnState> _againstRelease(String name, String sum) async {
    final kept = File(p.join(keepDir, '$name.sha256'));
    String? release;
    try {
      final v = (await kept.readAsString()).trim();
      if (RegExp(r'^[0-9a-f]{64}$').hasMatch(v)) release = v;
    } catch (_) {}
    if (release == null) {
      // the screen waits a moment; a slower answer is still kept for the
      // next time the screen opens
      final f = _asking[name] ??= _askRelease(name, kept).whenComplete(() {
        _asking.remove(name);
      });
      release = await f.timeout(releaseWait, onTimeout: () => null);
      if (release == null) return DeskOwnState.unchecked;
    }
    return release == sum.toLowerCase() ? DeskOwnState.ok : DeskOwnState.other;
  }

  /// how long the screen waits for the release's answer
  Duration releaseWait = const Duration(seconds: 8);
  final _asking = <String, Future<String?>>{};

  Future<String?> _askRelease(String name, File kept) async {
    try {
      final r =
          jsonDecode(
                await releaseSum(
                  jsonEncode({'version': version, 'name': name}),
                ),
              )
              as Map<String, Object?>;
      final s = r['sum'];
      if (r['ok'] != true || s is! String || s.length != 64) return null;
      final release = s.toLowerCase();
      try {
        await Directory(keepDir).create(recursive: true);
        await kept.writeAsString(release, flush: true);
      } catch (_) {}
      return release;
    } catch (_) {
      return null;
    }
  }

  @override
  Future<List<DeskFile>> androidFiles() async {
    final out = <DeskFile>[];
    if (_keepDir == null) await sweepOtherVersions(p.dirname(keepDir), version);
    for (final k in [DeskKind.arm64, DeskKind.arm32]) {
      final path = p.join(keepDir, 'Kryfo-$version-${k.name}.apk');
      if (!await File(path).exists()) continue;
      final r = await compute(
        _checkApk,
        jsonEncode({'path': path, 'version': version}),
      );
      final m = jsonDecode(r) as Map<String, Object?>;
      final cert = m['cert'] as String?;
      if (m['ok'] != true || cert == null) continue;
      out.add(
        DeskFile(
          kind: k,
          path: path,
          size: await File(path).length(),
          digest: cert,
          words: wordsOf(cert),
        ),
      );
    }
    return out;
  }

  @override
  Future<DeskRoute> route() async {
    try {
      final m = jsonDecode(_call0('HaloShareRoute')) as Map<String, Object?>;
      final ip = m['ip'] as String?;
      if (ip != null) return DeskRoute(ip: ip, public: m['public'] == true);
      // the engine looked at every interface and found none to open on:
      // a tunnel it refused by its flags must not come back here
      return const DeskRoute();
    } catch (_) {}
    // no way out: a local network without a gateway still works. never a
    // vpn's or a tunnel's address: the friend is on the wi-fi or the cable
    for (final i in await NetworkInterface.list(
      type: InternetAddressType.IPv4,
    )) {
      if (tunnelName(i.name)) continue;
      for (final a in i.addresses) {
        if (_private(a.address)) return DeskRoute(ip: a.address);
      }
    }
    return const DeskRoute();
  }

  // ---- the small wi-fi

  Process? _ps;
  // the networkmanager profile this share made, by uuid, and the watcher
  // that takes it down if kryfo goes without a stop
  String? _nmCon;
  Process? _nmWatch;
  Set<String> _before = {};

  @override
  Future<DeskHotspotWay> hotspotWay() async {
    try {
      if (os == DeskOs.windows) {
        final r = await Process.run('powershell.exe', [
          '-NoProfile',
          '-NonInteractive',
          '-Command',
          '(@(Get-NetAdapter -Physical -ErrorAction SilentlyContinue | '
              'Where-Object { \$_.NdisPhysicalMedium -eq 9 })).Count',
        ]).timeout(const Duration(seconds: 8));
        final n = int.tryParse('${r.stdout}'.trim()) ?? 0;
        return n > 0 ? DeskHotspotWay.own : DeskHotspotWay.none;
      }
      if (!linuxHotspot) return DeskHotspotWay.none;
      return await _nmDevice() != null
          ? DeskHotspotWay.own
          : DeskHotspotWay.none;
    } catch (_) {
      return DeskHotspotWay.none;
    }
  }

  // the first wi-fi device networkmanager says can be an access point
  Future<String?> _nmDevice() async {
    final r = await Process.run(nmcli, [
      '-t',
      '-f',
      'DEVICE,TYPE',
      'device',
    ]).timeout(const Duration(seconds: 5));
    if (r.exitCode != 0) return null;
    for (final line in '${r.stdout}'.split('\n')) {
      final parts = line.split(':');
      if (parts.length < 2 || parts[1] != 'wifi') continue;
      final ap = await Process.run(nmcli, [
        '-t',
        '-f',
        'WIFI-PROPERTIES.AP',
        'device',
        'show',
        parts[0],
      ]).timeout(const Duration(seconds: 5));
      if ('${ap.stdout}'.contains('yes')) return parts[0];
    }
    return null;
  }

  Future<Set<String>> _addrs() async => {
    for (final i in await NetworkInterface.list(type: InternetAddressType.IPv4))
      for (final a in i.addresses) a.address,
  };

  @override
  Future<DeskHotspot?> startHotspot() async {
    final ssid = hotspotName();
    final pass = randomHotspotPass();
    try {
      return os == DeskOs.windows
          ? await _winDirect(ssid, pass)
          : await _nmStart(ssid, pass);
    } catch (_) {
      await stopHotspot();
      return null;
    }
  }

  // wi-fi direct's legacy access point, through powershell's winrt: no
  // admin, nothing installed. the publisher lives as long as the script,
  // and the script as long as kryfo
  static const _direct = r'''
$ErrorActionPreference = 'Stop'
try {
  [void][Windows.Devices.WiFiDirect.WiFiDirectAdvertisementPublisher, Windows.Devices.WiFiDirect, ContentType = WindowsRuntime]
  [void][Windows.Security.Credentials.PasswordCredential, Windows.Security.Credentials, ContentType = WindowsRuntime]
  $p = New-Object Windows.Devices.WiFiDirect.WiFiDirectAdvertisementPublisher
  $ls = $p.Advertisement.LegacySettings
  $ls.IsEnabled = $true
  $ls.Ssid = $env:KRYFO_SSID
  $c = New-Object Windows.Security.Credentials.PasswordCredential
  $c.Password = $env:KRYFO_PASS
  $ls.Passphrase = $c
  $p.Start()
  for ($i = 0; $i -lt 50 -and "$($p.Status)" -eq 'Created'; $i++) { Start-Sleep -Milliseconds 100 }
  [Console]::Out.WriteLine("status $($p.Status)")
  [Console]::Out.Flush()
  if ("$($p.Status)" -ne 'Started') { exit 3 }
  while ("$($p.Status)" -eq 'Started') {
    if (-not (Get-Process -Id $env:KRYFO_PARENT -ErrorAction SilentlyContinue)) { break }
    Start-Sleep -Milliseconds 700
  }
  $p.Stop()
  [Console]::Out.WriteLine('stopped')
} catch {
  [Console]::Out.WriteLine('error')
  exit 2
}
''';

  Future<DeskHotspot?> _winDirect(String ssid, String pass) async {
    _before = await _addrs();
    final enc = base64.encode([
      for (final u in _direct.codeUnits) ...[u & 0xff, u >> 8],
    ]);
    final ps = await Process.start(
      'powershell.exe',
      ['-NoProfile', '-NonInteractive', '-EncodedCommand', enc],
      environment: {
        'KRYFO_SSID': ssid,
        'KRYFO_PASS': pass,
        'KRYFO_PARENT': '$pid',
      },
    );
    _ps = ps;
    // read both pipes to the end: a pipe left alone could block the script
    final first = Completer<String>();
    ps.stdout
        .transform(utf8.decoder)
        .transform(const LineSplitter())
        .listen(
          (l) {
            if (!first.isCompleted) first.complete(l.trim());
          },
          onDone: () {
            if (!first.isCompleted) first.complete('');
          },
        );
    unawaited(ps.stderr.drain<void>());
    final got = await first.future.timeout(
      const Duration(seconds: 15),
      onTimeout: () => 'timeout',
    );
    if (got != 'status Started') {
      await stopHotspot();
      return null;
    }
    // the group's own address shows up as a new interface
    final ip = await _newAddress(const Duration(seconds: 12));
    if (ip == null) {
      await stopHotspot();
      return null;
    }
    return DeskHotspot(ssid: ssid, pass: pass, ip: ip);
  }

  Future<String?> _newAddress(Duration within) async {
    final until = DateTime.now().add(within);
    while (DateTime.now().isBefore(until)) {
      final now = await _addrs();
      if (now.contains('192.168.137.1') && !_before.contains('192.168.137.1')) {
        return '192.168.137.1';
      }
      for (final a in now.difference(_before)) {
        if (_private(a)) return a;
      }
      await Future.delayed(const Duration(milliseconds: 500));
    }
    return null;
  }

  Future<DeskHotspot?> _nmStart(String ssid, String pass) async {
    final dev = await _nmDevice();
    if (dev == null) return null;
    final was = await Process.run(nmcli, [
      '-t',
      '-f',
      'GENERAL.STATE',
      'device',
      'show',
      dev,
    ]);
    final connected = '${was.stdout}'.contains('100');
    final con = await _nmAdd(dev, ssid);
    if (con == null) return null;
    _nmCon = con;
    // the password never goes on a command line, where every account on
    // this computer could read it: nmcli reads it from a file only this
    // person can open, in their own runtime folder (memory, not disk),
    // gone right after. a crash before that leaves it to the watcher
    Directory? tmp;
    ProcessResult r;
    try {
      tmp = await _privateDir();
      _nmWatch = await _nmWatcher(con, tmp.path);
      final f = File(p.join(tmp.path, 'secret'));
      await f.create();
      await Process.run('chmod', ['600', f.path]);
      await f.writeAsString(
        '802-11-wireless-security.psk:$pass\n',
        flush: true,
      );
      r = await Process.run(nmcli, [
        '-w',
        '25',
        'connection',
        'up',
        'uuid',
        con,
        'passwd-file',
        f.path,
      ]).timeout(const Duration(seconds: 30));
    } catch (_) {
      await stopHotspot();
      return null;
    } finally {
      try {
        await tmp?.delete(recursive: true);
      } catch (_) {}
    }
    if (r.exitCode != 0) {
      await stopHotspot();
      return null;
    }
    String? ip;
    for (var i = 0; i < 20 && ip == null; i++) {
      final a = await Process.run(nmcli, [
        '-g',
        'IP4.ADDRESS',
        'device',
        'show',
        dev,
      ]);
      final v = '${a.stdout}'.split('\n').first.split('/').first.trim();
      if (_private(v)) ip = v;
      if (ip == null) await Future.delayed(const Duration(milliseconds: 500));
    }
    if (ip == null) {
      await stopHotspot();
      return null;
    }
    return DeskHotspot(
      ssid: ssid,
      pass: pass,
      ip: ip,
      online: await _otherRoute(dev),
      leftWifi: connected,
    );
  }

  // the hotspot's profile: in memory only where networkmanager can (gone on
  // its restart), short dhcp leases where it knows them (1.42 and later),
  // and no password in it: networkmanager asks for it at each start.
  // answers the profile's uuid
  Future<String?> _nmAdd(String dev, String ssid) async {
    final settings = [
      'type',
      'wifi',
      'ifname',
      dev,
      'con-name',
      ssid.toLowerCase(),
      'autoconnect',
      'no',
      'ssid',
      ssid,
      '802-11-wireless.mode',
      'ap',
      '802-11-wireless.band',
      'bg',
      'ipv4.method',
      'shared',
      'wifi-sec.key-mgmt',
      'wpa-psk',
      'wifi-sec.proto',
      'rsn',
      'wifi-sec.pairwise',
      'ccmp',
      'wifi-sec.group',
      'ccmp',
      'wifi-sec.psk-flags',
      '2',
    ];
    const lease = ['ipv4.shared-dhcp-lease-time', '120'];
    for (final args in [
      ['connection', 'add', 'save', 'no', ...settings, ...lease],
      ['connection', 'add', 'save', 'no', ...settings],
      ['connection', 'add', ...settings],
    ]) {
      final r = await Process.run(
        nmcli,
        args,
      ).timeout(const Duration(seconds: 15));
      if (r.exitCode != 0) continue;
      final m = RegExp(
        r'[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}',
      ).firstMatch('${r.stdout}');
      return m?[0];
    }
    return null;
  }

  // kryfo killed or crashed: a small detached shell sees its pid go and
  // takes the hotspot and its profile down. the uuid goes in through the
  // environment, never into the script
  Future<Process?> _nmWatcher(String con, String tmp) async {
    try {
      return await Process.start(
        'sh',
        [
          '-c',
          'while kill -0 "\$KRYFO_PARENT" 2>/dev/null; do sleep 2; done; '
              'rm -rf "\$KRYFO_TMP"; '
              '"\$KRYFO_NMCLI" connection down uuid "\$KRYFO_CON" >/dev/null 2>&1; '
              '"\$KRYFO_NMCLI" connection delete uuid "\$KRYFO_CON" >/dev/null 2>&1',
        ],
        environment: {
          'KRYFO_PARENT': '$pid',
          'KRYFO_CON': con,
          'KRYFO_NMCLI': nmcli,
          'KRYFO_TMP': tmp,
        },
        mode: ProcessStartMode.detached,
      );
    } catch (_) {
      return null;
    }
  }

  // the person's runtime folder (XDG_RUNTIME_DIR: theirs alone, in memory)
  // or the system's temp folder; a fresh 0700 folder inside either
  Future<Directory> _privateDir() async {
    final run = Platform.environment['XDG_RUNTIME_DIR'];
    final base = run != null && run.isNotEmpty && Directory(run).existsSync()
        ? Directory(run)
        : Directory.systemTemp;
    final d = await base.createTemp('kryfo-');
    await Process.run('chmod', ['700', d.path]);
    return d;
  }

  // a default route out of another interface: networkmanager's shared mode
  // passes that internet on to whoever joins
  Future<bool> _otherRoute(String dev) async {
    try {
      for (final line in await File('/proc/net/route').readAsLines()) {
        final f = line.split(RegExp(r'\s+'));
        if (f.length > 2 && f[1] == '00000000' && f[0] != dev) return true;
      }
    } catch (_) {}
    return false;
  }

  @override
  Future<void> stopHotspot() async {
    final ps = _ps;
    _ps = null;
    if (ps != null) {
      ps.kill();
    }
    _nmWatch?.kill();
    _nmWatch = null;
    final con = _nmCon;
    _nmCon = null;
    if (con != null) {
      try {
        await Process.run(nmcli, ['connection', 'down', 'uuid', con]);
        await Process.run(nmcli, ['connection', 'delete', 'uuid', con]);
      } catch (_) {}
    }
  }

  @override
  Future<String?> windowsHotspot() async {
    final now = await _addrs();
    return now.contains('192.168.137.1') ? '192.168.137.1' : null;
  }

  @override
  Future<bool> openHotspotSettings() async {
    try {
      return await launchUrl(Uri.parse('ms-settings:network-mobilehotspot'));
    } catch (_) {
      return false;
    }
  }

  // ---- usb or folder

  @override
  Future<String?> pickFolder() async {
    try {
      return await lockState.hold(() => FilePicker.getDirectoryPath());
    } catch (_) {
      return null;
    }
  }

  @override
  Future<String> folderLabel(String dir) async {
    if (os == DeskOs.windows) {
      final root = p.rootPrefix(dir);
      if (RegExp(r'^[A-Za-z]:\\?$').hasMatch(dir)) {
        try {
          final r = await Process.run(
            'powershell.exe',
            [
              '-NoProfile',
              '-NonInteractive',
              '-Command',
              r'([System.IO.DriveInfo]::new($env:KRYFO_ROOT)).VolumeLabel',
            ],
            environment: {'KRYFO_ROOT': root},
          ).timeout(const Duration(seconds: 6));
          final v = '${r.stdout}'.trim();
          final letter = root.substring(0, 2);
          return v.isEmpty ? letter : '$v ($letter)';
        } catch (_) {
          return root.substring(0, 2);
        }
      }
    }
    final b = p.basename(dir);
    return b.isEmpty ? dir : b;
  }

  Future<int?> _free(String dir) async {
    try {
      if (os == DeskOs.windows) {
        // the path goes in through the environment: a folder on a network
        // share may carry quotes powershell would end a string at
        final r = await Process.run(
          'powershell.exe',
          [
            '-NoProfile',
            '-NonInteractive',
            '-Command',
            r'([System.IO.DriveInfo]::new($env:KRYFO_ROOT)).AvailableFreeSpace',
          ],
          environment: {'KRYFO_ROOT': p.rootPrefix(dir)},
        ).timeout(const Duration(seconds: 6));
        return int.tryParse('${r.stdout}'.trim());
      }
      final r = await Process.run('df', ['-Pk', dir]);
      final last = '${r.stdout}'.trim().split('\n').last.split(RegExp(r'\s+'));
      return int.parse(last[3]) * 1024;
    } catch (_) {
      return null;
    }
  }

  @override
  Future<List<String>> existing(String dir, List<String> names) async => [
    for (final n in names)
      if (await FileSystemEntity.type(p.join(dir, n), followLinks: false) !=
          FileSystemEntityType.notFound)
        n,
  ];

  @override
  Future<DeskSave> save(
    String dir,
    List<DeskFile> files,
    String note,
    void Function(double share) progress,
  ) async {
    final noteBytes = utf8.encode(note);
    final need = files.fold<int>(0, (a, f) => a + f.size) + noteBytes.length;
    final free = await _free(dir);
    if (free != null && free < need + (1 << 20)) {
      return DeskSave(space: true, free: free, need: need);
    }
    var done = 0;
    final made = <String>[];
    try {
      for (final f in files) {
        final to = p.join(dir, f.name);
        final part = '$to.part';
        made.add(part);
        final out = File(part).openWrite();
        await for (final b in File(f.path).openRead()) {
          out.add(b);
          done += b.length;
          progress(done / need);
        }
        await out.close();
        await File(part).rename(to);
        made.remove(part);
      }
      // through a part too: a link left under the note's name is replaced,
      // never written through
      final note = p.join(dir, kDeskNoteName);
      made.add('$note.part');
      await File('$note.part').writeAsBytes(noteBytes, flush: true);
      await File('$note.part').rename(note);
      made.remove('$note.part');
      progress(1);
      return const DeskSave(ok: true);
    } on FileSystemException catch (e) {
      for (final m in made) {
        try {
          await File(m).delete();
        } catch (_) {}
      }
      final space = e.osError?.errorCode == 28 || e.osError?.errorCode == 112;
      return DeskSave(space: space, free: free ?? 0, need: need);
    }
  }

  @override
  Future<void> openFolder(String dir) async {
    try {
      await launchUrl(Uri.directory(dir));
    } catch (_) {}
  }

  // ---- get the other versions

  @override
  Future<bool> fetch(List<DeskKind> kinds) async {
    final r = _call1(
      'HaloShareFetch',
      jsonEncode({
        'version': version,
        'ids': [for (final k in kinds) k.name],
        'dir': keepDir,
      }),
    );
    return r == 'ok';
  }

  @override
  Future<FetchStatus> fetchStatus() async {
    try {
      final m =
          jsonDecode(_call0('HaloShareFetchStatus')) as Map<String, Object?>;
      final files = <String, FetchFile>{};
      final f = m['files'];
      if (f is Map) {
        for (final e in f.entries) {
          if (e.value is Map) {
            files['${e.key}'] = FetchFile.fromJson(
              (e.value as Map).cast<String, Object?>(),
            );
          }
        }
      }
      return FetchStatus(running: m['running'] == true, files: files);
    } catch (_) {
      return const FetchStatus();
    }
  }

  @override
  Future<void> fetchCancel() async {
    try {
      haloLibrary().lookupFunction<_VoidC, _VoidD>('HaloShareFetchCancel')();
    } catch (_) {}
  }
}

/// the note saved next to the files
const kDeskNoteName = 'README-CHECK.txt';

/// an interface a vpn or a tunnel made, by its name: a share never opens
/// there (the engine also checks flags and hardware addresses)
bool tunnelName(String name) {
  final n = name.toLowerCase();
  const starts = [
    'tun',
    'tap',
    'wg',
    'ppp',
    'utun',
    'ipsec',
    'zt',
    'tailscale',
  ];
  const has = [
    'vpn',
    'wireguard',
    'wintun',
    'tunnel',
    'zerotier',
    'nordlynx',
    'mullvad',
    'openvpn',
    'proton',
  ];
  return starts.any(n.startsWith) || has.any(n.contains);
}

bool _private(String ip) {
  final a = InternetAddress.tryParse(ip);
  if (a == null || a.type != InternetAddressType.IPv4) return false;
  final b = a.rawAddress;
  return b[0] == 10 ||
      (b[0] == 172 && b[1] >= 16 && b[1] < 32) ||
      (b[0] == 192 && b[1] == 168) ||
      (b[0] == 169 && b[1] == 254);
}

DeskSharePlatform? _desk;

/// the computer's side, swapped for a fake in tests
DeskSharePlatform get deskShare {
  final d = _desk ??= SystemDeskShare();
  stopDeskSharing ??= () async {
    await d.stopHotspot();
    await d.fetchCancel();
  };
  return d;
}

set deskShare(DeskSharePlatform v) => _desk = v;

Future<String> _isoSum(String path) => compute(_sumOf, path);

Future<String> _isoOwnSum(String req) => compute(_ownSum, req);

List<String> _words(String hex) => shareServer.words(hex);
