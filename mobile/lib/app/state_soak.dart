// SPDX-License-Identifier: GPL-3.0-or-later
// debug and profile builds only: the 48 h test's autopilot. with soak.json
// in the app's files folder it sends numbered bench texts to the test
// contacts on its own and writes soak-log.jsonl beside it (soak_log.dart).
// no file: nothing runs. a release build never looks. no wake lock: the
// timer runs while always-on keeps the process up, and a restart starts it
// again from the file

part of '../main.dart';

class _Soak {
  _Soak(this.dir, this.config) : log = SoakLog(dir), count = SoakCount(dir);
  final String dir;
  SoakConfig config;
  final SoakLog log;
  final SoakCount count;
  final rnd = Random();
  int nextSend = 0;
  int nextSample = 0;
  bool sending = false;
  bool? waiting;
  // receipts come again on resends: one tick a text in this process
  final ticked = <String>{};
  Timer? timer;
}

_Soak? _soak;
bool _soakOpening = false;

int _soakNow() => DateTime.now().millisecondsSinceEpoch;

/// at the start of the process, and when adb says its file is written.
/// whether it runs
Future<bool> soakStart() async {
  if (kReleaseMode) return false;
  final on = _soak;
  if (on != null) {
    await on.log.add(soakWokenLine(at: _soakNow()));
    return true;
  }
  if (_soakOpening) return false;
  _soakOpening = true;
  try {
    final dir = (await getApplicationSupportDirectory()).path;
    final c = await soakConfigAt(
      dir,
      release: kReleaseMode,
      bad: () => SoakLog(dir).add(soakBadConfigLine(at: _soakNow())),
    );
    if (c == null) return false;
    final s = _Soak(dir, c);
    _soak = s;
    final now = _soakNow();
    await s.log.add(soakStartLine(at: now, pid: pid));
    s.nextSample = now;
    s.nextSend = max(now, c.start) + s.rnd.nextInt(c.jitterS * 1000 + 1);
    // short beats against the wall clock: a timer stands still while the
    // cpu sleeps, so a due send or sample goes at the first beat after
    s.timer = Timer.periodic(const Duration(seconds: 30), (_) {
      unawaited(_soakBeat(s));
    });
    unawaited(_soakBeat(s));
    return true;
  } catch (_) {
    // the test's own trouble never reaches the app
    return false;
  } finally {
    _soakOpening = false;
  }
}

Future<void> _soakBeat(_Soak s) async {
  if (!identical(_soak, s)) return;
  final now = _soakNow();
  // read again each beat: a new list is taken, a file taken away stops it.
  // one caught halfway through a write keeps the one before
  var bad = false;
  final c = await soakConfigAt(
    s.dir,
    release: kReleaseMode,
    bad: () => bad = true,
  );
  if (c == null && !bad) {
    s.timer?.cancel();
    _soak = null;
    return;
  }
  if (c != null) s.config = c;
  final waiting = _soakWaiting();
  if (waiting != null && waiting.$1 != s.waiting) {
    s.waiting = waiting.$1;
    await s.log.add(
      soakLinkLine(at: now, relayWaiting: waiting.$1, link: waiting.$2),
    );
  }
  if (now >= s.nextSample) {
    s.nextSample = now + s.config.sampleMin * 60000;
    await _soakSample(s, now);
  }
  if (!s.sending && now >= s.nextSend && now >= s.config.start) {
    if (!appState._signalReady.isCompleted || appState.bootError != null) {
      return;
    }
    s.nextSend = s.config.nextSend(now, s.rnd);
    s.sending = true;
    unawaited(_soakRound(s));
  }
}

// the pill's relay wait (link_view.dart) once a relay has answered in this
// process, and the reading's name
(bool, String)? _soakWaiting() {
  try {
    final v = appState.linkView;
    final name = [
      v.kind.name,
      if (v.starting) 'starting',
      if (v.serversDown) 'servers',
    ].join('/');
    return (v.kind == LinkKind.relayWait && !v.starting, name);
  } catch (_) {
    return null;
  }
}

Future<void> _soakRound(_Soak s) async {
  try {
    final n = await s.count.take();
    for (final to in s.config.to) {
      var r = (ok: false, wrote: 0, found: true);
      try {
        r = await appState
            .benchSendOut(to, n)
            .timeout(const Duration(minutes: 3));
      } catch (_) {
        // not sent in time: the outbox carries it on, its tick says when
      }
      await s.log.add(
        soakSentLine(
          to: to,
          n: n,
          wrote: r.wrote,
          at: _soakNow(),
          ok: r.ok,
          noContact: !r.found,
        ),
      );
    }
  } catch (_) {
    // the round is lost, the next one comes
  } finally {
    s.sending = false;
  }
}

Future<void> _soakSample(_Soak s, int now) async {
  ProcSelf? proc;
  int? streams;
  try {
    final status = await File('/proc/self/status').readAsString();
    proc = procSelfOf(status, await File('/proc/self/stat').readAsString());
    final uid = uidOf(status);
    if (uid != null) streams = await _soakStreams(uid);
  } catch (_) {
    // counts left out
  }
  Map<String, Object?>? go;
  try {
    final m = engine.memStats();
    go = {
      if (m['heapAlloc'] is num) 'heap_kb': (m['heapAlloc'] as num) ~/ 1024,
      'goroutines': ?m['goroutines'],
      'inbox': ?m['inbox'],
      'subs': ?m['subs'],
    };
  } catch (_) {
    // the engine not loaded
  }
  var mode = '', ready = false;
  try {
    mode = appState.sendMode;
    ready = appState.torUsable;
  } catch (_) {
    // before the state is there
  }
  final w = _soakWaiting();
  await s.log.add(
    soakSampleLine(
      at: now,
      mode: mode,
      relayWaiting: w?.$1 ?? false,
      torReady: ready,
      link: w?.$2 ?? '',
      proc: proc,
      streams: streams,
      go: go,
    ),
  );
}

// null when android keeps /proc/net from apps
Future<int?> _soakStreams(int uid) async {
  final tables = <String>[];
  for (final f in ['/proc/net/tcp', '/proc/net/tcp6']) {
    try {
      tables.add(await File(f).readAsString());
    } catch (_) {
      // not readable here
    }
  }
  return loopStreamsOf(tables, uid);
}

/// a 1:1 text kept here (benchGot): its number when it is a bench text, the
/// sender's nickname when that is a test contact's
Future<void> soakGot(int wrote, String from, int? n, HaloDb db) async {
  if (kReleaseMode) return;
  final s = _soak;
  if (s == null) return;
  final at = _soakNow();
  await s.log.add(
    soakGotLine(
      from: soakNickOf(await _soakNick(db, from), s.config),
      n: n,
      wrote: wrote,
      at: at,
    ),
  );
}

/// a delivery receipt from [from] for [uid]: a tick line when it is for a
/// bench text of ours to a test contact
Future<void> soakTick(String uid, String from, HaloDb db) async {
  if (kReleaseMode) return;
  final s = _soak;
  if (s == null) return;
  final at = _soakNow();
  try {
    final d = await db.open();
    final r = await d.query(
      'messages',
      columns: ['plaintext'],
      where: 'msg_uid = ? AND direction = ? AND peer_id = ?',
      whereArgs: [uid, 'out', from],
      limit: 1,
    );
    if (r.isEmpty) return;
    final n = benchNumberOf(r.first['plaintext'] as String?);
    if (n == null) return;
    final nick = soakNickOf(await _soakNick(db, from), s.config);
    if (nick == null || !s.ticked.add('$nick $n')) return;
    await s.log.add(soakTickLine(to: nick, n: n, kind: 'delivered', at: at));
  } catch (_) {
    // no tick line then
  }
}

Future<String?> _soakNick(HaloDb db, String id) async {
  try {
    final r = await (await db.open()).query(
      'contacts',
      columns: ['nickname'],
      where: 'halo_id = ?',
      whereArgs: [id],
      limit: 1,
    );
    return r.isEmpty ? null : r.first['nickname'] as String?;
  } catch (_) {
    return null;
  }
}
