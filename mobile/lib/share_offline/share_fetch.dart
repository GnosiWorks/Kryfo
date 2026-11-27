// SPDX-License-Identifier: GPL-3.0-or-later
// the other app file on a phone: "Kryfo for older phones" next to a 64-bit
// phone's own, or "Kryfo" next to a 32-bit one's. got once, when asked,
// over the app's route (tor in private), from this version's release. the
// engine keeps it only when it matches the release's sums and is signed by
// kryfo's key for this version; a start checks it again before offering it
import 'dart:async';
import 'dart:convert';
import 'dart:ffi';
import 'dart:io';

import 'package:ffi/ffi.dart';
import 'package:flutter/foundation.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../engine_strings.dart' show engineTake;
import '../native_libs.dart' show haloLibrary;
import 'desk/desk_api.dart' show FetchFile, FetchStatus;
import 'share_api.dart';
import 'share_session.dart';

abstract class PhoneFetch {
  /// starts getting [kind] for [version]; false when it could not start
  Future<bool> start(String version, PackageKind kind);
  Future<FetchStatus> status();

  /// the files got for [version] that still check out
  Future<List<ExtraPackage>> kept(String version);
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

String _checkApk(String req) => _call1('HaloShareCheckApk', req);

class EnginePhoneFetch implements PhoneFetch {
  Future<String> _dir(String version) async => p.join(
    (await getApplicationSupportDirectory()).path,
    'share-pkgs',
    version,
  );

  @override
  Future<bool> start(String version, PackageKind kind) async {
    final r = _call1(
      'HaloShareFetch',
      jsonEncode({
        'version': version,
        'ids': [packageId(kind)],
        'dir': await _dir(version),
      }),
    );
    return r == 'ok';
  }

  @override
  Future<FetchStatus> status() async {
    try {
      final m =
          jsonDecode(
                engineTake(
                  haloLibrary().lookupFunction<_NoArgC, _NoArgC>(
                    'HaloShareFetchStatus',
                  )(),
                ),
              )
              as Map<String, Object?>;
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
  Future<List<ExtraPackage>> kept(String version) async {
    final out = <ExtraPackage>[];
    final dir = await _dir(version);
    await sweepOtherVersions(p.dirname(dir), version);
    for (final k in [PackageKind.arm64, PackageKind.arm32]) {
      final path = p.join(dir, 'Kryfo-$version-${packageId(k)}.apk');
      if (!await File(path).exists()) continue;
      final r = await compute(
        _checkApk,
        jsonEncode({'path': path, 'version': version}),
      );
      final m = jsonDecode(r) as Map<String, Object?>;
      if (m['ok'] != true) continue;
      out.add(ExtraPackage(k, path, await File(path).length()));
    }
    return out;
  }
}

PhoneFetch phoneFetch = EnginePhoneFetch();

final _versionDir = RegExp(r'^[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}$');

/// the files got for an older version under [root] go: only [version]'s
/// are ever offered, and each is tens of megabytes. never throws
Future<void> sweepOtherVersions(String root, String version) async {
  try {
    final d = Directory(root);
    if (!await d.exists()) return;
    await for (final e in d.list(followLinks: false)) {
      final name = p.basename(e.path);
      if (e is! Directory || name == version || !_versionDir.hasMatch(name)) {
        continue;
      }
      try {
        await e.delete(recursive: true);
      } catch (_) {}
    }
  } catch (_) {}
}

/// the kept files feed every share screen's pack
void hookPhoneFetch() {
  shareExtraPackages ??= (v) async {
    try {
      return await phoneFetch.kept(v);
    } catch (_) {
      return const <ExtraPackage>[];
    }
  };
}

/// one fetch of the missing file, watched while a screen shows it
class PhoneFetchJob extends ChangeNotifier {
  PhoneFetchJob({
    required this.pack,
    this.poll = const Duration(milliseconds: 500),
  });
  final SharePack pack;
  final Duration poll;
  FetchFile file = const FetchFile();
  bool started = false;
  Timer? _t;

  bool get running =>
      started && (file.state == 'waiting' || file.state == 'running');
  bool get done => file.state == 'done';
  bool get failed =>
      file.state == 'failed' || file.state == 'cancelled' || _refused;
  bool _refused = false;

  Future<void> start() async {
    final k = pack.missing;
    if (k == null || running) return;
    started = true;
    _refused = false;
    file = const FetchFile(state: 'waiting');
    notifyListeners();
    if (!await phoneFetch.start(pack.version, k)) {
      // one from an earlier visit still going: this one follows it
      final s = await phoneFetch.status();
      final f = s.files[packageId(k)];
      if (!s.running || f == null || f.state == 'idle') {
        _refused = true;
        notifyListeners();
        return;
      }
      file = f;
      notifyListeners();
    }
    _t ??= Timer.periodic(poll, (_) => _read());
  }

  Future<void> _read() async {
    final s = await phoneFetch.status();
    final k = pack.missing;
    if (k == null) return;
    file = s.files[packageId(k)] ?? file;
    if (!s.running) {
      _t?.cancel();
      _t = null;
    }
    notifyListeners();
  }

  @override
  void dispose() {
    _t?.cancel();
    super.dispose();
  }
}
