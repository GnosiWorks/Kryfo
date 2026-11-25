// SPDX-License-Identifier: GPL-3.0-or-later
// kryfo's own app file, sent in a 1:1 chat. it is the one file past the
// files limit: it goes up in parts (file_drop.dart, DropFrame.whole) to a
// contact whose phone says it takes it ('ak', typing.dart). both sides
// check its signature against the pinned release key: the sender before
// it goes, the receiver once it is in and before anything of it shows.
// what a bubble says of it comes from that check, never from the sender
import 'dart:async';
import 'dart:convert';
import 'dart:ffi';
import 'dart:io';
import 'dart:isolate';

import 'package:crypto/crypto.dart' show sha256;
import 'package:ffi/ffi.dart';
import 'package:flutter/foundation.dart';
import 'package:sqflite_sqlcipher/sqflite.dart';

import '../engine_strings.dart' show engineTake;
import '../file_drop.dart' show kAppFileMost, kAppPartBytes, kFreeFileBytes;
import '../native_libs.dart' show haloLibrary;
import '../shred.dart' show shredFile;
import '../tools/tools_bridge.dart' show ToolsBridge;
import '../typing.dart'
    show capsOfText, kCapAppFile, kCapNoAppFile, takesAppFiles;
import 'share_api.dart' show kReleaseCert, kReleaseWords;

final _appName = RegExp(r'^Kryfo-[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.apk$');

/// the name the app file goes under: Kryfo-0.6.4.apk
bool isAppFileName(String? name) => name != null && _appName.hasMatch(name);

/// the name for [version]
String appFileName(String version) => 'Kryfo-$version.apk';

/// what the check of one app file in a chat found
class AppFileFacts {
  final String version;
  final int size;
  final List<String> words;
  // ours, sent from this phone
  final bool out;
  const AppFileFacts({
    required this.version,
    required this.size,
    required this.words,
    required this.out,
  });
}

/// the app file a chat opens to send: this phone's own, checked already
class AppFileSend {
  final String path;
  final String version;
  final int size;
  final String cert;
  final List<String> words;
  const AppFileSend({
    required this.path,
    required this.version,
    required this.size,
    required this.cert,
    required this.words,
  });
}

/// the free bytes a fetch found too few, by its message
final appFileFree = <String, int>{};

/// msgUid -> a checked app file. a bubble draws the app card by these
final appFiles = ValueNotifier<Map<String, AppFileFacts>>(const {});

AppFileFacts? appFileOf(String? uid) =>
    uid == null ? null : appFiles.value[uid];

void setAppFile(String uid, AppFileFacts? f) {
  final now = {...appFiles.value};
  if (f == null) {
    if (now.remove(uid) == null) return;
  } else {
    now[uid] = f;
  }
  appFiles.value = now;
}

// ---- kept per container ----

// the checked app files of a container's chats, by their message. a row
// is written only once its file passed the check
Future<void> appFileTable(DatabaseExecutor db) => db.execute('''
  CREATE TABLE IF NOT EXISTS app_files (
    msg_uid TEXT PRIMARY KEY,
    out INTEGER NOT NULL,
    version TEXT NOT NULL,
    size INTEGER NOT NULL,
    cert TEXT NOT NULL,
    at INTEGER NOT NULL
  )
''');

/// [uid]'s file passed the check: kept, and its bubble told
Future<void> keepAppFile(
  DatabaseExecutor db,
  String uid,
  AppFileFacts f, {
  required String cert,
}) async {
  await appFileTable(db);
  await db.insert('app_files', {
    'msg_uid': uid,
    'out': f.out ? 1 : 0,
    'version': f.version,
    'size': f.size,
    'cert': cert,
    'at': DateTime.now().millisecondsSinceEpoch,
  }, conflictAlgorithm: ConflictAlgorithm.replace);
  setAppFile(uid, f);
}

/// the checked app files a container holds, into the bubbles' registry
Future<void> loadAppFiles(DatabaseExecutor db) async {
  try {
    await appFileTable(db);
    final rows = await db.query('app_files');
    if (rows.isEmpty) return;
    final now = {...appFiles.value};
    for (final r in rows) {
      final cert = r['cert'] as String? ?? '';
      now[r['msg_uid'] as String] = AppFileFacts(
        version: r['version'] as String? ?? '',
        size: (r['size'] as num?)?.toInt() ?? 0,
        words: wordsOfCert(cert),
        out: r['out'] == 1,
      );
    }
    appFiles.value = now;
  } catch (_) {
    // a closed vault: its bubbles draw as files until it opens
  }
}

// ---- the check ----

/// what the engine read from a file that passed
class AppFileInfo {
  final String version;
  final String cert;
  final List<String> abis;
  const AppFileInfo({
    required this.version,
    required this.cert,
    required this.abis,
  });
}

/// checks a plain file's signature against [pin], the sha-256 of the cert
/// it must be signed with. null when it is not signed with it or is not
/// kryfo; throws when the check itself could not run (the file gone, the
/// engine not there), which is no verdict on the file
abstract class AppFileChecker {
  Future<AppFileInfo?> check(String path, String pin);
}

typedef _CheckC = Pointer<Utf8> Function(Pointer<Utf8>);

class EngineAppFileChecker implements AppFileChecker {
  @override
  Future<AppFileInfo?> check(String path, String pin) =>
      _checkOff(path, pin).then(appFileInfoOf);
}

// a whole apk is read and hashed: off the screen's isolate. top level, so
// the closure carries the two strings and nothing else
Future<String> _checkOff(String path, String pin) => Isolate.run(() {
  final fn = haloLibrary().lookupFunction<_CheckC, _CheckC>('HaloAppFileCheck');
  final c = jsonEncode({'path': path, 'pin': pin}).toNativeUtf8();
  try {
    return engineTake(fn(c));
  } finally {
    malloc.free(c);
  }
});

/// the check could not run: no verdict on the file
class AppFileCheckFailed implements Exception {
  final String why;
  const AppFileCheckFailed(this.why);
}

/// the engine's answer: the facts on a pass, null when the file is not
/// signed with the pin. any other answer throws
AppFileInfo? appFileInfoOf(String out) {
  Object? m;
  try {
    m = jsonDecode(out);
  } catch (_) {
    throw const AppFileCheckFailed('answer');
  }
  if (m is! Map) throw const AppFileCheckFailed('answer');
  if (m['ok'] != true) {
    if (m['why'] == 'sig') return null;
    throw AppFileCheckFailed('${m['why']}');
  }
  final v = m['version'], c = m['cert'];
  if (v is! String || c is! String) throw const AppFileCheckFailed('answer');
  return AppFileInfo(
    version: v,
    cert: c,
    abis: [for (final a in (m['abis'] as List?) ?? const []) '$a'],
  );
}

AppFileChecker appFileChecker = EngineAppFileChecker();

/// the cert an app file must carry: the release key's in a release build.
/// a debug build takes its own, so two test phones can try it
Future<String> Function() appFilePin = () async => kReleaseCert;

/// the 4 words of a cert: the release key's, or none
List<String> wordsOfCert(String cert) =>
    cert == kReleaseCert ? kReleaseWords : const [];

/// the 4 words of a checked file's cert, from the engine for a debug key
List<String> Function(String cert) appFileWords = wordsOfCert;

/// [path] checked against the pin, where a failed check counts as a
/// refusal: the sender's side and a pass-on, which only ever hold back
Future<AppFileInfo?> appFileOk(String path) async {
  try {
    return await appFileChecker.check(path, await appFilePin());
  } catch (_) {
    return null;
  }
}

/// what the phone has free where a fetch lands, null when it does not say
Future<int?> Function() appFileFreeBytes = () =>
    ToolsBridge.instance.freeBytes();

// ---- parts ----

/// the parts a file of [size] goes up in: as few as fit [kAppPartBytes],
/// all about the same size
List<int> appPartSizes(int size) {
  if (size <= kFreeFileBytes || size > kAppFileMost) return const [];
  final n = (size + kAppPartBytes - 1) ~/ kAppPartBytes;
  final each = (size + n - 1) ~/ n;
  return [for (var i = 0; i < n; i++) i < n - 1 ? each : size - each * (n - 1)];
}

/// plain [path] cut into [sizes] parts in [dir], in order
Future<List<String>> splitAppFile(
  String path,
  String dir,
  List<int> sizes,
) async {
  await Directory(dir).create(recursive: true);
  final src = await File(path).open();
  final out = <String>[];
  try {
    for (var i = 0; i < sizes.length; i++) {
      final p = '$dir/p$i';
      final sink = await File(p).open(mode: FileMode.write);
      try {
        var left = sizes[i];
        while (left > 0) {
          final b = await src.read(left < 1 << 20 ? left : 1 << 20);
          if (b.isEmpty) throw const FileSystemException('short read');
          await sink.writeFrom(b);
          left -= b.length;
        }
      } finally {
        await sink.close();
      }
      out.add(p);
    }
  } finally {
    await src.close();
  }
  return out;
}

/// the parts at [paths] joined into [to], each gone as soon as it is in,
/// so the phone never holds the file twice over
Future<void> joinAppParts(List<String> paths, String to) async {
  final sink = await File(to).open(mode: FileMode.write);
  try {
    for (final p in paths) {
      final f = File(p);
      final src = await f.open();
      try {
        while (true) {
          final b = await src.read(1 << 20);
          if (b.isEmpty) break;
          await sink.writeFrom(b);
        }
      } finally {
        await src.close();
      }
      await f.delete();
    }
  } finally {
    await sink.close();
  }
}

/// the joined file at [joined], checked as the receiver checks it: the
/// whole file's sum against [sum], then its signature against the pinned
/// key. the sender's word counts for nothing here. the facts on a pass;
/// 'error: sig' when it is not that file or not kryfo's, and it is gone;
/// 'error: check' when the check could not run, and it is kept to try again
Future<(AppFileInfo?, String)> checkJoinedAppFile(
  String joined,
  String sum,
) async {
  final String got;
  try {
    got = (await sha256.bind(File(joined).openRead()).first).toString();
  } catch (_) {
    return (null, 'error: check');
  }
  AppFileInfo? info;
  if (got == sum) {
    try {
      info = await appFileChecker.check(joined, await appFilePin());
    } catch (_) {
      return (null, 'error: check');
    }
  }
  if (info != null) return (info, '');
  try {
    await shredFile(joined);
  } catch (_) {}
  return (null, 'error: sig');
}

// ---- who can take it ----

enum AppFileReach {
  // their phone says it takes it
  ready,
  // their kryfo is a computer or a store build, which never takes it
  cant,
  // their phone speaks, but an older kryfo
  old,
  // nothing they sent says which kryfo they have
  unknown,
}

/// how a contact stands, from their row's caps and when those came
AppFileReach appFileReachOf(String caps, int capsAt) {
  final c = capsOfText(caps);
  if (c.contains(kCapAppFile)) return AppFileReach.ready;
  if (c.contains(kCapNoAppFile)) return AppFileReach.cant;
  if (caps.isEmpty && capsAt == 0) return AppFileReach.unknown;
  return AppFileReach.old;
}

/// this phone takes the app file: the frame of one is kept only then
bool get appFilesTakenHere => takesAppFiles;
