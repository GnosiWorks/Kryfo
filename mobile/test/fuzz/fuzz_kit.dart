// SPDX-License-Identifier: GPL-3.0-or-later
// the fuzz tests' clock and dice. KRYFO_FUZZ_SECS=600 runs each for that
// long; without it a few hundred rounds go with the suite. each round's
// dice come from its number alone: KRYFO_FUZZ_ONE=<n> plays it again
import 'dart:convert';
import 'dart:io';
import 'dart:math' as math;
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';

final int? fuzzSecs = int.tryParse(
  Platform.environment['KRYFO_FUZZ_SECS'] ?? '',
);
final int? _one = int.tryParse(Platform.environment['KRYFO_FUZZ_ONE'] ?? '');

/// long enough for a timed run, with room for the slowest round
Timeout get fuzzTimeout =>
    Timeout(Duration(seconds: (fuzzSecs ?? 60) + 300));

/// plays rounds until the time or [rounds] runs out; a round that fails
/// says its number
int fuzzRounds(String what, int rounds, void Function(math.Random r) round) {
  if (_one != null) {
    round(math.Random(_one));
    return 1;
  }
  final until = fuzzSecs == null
      ? null
      : DateTime.now().add(Duration(seconds: fuzzSecs!));
  var n = 0;
  for (;;) {
    if (until == null ? n >= rounds : DateTime.now().isAfter(until)) break;
    final w = Stopwatch()..start();
    try {
      round(math.Random(n));
    } catch (e) {
      fail('$what round $n (KRYFO_FUZZ_ONE=$n): $e');
    }
    if (w.elapsedMilliseconds > 5000) {
      fail('$what round $n took ${w.elapsedMilliseconds} ms');
    }
    n++;
  }
  // ignore: avoid_print
  if (fuzzSecs != null) print('$what: $n rounds');
  return n;
}

/// the same for a round that waits on something
Future<int> fuzzRoundsAsync(
  String what,
  int rounds,
  Future<void> Function(math.Random r) round,
) async {
  if (_one != null) {
    await round(math.Random(_one));
    return 1;
  }
  final until = fuzzSecs == null
      ? null
      : DateTime.now().add(Duration(seconds: fuzzSecs!));
  var n = 0;
  for (;;) {
    if (until == null ? n >= rounds : DateTime.now().isAfter(until)) break;
    final w = Stopwatch()..start();
    try {
      await round(math.Random(n));
    } catch (e) {
      fail('$what round $n (KRYFO_FUZZ_ONE=$n): $e');
    }
    if (w.elapsedMilliseconds > 5000) {
      fail('$what round $n took ${w.elapsedMilliseconds} ms');
    }
    n++;
  }
  // ignore: avoid_print
  if (fuzzSecs != null) print('$what: $n rounds');
  return n;
}

/// damage where a file's sizes and markers are: the head, the tail, a
/// size set to 0 or 0xffffffff, a run cut out or doubled
Uint8List hurtBytes(Uint8List src, math.Random r) {
  var m = Uint8List.fromList(src);
  if (m.isEmpty) return Uint8List.fromList([r.nextInt(256)]);
  for (var k = 0; k < 1 + r.nextInt(6); k++) {
    if (m.isEmpty) break;
    int at() {
      final w = r.nextInt(4);
      if (w == 0) return r.nextInt(math.min(m.length, 4096));
      if (w == 1) return m.length - 1 - r.nextInt(math.min(m.length, 1024));
      return r.nextInt(m.length);
    }

    final i = at();
    switch (r.nextInt(8)) {
      case 0 when i + 4 <= m.length:
        m.fillRange(i, i + 4, r.nextBool() ? 0xff : 0);
      case 1:
        m = Uint8List.sublistView(m, 0, i);
      case 2:
        final n = math.min(r.nextInt(64) + 1, m.length - i);
        final b = BytesBuilder()
          ..add(Uint8List.sublistView(m, 0, i + n))
          ..add(Uint8List.sublistView(m, i));
        m = b.toBytes();
      case 3:
        final n = math.min(r.nextInt(64) + 1, m.length - i);
        final b = BytesBuilder()
          ..add(Uint8List.sublistView(m, 0, i))
          ..add(Uint8List.sublistView(m, i + n));
        m = b.toBytes();
      default:
        m[i] = r.nextInt(256);
    }
  }
  return m;
}

final _words = [
  '', ' ', 'a', '0', '-1', 'null', 'true', String.fromCharCode(0x202e),
  '\u0000', '😀', 'kryfo://', 'https://', 'x' * 300, '{', '"', r'\', '%',
  '%00', '&', '=', '?', '#',
];

/// a json value of any shape, now and then far too big or too deep
Object? anyJson(math.Random r, [int depth = 0]) {
  switch (r.nextInt(depth > 4 ? 6 : 9)) {
    case 0:
      return null;
    case 1:
      return r.nextBool();
    case 2:
      return [0, 1, -1, 1 << 31, -(1 << 53), 1 << 62, r.nextInt(1000)][r
          .nextInt(7)];
    case 3:
      return [0.5, -0.0, 1e308, -1e308, double.minPositive][r.nextInt(5)];
    case 4:
      return _words[r.nextInt(_words.length)];
    case 5:
      return anyString(r);
    case 6:
    case 7:
      return [
        for (var i = 0; i < r.nextInt(r.nextInt(20) == 0 ? 3000 : 5); i++)
          anyJson(r, depth + 1),
      ];
    default:
      return {
        for (var i = 0; i < r.nextInt(6); i++)
          (r.nextBool() ? anyKey(r) : anyString(r)): anyJson(r, depth + 1),
      };
  }
}

const _keys = [
  'm', 'u', 'h', 'e', 'o', 'x', 'g', 'gc', 'r', 'pn', 'ed', 'in', 'vt', 'pc',
  'pv', 'i', 'f', 'fn', 'ci', 'ct', 'rs', 'rp', 'pl', 'st', 'al', 'fs', 'zg',
  'dr', 'nd', 'b', 'q', 'w', 'pg', 'as', 'ph', 'cp', 'k', 'v', 'n', 't', 'c',
  's', 'id', 'a', 'mu', 'cl', 'sz', 'tok', 'files', 'name',
];

String anyKey(math.Random r) => _keys[r.nextInt(_keys.length)];

String anyString(math.Random r) {
  final n = r.nextInt(r.nextInt(10) == 0 ? 2000 : 24);
  final b = StringBuffer();
  for (var i = 0; i < n; i++) {
    switch (r.nextInt(6)) {
      case 0:
        b.writeCharCode(r.nextInt(0x20));
      case 1:
        b.writeCharCode(0x200b + r.nextInt(0x70));
      case 2:
        b.write('😀');
      case 3:
        b.writeCharCode(0xd800 + r.nextInt(0x800));
      default:
        b.writeCharCode(0x20 + r.nextInt(0x5f));
    }
  }
  return b.toString();
}

/// a string near [s]: characters changed, cut, doubled or spliced
String hurtString(String s, math.Random r) {
  var out = s;
  for (var k = 0; k < 1 + r.nextInt(3); k++) {
    final i = out.isEmpty ? 0 : r.nextInt(out.length + 1);
    switch (r.nextInt(5)) {
      case 0:
        out = out.substring(0, i);
      case 1:
        out = out.substring(0, i) + anyString(r) + out.substring(i);
      case 2 when i < out.length:
        out = out.substring(0, i) + out.substring(i + 1);
      case 3:
        out = out.substring(0, i) + out.substring(math.max(0, i - 8), i) +
            out.substring(i);
      default:
        out = out.substring(0, i) +
            jsonEncode(anyJson(r)) +
            out.substring(math.min(out.length, i + r.nextInt(8)));
    }
  }
  return out;
}
