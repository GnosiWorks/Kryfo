// SPDX-License-Identifier: GPL-3.0-or-later
// the linked audit's lock findings (0.6.3 LINKED-AUDIT.md L1, L2, L3): two
// calls at once, a write or a read that fails, a clock that steps
import 'dart:convert';
import 'dart:io';

import 'package:crypto/crypto.dart' show Hmac, sha256;

import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/devices/linked_lock.dart';

const _hour = Duration.millisecondsPerHour;

void main() {
  late Directory dir;
  late Map<String, String> keys;
  var now = 1_780_000_000_000;

  LinkedLock lock() => LinkedLock(
    dir: () async => dir.path,
    readKey: (k) async => keys[k],
    writeKey: (k, v) async => keys[k] = v,
    clock: () => now++,
  );

  setUp(() {
    dir = Directory.systemTemp.createTempSync('linkaudit_lock');
    keys = {};
    now = 1_780_000_000_000;
  });
  tearDown(() => dir.deleteSync(recursive: true));

  // L1: the unlock fires linkedUsed twice (inFront and revealed), and the
  // start's _linkedCheck runs beside them: every one of them throws or
  // returns broken here, and each caller turns that into a wipe
  test('L1 two checks at once neither throw nor read as broken', () async {
    final l = lock();
    await l.start();
    final got = await Future.wait([
      for (var i = 0; i < 4; i++)
        l.check().then<Object?>((v) => v, onError: (Object e) => e),
    ]);
    expect(got, everyElement(isNull));
    expect(await l.check(), isNull);
  });

  test('L1 a check beside a use neither throws nor reads as broken', () async {
    final l = lock();
    await l.start();
    final got = await Future.wait([
      l.check().then<Object?>((v) => v, onError: (Object e) => e),
      l.used().then<Object?>((_) => null, onError: (Object e) => e),
      l.check().then<Object?>((v) => v, onError: (Object e) => e),
    ]);
    expect(got, everyElement(isNull));
    expect(await l.check(), isNull);
  });

  // L2: a write that fails (disk full, a file another program holds) is not
  // a lock state that does not read: nothing throws, nothing ends, and the
  // next check that can write does
  test('L2 a write that fails is no end', () async {
    final l = lock();
    await l.start();
    // the folder read only: every write fails, the read works
    Process.runSync('chmod', ['a-w', dir.path]);
    addTearDown(() => Process.runSync('chmod', ['u+w', dir.path]));
    now += _hour;
    expect(await l.check(), isNull);
    await l.used();
    expect(await l.check(), isNull);
    Process.runSync('chmod', ['u+w', dir.path]);
    now += _hour;
    expect(await l.check(), isNull);
    // written, and nothing a failed write left behind
    expect(dir.listSync().map((e) => e.uri.pathSegments.last).toList(), [
      kLinkedLockFile,
    ]);
  });

  test('L2 a read that throws is held, not an end', () async {
    var fail = false;
    final logged = <String>[];
    final l = LinkedLock(
      dir: () async => dir.path,
      readKey: (k) async {
        if (fail) throw const FileSystemException('locked keyring');
        return keys[k];
      },
      writeKey: (k, v) async => keys[k] = v,
      clock: () => now++,
      log: logged.add,
      retryGap: Duration.zero,
    );
    await l.start();
    fail = true;
    await expectLater(l.check(), throwsA(isA<LinkedLockUnread>()));
    expect(logged, hasLength(3));
    fail = false;
    expect(await l.check(), isNull);
  });

  // windows' store reads as empty, not as an error, while another program
  // holds its file: a key missing a moment beside the lock file ends nothing
  test('L2 a key that reads as none a moment is no end', () async {
    var misses = 0;
    final l = LinkedLock(
      dir: () async => dir.path,
      readKey: (k) async => misses-- > 0 ? null : keys[k],
      writeKey: (k, v) async => keys[k] = v,
      clock: () => now++,
      retryGap: Duration.zero,
    );
    await l.start();
    misses = 2;
    expect(await l.check(), isNull);
    // gone on every try: still an end
    misses = 3;
    expect(await l.check(), LinkedEnd.broken);
  });

  // L3: one start with the clock ahead (a dual boot reading local time as
  // utc, a bad rtc before the network time) and the network fix back ends
  // the device as "clock set back"
  test('L3 one start with the clock an hour ahead, then the fix', () async {
    final l = lock();
    await l.start();
    final t0 = now;
    now = t0 + 2 * _hour;
    expect(await l.check(), isNull);
    // ntp sets it right: an hour back
    now = t0 + _hour + 60_000;
    expect(await l.check(), isNull, reason: 'a corrected clock wiped it');
  });

  // a start with the clock behind (a dead cmos battery, the other system of
  // a dual boot wrote the rtc), then the fix forward: no end, and the count
  // takes only the time that really passed
  test('L3 a start with the clock behind, then the fix', () async {
    final t0 = now;
    await lock().start();
    now = t0 + 2 * _hour;
    final l = lock();
    // the next start, hours behind
    now = t0 - 5 * _hour;
    expect(await l.check(), isNull);
    now = t0 + 3 * _hour;
    expect(await l.check(), isNull);
    // a start years behind, then the fix
    final l2 = lock();
    now = DateTime.utc(2015).millisecondsSinceEpoch;
    expect(await l2.check(), isNull);
    now = t0 + 4 * _hour;
    expect(await l2.check(), isNull);
    // and 30 days later it still ends
    now = t0 + 31 * Duration.millisecondsPerDay;
    expect(await l2.check(), LinkedEnd.unused);
  });

  // the thief: offline, the clock set back at a restart to buy time. the
  // steady clock counts while it runs, so the 30 days still end
  test('L3 a clock set back at a start buys no time', () async {
    const day = Duration.millisecondsPerDay;
    var steady = 0;
    LinkedLock run() => LinkedLock(
      dir: () async => dir.path,
      readKey: (k) async => keys[k],
      writeKey: (k, v) async => keys[k] = v,
      clock: () => now,
      steady: () => steady,
    );
    final t0 = now;
    await run().start();
    now = t0 + 29 * day;
    expect(await run().check(), isNull);
    // a restart with the clock at day 1, then two days running
    final l = run();
    now = t0 + day;
    expect(await l.check(), isNull);
    now += 2 * day;
    steady += 2 * day;
    expect(await l.check(), LinkedEnd.unused);
  });

  // R10: a clock set back by days while it runs ends nothing either: the
  // steady clock counts on, so the 30 days still end on time
  test('L3 a clock set back by days while it runs ends nothing', () async {
    const day = Duration.millisecondsPerDay;
    var steady = 0;
    final l = LinkedLock(
      dir: () async => dir.path,
      readKey: (k) async => keys[k],
      writeKey: (k, v) async => keys[k] = v,
      clock: () => now,
      steady: () => steady,
    );
    await l.start();
    final t0 = now;
    now = t0 + 10 * day;
    steady += 10 * day;
    expect(await l.check(), isNull);
    now = t0 + 2 * day;
    expect(await l.check(), isNull);
    // a use counts, and 30 days of running after it end it
    await l.used();
    steady += 29 * day;
    now += 29 * day;
    expect(await l.check(), isNull);
    steady += 2 * day;
    now += 2 * day;
    expect(await l.check(), LinkedEnd.unused);
  });

  // R10: a start with the wall clock days ahead, fixed by the network a
  // minute later, ends nothing (it was "clock" past one day); 20 hours the
  // same
  for (final ahead in [20 * _hour, 2 * Duration.millisecondsPerDay]) {
    test('L3 a start ${ahead ~/ _hour} h ahead, then the fix', () async {
      var steady = 0;
      LinkedLock run() => LinkedLock(
        dir: () async => dir.path,
        readKey: (k) async => keys[k],
        writeKey: (k, v) async => keys[k] = v,
        clock: () => now,
        steady: () => steady,
      );
      await run().start();
      final l = run();
      now += ahead;
      expect(await l.check(), isNull);
      steady += 60 * 1000;
      now -= ahead - 60 * 1000;
      expect(await l.check(), isNull, reason: 'the fix wiped it');
    });
  }

  // a state the earlier version wrote still reads, under its own mac
  test('the first form of the state still reads', () async {
    final l = lock();
    await l.start();
    final f = File('${dir.path}/$kLinkedLockFile');
    final key = base64Decode(keys[kLinkedLockKey]!);
    final u = now, h = now + _hour;
    final m = Hmac(
      sha256,
      key,
    ).convert(utf8.encode('kryfo-linked-lock-v1|$u|$h'));
    f.writeAsStringSync(
      jsonEncode({'u': u, 'h': h, 'm': base64Encode(m.bytes)}),
    );
    now = h + _hour;
    expect(await lock().check(), isNull);
    expect((jsonDecode(f.readAsStringSync()) as Map)['v'], 2);
  });
}
