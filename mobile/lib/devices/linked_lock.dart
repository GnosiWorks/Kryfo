// SPDX-License-Identifier: GPL-3.0-or-later
// a linked device's own end: when a person last used it and how much time
// passed since, readable before any unlock and kept under a mac whose key
// is in the secret store. a device not used for 30 days ends, and so does
// one whose lock state does not read, then it tells its phone.
//
// the time it counts never goes back: a clock that moves forward adds to
// the count, one that steps back adds nothing, and while the app runs the
// count goes on by the process's own steady clock whatever the wall clock
// does. so a thief who sets the clock back buys no time, and a clock fixed
// by the network (a dual boot, a bad rtc, a vm restored) ends nothing. a
// step back of more than a day while the app runs is a hand on the clock:
// that still ends it. a write that fails, or a read that fails for a
// reason other than what is in the file, ends nothing: tried again later
import 'dart:convert';
import 'dart:io';
import 'dart:math';
import 'dart:typed_data';

import 'package:crypto/crypto.dart' show Hmac, sha256;

import 'own_devices.dart' show kUnusedDays;

/// what ends a linked device: its phone removed it, it was not used for
/// 30 days, its clock was set back while it ran, its lock state did not
/// read, the person unlinked it there, or it heard nothing from its phone
/// for 30 days of its own time in touch with a relay (a restore cut it off,
/// or its last word expired at the relays while it was away)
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

/// unused this long by its own count, a linked device wipes
const kLinkedUnused = Duration(days: kUnusedDays);

/// a step back this big while the app runs is no time fix: the clock was
/// set back by hand, and the device ends
const kClockSetBack = Duration(days: 1);

/// the secret store's name for the lock state's mac key
const kLinkedLockKey = 'linked_lock_key';

/// the file the lock state is kept in, in the app's support folder
const kLinkedLockFile = 'linked_lock';

const _label = 'kryfo-linked-lock-v1';
const _label2 = 'kryfo-linked-lock-v2';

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

// no key while the lock file is there: windows' store reads as empty when
// another program holds its file a moment, so it is asked again first
class _NoKey implements Exception {}

typedef _State = ({Uint8List key, int used, int count, int wall});

class LinkedLock {
  LinkedLock({
    required this.dir,
    required this.readKey,
    required this.writeKey,
    int Function()? clock,
    int Function()? steady,
    Random? random,
    this.log,
    this.retryGap = const Duration(seconds: 2),
  }) : _clock = clock ?? (() => DateTime.now().millisecondsSinceEpoch),
       _steady = steady ?? _stopwatch(),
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
  // never goes back while the process runs
  final int Function() _steady;
  final Random _rand;

  // one call at a time: two at once wrote through one temp file
  Future<void> _turn = Future<void>.value();

  // this process's last reading of both clocks, null before the first
  int? _lastSteady;
  int? _lastWall;

  static int Function() _stopwatch() {
    final w = Stopwatch()..start();
    return () => w.elapsedMilliseconds;
  }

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
    _lastSteady = _steady();
    _lastWall = now;
    await _write((key: key, used: now, count: now, wall: now));
  });

  /// a person used the device (lifted its lock, or opened it with none)
  Future<void> used() => _one(() async {
    final s = await _read();
    if (s == null) return;
    final (:moved, :back) = _advance(s);
    // a clock set back is no use: the check ends it
    if (back) return;
    // nor is a use past the 30 days: it ends, it never comes back
    if (moved.count - moved.used > kLinkedUnused.inMilliseconds) {
      return _keep(moved, s);
    }
    await _keep((
      key: moved.key,
      used: moved.count,
      count: moved.count,
      wall: moved.wall,
    ), s);
  });

  /// at every start and on a timer: null while all is well, else why the
  /// device ends. throws [LinkedLockUnread] when the state could not be
  /// read for now, which ends nothing
  Future<LinkedEnd?> check() => _one(() async {
    final s = await _read();
    if (s == null) return LinkedEnd.broken;
    final (:moved, :back) = _advance(s);
    if (back) return LinkedEnd.clock;
    if (moved.count - moved.used > kLinkedUnused.inMilliseconds) {
      return LinkedEnd.unused;
    }
    await _keep(moved, s);
    return null;
  });

  // the count moved on: by the wall clock past the highest it showed, or by
  // the steady clock since the last check in this process, whichever is
  // more. back: the wall clock went back by more than a day while it ran
  ({_State moved, bool back}) _advance(_State s) {
    final now = _clock(), steady = _steady();
    final lastS = _lastSteady, lastW = _lastWall;
    final ran = lastS == null ? 0 : max(0, steady - lastS);
    final back =
        lastW != null && lastW + ran - now > kClockSetBack.inMilliseconds;
    if (back) return (moved: s, back: true);
    _lastSteady = steady;
    _lastWall = now;
    final step = max(ran, now - s.wall);
    return (
      moved: (
        key: s.key,
        used: s.used,
        count: s.count + max(0, step),
        wall: max(s.wall, now),
      ),
      back: false,
    );
  }

  // written when it moved; a write that fails is tried at the next call
  Future<void> _keep(_State s, _State was) async {
    if (s.used == was.used && s.count == was.count && s.wall == was.wall) {
      return;
    }
    try {
      await _write(s);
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
      } on _NoKey {
        // still none on the third try: gone, an end
        if (i >= 2) return null;
        log?.call('linked lock: no key, asked again');
        await Future<void>.delayed(retryGap);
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
    final f = await _file();
    final String text;
    try {
      if (!await f.exists()) return null;
      if (k == null) throw _NoKey();
      text = await f.readAsString();
    } on FileSystemException catch (e) {
      throw _Unread(e);
    }
    try {
      final key = base64Decode(k);
      if (key.length != 32) return null;
      final j = jsonDecode(text);
      if (j is! Map) return null;
      final u = j['u'], m = j['m'];
      if (u is! int || m is! String) return null;
      final mac = base64Decode(m);
      if (j['v'] == 2) {
        final c = j['c'], w = j['w'];
        if (c is! int || w is! int) return null;
        if (!_same(mac, _mac2(key, u, c, w))) return null;
        return (key: Uint8List.fromList(key), used: u, count: c, wall: w);
      }
      // the first form: the highest clock seen is both the count and the
      // wall clock's highest
      final h = j['h'];
      if (h is! int) return null;
      if (!_same(mac, _mac(key, u, h))) return null;
      return (key: Uint8List.fromList(key), used: u, count: h, wall: h);
    } on FormatException {
      return null;
    }
  }

  Future<void> _write(_State s) async {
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
          'v': 2,
          'u': s.used,
          'c': s.count,
          'w': s.wall,
          'm': base64Encode(_mac2(s.key, s.used, s.count, s.wall)),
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

  List<int> _mac2(List<int> key, int used, int count, int wall) => Hmac(
    sha256,
    key,
  ).convert(utf8.encode('$_label2|$used|$count|$wall')).bytes;

  bool _same(List<int> a, List<int> b) {
    if (a.length != b.length) return false;
    var d = 0;
    for (var i = 0; i < a.length; i++) {
      d |= a[i] ^ b[i];
    }
    return d == 0;
  }
}
