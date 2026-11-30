// SPDX-License-Identifier: GPL-3.0-or-later
// the 48 h test's autopilot: off without its file, never in a release, and
// its lines hold times, counts and test nicknames only
import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/soak_log.dart';

void main() {
  late Directory dir;
  setUp(() => dir = Directory.systemTemp.createTempSync('soak'));
  tearDown(() => dir.deleteSync(recursive: true));

  group('config', () {
    test('a full one', () {
      final c = soakConfigOf(
        '{"to":["soakB","soakR10","soakB"],"every_min":5,"jitter_s":30,'
        '"start":1764540000000,"sample_min":2}',
      )!;
      expect(c.to, ['soakB', 'soakR10']);
      expect(c.everyMin, 5);
      expect(c.jitterS, 30);
      expect(c.start, 1764540000000);
      expect(c.sampleMin, 2);
    });

    test('defaults', () {
      final c = soakConfigOf('{"to":["soakA"]}')!;
      expect(c.everyMin, 10);
      expect(c.jitterS, 90);
      expect(c.start, 0);
      expect(c.sampleMin, 10);
    });

    test('anything else is off', () {
      for (final raw in [
        '',
        'nope',
        '[]',
        '{}',
        '{"to":[]}',
        '{"to":"soakB"}',
        '{"to":[1]}',
        '{"to":[""]}',
        '{"to":["soakB"],"every_min":0}',
        '{"to":["soakB"],"every_min":"10"}',
        '{"to":["soakB"],"jitter_s":-1}',
        '{"to":["soakB"],"start":1.5}',
        '{"to":["soakB"],"sample_min":99999}',
      ]) {
        expect(soakConfigOf(raw), isNull, reason: raw);
      }
    });

    test('the next send is every_min plus up to jitter_s', () {
      final c = soakConfigOf('{"to":["a"],"every_min":10,"jitter_s":90}')!;
      final rnd = Random(1);
      for (var i = 0; i < 200; i++) {
        final d = c.nextSend(1000, rnd) - 1000;
        expect(d, inInclusiveRange(600000, 690000));
      }
      final flat = soakConfigOf('{"to":["a"],"jitter_s":0}')!;
      expect(flat.nextSend(0, rnd), 600000);
    });
  });

  group('the gate', () {
    test('no file: off', () async {
      expect(await soakConfigAt(dir.path, release: false), isNull);
    });

    test('a release build never reads the file', () async {
      File('${dir.path}/$kSoakConfig').writeAsStringSync('{"to":["soakB"]}');
      expect(await soakConfigAt(dir.path, release: true), isNull);
      expect(await soakConfigAt(dir.path, release: false), isNotNull);
    });

    test('a bad file is told and stays off', () async {
      File('${dir.path}/$kSoakConfig').writeAsStringSync('{"to":');
      var told = 0;
      expect(
        await soakConfigAt(dir.path, release: false, bad: () => told++),
        isNull,
      );
      expect(told, 1);
    });

    test('every way in stops in a release build', () {
      final s = File('lib/app/state_soak.dart').readAsStringSync();
      for (final fn in [
        'Future<bool> soakStart(',
        'Future<void> soakGot(',
        'Future<void> soakTick(',
      ]) {
        final at = s.indexOf(fn);
        expect(at, isNot(-1), reason: fn);
        final body = s.substring(at, s.indexOf('{', at) + 40);
        expect(body, contains('if (kReleaseMode) return'), reason: fn);
      }
      final bench = File('lib/app/state_bench.dart').readAsStringSync();
      // the one start, beside the bench's, and adb's through the receiver
      final main = File('lib/main.dart').readAsStringSync();
      expect(RegExp(r'soakStart\(\)').allMatches(main).length, 1);
      expect(bench, contains("if (call.method == 'soak') return soakStart();"));
      final arr = File('lib/app/state_arrivals.dart').readAsStringSync();
      final tick = arr.indexOf('soakTick(');
      expect(tick, isNot(-1));
      expect(arr.substring(tick - 60, tick), contains('if (!kReleaseMode)'));
      // soakGot only from benchGot, after its gate
      final got = bench.indexOf('void benchGot(');
      expect(
        bench.indexOf('kReleaseMode', got),
        lessThan(bench.indexOf('soakGot(', got)),
      );
      for (final f in Directory('lib').listSync(recursive: true)) {
        if (f is! File || !f.path.endsWith('.dart')) continue;
        if (f.path.endsWith('state_bench.dart') ||
            f.path.endsWith('state_soak.dart') ||
            f.path.endsWith('state_arrivals.dart') ||
            f.path.endsWith('soak_log.dart') ||
            f.path.endsWith('main.dart')) {
          continue;
        }
        expect(
          f.readAsStringSync(),
          isNot(matches(RegExp(r'\bsoak(Start|Got|Tick)\('))),
          reason: f.path,
        );
      }
    });
  });

  group('lines', () {
    Map<String, Object?> j(String l) => jsonDecode(l) as Map<String, Object?>;

    test('their shapes', () {
      expect(j(soakStartLine(at: 5, pid: 42)), {
        't': 'start',
        'at': 5,
        'pid': 42,
      });
      expect(j(soakSentLine(to: 'soakB', n: 3, wrote: 10, at: 12, ok: true)), {
        't': 'sent',
        'to': 'soakB',
        'n': 3,
        'wrote': 10,
        'at': 12,
        'ok': true,
      });
      expect(
        j(
          soakSentLine(
            to: 'soakX',
            n: 3,
            wrote: 0,
            at: 12,
            ok: false,
            noContact: true,
          ),
        )['no_contact'],
        true,
      );
      expect(j(soakGotLine(from: null, n: null, wrote: 1, at: 2)), {
        't': 'got',
        'from': null,
        'n': null,
        'wrote': 1,
        'at': 2,
      });
      expect(j(soakTickLine(to: 'soakR10', n: 7, kind: 'delivered', at: 9)), {
        't': 'tick',
        'to': 'soakR10',
        'n': 7,
        'kind': 'delivered',
        'at': 9,
      });
      expect(j(soakLinkLine(at: 1, relayWaiting: true, link: 'relayWait')), {
        't': 'link',
        'at': 1,
        'relay_waiting': true,
        'link': 'relayWait',
      });
      expect(j(soakBadConfigLine(at: 1)), {
        't': 'config',
        'ok': false,
        'at': 1,
      });
      expect(j(soakWokenLine(at: 1)), {'t': 'woken', 'at': 1});
    });

    test('a sample', () {
      final full = j(
        soakSampleLine(
          at: 1,
          mode: 'private',
          relayWaiting: false,
          torReady: true,
          link: 'ready',
          proc: const ProcSelf(
            rssKb: 200000,
            hwmKb: 250000,
            cpuTicks: 1234,
            threads: 80,
          ),
          streams: 12,
          go: {'heap_kb': 9000, 'goroutines': 300},
        ),
      );
      expect(full.keys.toSet(), {
        't',
        'at',
        'mode',
        'relay_waiting',
        'tor_ready',
        'link',
        'rss_kb',
        'hwm_kb',
        'cpu_ticks',
        'threads',
        'streams',
        'go',
      });
      final bare = j(
        soakSampleLine(
          at: 1,
          mode: 'fast',
          relayWaiting: false,
          torReady: false,
          link: 'relay',
        ),
      );
      expect(bare.keys.toSet(), {
        't',
        'at',
        'mode',
        'relay_waiting',
        'tor_ready',
        'link',
      });
    });

    test('a bench text gives its number, other words nothing', () {
      expect(benchNumberOf('bench 12'), 12);
      expect(benchNumberOf('bench 0'), 0);
      expect(benchNumberOf('bench 12 and more'), isNull);
      expect(benchNumberOf('hello'), isNull);
      expect(benchNumberOf(null), isNull);
      expect(benchNumberOf('bench 99999999999'), isNull);
    });

    test('only a test contact is named', () {
      final c = soakConfigOf('{"to":["B"]}')!;
      expect(soakNickOf('B', c), 'B');
      expect(soakNickOf('soakR10', c), 'soakR10');
      expect(soakNickOf('Anna', c), isNull);
      expect(soakNickOf('', c), isNull);
      expect(soakNickOf(null, c), isNull);
    });

    test('no line takes words or ids', () {
      final s = File('lib/app/state_soak.dart').readAsStringSync();
      // what goes into a line: times, counts, names checked by soakNickOf
      expect(s, isNot(contains('plaintext:')));
      expect(s, isNot(contains('uid:')));
      expect(s, isNot(contains('from: from')));
      expect(s, contains('soakNickOf(await _soakNick(db, from)'));
    });
  });

  group('the log', () {
    test('lines in order, one a line', () async {
      final log = SoakLog(dir.path);
      for (var i = 0; i < 50; i++) {
        unawaited(log.add('{"i":$i}'));
      }
      await log.add('{"i":50}');
      final lines = File(log.path).readAsLinesSync();
      expect(lines.length, 51);
      for (var i = 0; i <= 50; i++) {
        expect(lines[i], '{"i":$i}');
      }
    });

    test('past its cap it moves to .1 and starts again', () async {
      final log = SoakLog(dir.path, cap: 100);
      final line = 'x' * 39; // 40 bytes with its newline
      for (var i = 0; i < 7; i++) {
        await log.add(line);
      }
      expect(File('${log.path}.1').lengthSync(), 80);
      expect(File(log.path).lengthSync(), 40);
      // a new process picks the size up from the file
      final again = SoakLog(dir.path, cap: 100);
      await again.add(line);
      await again.add(line);
      expect(File(log.path).lengthSync(), 40);
      expect(File('${log.path}.1').lengthSync(), 80);
    });
  });

  group('the round number', () {
    test('kept across restarts', () async {
      expect(await SoakCount(dir.path).last(), 0);
      expect(await SoakCount(dir.path).take(), 1);
      expect(await SoakCount(dir.path).take(), 2);
      expect(await SoakCount(dir.path).last(), 2);
      expect(File('${dir.path}/$kSoakCount.tmp').existsSync(), isFalse);
    });

    test('a broken file starts at 1', () async {
      File('${dir.path}/$kSoakCount').writeAsStringSync('{"n":');
      expect(await SoakCount(dir.path).take(), 1);
    });
  });

  group('/proc', () {
    test('status and stat', () {
      const status =
          'Name:\tapp.kryfo.bridg\nUid:\t1010234\t1010234\t1010234\t1010234\n'
          'VmHWM:\t  310000 kB\nVmRSS:\t  250000 kB\nThreads:\t97\n';
      // a name with spaces and a paren: fields count from the last ')'
      const stat =
          '4242 (a b) c) S 1 2 3 4 5 6 7 8 9 10 1500 300 0 0 20 0 97 0 1 2 3';
      final p = procSelfOf(status, stat);
      expect(p.rssKb, 250000);
      expect(p.hwmKb, 310000);
      expect(p.cpuTicks, 1800);
      expect(p.threads, 97);
      expect(uidOf(status), 1010234);
      final none = procSelfOf('', '');
      expect(
        [none.rssKb, none.hwmKb, none.cpuTicks, none.threads],
        [null, null, null, null],
      );
    });

    test('tor streams: our loopback clients to our own listeners', () {
      const head =
          '  sl  local_address rem_address   st tx_queue rx_queue tr tm->when retrnsmt   uid  timeout inode\n';
      String row(String l, String r, String st, int uid) =>
          '   0: $l $r $st 00000000:00000000 00:00000000 00000000 $uid 0 1 1\n';
      final tcp =
          head +
          row('0100007F:2382', '00000000:0000', '0A', 10234) + // socks
          row('0100007F:9C40', '0100007F:2382', '01', 10234) + // client
          row('0100007F:9C41', '0100007F:2382', '01', 10234) + // client
          row('0100007F:2382', '0100007F:9C40', '01', 10234) + // its far end
          row('C0A80002:9C42', '5DB8D822:01BB', '01', 10234) + // a guard
          row('0100007F:9C43', '0100007F:2382', '01', 10999) + // another uid
          row('0100007F:9C44', '0100007F:1F90', '01', 10234); // not ours
      final tcp6 =
          head +
          row(
            '0000000000000000FFFF00000100007F:9C45',
            '0000000000000000FFFF00000100007F:2382',
            '01',
            10234,
          );
      expect(loopStreamsOf([tcp, tcp6], 10234), 3);
      expect(loopStreamsOf([head], 10234), isNull);
      expect(loopStreamsOf([], 10234), isNull);
    });
  });
}
