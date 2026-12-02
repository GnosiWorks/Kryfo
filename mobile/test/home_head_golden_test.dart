// SPDX-License-Identifier: GPL-3.0-or-later
// home's header on a 360 phone, in the app's own fonts: tor's state over the
// three buttons, the date beside them and the words on their own line, all
// at full size. pixel for pixel in english, light and dark; in german,
// arabic and at 200% nothing runs off and the words keep their size
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/l10n/dates.dart';
import 'package:kryfo/l10n/l10n.dart';
import 'package:kryfo/lock_state.dart';
import 'package:kryfo/main.dart' show AppStateRoute, appState;
import 'package:kryfo/screens/home_screen.dart';
import 'package:kryfo/theme.dart';
import 'package:kryfo/widgets/motion.dart' show TorStatus;
import 'package:shared_preferences/shared_preferences.dart';

import 'dev_chat_fakes.dart';
import 'narrow_settings.dart' show loadAppFonts;

const _id = 'pearl-mushroom-cabin';
// the longest weekday and month in german
final _day = DateTime(2026, 9, 24, 10);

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

// how much the fit around [text] shrank it: 1 is its full size
double _fit(WidgetTester t, String text) {
  final f = find.text(text).first;
  final para = t.renderObject<RenderBox>(f);
  final box = t.renderObject<RenderBox>(
    find.ancestor(of: f, matching: find.byType(FittedBox)).first,
  );
  return (box.size.width / para.size.width).clamp(0.0, 1.0);
}

Future<void> _open(
  WidgetTester t, {
  required bool light,
  String lang = 'en',
  String? script,
  double scale = 1,
  Size size = const Size(720, 1560),
}) async {
  SharedPreferences.setMockInitialValues({
    'battery_opt_prompt_seen': true,
    'miui_autostart_prompt_seen': true,
  });
  FlutterSecureStorage.setMockInitialValues({'send_mode': 'private'});
  HaloColors.setLight(light);
  addTearDown(() => HaloColors.setLight(false));
  homeClock = () => _day;
  addTearDown(() => homeClock = DateTime.now);
  lockState.openForTest();
  await t.runAsync(
    () => devWorld(
      chats: [
        ('lamp-bridge-follow', 5, false),
        ('pencil-rush-cloud', 4, false),
        ('button-harvest-plume', 3, false),
      ],
    ),
  );
  appState.sendModeForTest = 'private';
  appState.setTorStatusForTest(TorStatus.reachable);
  await devOpen(
    t,
    ListenableBuilder(
      listenable: appState,
      builder: (_, _) => HomeScreen(
        haloId: _id,
        contacts: appState.contacts,
        devRow: appState.devRow,
        onAddContact: () {},
        onNewGroup: () {},
        onNewRoom: () {},
        onOpenDev: () {},
        onOpenSettingsDirect: () {},
        onOpenChat: (_) {},
        onOpenGroup: (_) {},
      ),
    ),
    size: size,
    ratio: 2,
    still: true,
    locale: Locale.fromSubtags(languageCode: lang, scriptCode: script),
    scale: scale,
  );
  for (var i = 0; i < 6; i++) {
    await t.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 20)),
    );
    await t.pump(const Duration(milliseconds: 300));
  }
  await t.pump(const Duration(seconds: 2));
}

void main() {
  setUpAll(() async {
    await loadAppFonts();
    await _icons();
  });

  for (final (theme, light) in [('light', true), ('dark', false)]) {
    testWidgets('home head, 360, $theme', (t) async {
      await _open(t, light: light);
      expect(t.takeException(), isNull);
      expect(_fit(t, l10n.homeDateWeekday(weekday(_day))), 1.0);
      expect(_fit(t, dayMonthLong(_day)), 1.0);
      expect(_fit(t, _id), 1.0);
      await expectLater(
        find.byType(HomeScreen),
        matchesGoldenFile('goldens/home_head_360_$theme.png'),
      );
      await devClose(t);
    });
  }

  for (final lang in ['de', 'ar']) {
    for (final scale in [1.0, 2.0]) {
      testWidgets('home head, 360, $lang at ${(scale * 100).toInt()}%', (
        t,
      ) async {
        await _open(t, light: true, lang: lang, scale: scale);
        expect(t.takeException(), isNull);
        // tor's state, the buttons and the date share the row: the date
        // keeps nearly all of its size, the words all of theirs
        expect(
          _fit(t, l10n.homeDateWeekday(weekday(_day))),
          greaterThan(scale > 1 ? 0.8 : 0.95),
        );
        expect(_fit(t, _id), scale > 1 ? greaterThan(0.6) : 1.0);
        await devClose(t);
      });
    }
  }

  // every language the app speaks, on a 360 and a small 320 phone: nothing
  // runs off and the words keep their size
  for (final loc in AppLocalizations.supportedLocales) {
    for (final w in [360, 320]) {
      testWidgets('home head, $w, ${loc.toLanguageTag()}', (t) async {
        await _open(
          t,
          light: false,
          lang: loc.languageCode,
          script: loc.scriptCode,
          size: Size(w * 2.0, 1400),
        );
        expect(t.takeException(), isNull);
        expect(_fit(t, _id), 1.0);
        await devClose(t);
      });
    }
  }
}
