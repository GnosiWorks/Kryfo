// SPDX-License-Identifier: GPL-3.0-or-later
// a person setting their pins never meets "too many tries": the one set each
// flow makes no longer adds up across flows, and a hold ends on a computer
// too, where the clock once stood at zero and held the pad for good. wrong
// pins still hold the pad as before, on the lock screen and on the check.
import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart' hide LockState;
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/desktop/desktop_clock.dart';
import 'package:kryfo/desktop/desktop_platform.dart';
import 'package:kryfo/l10n/l10n.dart';
import 'package:kryfo/lock_state.dart';
import 'package:kryfo/screens/pin_flow_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'pin_flow_fakes.dart';

// a phone: uptime and a boot count
class PhoneClock implements LockClock {
  int up = 1000000;
  @override
  Future<int> uptimeMs() async => up;
  @override
  Future<int> bootCount() async => 7;
  void pass(int ms) => up += ms;
}

// a computer: the desktop channel's answers, the system's uptime set here
class DesktopClock implements LockClock {
  DesktopClock(this.dir);
  final Directory dir;
  int? sys = 3600000;
  late final host = DesktopHost(dataDir: dir.path, systemUptime: () => sys);

  @override
  Future<int> uptimeMs() async => host.uptimeMs();
  @override
  Future<int> bootCount() async => host.bootCount();
  void pass(int ms) => sys = sys! + ms;
}

// windows up to 0.6.2: no /proc/uptime, so zero, and no boot count
class StuckClock implements LockClock {
  @override
  Future<int> uptimeMs() async => 0;
  @override
  Future<int> bootCount() async => -1;
}

Map<String, dynamic> counters(Lock l) =>
    jsonDecode(l.store.m['halo.lock.state']!) as Map<String, dynamic>;

void main() {
  late Directory tmp;
  setUp(() {
    decoyReady = true;
    SharedPreferences.setMockInitialValues({});
    tmp = Directory.systemTemp.createTempSync('pinlock');
  });
  tearDown(() => tmp.deleteSync(recursive: true));

  final clocks = <String, LockClock Function()>{
    'phone': PhoneClock.new,
    'desktop': () => DesktopClock(tmp),
  };

  // every pin flow, each as the screens run it: the pin there is, then the
  // new one. the app pin is [app] going in, and comes back changed
  Future<String> everyFlow(LockState s, String app, int round) async {
    final n = '${round % 10}';
    Future<void> check([String? pin, bool vault = false]) async => expect(
      await s.confirmPin(pin ?? app, changesVault: vault),
      PinResult.normal,
    );
    await check();
    expect(await s.setupPanicPin('9${n}9$n'), isTrue, reason: 'wipe');
    await check();
    expect(await s.setupDecoyPin('5${n}5$n'), isTrue, reason: 'decoy');
    await check();
    expect(
      await s.setupVaultPin('24681$n', vaultKey),
      isTrue,
      reason: 'hidden chats',
    );
    s.inVault = true;
    await check('24681$n', true);
    expect(
      await s.rewrapVaultPin('24681$n', '13579$n'),
      isTrue,
      reason: 'hidden chats change',
    );
    s.inVault = false;
    await check();
    final next = app == '1234' ? '4321' : '1234';
    expect(await s.setupPin(next), isTrue, reason: 'app pin change');
    expect(s.throttleLeft, Duration.zero);
    return next;
  }

  for (final MapEntry(key: where, value: clock) in clocks.entries) {
    group(where, () {
      test('first setup, then every flow three times in a row', () async {
        final l = await makeLock(null, clock: clock());
        expect(await l.state.setupPin(appPin), isTrue);
        var app = appPin;
        for (var round = 0; round < 3; round++) {
          app = await everyFlow(l.state, app, round);
        }
        expect(counters(l)['r'], lessThanOrEqualTo(1));
      });

      test('a pin in use, then another, as the flow retries', () async {
        final l = await makeLock({
          PinSlot.app: (appPin, PinKind.everyday),
          PinSlot.decoy: (decoyPin, PinKind.decoy),
        }, clock: clock());
        for (var i = 0; i < 6; i++) {
          expect(await l.state.confirmPin(appPin), PinResult.normal);
          // the decoy's pin: in use, says only pick a different one
          expect(await l.state.setupPanicPin(decoyPin), isFalse);
          expect(pinNotTakenLine(l.state), isNot(contains('tries')));
          expect(await l.state.setupPanicPin('77$i$i'), isTrue);
        }
        expect(l.state.throttleLeft, Duration.zero);
      });

      test('wrong pins on the lock screen earlier, then the flows', () async {
        final l = await makeLock(appOnly, clock: clock());
        l.state.lock();
        for (var i = 0; i < 4; i++) {
          expect(await l.state.verifyPin('0000'), PinResult.invalid);
        }
        expect(await l.state.verifyPin(appPin), PinResult.normal);
        final app = await everyFlow(l.state, appPin, 1);
        // a slip on the check, then the right pin
        for (var i = 0; i < 3; i++) {
          expect(await l.state.confirmPin('0000'), PinResult.invalid);
        }
        await everyFlow(l.state, app, 2);
      });

      test('after a restart the flows go on as before', () async {
        final c = clock();
        final l = await makeLock(appOnly, clock: c);
        await everyFlow(l.state, appPin, 1);
        final again = await makeLock(null, clock: c, stored: Map.of(l.store.m));
        expect(again.state.lockOn, isTrue);
        await everyFlow(again.state, '4321', 2);
      });

      test('five wrong pins hold the pad, through a restart, and the hold '
          'ends', () async {
        final c = clock();
        final l = await makeLock(appOnly, clock: c);
        l.state.lock();
        for (var i = 0; i < 5; i++) {
          await l.state.verifyPin('0000');
        }
        expect(await l.state.verifyPin(appPin), PinResult.throttled);
        expect(await l.state.confirmPin(appPin), PinResult.throttled);
        expect(await l.state.setupPanicPin('7777'), isFalse);
        expect(pinNotTakenLine(l.state), contains('30'));
        final again = await makeLock(null, clock: c, stored: Map.of(l.store.m));
        expect(await again.state.verifyPin(appPin), PinResult.throttled);
        (c as dynamic).pass(29000);
        expect(await again.state.verifyPin(appPin), PinResult.throttled);
        (c as dynamic).pass(2000);
        expect(await again.state.verifyPin(appPin), PinResult.normal);
      });

      test('wrong pins on the check hold the pad as on the lock screen, the '
          'wipe pin still wipes', () async {
        final l = await makeLock({
          PinSlot.app: (appPin, PinKind.everyday),
          PinSlot.wipe: (wipePin, PinKind.wipe),
        }, clock: clock());
        for (var i = 0; i < 5; i++) {
          expect(await l.state.confirmPin('0000'), PinResult.invalid);
        }
        // the right pin no longer clears a held pad
        expect(await l.state.confirmPin(appPin), PinResult.throttled);
        expect(l.state.throttleLeft, greaterThan(Duration.zero));
        expect(await l.state.confirmPin(wipePin), PinResult.panic);
      });

      test('sets with no check between them still count, five hold', () async {
        final l = await makeLock(appOnly, clock: clock());
        expect(await l.state.confirmPin(appPin), PinResult.normal);
        for (var i = 0; i < 5; i++) {
          expect(await l.state.setupPanicPin('70$i$i'), isTrue);
        }
        expect(counters(l)['r'], 5);
        expect(await l.state.setupPanicPin('7999'), isFalse);
        expect(pinNotTakenLine(l.state), contains('tries'));
      });

      test(
        'the decoy\'s hidden chats pin on the check keeps the budget',
        () async {
          final l = await makeLock({
            PinSlot.app: (appPin, PinKind.everyday),
            PinSlot.decoy: (decoyPin, PinKind.decoy),
            PinSlot.decoyVault: (decoyVaultPin, PinKind.vault),
          }, clock: clock());
          l.state.lock();
          for (var i = 0; i < 3; i++) {
            await l.state.verifyPin('0000');
          }
          expect(await l.state.verifyPin(decoyVaultPin), PinResult.decoy);
          l.state.inDecoy = true;
          l.state.inVault = true;
          expect(await l.state.setupPanicPin('7777'), isTrue);
          expect(
            await l.state.confirmPin(decoyVaultPin, changesVault: true),
            PinResult.normal,
          );
          final c = counters(l);
          expect(c['r'], 0);
          expect(c['b'], 4);
          expect(c['q'], isTrue);
          // the everyday pin is a miss there, as on the lock screen
          expect(await l.state.confirmPin(appPin), PinResult.invalid);
          expect(counters(l)['b'], 5);
        },
      );

      test('the decoy pin on the check keeps the budget', () async {
        final l = await makeLock({
          PinSlot.app: (appPin, PinKind.everyday),
          PinSlot.decoy: (decoyPin, PinKind.decoy),
        }, clock: clock());
        l.state.lock();
        for (var i = 0; i < 3; i++) {
          await l.state.verifyPin('0000');
        }
        expect(await l.state.verifyPin(decoyPin), PinResult.decoy);
        l.state.inDecoy = true;
        expect(await l.state.setupPanicPin('7777'), isTrue);
        expect(await l.state.confirmPin(decoyPin), PinResult.normal);
        final c = counters(l);
        expect(c['r'], 0);
        expect(c['b'], 4);
        expect(c['q'], isTrue);
      });
    });
  }

  group('windows', () {
    // what 0.6.0 to 0.6.2 left stored: one 30 s hold measured from zero
    const stuck = '{"r":5,"b":5,"hs":0,"hl":30000,"hb":-1,"q":false}';

    test('a clock at zero held the pad for good', () async {
      final l = await makeLock(
        appOnly,
        clock: StuckClock(),
        stored: {'halo.lock.state': stuck},
      );
      for (var i = 0; i < 3; i++) {
        expect(await l.state.verifyPin(appPin), PinResult.throttled);
      }
    });

    test('the update lets that hold end', () async {
      final l = await makeLock(
        appOnly,
        clock: DesktopClock(tmp),
        stored: {'halo.lock.state': stuck},
      );
      expect(await l.state.verifyPin(appPin), PinResult.normal);
      expect(l.state.throttleLeft, Duration.zero);
    });

    test('a long hold stored that way ends once the computer has been up '
        'that long', () async {
      final c = DesktopClock(tmp)..sys = 3600000;
      final l = await makeLock(
        appOnly,
        clock: c,
        stored: {
          'halo.lock.state':
              '{"r":40,"b":40,"hs":0,"hl":7200000,"hb":-1,"q":false}',
        },
      );
      expect(await l.state.verifyPin(appPin), PinResult.throttled);
      c.pass(3600001);
      expect(await l.state.verifyPin(appPin), PinResult.normal);
    });

    // a computer has no boot count: a clock behind where the hold began
    // means a restart, and the whole hold starts again from there
    Future<Lock> heldAt(DesktopClock c) async {
      final l = await makeLock(appOnly, clock: c);
      l.state.lock();
      for (var i = 0; i < 5; i++) {
        await l.state.verifyPin('0000');
      }
      expect(await l.state.verifyPin(appPin), PinResult.throttled);
      return l;
    }

    test('a restart during a hold starts it again, and it ends', () async {
      final c = DesktopClock(tmp)..sys = 10 * 86400000;
      final l = await heldAt(c);
      c.sys = 3600000;
      final again = await makeLock(null, clock: c, stored: Map.of(l.store.m));
      expect(await again.state.confirmPin(appPin), PinResult.throttled);
      // the hold started again is written down at once
      expect(counters(again)['hs'], 3600000);
      c.pass(29000);
      expect(await again.state.verifyPin(appPin), PinResult.throttled);
      c.pass(2000);
      expect(await again.state.verifyPin(appPin), PinResult.normal);
    });

    test(
      'a hold that ran out before a restart lasts one hold more at most',
      () async {
        final c = DesktopClock(tmp)..sys = 10 * 86400000;
        final l = await heldAt(c);
        c.pass(60000);
        c.sys = 3600000;
        final again = await makeLock(null, clock: c, stored: Map.of(l.store.m));
        c.pass(31000);
        expect(await again.state.verifyPin(appPin), PinResult.throttled);
        c.pass(31000);
        expect(await again.state.verifyPin(appPin), PinResult.normal);
      },
    );

    test(
      'a hold timed on the process clock starts again on the system\'s',
      () async {
        final c = DesktopClock(tmp)..sys = null;
        final l = await heldAt(c);
        expect(counters(l)['hb'], -2);
        c.sys = 3600000;
        expect(await l.state.verifyPin(appPin), PinResult.throttled);
        c.pass(29000);
        expect(await l.state.verifyPin(appPin), PinResult.throttled);
        c.pass(2000);
        expect(await l.state.verifyPin(appPin), PinResult.normal);
      },
    );

    test(
      'a computer whose uptime is unknown counts the process time',
      () async {
        final host = DesktopHost(dataDir: tmp.path, systemUptime: () => null);
        final a = host.uptimeMs();
        await Future<void>.delayed(const Duration(milliseconds: 20));
        expect(host.uptimeMs(), greaterThan(a));
        final zero = DesktopHost(dataDir: tmp.path, systemUptime: () => 0);
        await Future<void>.delayed(const Duration(milliseconds: 5));
        expect(zero.uptimeMs(), greaterThan(0));
        final real = DesktopHost(dataDir: tmp.path, systemUptime: () => 123456);
        expect(real.uptimeMs(), 123456);
      },
    );

    test('one check reads one clock: the label follows the uptime read '
        'before it', () {
      // the system answers the uptime read and not the label's, then the
      // other way round
      final says = [false, true, true, false];
      var i = 0;
      final host = DesktopHost(
        dataDir: tmp.path,
        systemUptime: () => says[i++ % says.length] ? 123456 : null,
      );
      host.uptimeMs();
      expect(host.bootCount(), -2);
      host.uptimeMs();
      expect(host.bootCount(), -1);
    });

    test('this system says its uptime', () {
      expect(systemUptimeMs(), greaterThan(0));
    });
  });

  // the screens: a wipe pin set six times running, the first with a
  // confirm that did not match, never shows a hold
  testWidgets('the wipe flow six times running', (t) async {
    phone(t);
    final l = await makeLock(appOnly);
    final host = FakeHost(lock: l.state);
    for (var i = 0; i < 6; i++) {
      await t.pumpWidget(
        app(PinFlowScreen(flow: PinFlow.wipe, lock: l.state, host: host)),
      );
      await t.pumpAndSettle();
      await press(t, find.text(l10n.commonContinue));
      await t.pumpAndSettle();
      await typePin(t, appPin);
      await enter(t);
      await t.pumpAndSettle();
      final pin = '80$i$i';
      await typePin(t, pin);
      await enter(t);
      await t.pumpAndSettle();
      if (i == 0) {
        await typePin(t, '8888');
        await enter(t);
        await t.pumpAndSettle();
        await typePin(t, pin);
        await enter(t);
        await t.pumpAndSettle();
      }
      await typePin(t, pin);
      await enter(t);
      await t.pumpAndSettle();
      expect(find.textContaining('tries'), findsNothing, reason: 'run $i');
      expect(l.entries['${PinSlot.wipe}']['p'], pin, reason: 'run $i');
      await t.pumpWidget(const SizedBox());
    }
    expect(l.state.throttleLeft, Duration.zero);
  });
}
