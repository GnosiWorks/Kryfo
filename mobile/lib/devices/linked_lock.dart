// SPDX-License-Identifier: GPL-3.0-or-later
// a linked device's own end: when a person
// last used it and the highest clock it has seen, readable before any
// unlock and kept under a mac whose key is in the secret store. a device
// not used for 30 days by its clock, one whose clock went back, and one
// whose lock state does not read wipes itself before anything else, then
// tells its phone. a thief can set the clock back; a clock that goes back
// counts as expired, so that buys nothing. one call at a time; a write that
// fails, or a read that fails for a reason other than what is in the file,
// ends nothing: tried again later
import 'dart:convert';
import 'dart:io';
import 'dart:math';
import 'dart:typed_data';

import 'package:crypto/crypto.dart' show Hmac, sha256;

import 'own_devices.dart' show kUnusedDays;

/// what ends a linked device: its phone removed it, it was not used for
/// 30 days, its clock went back, its lock state did not read, the person
/// unlinked it there, or it heard nothing from its phone for 30 days of
/// its own time in touch with a relay (a restore cut it off, or its last
/// word expired at the relays while it was away)
enum LinkedEnd { removed, unused, clock, broken, self, silent }

/// the word a linked device's 'ou' carries for [e], null for a removal
/// (the phone did that itself)
String? linkedEndWord(LinkedEnd e) => switch (e) {
  LinkedEnd.removed => null,
  LinkedEnd.unused => 'unused',
  LinkedEnd.clock => 'clock',
  LinkedEnd.broken => 'broken',
  LinkedEnd.self => 'self',
  LinkedEnd.silent => 'silent',
};

/// unused this long by its own clock, a linked device wipes
const kLinkedUnused = Duration(days: kUnusedDays);

/// how far back a clock may step (a network time fix) before it counts as
/// set back
const kClockSlack = Duration(minutes: 10);

/// the secret store's name for the lock state's mac key
const kLinkedLockKey = 'linked_lock_key';

/// the file the lock state is kept in, in the app's support folder
const kLinkedLockFile = 'linked_lock';

const _label = 'kryfo-linked-lock-v1';

/// the lock state could not be read for now (the secret store or the file
/// threw): not an end, asked again at the next check
class LinkedLockUnread implements Exception {
  LinkedLockUnread(this.cause);
  final Object cause;
  @override
  String toString() => 'LinkedLockUnread(${cause.runtimeType})';
}

// threw while reading, not what was read
class _Unread implements Exception {
  _Unread(this.cause);
  final Object cause;
}

typedef _State = ({Uint8List key, int used, int high});

class LinkedLock {
  LinkedLock({
    required this.dir,
    required this.readKey,
    required this.writeKey,
    int Function()? clock,
    Random? random,
    this.log,
    this.retryGap = const Duration(seconds: 2),
  }) : _clock = clock ?? (() => DateTime.now().millisecondsSinceEpoch),
       _rand = random ?? Random.secure();

  /// where [kLinkedLockFile] is
  final Future<String> Function() dir;
  final Future<String?> Function(String name) readKey;
  final Future<void> Function(String name, String value) writeKey;

  /// a write that failed, a read tried again
  final void Function(String line)? log;

  /// between two tries of a read that threw
  final Duration retryGap;

  final int Function() _clock;
  final Random _rand;

  // one call at a time: two at once wrote through one temp file
  Future<void> _turn = Future<void>.value();

  Future<T> _one<T>(Future<T> Function() f) {
    final r = _turn.then((_) => f());
    _turn = r.then((_) {}, onError: (Object _) {});
    return r;
  }

  Future<File> _file() async => File('${await dir()}/$kLinkedLockFile');

  /// the link is done: a fresh key, used now
  Future<void> start() => _one(() async {
    final key = Uint8List.fromList([
      for (var i = 0; i < 32; i++) _rand.nextInt(256),
    ]);
    await writeKey(kLinkedLockKey, base64Encode(key));
    final now = _clock();
    await _write(key, now, now);
  });

  /// a person used the device (lifted its lock, or opened it with none)
  Future<void> used() => _one(() async {
    final s = await _read();
    if (s == null) return;
    final now = _clock();
    // a clock behind the highest seen is not a use: the check says so
    if (now < s.high - kClockSlack.inMilliseconds) return;
    // nor is a use past the 30 days: it ends, it never comes back
    if (now - s.used > kLinkedUnused.inMilliseconds) return;
    await _keep(s.key, now, max(s.high, now));
  });

  /// at every start and on a timer: null while all is well (the highest
  /// clock kept), else why the device ends. throws [LinkedLockUnread] when
  /// the state could not be read for now, which ends nothing
  Future<LinkedEnd?> check() => _one(() async {
    final s = await _read();
    if (s == null) return LinkedEnd.broken;
    final now = _clock();
    if (now < s.high - kClockSlack.inMilliseconds) return LinkedEnd.clock;
    if (now - s.used > kLinkedUnused.inMilliseconds) return LinkedEnd.unused;
    if (now > s.high) await _keep(s.key, s.used, now);
    return null;
  });

  // a write that fails is tried at the next call
  Future<void> _keep(Uint8List key, int used, int high) async {
    try {
      await _write(key, used, high);
    } catch (e) {
      log?.call('linked lock: not written (${e.runtimeType})');
    }
  }

  // null for a state that is not there or does not hold under its key (an
  // end); throws [LinkedLockUnread] when reading it threw three times
  Future<_State?> _read() async {
    for (var i = 0; ; i++) {
      try {
        return await _readOnce();
      } on _Unread catch (e) {
        log?.call('linked lock: not read (${e.cause.runtimeType})');
        if (i >= 2) throw LinkedLockUnread(e.cause);
        await Future<void>.delayed(retryGap);
      }
    }
  }

  Future<_State?> _readOnce() async {
    final String? k;
    try {
      k = await readKey(kLinkedLockKey);
    } catch (e) {
      throw _Unread(e);
    }
    if (k == null) return null;
    final f = await _file();
    final String text;
    try {
      if (!await f.exists()) return null;
      text = await f.readAsString();
    } on FileSystemException catch (e) {
      throw _Unread(e);
    }
    try {
      final key = base64Decode(k);
      if (key.length != 32) return null;
      final j = jsonDecode(text);
      if (j is! Map) return null;
      final u = j['u'], h = j['h'], m = j['m'];
      if (u is! int || h is! int || m is! String) return null;
      if (!_same(base64Decode(m), _mac(key, u, h))) return null;
      return (key: Uint8List.fromList(key), used: u, high: h);
    } on FormatException {
      return null;
    }
  }

  Future<void> _write(Uint8List key, int used, int high) async {
    final f = await _file();
    // a name of its own per write: nothing else writes through it
    final tag = [
      for (var i = 0; i < 8; i++)
        _rand.nextInt(256).toRadixString(16).padLeft(2, '0'),
    ].join();
    final tmp = File('${f.path}.$tag.new');
    try {
      await tmp.writeAsString(
        jsonEncode({
          'u': used,
          'h': high,
          'm': base64Encode(_mac(key, used, high)),
        }),
        flush: true,
      );
      // windows: a scanner or a backup tool may hold either file a moment
      for (var i = 0; ; i++) {
        try {
          await tmp.rename(f.path);
          break;
        } on FileSystemException {
          if (i >= 2) rethrow;
          await Future<void>.delayed(const Duration(milliseconds: 100));
        }
      }
    } catch (_) {
      try {
        await tmp.delete();
      } catch (_) {}
      rethrow;
    }
    await _sweep(f);
  }

  // temp files a kill left behind
  Future<void> _sweep(File f) async {
    try {
      final name = '$kLinkedLockFile.';
      await for (final e in f.parent.list()) {
        final n = e.uri.pathSegments.last;
        if (e is File && n.startsWith(name) && n.endsWith('.new')) {
          await e.delete();
        }
      }
    } catch (_) {
      // swept at the next write
    }
  }

  List<int> _mac(List<int> key, int used, int high) =>
      Hmac(sha256, key).convert(utf8.encode('$_label|$used|$high')).bytes;

  bool _same(List<int> a, List<int> b) {
    if (a.length != b.length) return false;
    var d = 0;
    for (var i = 0; i < a.length; i++) {
      d |= a[i] ^ b[i];
    }
    return d == 0;
  }
}
