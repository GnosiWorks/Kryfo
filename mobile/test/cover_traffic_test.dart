// SPDX-License-Identifier: GPL-3.0-or-later
// light cover traffic: when the app lets the engine send it (cover_traffic,
// state_delivery). the engine's side is engine/cover_test.go

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/cover_traffic.dart';
import 'package:kryfo/delivery_mode.dart';
import 'package:kryfo/helper_delivery.dart';
import 'package:kryfo/main.dart'
    show
        AppState,
        AppStateDelivery,
        coverToldResetForTest,
        engineCoverSet,
        useEngineForTest,
        HaloEngine;
import 'package:shared_preferences/shared_preferences.dart';

class _Engine implements HaloEngine {
  @override
  dynamic noSuchMethod(Invocation i) => super.noSuchMethod(i);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('always-on only, never on a linked computer or with forgets left', () {
    for (final m in DeliveryMode.values) {
      for (final linked in [false, true]) {
        for (final left in [false, true]) {
          expect(
            coverWanted(mode: m, linked: linked, forgetsLeft: left),
            m == DeliveryMode.always && !linked && !left,
            reason: '$m linked $linked forgets $left',
          );
        }
      }
    }
  });

  group('in the app', () {
    late List<bool> told;
    setUp(() {
      SharedPreferences.setMockInitialValues({});
      FlutterSecureStorage.setMockInitialValues({});
      useEngineForTest(_Engine());
      coverToldResetForTest();
      told = [];
      engineCoverSet = told.add;
    });

    test('the engine hears the mode, on a change only', () async {
      final app = AppState()..deliveryModeForTest = DeliveryMode.always;
      await app.tellCoverForTest();
      await app.tellCoverForTest();
      expect(told, [true]);
      app.deliveryModeForTest = DeliveryMode.checkins;
      await app.tellCoverForTest();
      expect(told, [true, false]);
    });

    test('a forget still queued from the helper mode keeps it off', () async {
      SharedPreferences.setMockInitialValues({kHelperForgetKey: '[{"i":"x"}]'});
      final app = AppState()..deliveryModeForTest = DeliveryMode.always;
      await app.tellCoverForTest();
      expect(told, [false]);
    });

    test('an engine without it is no error', () async {
      engineCoverSet = (on) => throw UnsupportedError('no');
      final app = AppState()..deliveryModeForTest = DeliveryMode.always;
      await app.tellCoverForTest();
    });
  });
}
