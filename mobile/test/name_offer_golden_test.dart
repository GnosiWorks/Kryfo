// SPDX-License-Identifier: GPL-3.0-or-later
// the profile's @name row on a 360 phone in the app's own fonts: pixel for
// pixel in english, light and dark, with and without an @name; in german,
// arabic and at 200% nothing runs off
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/l10n/l10n.dart';
import 'package:kryfo/lock_state.dart';
import 'package:kryfo/main.dart' show AppStateProfile, appState;
import 'package:kryfo/screens/profile_screen.dart';
import 'package:kryfo/theme.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'dev_chat_fakes.dart';
import 'narrow_settings.dart' show loadAppFonts;

Future<void> _icons() async {
  final f = File(
    '${Platform.environment['FLUTTER_ROOT'] ?? '${Platform.environment['HOME']}/flutter'}'
    '/bin/cache/artifacts/material_fonts/MaterialIcons-Regular.otf',
  );
  if (!f.existsSync()) return;
  final l = FontLoader('MaterialIcons')
    ..addFont(f.readAsBytes().then((b) => ByteData.sublistView(b)));
  await l.load();
}

Future<void> _open(
  WidgetTester t, {
  required bool light,
  String? handle,
  String lang = 'en',
  double scale = 1,
  Size size = const Size(720, 1560),
}) async {
  SharedPreferences.setMockInitialValues({});
  FlutterSecureStorage.setMockInitialValues({'my_handle': ?handle});
  HaloColors.setLight(light);
  addTearDown(() => HaloColors.setLight(false));
  lockState.openForTest();
  await t.runAsync(() => devWorld());
  await t.runAsync(() => appState.loadMyHandle());
  addTearDown(() => appState.setMyHandle(null));
  await devOpen(
    t,
    const ProfileScreen(),
    size: size,
    ratio: 2,
    still: true,
    locale: Locale(lang),
    scale: scale,
  );
  await t.pump(const Duration(seconds: 2));
}

void main() {
  setUpAll(() async {
    await loadAppFonts();
    await _icons();
  });

  for (final (theme, light) in [('light', true), ('dark', false)]) {
    for (final (what, handle) in [('offer', null), ('held', 'scare_raven')]) {
      testWidgets('profile @name row, $what, 360, $theme', (t) async {
        await _open(t, light: light, handle: handle);
        expect(t.takeException(), isNull);
        await expectLater(
          find.byType(ProfileScreen),
          matchesGoldenFile(
            'goldens/name_offer_profile_${what}_360_$theme.png',
          ),
        );
        await devClose(t);
      });
    }
  }

  for (final lang in ['de', 'ar', 'en']) {
    testWidgets('$lang at 2x: the @name row fits', (t) async {
      await _open(
        t,
        light: false,
        lang: lang,
        scale: 2,
        size: const Size(720, 1280),
      );
      expect(t.takeException(), isNull);
      expect(find.text(l10n.nameOfferTitle), findsOneWidget);
      await devClose(t);
    });
  }
}
