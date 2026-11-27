// SPDX-License-Identifier: GPL-3.0-or-later
// light cover traffic: when the app lets the engine send it (cover_traffic,
// state_delivery). the engine's side is engine/cover_test.go

import 'dart:async';
import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/cover_traffic.dart';
import 'package:kryfo/delivery_mode.dart';
import 'package:kryfo/desktop/desktop_mode.dart';
import 'package:kryfo/google_push.dart' show kGoogleOnKey;
import 'package:kryfo/helper_delivery.dart';
import 'package:kryfo/main.dart'
    show
        AppState,
        AppStateDelivery,
        AppStateRoute,
        AppStateContacts,
        HaloDb,
        coverToldResetForTest,
        engineCoverBlocked,
        engineCoverGates,
        engineCoverHeld,
        engineCoverOldKnocks,
        engineCoverSet,
        useDatabasesForTest,
        useEngineForTest,
        HaloEngine;
import 'package:kryfo/session.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _Engine implements HaloEngine {
  @override
  void networkDetail(String json) {}
  @override
  void appFront(bool on) {}
  @override
  String nostrKick() => 'ok';
  @override
  dynamic noSuchMethod(Invocation i) => super.noSuchMethod(i);
}

// the everyday side's contacts: who is blocked, and the key each is heard on
class _Db extends HaloDb {
  final Set<String> blocked = {};
  final Map<String, String> xpub = {};
  // the next read waits for this, as a slow database does
  Future<void>? slow;
  // done once the slow read has begun
  final reading = Completer<void>();
  @override
  Future<Set<String>> blockedIds() async {
    final now = {...blocked};
    final w = slow;
    slow = null;
    if (w != null) {
      reading.complete();
      await w;
    }
    return now;
  }

  @override
  Future<Map<String, Object?>?> getContact(String haloId) async =>
      xpub[haloId] == null ? null : {'halo_id': haloId, 'xpub': xpub[haloId]};
  // runs first in the next setBlocked, before the row changes
  Future<void> Function()? beforeBlock;
  @override
  Future<void> setBlocked(String haloId, bool on) async {
    final f = beforeBlock;
    beforeBlock = null;
    if (f != null) await f();
    on ? blocked.add(haloId) : blocked.remove(haloId);
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('on only in always-on, with the switch on and data saver off', () {
    const a = DeliveryMode.always, c = DeliveryMode.checkins;
    const h = DeliveryMode.helper, g = DeliveryMode.google;
    // mode, linked, forgets left, switch, data saver: wanted
    final rows = <(DeliveryMode, bool, bool, bool, bool, bool)>[
      (a, false, false, true, false, true),
      (a, true, false, true, false, false),
      (a, false, true, true, false, false),
      (a, false, false, false, false, false),
      (a, false, false, true, true, false),
      (c, false, false, true, false, false),
      (h, false, false, true, false, false),
      (g, false, false, true, false, false),
    ];
    for (final (m, linked, left, sw, saver, want) in rows) {
      expect(
        coverWanted(
          mode: m,
          linked: linked,
          forgetsLeft: left,
          switchOn: sw,
          dataSaver: saver,
        ),
        want,
        reason: '$m linked $linked forgets $left switch $sw saver $saver',
      );
    }
  });

  test('the switch is on until turned off, and stays as set', () async {
    SharedPreferences.setMockInitialValues({});
    expect(await loadCoverOn(), isTrue);
    await saveCoverOn(false);
    expect(await loadCoverOn(), isFalse);
  });

  group('in the app', () {
    late List<String> calls;
    // what the engine heard of the app's own gates
    late List<bool> gates;
    late _Db db;
    setUp(() {
      SharedPreferences.setMockInitialValues({});
      FlutterSecureStorage.setMockInitialValues({});
      useEngineForTest(_Engine());
      db = _Db();
      useDatabasesForTest(db, Session(db));
      coverToldResetForTest();
      calls = [];
      engineCoverSet = (on) => calls.add('set $on');
      engineCoverBlocked = (j) => calls.add('blocked $j');
      engineCoverHeld = () => '';
      engineCoverOldKnocks = () {};
      gates = [];
      engineCoverGates = gates.add;
    });

    test('the engine hears the mode, on a change only', () async {
      final app = AppState()..deliveryModeForTest = DeliveryMode.always;
      await app.tellCoverForTest();
      await app.tellCoverForTest();
      expect(calls, ['blocked []', 'set true']);
      app.deliveryModeForTest = DeliveryMode.checkins;
      await app.tellCoverForTest();
      expect(calls, ['blocked []', 'set true', 'set false']);
    });

    test('the blocked list goes before cover is on, by their keys', () async {
      db.blocked.addAll({'b1', 'b2'});
      db.xpub.addAll({'b1': 'AA' * 32, 'b2': 'bb' * 32, 'c3': 'cc' * 32});
      final app = AppState()..deliveryModeForTest = DeliveryMode.always;
      await app.tellCoverForTest();
      expect(calls, [
        'blocked ${jsonEncode(['aa' * 32, 'bb' * 32])}',
        'set true',
      ]);
      // one blocked now: the engine hears it before the block goes on
      db.xpub['c3'] = 'cc' * 32;
      await app.block('c3').catchError((_) {});
      expect(
        calls[2],
        'blocked ${jsonEncode(['aa' * 32, 'bb' * 32, 'cc' * 32])}',
      );
    });

    test('the switch turns cover off at once, and on again', () async {
      final app = AppState()..deliveryModeForTest = DeliveryMode.always;
      await app.tellCoverForTest();
      calls.clear();
      final off = app.setCoverSwitch(false);
      // before anything is awaited
      expect(calls, ['set false']);
      await off;
      expect(app.coverSwitch, isFalse);
      expect(await loadCoverOn(), isFalse);
      await app.setCoverSwitch(true);
      expect(calls, ['set false', 'set true']);
    });

    test('data saver pauses it, and it comes back when saver is off', () async {
      final app = AppState()..deliveryModeForTest = DeliveryMode.always;
      await app.tellCoverForTest();
      calls.clear();
      app.netDetailEvent('{"on":true,"kind":"cellular","saver":true}');
      expect(calls, ['set false']);
      app.netDetailEvent('{"on":true,"kind":"cellular","saver":true}');
      expect(calls, ['set false']);
      app.netDetailEvent('{"on":true,"kind":"cellular","saver":false}');
      await Future<void>.delayed(const Duration(milliseconds: 50));
      expect(calls, ['set false', 'set true']);
    });

    test('a knock mode turns it off before the mode is even saved', () async {
      final app = AppState()..deliveryModeForTest = DeliveryMode.always;
      await app.tellCoverForTest();
      calls.clear();
      final f = app.setDeliveryMode(DeliveryMode.helper, left: true);
      expect(calls, ['set false']);
      await f.catchError((_) {});
    });

    test('a forget still queued from the helper mode keeps it off', () async {
      SharedPreferences.setMockInitialValues({kHelperForgetKey: '[{"i":"x"}]'});
      final app = AppState()..deliveryModeForTest = DeliveryMode.always;
      await app.tellCoverForTest();
      expect(calls, ['set false']);
    });

    test('the row reads paused unless the engine and the app both let it '
        'run', () async {
      var held = '';
      engineCoverHeld = () => held;
      final app = AppState()..deliveryModeForTest = DeliveryMode.always;
      // not told yet: paused
      expect(app.coverPaused, isTrue);
      await app.tellCoverForTest();
      expect(app.coverPaused, isFalse);
      for (final why in ['relay', 'public', 'route', 'knock', 'blocks']) {
        held = why;
        expect(app.coverPaused, isTrue, reason: why);
      }
      held = '';
      engineCoverHeld = () => throw UnsupportedError('no');
      expect(app.coverPaused, isTrue, reason: 'no answer');
      engineCoverHeld = () => held;
      app.netDetailEvent('{"on":true,"kind":"cellular","saver":true}');
      expect(app.coverPaused, isTrue, reason: 'data saver');
      app.netDetailEvent('{"on":true,"kind":"cellular","saver":false}');
      await Future<void>.delayed(const Duration(milliseconds: 50));
      expect(app.coverPaused, isFalse);
      app.deliveryModeForTest = DeliveryMode.checkins;
      await app.tellCoverForTest();
      expect(app.coverPaused, isTrue, reason: 'check-ins');
      // the switch is the row's own: off reads off, not paused
      app.deliveryModeForTest = DeliveryMode.always;
      await app.tellCoverForTest();
      await app.setCoverSwitch(false);
      expect(app.coverPaused, isFalse);
    });

    test(
      'a network gone without a saver word leaves the saver as it was',
      () async {
        final app = AppState()..deliveryModeForTest = DeliveryMode.always;
        await app.tellCoverForTest();
        app.netDetailEvent('{"on":true,"kind":"cellular","saver":true}');
        calls.clear();
        app.netDetailEvent('{"on":false}');
        await Future<void>.delayed(const Duration(milliseconds: 50));
        expect(calls.where((c) => c.startsWith('set')), isEmpty);
      },
    );

    test('two tells at once: the newest list is the last one told', () async {
      db.xpub.addAll({'c3': 'cc' * 32});
      final app = AppState()..deliveryModeForTest = DeliveryMode.always;
      final gate = Completer<void>();
      db.slow = gate.future;
      // a tell from a helper round reads the list before the block
      final early = app.tellCoverForTest();
      await db.reading.future;
      final blocking = app.block('c3').catchError((_) {});
      await Future<void>.delayed(const Duration(milliseconds: 20));
      gate.complete();
      await early;
      await blocking;
      await Future<void>.delayed(const Duration(milliseconds: 20));
      final told = calls.where((c) => c.startsWith('blocked')).toList();
      expect(told.last, 'blocked ${jsonEncode(['cc' * 32])}');
    });

    test(
      'a tell between the first and the block itself is told past',
      () async {
        db.xpub.addAll({'c3': 'cc' * 32});
        final app = AppState()..deliveryModeForTest = DeliveryMode.always;
        await app.tellCoverForTest();
        // a helper round's tell reads the list after block()'s own tell and
        // before the row says blocked
        db.beforeBlock = () async {
          final gate = Completer<void>();
          db.slow = gate.future;
          unawaited(app.tellCoverForTest());
          await db.reading.future;
          gate.complete();
        };
        await app.block('c3').catchError((_) {});
        await Future<void>.delayed(const Duration(milliseconds: 20));
        final told = calls.where((c) => c.startsWith('blocked')).toList();
        expect(told.last, 'blocked ${jsonEncode(['cc' * 32])}');
      },
    );

    test(
      'a tell overtaken by data saver does not turn cover back on',
      () async {
        final app = AppState()..deliveryModeForTest = DeliveryMode.always;
        final gate = Completer<void>();
        db.slow = gate.future;
        // a tell waits on the blocked list while data saver comes on
        final early = app.tellCoverForTest();
        await db.reading.future;
        app.netDetailEvent('{"on":true,"kind":"cellular","saver":true}');
        await Future<void>.delayed(const Duration(milliseconds: 20));
        gate.complete();
        await early;
        await Future<void>.delayed(const Duration(milliseconds: 20));
        expect(
          calls.where((c) => c.startsWith('set')),
          isNot(contains('set true')),
        );
      },
    );

    test('the engine hears the app\'s gates whatever the switch, on a '
        'change only', () async {
      final app = AppState()..deliveryModeForTest = DeliveryMode.always;
      await app.setCoverSwitch(false);
      await app.tellCoverForTest();
      await app.tellCoverForTest();
      expect(gates, [true]);
      app.netDetailEvent('{"on":true,"kind":"cellular","saver":true}');
      await Future<void>.delayed(const Duration(milliseconds: 20));
      expect(gates, [true, false]);
    });

    test('a blocked id not yet known holds the list back', () async {
      // no key in the row, and signal not open yet
      db.blocked.add('b1');
      final app = AppState()..deliveryModeForTest = DeliveryMode.always;
      await app.tellCoverForTest();
      expect(calls.where((c) => c.startsWith('blocked')), isEmpty);
      db.xpub['b1'] = 'bb' * 32;
      await app.tellCoverForTest();
      expect(calls.where((c) => c.startsWith('blocked')), [
        'blocked ${jsonEncode(['bb' * 32])}',
      ]);
    });

    test('an install that had a knock mode stamps once at the start', () async {
      var stamps = 0;
      engineCoverOldKnocks = () => stamps++;
      final app = AppState();
      await app.coverBootForTest();
      expect(stamps, 0, reason: 'nothing of a knock mode');
      for (final k in [
        kHelperSyncedKey,
        kHelperSlotsKey,
        kHelperForgetKey,
        kGoogleOnKey,
      ]) {
        SharedPreferences.setMockInitialValues({
          k: k == kGoogleOnKey ? true : '[]',
        });
        stamps = 0;
        await app.coverBootForTest();
        expect(stamps, 1, reason: k);
      }
    });

    test('a computer in the tray is in use: cover goes on; a quit stops '
        'it', () async {
      onDesktop = true;
      addTearDown(() => onDesktop = false);
      final app = AppState()..deliveryModeForTest = DeliveryMode.always;
      await app.coverBootForTest();
      await app.tellCoverForTest();
      calls.clear();
      // the window closed to the tray
      app.appInFront(false);
      await app.tellCoverForTest();
      await Future<void>.delayed(const Duration(milliseconds: 50));
      expect(calls, isEmpty);
      expect(app.coverPaused, isFalse);
      app.appInFront(true);
      app.appInFront(false);
      // the tray's quit
      runDeskQuitting();
      expect(calls, ['set false']);
    });

    test('an engine without it is no error', () async {
      engineCoverSet = (on) => throw UnsupportedError('no');
      engineCoverBlocked = (j) => throw UnsupportedError('no');
      final app = AppState()..deliveryModeForTest = DeliveryMode.always;
      await app.tellCoverForTest();
    });
  });
}
