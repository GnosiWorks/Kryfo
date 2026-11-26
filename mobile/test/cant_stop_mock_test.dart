// SPDX-License-Identifier: GPL-3.0-or-later
// pictures of the card's last line and the screen it opens, english, dark,
// 360 dp. renders only with KRYFO_MOCKS=1 and --update-goldens,
// into test/mock/, which is never committed
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/l10n/l10n.dart';
import 'package:kryfo/main.dart' show useDatabasesForTest;
import 'package:kryfo/screens/cant_stop_screen.dart';
import 'package:kryfo/screens/settings_screen.dart';
import 'package:kryfo/session.dart';
import 'package:kryfo/theme.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'dev_chat_fakes.dart' show DevTestDb, devApp, devMem, devWorld;
import 'narrow_settings.dart' show loadAppFonts;

Future<void> _icons() async {
  final f = File(
    '${Platform.environment['FLUTTER_ROOT'] ?? '${Platform.environment['HOME']}/flutter'}'
    '/bin/cache/artifacts/material_fonts/MaterialIcons-Regular.otf',
  );
  final l = FontLoader('MaterialIcons')
    ..addFont(f.readAsBytes().then((b) => ByteData.sublistView(b)));
  await l.load();
}

Future<void> _settle(WidgetTester t) async {
  for (var i = 0; i < 6; i++) {
    await t.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 20)),
    );
    await t.pump(const Duration(milliseconds: 500));
  }
}

void main() {
  final on = Platform.environment['KRYFO_MOCKS'] == '1';
  setUpAll(() async {
    if (!on) return;
    await loadAppFonts();
    await _icons();
  });

  Future<void> world(WidgetTester t) async {
    SharedPreferences.setMockInitialValues({
      'battery_opt_prompt_seen': true,
      'miui_autostart_prompt_seen': true,
    });
    FlutterSecureStorage.setMockInitialValues({});
    await t.runAsync(() => devWorld());
    final db = DevTestDb(devMem);
    useDatabasesForTest(db, Session(db));
    HaloColors.setLight(false);
    final m = t.binding.defaultBinaryMessenger;
    m.setMockMethodCallHandler(SystemChannels.platform, (_) async => null);
    addTearDown(
      () => m.setMockMethodCallHandler(SystemChannels.platform, null),
    );
    t.view.physicalSize = const Size(720, 1560);
    t.view.devicePixelRatio = 2;
    addTearDown(t.view.reset);
    setL10nLocale(const Locale('en'));
  }

  testWidgets('settings', skip: !on, (t) async {
    await world(t);
    await t.pumpWidget(devApp(const SettingsScreen(), still: true));
    await _settle(t);
    await expectLater(
      find.byType(SettingsScreen),
      matchesGoldenFile('mock/cantscreen_1_settings.png'),
    );
    await t.pumpWidget(const SizedBox());
    await t.pump(const Duration(seconds: 2));
  });

  for (final (name, end) in [('2_top', false), ('3_end', true)]) {
    testWidgets('screen $name', skip: !on, (t) async {
      await world(t);
      await t.pumpWidget(devApp(const CantStopScreen(), still: true));
      await _settle(t);
      if (end) {
        await t.scrollUntilVisible(
          find.byKey(const ValueKey('cantStopSiteLine')),
          300,
          scrollable: find.descendant(
            of: find.byKey(const ValueKey('cantStopList')),
            matching: find.byType(Scrollable),
          ),
        );
        await t.drag(
          find.byKey(const ValueKey('cantStopList')),
          const Offset(0, -2000),
        );
        await _settle(t);
      }
      await expectLater(
        find.byType(CantStopScreen),
        matchesGoldenFile('mock/cantscreen_$name.png'),
      );
      await t.pumpWidget(const SizedBox());
      await t.pump(const Duration(seconds: 2));
    });
  }
}
