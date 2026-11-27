// SPDX-License-Identifier: GPL-3.0-or-later
// light cover traffic: when the app lets the engine send it (cover_traffic,
// state_delivery). the engine's side is engine/cover_test.go

import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/cover_traffic.dart';
import 'package:kryfo/delivery_mode.dart';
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
  dynamic noSuchMethod(Invocation i) => super.noSuchMethod(i);
}

// the everyday side's contacts: who is blocked, and the key each is heard on
class _Db extends HaloDb {
  final Set<String> blocked = {};
  final Map<String, String> xpub = {};
  @override
  Future<Set<String>> blockedIds() async => {...blocked};
  @override
  Future<Map<String, Object?>?> getContact(String haloId) async =>
      xpub[haloId] == null ? null : {'halo_id': haloId, 'xpub': xpub[haloId]};
  @override
  Future<void> setBlocked(String haloId, bool on) async =>
      on ? blocked.add(haloId) : blocked.remove(haloId);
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

    test('an engine without it is no error', () async {
      engineCoverSet = (on) => throw UnsupportedError('no');
      engineCoverBlocked = (j) => throw UnsupportedError('no');
      final app = AppState()..deliveryModeForTest = DeliveryMode.always;
      await app.tellCoverForTest();
    });
  });
}
