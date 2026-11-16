// SPDX-License-Identifier: GPL-3.0-or-later
// the linked audit's lock findings (0.6.3 LINKED-AUDIT.md L1, L2, L3): two
// calls at once, a write or a read that fails, a clock that steps
import 'dart:io';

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
}
