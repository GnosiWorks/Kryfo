// SPDX-License-Identifier: GPL-3.0-or-later
// debug and profile builds only: the 48 h test's autopilot parts that need
// no app. off unless soak.json is in the app's files folder; a release build
// never reads it. lines hold times, counts and the test contacts' nicknames,
// never words, keys or ids
import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:path/path.dart' as p;

const kSoakConfig = 'soak.json';
const kSoakLog = 'soak-log.jsonl';
const kSoakCount = 'soak-n.json';
const kSoakLogCap = 20 * 1024 * 1024;

class SoakConfig {
  const SoakConfig({
    required this.to,
    this.everyMin = 10,
    this.jitterS = 90,
    this.start = 0,
    this.sampleMin = 10,
  });

  final List<String> to;
  final int everyMin;
  final int jitterS;

  /// no send before this, ms since the epoch
  final int start;
  final int sampleMin;

  /// the next send after [now], jitter added
  int nextSend(int now, Random rnd) =>
      now + everyMin * 60000 + (jitterS > 0 ? rnd.nextInt(jitterS * 1000) : 0);
}

int? _intIn(Object? v, int lo, int hi) =>
    v is int && v >= lo && v <= hi ? v : null;

/// null for anything but a well formed config: off
SoakConfig? soakConfigOf(String raw) {
  Object? j;
  try {
    j = jsonDecode(raw);
  } catch (_) {
    return null;
  }
  if (j is! Map) return null;
  final m = j;
  final to = m['to'];
  if (to is! List || to.isEmpty || to.length > 16) return null;
  final names = <String>[];
  for (final t in to) {
    if (t is! String || t.isEmpty || t.length > 64) return null;
    if (!names.contains(t)) names.add(t);
  }
  int pick(String k, int def, int lo, int hi) {
    if (!m.containsKey(k)) return def;
    return _intIn(m[k], lo, hi) ?? -1;
  }

  final every = pick('every_min', 10, 1, 1440);
  final jitter = pick('jitter_s', 90, 0, 3600);
  final start = pick('start', 0, 0, 1 << 52);
  final sample = pick('sample_min', 10, 1, 1440);
  if (every < 0 || jitter < 0 || start < 0 || sample < 0) return null;
  return SoakConfig(
    to: names,
    everyMin: every,
    jitterS: jitter,
    start: start,
    sampleMin: sample,
  );
}

/// what the folder says: null when off. [release] is kReleaseMode at the
/// call: a release build never looks. [bad] is told a file that is there and
/// does not parse
Future<SoakConfig?> soakConfigAt(
  String dir, {
  required bool release,
  void Function()? bad,
}) async {
  if (release) return null;
  final f = File(p.join(dir, kSoakConfig));
  try {
    if (!await f.exists()) return null;
    final c = soakConfigOf(await f.readAsString());
    if (c == null) bad?.call();
    return c;
  } catch (_) {
    bad?.call();
    return null;
  }
}

// the line shapes. one json object a line

String soakStartLine({required int at, required int pid}) =>
    jsonEncode({'t': 'start', 'at': at, 'pid': pid});

/// adb woke a process whose autopilot already runs: it takes the file at
/// its next beat
String soakWokenLine({required int at}) => jsonEncode({'t': 'woken', 'at': at});

String soakBadConfigLine({required int at}) =>
    jsonEncode({'t': 'config', 'ok': false, 'at': at});

String soakSentLine({
  required String to,
  required int n,
  required int wrote,
  required int at,
  required bool ok,
  bool noContact = false,
}) => jsonEncode({
  't': 'sent',
  'to': to,
  'n': n,
  'wrote': wrote,
  'at': at,
  'ok': ok,
  if (noContact) 'no_contact': true,
});

String soakGotLine({
  required String? from,
  required int? n,
  required int wrote,
  required int at,
}) => jsonEncode({'t': 'got', 'from': from, 'n': n, 'wrote': wrote, 'at': at});

String soakTickLine({
  required String to,
  required int n,
  required String kind,
  required int at,
}) => jsonEncode({'t': 'tick', 'to': to, 'n': n, 'kind': kind, 'at': at});

String soakLinkLine({
  required int at,
  required bool relayWaiting,
  required String link,
}) => jsonEncode({
  't': 'link',
  'at': at,
  'relay_waiting': relayWaiting,
  'link': link,
});

String soakSampleLine({
  required int at,
  required String mode,
  required bool relayWaiting,
  required bool torReady,
  required String link,
  ProcSelf? proc,
  int? streams,
  Map<String, Object?>? go,
}) => jsonEncode({
  't': 'sample',
  'at': at,
  'mode': mode,
  'relay_waiting': relayWaiting,
  'tor_ready': torReady,
  'link': link,
  if (proc?.rssKb != null) 'rss_kb': proc!.rssKb,
  if (proc?.hwmKb != null) 'hwm_kb': proc!.hwmKb,
  if (proc?.cpuTicks != null) 'cpu_ticks': proc!.cpuTicks,
  if (proc?.threads != null) 'threads': proc!.threads,
  'streams': ?streams,
  if (go != null && go.isNotEmpty) 'go': go,
});

final _benchBody = RegExp(r'^bench (\d{1,9})$');

/// the number of a 'bench N' text, null for any other words
int? benchNumberOf(String? body) {
  if (body == null) return null;
  final m = _benchBody.firstMatch(body);
  return m == null ? null : int.parse(m.group(1)!);
}

/// a nickname only when it is a test contact's: one the config sends to or
/// one named soak*. anyone else stays null
String? soakNickOf(String? nick, SoakConfig c) {
  if (nick == null || nick.isEmpty) return null;
  return c.to.contains(nick) || nick.startsWith('soak') ? nick : null;
}

class ProcSelf {
  const ProcSelf({this.rssKb, this.hwmKb, this.cpuTicks, this.threads});
  final int? rssKb;
  final int? hwmKb;
  final int? cpuTicks;
  final int? threads;
}

int? _kbOf(String status, String key) {
  final m = RegExp(
    '^$key:\\s+(\\d+)\\s*kB',
    multiLine: true,
  ).firstMatch(status);
  return m == null ? null : int.parse(m.group(1)!);
}

/// VmRSS, VmHWM and Threads from /proc/self/status, utime+stime from
/// /proc/self/stat: the fields after the name's closing paren
ProcSelf procSelfOf(String status, String stat) {
  int? cpu;
  final close = stat.lastIndexOf(')');
  if (close >= 0) {
    final f = stat.substring(close + 1).trim().split(RegExp(r'\s+'));
    // f[0] is field 3 (state): utime is field 14, stime 15
    if (f.length > 12) {
      final u = int.tryParse(f[11]);
      final s = int.tryParse(f[12]);
      if (u != null && s != null) cpu = u + s;
    }
  }
  final th = RegExp(r'^Threads:\s+(\d+)', multiLine: true).firstMatch(status);
  return ProcSelf(
    rssKb: _kbOf(status, 'VmRSS'),
    hwmKb: _kbOf(status, 'VmHWM'),
    cpuTicks: cpu,
    threads: th == null ? null : int.parse(th.group(1)!),
  );
}

/// the real uid from /proc/self/status
int? uidOf(String status) {
  final m = RegExp(r'^Uid:\s+(\d+)', multiLine: true).firstMatch(status);
  return m == null ? null : int.parse(m.group(1)!);
}

bool _loopback(String hex) =>
    hex.startsWith('0100007F') ||
    hex == '00000000000000000000000001000000' ||
    hex.startsWith('0000000000000000FFFF00000100007F');

/// tor streams: [uid]'s established loopback links whose far end is a port
/// [uid] listens on, the client side only. the files' text, tcp and tcp6.
/// null when no row is [uid]'s: android keeps /proc/net from apps
int? loopStreamsOf(List<String> tables, int uid) {
  final listen = <String>{};
  final far = <String>[];
  var ours = false;
  for (final t in tables) {
    for (final line in const LineSplitter().convert(t).skip(1)) {
      final c = line.trim().split(RegExp(r'\s+'));
      if (c.length < 8 || c[7] != '$uid') continue;
      ours = true;
      final l = c[1].split(':');
      final r = c[2].split(':');
      if (l.length != 2 || r.length != 2) continue;
      if (c[3] == '0A') {
        listen.add(l[1]);
      } else if (c[3] == '01' && _loopback(r[0])) {
        far.add(r[1]);
      }
    }
  }
  return ours ? far.where(listen.contains).length : null;
}

/// the round number, kept across restarts. the next one is taken and
/// written before its texts go, so a stop halfway never reuses it
class SoakCount {
  SoakCount(this.dir);
  final String dir;

  File get _f => File(p.join(dir, kSoakCount));

  Future<int> last() async {
    try {
      final j = jsonDecode(await _f.readAsString());
      final n = j is Map ? j['n'] : null;
      return n is int && n >= 0 ? n : 0;
    } catch (_) {
      return 0;
    }
  }

  Future<int> take() async {
    final n = await last() + 1;
    final tmp = File('${_f.path}.tmp');
    await tmp.writeAsString(jsonEncode({'n': n}), flush: true);
    await tmp.rename(_f.path);
    return n;
  }
}

/// soak-log.jsonl, appended one line at a time in order. past [cap] bytes
/// it moves to .1 (the one before goes) and a new one starts
class SoakLog {
  SoakLog(this.dir, {this.cap = kSoakLogCap});
  final String dir;
  final int cap;
  Future<void> _q = Future.value();
  int? _size;

  String get path => p.join(dir, kSoakLog);

  Future<void> add(String line) => _q = _q.then((_) => _write(line));

  Future<void> _write(String line) async {
    try {
      final f = File(path);
      _size ??= await f.exists() ? await f.length() : 0;
      final bytes = utf8.encode('$line\n');
      if (_size! > 0 && _size! + bytes.length > cap) {
        await f.rename('$path.1');
        _size = 0;
      }
      await File(path).writeAsBytes(bytes, mode: FileMode.append, flush: true);
      _size = _size! + bytes.length;
    } catch (_) {
      // a full disk or a folder gone: the line is lost, the next one tries
      _size = null;
    }
  }
}
