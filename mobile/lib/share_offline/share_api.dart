// SPDX-License-Identifier: GPL-3.0-or-later
// share kryfo offline: what the phone and the engine do for the screens.
// the screens talk to these two interfaces only, so a test hands in fakes
import 'dart:convert';
import 'dart:ffi';

import 'package:ffi/ffi.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import '../engine_strings.dart' show engineTake;
import '../native_libs.dart' show haloLibrary;

/// sha-256 of the release key's signing cert: f-droid, github and
/// kryfo.app copies are all signed with it
const kReleaseCert =
    '10928a61642c5cc471a99869e2ea4e2d4d70026e797dfba48c0f306b5b3473db';

/// the release key's 4 words, the same on every genuine copy
const kReleaseWords = ['awesome', 'nephew', 'obscure', 'sign'];

const kOwnPackage = 'app.kryfo';

/// the installed app's own file, as android reads it
class OwnPackage {
  final String package;
  final String path;
  final int size;
  final String? version;
  // the signer as installed, and as android reads it back from the file
  final String? cert;
  final String? fileCert;
  final String? filePackage;
  final String? fileVersion;
  final bool splits;
  final List<String> abis;
  const OwnPackage({
    required this.package,
    required this.path,
    required this.size,
    this.version,
    this.cert,
    this.fileCert,
    this.filePackage,
    this.fileVersion,
    this.splits = false,
    this.abis = const [],
  });

  factory OwnPackage.fromMap(Map<Object?, Object?> m) => OwnPackage(
    package: m['package'] as String? ?? '',
    path: m['path'] as String? ?? '',
    size: (m['size'] as num?)?.toInt() ?? 0,
    version: m['version'] as String?,
    cert: m['cert'] as String?,
    fileCert: m['fileCert'] as String?,
    filePackage: m['filePackage'] as String?,
    fileVersion: m['fileVersion'] as String?,
    splits: m['splits'] as bool? ?? false,
    abis: [for (final a in (m['abis'] as List?) ?? const []) '$a'],
  );

  /// which phones the file runs on
  PackageKind get kind {
    final arm64 = abis.contains('arm64-v8a');
    final arm32 = abis.contains('armeabi-v7a');
    if (arm64 && arm32) return PackageKind.universal;
    if (arm64) return PackageKind.arm64;
    if (arm32) return PackageKind.arm32;
    if (abis.contains('x86_64')) return PackageKind.x86;
    return PackageKind.universal;
  }

  /// whether this file may be handed out: one whole file, the same signer
  /// as installed, our package and version. a release build takes only the
  /// release key; a debug or profile build takes its own, for testing
  bool shareable({bool strict = kReleaseMode}) {
    if (splits || path.isEmpty || size <= 0) return false;
    final c = cert;
    if (c == null || c.length != 64 || c != fileCert) return false;
    if (filePackage != package || fileVersion != version) return false;
    if (strict && (c != kReleaseCert || package != kOwnPackage)) return false;
    return true;
  }
}

enum PackageKind { universal, arm64, arm32, x86 }

/// the small wi-fi android made for this share
class Hotspot {
  final String ssid;
  final String pass;
  final bool sae;
  final String ip;
  // the phone left its own wi-fi to make this one
  final bool leftWifi;
  const Hotspot({
    required this.ssid,
    required this.pass,
    required this.ip,
    this.sae = false,
    this.leftWifi = false,
  });

  /// the wi-fi qr's text, with android's escapes
  String get qr {
    String esc(String v) =>
        v.replaceAllMapped(RegExp(r'([\\;,:"])'), (m) => '\\${m[1]}');
    return 'WIFI:T:${sae ? 'SAE' : 'WPA'};S:${esc(ssid)};P:${esc(pass)};;';
  }
}

/// why android made no wi-fi
enum HotspotError { old, permission, refused, noIp }

/// what saving to a folder came to
class SaveOutcome {
  final bool ok;
  final bool space;
  final bool cancelled;
  final int free;
  final int need;
  // the sha-256 of what was written, as it was written
  final String? sum;
  const SaveOutcome({
    this.ok = false,
    this.space = false,
    this.cancelled = false,
    this.free = 0,
    this.need = 0,
    this.sum,
  });
}

/// the phone's side
abstract class SharePlatform {
  Future<OwnPackage?> ownPackage();

  /// android 13 and later make a local-only wi-fi without asking for the
  /// location
  Future<bool> canMakeWifi();
  Future<bool> askNearby();
  Future<(Hotspot?, HotspotError?)> startHotspot();
  Future<void> stopHotspot();

  /// the person's own hotspot's address, once it is on
  Future<String?> userHotspot();
  Future<bool> openHotspotSettings();
  Future<void> keepScreenOn(bool on);
  Future<bool> shareApk(String path, String name);

  /// the picked folder's uri and what it is called, or null
  Future<(String, String?)?> pickFolder();

  /// copies [path] (this app's own file when null) and, when [note] is
  /// not empty, the note beside it
  Future<SaveOutcome> saveToFolder({
    required String uri,
    required String name,
    required String note,
    required void Function(int percent) progress,
    String? path,
  });
  Future<void> cancelSave();
  Future<bool> uninstallSelf();

  /// told when android stops the wi-fi by itself, and when its settings
  /// page closes
  set onHotspotStopped(VoidCallback? f);
  set onSettingsBack(VoidCallback? f);
}

class ChannelSharePlatform implements SharePlatform {
  ChannelSharePlatform() {
    _ch.setMethodCallHandler((call) async {
      switch (call.method) {
        case 'hotspotStopped':
          _stopped?.call();
        case 'settingsBack':
          _back?.call();
        case 'saveProgress':
          _progress?.call((call.arguments as num).toInt());
      }
      return null;
    });
  }

  static const _ch = MethodChannel('kryfo/share_offline');
  VoidCallback? _stopped;
  VoidCallback? _back;
  void Function(int)? _progress;

  @override
  set onHotspotStopped(VoidCallback? f) => _stopped = f;
  @override
  set onSettingsBack(VoidCallback? f) => _back = f;

  @override
  Future<OwnPackage?> ownPackage() async {
    try {
      final m = await _ch.invokeMapMethod<Object?, Object?>('ownPackage');
      return m == null ? null : OwnPackage.fromMap(m);
    } catch (_) {
      return null;
    }
  }

  @override
  Future<bool> canMakeWifi() async {
    try {
      return await _ch.invokeMethod<bool>('canMakeWifi') ?? false;
    } catch (_) {
      return false;
    }
  }

  @override
  Future<bool> askNearby() async {
    try {
      return await _ch.invokeMethod<bool>('askNearby') ?? false;
    } catch (_) {
      return false;
    }
  }

  @override
  Future<(Hotspot?, HotspotError?)> startHotspot() async {
    try {
      final m = await _ch.invokeMapMethod<String, Object?>('startHotspot');
      if (m == null) return (null, HotspotError.refused);
      final e = m['error'] as String?;
      if (e != null) {
        return (
          null,
          switch (e) {
            'old' => HotspotError.old,
            'permission' => HotspotError.permission,
            'noip' => HotspotError.noIp,
            _ => HotspotError.refused,
          },
        );
      }
      // never a share on an open wi-fi
      if ((m['pass'] as String? ?? '').isEmpty) {
        await stopHotspot();
        return (null, HotspotError.refused);
      }
      return (
        Hotspot(
          ssid: m['ssid'] as String? ?? '',
          pass: m['pass'] as String? ?? '',
          sae: m['sae'] as bool? ?? false,
          ip: m['ip'] as String? ?? '',
          leftWifi: m['leftWifi'] as bool? ?? false,
        ),
        null,
      );
    } catch (_) {
      return (null, HotspotError.refused);
    }
  }

  @override
  Future<void> stopHotspot() async {
    try {
      await _ch.invokeMethod('stopHotspot');
    } catch (_) {}
  }

  @override
  Future<String?> userHotspot() async {
    try {
      return await _ch.invokeMethod<String>('userHotspot');
    } catch (_) {
      return null;
    }
  }

  @override
  Future<bool> openHotspotSettings() async {
    try {
      return await _ch.invokeMethod<bool>('openHotspotSettings') ?? false;
    } catch (_) {
      return false;
    }
  }

  @override
  Future<void> keepScreenOn(bool on) async {
    try {
      await _ch.invokeMethod('keepScreenOn', on);
    } catch (_) {}
  }

  @override
  Future<bool> shareApk(String path, String name) async {
    try {
      return await _ch.invokeMethod<bool>('shareApk', {
            'path': path,
            'name': name,
          }) ??
          false;
    } catch (_) {
      return false;
    }
  }

  @override
  Future<(String, String?)?> pickFolder() async {
    try {
      final m = await _ch.invokeMapMethod<String, Object?>('pickFolder');
      final uri = m?['uri'] as String?;
      if (uri == null) return null;
      return (uri, m?['label'] as String?);
    } catch (_) {
      return null;
    }
  }

  @override
  Future<SaveOutcome> saveToFolder({
    required String uri,
    required String name,
    required String note,
    required void Function(int percent) progress,
    String? path,
  }) async {
    _progress = progress;
    try {
      final m = await _ch.invokeMapMethod<String, Object?>('saveToFolder', {
        'uri': uri,
        'name': name,
        'note': note,
        'path': ?path,
      });
      final e = m?['error'] as String?;
      return SaveOutcome(
        ok: m?['ok'] == true,
        space: e == 'space',
        cancelled: e == 'cancelled',
        free: (m?['free'] as num?)?.toInt() ?? 0,
        need: (m?['need'] as num?)?.toInt() ?? 0,
        sum: m?['sum'] as String?,
      );
    } catch (_) {
      return const SaveOutcome();
    } finally {
      _progress = null;
    }
  }

  @override
  Future<void> cancelSave() async {
    try {
      await _ch.invokeMethod('cancelSave');
    } catch (_) {}
  }

  @override
  Future<bool> uninstallSelf() async {
    try {
      return await _ch.invokeMethod<bool>('uninstallSelf') ?? false;
    } catch (_) {
      return false;
    }
  }
}

/// one running download, as far as it got
class ShareProgress {
  final int at;
  final int size;
  const ShareProgress(this.at, this.size);
}

/// the server's counts for the screen
class ShareStatus {
  final int served;
  final int visits;
  final List<ShareProgress> active;
  // why it stopped by itself: "guess", "idle", or "" while it runs
  final String stopped;
  final bool down;
  const ShareStatus({
    this.served = 0,
    this.visits = 0,
    this.active = const [],
    this.stopped = '',
    this.down = false,
  });

  factory ShareStatus.fromJson(Map<String, Object?> m) => ShareStatus(
    served: (m['served'] as num?)?.toInt() ?? 0,
    visits: (m['visits'] as num?)?.toInt() ?? 0,
    active: [
      for (final a in (m['active'] as List?) ?? const [])
        if (a is Map)
          ShareProgress(
            (a['at'] as num?)?.toInt() ?? 0,
            (a['size'] as num?)?.toInt() ?? 0,
          ),
    ],
    stopped: m['stopped'] as String? ?? '',
    down: m['down'] as bool? ?? false,
  );
}

/// one file the page offers
class ShareFile {
  final String id;
  final String path;
  final String name;
  final String mime;
  const ShareFile({
    required this.id,
    required this.path,
    required this.name,
    this.mime = 'application/vnd.android.package-archive',
  });
  Map<String, Object?> toJson() => {
    'id': id,
    'path': path,
    'name': name,
    'mime': mime,
  };
}

/// where a share answers: the address, port and the two tokens. the qr
/// carries the long one, the screen shows the short one to type
class ShareLink {
  final String ip;
  final int port;
  final String short;
  final String long;
  const ShareLink({
    required this.ip,
    required this.port,
    required this.short,
    required this.long,
  });
  String get qr => 'http://$ip:$port/$long';
  String get typed => '$ip:$port/';
}

/// the engine's side: the server and the words
abstract class ShareServer {
  Future<ShareLink?> start({
    required String ip,
    required List<ShareFile> files,
    required Map<String, String> pages,
    required String csp,
  });
  Future<ShareStatus> status();

  /// no new requests from now on; running downloads get [grace]. [drop]
  /// forgets the counts too
  Future<void> stop({Duration grace = Duration.zero, bool drop = false});

  /// the 4 words of a sha-256 in hex, empty for anything else
  List<String> words(String hex);
}

typedef _StartC = Pointer<Utf8> Function(Pointer<Utf8>);
typedef _StatusC = Pointer<Utf8> Function();
typedef _StopC = Void Function(Int32, Int32);
typedef _StopD = void Function(int, int);

class EngineShareServer implements ShareServer {
  @override
  Future<ShareLink?> start({
    required String ip,
    required List<ShareFile> files,
    required Map<String, String> pages,
    required String csp,
  }) async {
    final cfg = jsonEncode({
      'bind': ip,
      'files': [for (final f in files) f.toJson()],
      'pages': pages,
      'csp': csp,
    });
    final fn = haloLibrary().lookupFunction<_StartC, _StartC>('HaloShareStart');
    final c = cfg.toNativeUtf8();
    final String out;
    try {
      out = engineTake(fn(c));
    } finally {
      malloc.free(c);
    }
    if (out.isEmpty || out.startsWith('error')) return null;
    final m = jsonDecode(out) as Map<String, Object?>;
    return ShareLink(
      ip: ip,
      port: (m['port'] as num).toInt(),
      short: m['short'] as String,
      long: m['long'] as String,
    );
  }

  @override
  Future<ShareStatus> status() async {
    final fn = haloLibrary().lookupFunction<_StatusC, _StatusC>(
      'HaloShareStatus',
    );
    final s = engineTake(fn());
    if (s.isEmpty) return const ShareStatus(down: true);
    final m = jsonDecode(s) as Map<String, Object?>;
    if (m.isEmpty) return const ShareStatus(down: true);
    return ShareStatus.fromJson(m);
  }

  @override
  Future<void> stop({Duration grace = Duration.zero, bool drop = false}) async {
    final fn = haloLibrary().lookupFunction<_StopC, _StopD>('HaloShareStop');
    fn(grace.inMilliseconds, drop ? 1 : 0);
  }

  @override
  List<String> words(String hex) {
    if (hex == kReleaseCert) return kReleaseWords;
    final fn = haloLibrary().lookupFunction<_StartC, _StartC>('HaloShareWords');
    final c = hex.toNativeUtf8();
    try {
      final w = engineTake(fn(c));
      return w.isEmpty ? const [] : w.split(' ');
    } finally {
      malloc.free(c);
    }
  }
}

/// the phone's side and the engine's, swapped for fakes in tests
SharePlatform sharePlatform = ChannelSharePlatform();
ShareServer shareServer = EngineShareServer();

/// a wipe or a panic: whatever is shared stops now, the wi-fi with it
/// the computer's part of a stop: its wi-fi and a fetch still running.
/// set once a computer share was opened
Future<void> Function()? stopDeskSharing;

Future<void> stopAllSharing() async {
  // nothing may hold a wipe up: an engine or a phone without it is fine
  try {
    await shareServer.stop(drop: true);
  } catch (_) {}
  try {
    await stopDeskSharing?.call();
  } catch (_) {}
  try {
    await sharePlatform.stopHotspot();
    await sharePlatform.keepScreenOn(false);
  } catch (_) {}
}
